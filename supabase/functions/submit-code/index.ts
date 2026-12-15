// Supabase Edge Function: nhận bài C++17, đọc test ẩn bằng service_role,
// gọi Judge0 Cloud từ phía máy chủ và ghi verdict vào Supabase.
// Không hardcode secret. Cấu hình các biến trong Supabase Edge Function secrets.

import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

type SubmissionStatus =
  | "queued" | "running" | "accepted" | "wrong_answer" | "compile_error"
  | "runtime_error" | "time_limit" | "memory_limit" | "system_error";

type ResultStatus =
  | "accepted" | "wrong_answer" | "compile_error" | "runtime_error"
  | "time_limit" | "memory_limit" | "system_error" | "skipped";

interface PrivateTest {
  position: number;
  stdin: string;
  expected_output: string;
  points: number;
}

interface Judge0Result {
  status?: { id?: number; description?: string };
  time?: string | number | null;
  memory?: number | null;
  compile_output?: string | null;
  message?: string | null;
  stderr?: string | null;
}

const MAX_CODE_BYTES = 64 * 1024;
const RATE_LIMIT_PER_MINUTE = 5;
const MAX_ACTIVE_SUBMISSIONS = 2;
const JUDGE_POLL_INTERVAL_MS = 700;
const JUDGE_POLL_TIMEOUT_MS = 25_000;

function corsHeaders(): HeadersInit {
  return {
    "Access-Control-Allow-Origin": Deno.env.get("ALLOWED_ORIGIN") || "*",
    "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
    "Access-Control-Allow-Methods": "POST, OPTIONS",
    "Content-Type": "application/json"
  };
}

function jsonResponse(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), { status, headers: corsHeaders() });
}

function requireEnv(name: string): string {
  const value = Deno.env.get(name);
  if (!value) throw new Error(`Thiếu biến môi trường ${name}`);
  return value;
}

function truncate(value: string | null | undefined, maxLength = 8000): string | null {
  if (!value) return null;
  return value.length > maxLength ? `${value.slice(0, maxLength)}\n...[đã cắt ngắn]` : value;
}

function isOnlineCompiler(baseUrl: string): boolean {
  return baseUrl.includes("api.onlinecompiler.io");
}

function judgeHeaders(baseUrl: string): HeadersInit {
  const apiKey = requireEnv("JUDGE0_API_KEY");
  const apiHost = Deno.env.get("JUDGE0_API_HOST");
  const headers: Record<string, string> = { "Content-Type": "application/json" };
  if (isOnlineCompiler(baseUrl)) {
    // OnlineCompiler.io tương thích Judge0, không cần thẻ ở gói Free.
    headers["X-Auth-Token"] = apiKey;
  } else if (apiHost) {
    // Judge0 qua RapidAPI.
    headers["X-RapidAPI-Key"] = apiKey;
    headers["X-RapidAPI-Host"] = apiHost;
  } else {
    // Judge0 tự lưu trữ hoặc gateway tương thích Bearer token.
    headers.Authorization = `Bearer ${apiKey}`;
  }
  return headers;
}

function mapJudgeStatus(result: Judge0Result, memoryLimitKb: number): ResultStatus {
  const statusId = result.status?.id;
  const description = (result.status?.description || "").toLowerCase();
  const message = `${result.message || ""} ${result.stderr || ""}`.toLowerCase();
  const memoryKb = typeof result.memory === "number" ? result.memory : null;

  if (statusId === 3) return "accepted";
  if (statusId === 4) return "wrong_answer";
  if (statusId === 5 || description.includes("time limit")) return "time_limit";
  if (statusId === 6 || description.includes("compilation")) return "compile_error";
  if (
    description.includes("memory limit") ||
    message.includes("memory limit") ||
    message.includes("out of memory") ||
    (memoryKb !== null && memoryKb >= memoryLimitKb && statusId !== 3)
  ) {
    return "memory_limit";
  }
  if (statusId && statusId >= 7 && statusId <= 12) return "runtime_error";
  return "system_error";
}

async function runJudge0Test(args: {
  sourceCode: string;
  languageId: number;
  test: PrivateTest;
  timeLimitMs: number;
  memoryLimitKb: number;
}): Promise<Judge0Result> {
  const baseUrl = requireEnv("JUDGE0_API_URL").replace(/\/$/, "");
  const payload: Record<string, unknown> = {
    source_code: args.sourceCode,
    language_id: args.languageId,
    stdin: args.test.stdin,
    expected_output: args.test.expected_output,
    cpu_time_limit: Math.max(0.1, args.timeLimitMs / 1000),
    wall_time_limit: Math.max(1, args.timeLimitMs / 1000 + 2),
    memory_limit: args.memoryLimitKb,
    max_file_size: 1024,
    max_processes_and_or_threads: 32
  };
  if (!isOnlineCompiler(baseUrl)) {
    // OnlineCompiler.io trả 422 nếu gửi hai trường này.
    payload.compiler_options = "-std=c++17 -O2 -pipe";
    payload.enable_network = false;
  }
  const createResponse = await fetch(`${baseUrl}/submissions?base64_encoded=false&wait=false`, {
    method: "POST",
    headers: judgeHeaders(baseUrl),
    body: JSON.stringify(payload)
  });

  if (!createResponse.ok) {
    const detail = truncate(await createResponse.text(), 1000);
    throw new Error(`Judge0 từ chối tạo submission (${createResponse.status}): ${detail || "không có chi tiết"}`);
  }

  const created = await createResponse.json() as { token?: string };
  if (!created.token) throw new Error("Judge0 không trả token submission");

  const deadline = Date.now() + JUDGE_POLL_TIMEOUT_MS;
  while (Date.now() < deadline) {
    await new Promise((resolve) => setTimeout(resolve, JUDGE_POLL_INTERVAL_MS));
    const pollResponse = await fetch(
      `${baseUrl}/submissions/${encodeURIComponent(created.token)}?base64_encoded=false&fields=status,time,memory,compile_output,message,stderr`,
      { headers: judgeHeaders(baseUrl) }
    );
    if (!pollResponse.ok) {
      const detail = truncate(await pollResponse.text(), 1000);
      throw new Error(`Judge0 lỗi khi đọc kết quả (${pollResponse.status}): ${detail || "không có chi tiết"}`);
    }
    const result = await pollResponse.json() as Judge0Result;
    const statusId = result.status?.id;
    // Judge0: 1 = In Queue, 2 = Processing, từ 3 trở đi là trạng thái cuối.
    if (statusId && statusId > 2) return result;
  }
  throw new Error("Judge0 quá thời gian chờ kết quả");
}

function overallStatus(results: Array<{ status: ResultStatus }>): SubmissionStatus {
  if (results.length && results.every((item) => item.status === "accepted")) return "accepted";
  const priority: ResultStatus[] = [
    "compile_error", "system_error", "memory_limit", "time_limit",
    "runtime_error", "wrong_answer", "skipped"
  ];
  for (const status of priority) {
    if (results.some((item) => item.status === status)) {
      return status === "skipped" ? "system_error" : status;
    }
  }
  return "system_error";
}

async function submissionPayload(admin: ReturnType<typeof createClient>, submissionId: string) {
  const { data: submission, error } = await admin
    .from("submissions")
    .select("id,problem_id,language,status,score,max_score,passed_tests,total_tests,compile_output,judge_message,created_at,finished_at")
    .eq("id", submissionId)
    .single();
  if (error) throw error;
  const { data: results, error: resultError } = await admin
    .from("submission_results")
    .select("test_position,status,time_ms,memory_kb,points_awarded")
    .eq("submission_id", submissionId)
    .order("test_position");
  if (resultError) throw resultError;
  return { submission, results: results || [] };
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders() });
  if (req.method !== "POST") return jsonResponse({ error: "Chỉ hỗ trợ POST" }, 405);

  let submissionId: string | null = null;
  let admin: ReturnType<typeof createClient> | null = null;

  try {
    const supabaseUrl = requireEnv("SUPABASE_URL");
    const anonKey = requireEnv("SUPABASE_ANON_KEY");
    const serviceRoleKey = requireEnv("SUPABASE_SERVICE_ROLE_KEY");
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) return jsonResponse({ error: "Thiếu Authorization header" }, 401);

    const userClient = createClient(supabaseUrl, anonKey, {
      global: { headers: { Authorization: authHeader } }
    });
    admin = createClient(supabaseUrl, serviceRoleKey, {
      auth: { persistSession: false, autoRefreshToken: false }
    });

    const { data: authData, error: authError } = await userClient.auth.getUser();
    if (authError || !authData.user) return jsonResponse({ error: "Phiên đăng nhập không hợp lệ" }, 401);
    const user = authData.user;

    const body = await req.json().catch(() => null) as {
      problemId?: string;
      language?: string;
      sourceCode?: string;
      idempotencyKey?: string;
    } | null;
    if (!body?.problemId || !body.sourceCode || !body.idempotencyKey) {
      return jsonResponse({ error: "Thiếu problemId, sourceCode hoặc idempotencyKey" }, 400);
    }
    if (body.language !== "cpp17") {
      return jsonResponse({ error: "MVP chỉ hỗ trợ C++17" }, 400);
    }
    if (!/^[A-Za-z0-9_-]{8,100}$/.test(body.idempotencyKey)) {
      return jsonResponse({ error: "idempotencyKey không hợp lệ" }, 400);
    }
    if (new TextEncoder().encode(body.sourceCode).byteLength > MAX_CODE_BYTES) {
      return jsonResponse({ error: "Mã nguồn vượt quá 64 KB" }, 413);
    }

    const { data: profile, error: profileError } = await admin
      .from("profiles")
      .select("id,role,is_locked,must_change_password")
      .eq("id", user.id)
      .maybeSingle();
    if (profileError) throw profileError;
    if (!profile) return jsonResponse({ error: "Chưa có hồ sơ người dùng" }, 403);
    if (profile.is_locked) return jsonResponse({ error: "Tài khoản đã bị khóa" }, 403);

    const { data: existing } = await admin
      .from("submissions")
      .select("id")
      .eq("student_id", user.id)
      .eq("idempotency_key", body.idempotencyKey)
      .maybeSingle();
    if (existing?.id) return jsonResponse(await submissionPayload(admin, existing.id));

    const oneMinuteAgo = new Date(Date.now() - 60_000).toISOString();
    const { count: recentCount, error: rateError } = await admin
      .from("submissions")
      .select("id", { count: "exact", head: true })
      .eq("student_id", user.id)
      .gte("created_at", oneMinuteAgo);
    if (rateError) throw rateError;
    if ((recentCount || 0) >= RATE_LIMIT_PER_MINUTE) {
      return jsonResponse({ error: "Nộp quá nhanh. Hãy chờ ít nhất 1 phút rồi thử lại." }, 429);
    }

    const { count: activeCount, error: activeError } = await admin
      .from("submissions")
      .select("id", { count: "exact", head: true })
      .eq("student_id", user.id)
      .in("status", ["queued", "running"]);
    if (activeError) throw activeError;
    if ((activeCount || 0) >= MAX_ACTIVE_SUBMISSIONS) {
      return jsonResponse({ error: "Đang có bài chờ chấm. Hãy đợi kết quả trước khi nộp tiếp." }, 429);
    }

    const { data: problem, error: problemError } = await admin
      .from("problems")
      .select("id,title,time_limit_ms,memory_limit_kb,is_published")
      .eq("id", body.problemId)
      .maybeSingle();
    if (problemError) throw problemError;
    if (!problem?.is_published) return jsonResponse({ error: "Bài tập không tồn tại hoặc chưa xuất bản" }, 404);

    const { data: tests, error: testsError } = await admin
      .from("problem_tests_private")
      .select("position,stdin,expected_output,points")
      .eq("problem_id", body.problemId)
      .order("position");
    if (testsError) throw testsError;

    const privateTests = (tests || []) as PrivateTest[];
    const maxScore = privateTests.reduce((sum, test) => sum + Number(test.points || 0), 0);

    const { data: submission, error: insertError } = await admin
      .from("submissions")
      .insert({
        student_id: user.id,
        problem_id: body.problemId,
        language: "cpp17",
        source_code: body.sourceCode,
        status: "queued",
        max_score: maxScore,
        total_tests: privateTests.length,
        idempotency_key: body.idempotencyKey
      })
      .select("id")
      .single();
    if (insertError) throw insertError;
    submissionId = submission.id;

    await admin.from("audit_logs").insert({
      actor_id: user.id,
      action: "submission_created",
      entity_type: "submission",
      entity_id: submissionId,
      metadata: { problem_id: body.problemId, language: "cpp17" }
    });

    if (!privateTests.length) {
      await admin.from("submissions").update({
        status: "system_error",
        judge_message: "Bài chưa có test ẩn phía máy chủ. Giáo viên cần nhập test trước khi chấm thật.",
        finished_at: new Date().toISOString()
      }).eq("id", submissionId);
      return jsonResponse(await submissionPayload(admin, submissionId), 503);
    }

    const languageId = Number(requireEnv("JUDGE0_CPP17_LANGUAGE_ID"));
    if (!Number.isInteger(languageId) || languageId <= 0) {
      throw new Error("JUDGE0_CPP17_LANGUAGE_ID phải là số nguyên dương lấy từ Judge0 /languages");
    }

    await admin.from("submissions").update({
      status: "running",
      started_at: new Date().toISOString()
    }).eq("id", submissionId);

    const resultRows: Array<Record<string, unknown>> = [];
    let compileOutput: string | null = null;
    let stoppedByCompileError = false;

    for (const test of privateTests) {
      if (stoppedByCompileError) {
        resultRows.push({
          submission_id: submissionId,
          test_position: test.position,
          status: "skipped",
          time_ms: null,
          memory_kb: null,
          points_awarded: 0,
          judge_status_id: null,
          judge_message: "Bỏ qua vì chương trình không biên dịch được"
        });
        continue;
      }

      const judgeResult = await runJudge0Test({
        sourceCode: body.sourceCode,
        languageId,
        test,
        timeLimitMs: problem.time_limit_ms,
        memoryLimitKb: problem.memory_limit_kb
      });
      const status = mapJudgeStatus(judgeResult, problem.memory_limit_kb);
      if (status === "compile_error") {
        stoppedByCompileError = true;
        compileOutput = truncate(judgeResult.compile_output || judgeResult.message || judgeResult.stderr);
      }
      const timeSeconds = judgeResult.time === null || judgeResult.time === undefined
        ? null
        : Number(judgeResult.time);
      resultRows.push({
        submission_id: submissionId,
        test_position: test.position,
        status,
        time_ms: timeSeconds === null || Number.isNaN(timeSeconds) ? null : Math.round(timeSeconds * 1000),
        memory_kb: typeof judgeResult.memory === "number" ? judgeResult.memory : null,
        points_awarded: status === "accepted" ? Number(test.points || 0) : 0,
        judge_status_id: judgeResult.status?.id || null,
        // Không lưu/trả stdin hoặc expected_output của test ẩn.
        judge_message: truncate(judgeResult.status?.description || judgeResult.message, 500)
      });
    }

    const { error: resultsError } = await admin
      .from("submission_results")
      .upsert(resultRows, { onConflict: "submission_id,test_position" });
    if (resultsError) throw resultsError;

    const passedTests = resultRows.filter((row) => row.status === "accepted").length;
    const score = resultRows.reduce((sum, row) => sum + Number(row.points_awarded || 0), 0);
    const finalStatus = overallStatus(resultRows as Array<{ status: ResultStatus }>);

    const { error: updateError } = await admin.from("submissions").update({
      status: finalStatus,
      score,
      passed_tests: passedTests,
      compile_output: compileOutput,
      judge_message: finalStatus === "accepted" ? "Chương trình đạt toàn bộ test." : null,
      finished_at: new Date().toISOString()
    }).eq("id", submissionId);
    if (updateError) throw updateError;

    await admin.from("audit_logs").insert({
      actor_id: user.id,
      action: "submission_judged",
      entity_type: "submission",
      entity_id: submissionId,
      metadata: { problem_id: body.problemId, status: finalStatus, score, max_score: maxScore }
    });

    return jsonResponse(await submissionPayload(admin, submissionId));
  } catch (error) {
    const message = error instanceof Error ? error.message : String(error);
    console.error("submit-code error", message);
    if (admin && submissionId) {
      await admin.from("submissions").update({
        status: "system_error",
        judge_message: truncate(message, 1000),
        finished_at: new Date().toISOString()
      }).eq("id", submissionId);
      try {
        return jsonResponse(await submissionPayload(admin, submissionId), 502);
      } catch (_) {
        // Trả lỗi chung bên dưới nếu không đọc lại được submission.
      }
    }
    return jsonResponse({ error: `Không chấm được bài: ${truncate(message, 1000)}` }, 500);
  }
});
