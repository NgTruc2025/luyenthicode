#!/usr/bin/env node
// Chuyển ngân hàng bài xuất từ ứng dụng Muse thành SQL công khai + SQL test ẩn.
// Cách dùng:
//   node scripts/build-problem-bank.mjs <problem-bank.json> <public.sql> <private.sql>
// File private.sql phải nằm ngoài repo để tránh commit test ẩn lên GitHub.

import { execFileSync, spawnSync } from "node:child_process";
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join, relative, resolve } from "node:path";
import { createRequire } from "node:module";

const root = resolve(dirname(new URL(import.meta.url).pathname), "..");
const require = createRequire(import.meta.url);
const data = require(join(root, "assets/js/data.js"));
const topicIds = new Set(data.TOPICS.map((topic) => topic.id));
const topicLevel = new Map(data.TOPICS.map((topic) => [topic.id, topic.level]));

const [inputPath, publicPath, privatePath] = process.argv.slice(2);
if (!inputPath || !publicPath || !privatePath) {
  console.error("Cách dùng: node scripts/build-problem-bank.mjs <problem-bank.json> <public.sql> <private.sql>");
  process.exit(2);
}

const privateAbsolute = resolve(privatePath);
const privateRelative = relative(root, privateAbsolute);
if (!privateRelative.startsWith("..")) {
  throw new Error("private.sql phải nằm ngoài repo để không commit test ẩn lên GitHub.");
}

const raw = JSON.parse(readFileSync(resolve(inputPath), "utf8"));
const sourceProblems = Array.isArray(raw) ? raw : raw.problems;
if (!Array.isArray(sourceProblems)) throw new Error("JSON phải là mảng bài hoặc object có trường problems.");

function firstDefined(...values) {
  return values.find((value) => value !== undefined && value !== null && value !== "");
}

function normalizeTest(test) {
  return {
    input: String(firstDefined(test.input, test.stdin, "")),
    output: String(firstDefined(test.output, test.expectedOutput, test.expected_output, ""))
  };
}

function normalizeProblem(problem, index) {
  const tests = (problem.tests || problem.privateTests || problem.testCases || []).map(normalizeTest);
  const sampleTests = (problem.sampleTests || problem.samples || tests.slice(0, 2)).map(normalizeTest);
  const solution = firstDefined(
    problem.solutionCpp,
    problem.cppSolution,
    problem.solutionCode,
    problem.referenceSolution,
    problem.solution?.cpp,
    problem.solution?.code
  );
  return {
    id: String(firstDefined(problem.id, problem.slug, `problem-${index + 1}`)),
    topicId: String(firstDefined(problem.topicId, problem.topic_id, problem.topic)),
    title: String(firstDefined(problem.title, problem.name, "")),
    statement: String(firstDefined(problem.statement, problem.description, problem.prompt, "")),
    inputFormat: String(firstDefined(problem.inputFormat, problem.input_format, problem.input, "Đọc dữ liệu từ stdin theo mô tả đề bài.")),
    outputFormat: String(firstDefined(problem.outputFormat, problem.output_format, problem.output, "Ghi kết quả ra stdout theo mô tả đề bài.")),
    constraints: String(firstDefined(problem.constraints, problem.constraint, problem.limits, "Xem giới hạn trong đề bài.")),
    sampleTests,
    tests,
    starterCode: String(firstDefined(problem.starterCode, problem.starter_code, data.STARTER_CODE)),
    solution: solution ? String(solution) : "",
    timeLimitMs: Number(firstDefined(problem.timeLimitMs, problem.time_limit_ms, 1000)),
    memoryLimitKb: Number(firstDefined(problem.memoryLimitKb, problem.memory_limit_kb, 262144)),
    level: String(firstDefined(problem.level, "") ?? ""),
    sourceProvince: String(firstDefined(problem.sourceProvince, problem.source_province, "") ?? ""),
    sourceYear: String(firstDefined(problem.sourceYear, problem.source_year_label, problem.sourceYearLabel, "") ?? ""),
    sourceExam: String(firstDefined(problem.sourceExam, problem.source_exam, "") ?? ""),
    sourceGrade: String(firstDefined(problem.sourceGrade, problem.source_grade, "") ?? ""),
    sourceUrl: String(firstDefined(problem.sourceUrl, problem.source_url, "") ?? ""),
    algorithmTags: Array.isArray(problem.algorithmTags || problem.algorithm_tags)
      ? normalizeTags(problem.algorithmTags || problem.algorithm_tags) : [],
    difficulty: String(firstDefined(problem.difficulty, "") ?? "")
  };
}


// Chuẩn hóa thẻ thuật toán: gọn khoảng trắng, viết hoa chữ đầu,
// gộp thẻ chỉ khác hoa/thường để bộ lọc không bị trùng.
function normalizeTags(tags) {
  const seen = new Set();
  return tags.map((tag) => {
    const text = String(tag).trim().replace(/\s+/g, " ");
    return text ? text.charAt(0).toLocaleUpperCase("vi-VN") + text.slice(1) : "";
  }).filter((tag) => {
    const key = tag.toLocaleLowerCase("vi-VN");
    if (!tag || seen.has(key)) return false;
    seen.add(key);
    return true;
  });
}

const problems = sourceProblems.map(normalizeProblem);
const ids = new Set();
for (const problem of problems) {
  if (!/^[a-z0-9][a-z0-9-]*$/.test(problem.id)) throw new Error(`Mã bài không hợp lệ: ${problem.id}`);
  if (ids.has(problem.id)) throw new Error(`Mã bài bị trùng: ${problem.id}`);
  ids.add(problem.id);
  if (!topicIds.has(problem.topicId)) throw new Error(`Bài ${problem.id} có topicId không tồn tại: ${problem.topicId}`);
  if (!problem.title || !problem.statement) throw new Error(`Bài ${problem.id} thiếu tiêu đề hoặc đề bài.`);
  if (!problem.tests.length) throw new Error(`Bài ${problem.id} không có test.`);
  if (!problem.sampleTests.length) throw new Error(`Bài ${problem.id} không có test mẫu.`);
  if (!problem.solution.includes("int main")) throw new Error(`Bài ${problem.id} thiếu lời giải C++ để kiểm chứng.`);
}

function normalizeOutput(value) {
  return String(value).replace(/\r\n/g, "\n").trimEnd();
}

const workDir = mkdtempSync(join(tmpdir(), "luyenthicode-bank-"));
let checkedTests = 0;
try {
  for (const problem of problems) {
    const sourcePath = join(workDir, `${problem.id}.cpp`);
    const binaryPath = join(workDir, problem.id);
    writeFileSync(sourcePath, problem.solution);
    execFileSync("g++", ["-std=c++17", "-O2", "-pipe", sourcePath, "-o", binaryPath], { stdio: "pipe" });
    problem.tests.forEach((test, index) => {
      const run = spawnSync(binaryPath, [], {
        input: test.input,
        encoding: "utf8",
        timeout: Math.max(2000, problem.timeLimitMs * 2),
        maxBuffer: 10 * 1024 * 1024
      });
      if (run.error || run.status !== 0) {
        throw new Error(`Lời giải ${problem.id} lỗi ở test ${index + 1}: ${run.stderr || run.error?.message || run.status}`);
      }
      if (normalizeOutput(run.stdout) !== normalizeOutput(test.output)) {
        throw new Error(`Lời giải ${problem.id} sai ở test ${index + 1}.`);
      }
      checkedTests += 1;
    });
  }
} finally {
  rmSync(workDir, { recursive: true, force: true });
}

function sqlString(value) {
  return `'${String(value).replaceAll("'", "''")}'`;
}

const publicRows = problems.map((problem) => `  (${[
  sqlString(problem.id),
  sqlString(problem.topicId),
  sqlString(problem.title),
  sqlString(problem.statement),
  sqlString(problem.inputFormat),
  sqlString(problem.outputFormat),
  sqlString(problem.constraints),
  `${sqlString(JSON.stringify(problem.sampleTests))}::jsonb`,
  problem.timeLimitMs,
  problem.memoryLimitKb,
  sqlString(problem.starterCode),
  "true",
  sqlString(problem.sourceProvince),
  sqlString(problem.sourceYear),
  sqlString(problem.sourceExam),
  sqlString(problem.sourceGrade),
  sqlString(problem.sourceUrl),
  `array[${problem.algorithmTags.map(sqlString).join(", ")}]::text[]`,
  sqlString(problem.difficulty)
].join(", ")})`).join(",\n");

const publicSql = `-- Seed công khai ngân hàng bài luyện: ${problems.length} bài.\n-- Không chứa test ẩn, lời giải giáo viên hay khóa bí mật.\n\ninsert into public.problems (\n  id, topic_id, title, statement, input_format, output_format, constraints,\n  sample_tests, time_limit_ms, memory_limit_kb, starter_code, is_published,\n  source_province, source_year_label, source_exam, source_grade, source_url, algorithm_tags, difficulty\n) values\n${publicRows}\non conflict (id) do update set\n  topic_id=excluded.topic_id,\n  title=excluded.title,\n  statement=excluded.statement,\n  input_format=excluded.input_format,\n  output_format=excluded.output_format,\n  constraints=excluded.constraints,\n  sample_tests=excluded.sample_tests,\n  time_limit_ms=excluded.time_limit_ms,\n  memory_limit_kb=excluded.memory_limit_kb,\n  starter_code=excluded.starter_code,\n  is_published=excluded.is_published,\n  source_province=excluded.source_province,\n  source_year_label=excluded.source_year_label,\n  source_exam=excluded.source_exam,\n  source_grade=excluded.source_grade,\n  source_url=excluded.source_url,\n  algorithm_tags=excluded.algorithm_tags,\n  difficulty=excluded.difficulty;\n`;

const privateRows = problems.flatMap((problem) =>
  problem.tests.map((test, index) =>
    `  (${sqlString(problem.id)}, ${index + 1}, ${sqlString(test.input)}, ${sqlString(test.output)}, 1)`
  )
).join(",\n");
const importedIds = problems.map((problem) => sqlString(problem.id)).join(", ");
const privateSql = `-- Test ẩn ngân hàng bài luyện: ${problems.length} bài, ${checkedTests} test.\n-- KHÔNG commit file này lên GitHub, không gửi cho học sinh.\n\nbegin;\ndelete from public.problem_tests_private where problem_id in (${importedIds});\ninsert into public.problem_tests_private (problem_id, position, stdin, expected_output, points) values\n${privateRows};\ncommit;\n\nselect count(distinct problem_id) as problems, count(*) as private_tests\nfrom public.problem_tests_private\nwhere problem_id in (${importedIds});\n`;

writeFileSync(resolve(publicPath), publicSql);
writeFileSync(privateAbsolute, privateSql);

const byLevel = { basic: 0, medium: 0, advanced: 0 };
const coveredTopics = new Set();
for (const problem of problems) {
  byLevel[["basic","medium","advanced"].includes(problem.level) ? problem.level : topicLevel.get(problem.topicId)] += 1;
  coveredTopics.add(problem.topicId);
}
console.log(JSON.stringify({
  problems: problems.length,
  byLevel,
  coveredTopics: coveredTopics.size,
  checkedTests,
  publicPath: resolve(publicPath),
  privatePath: privateAbsolute
}, null, 2));
