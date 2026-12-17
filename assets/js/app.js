(function () {
  "use strict";

  const data = window.LUYEN_THI_CP_DATA;
  const config = window.LUYEN_THI_CP_CONFIG || {};
  const isConfigured = Boolean(
    config.SUPABASE_URL &&
    config.SUPABASE_ANON_KEY &&
    !config.SUPABASE_URL.includes("YOUR_PROJECT_REF") &&
    !config.SUPABASE_ANON_KEY.includes("YOUR_SUPABASE_ANON_KEY")
  );

  const state = {
    supabase: null,
    user: null,
    profile: null,
    topics: data.TOPICS,
    problems: data.PROBLEMS,
    selectedProblemId: data.PROBLEMS[0].id,
    levelFilter: "all",
    topicQuery: "",
    problemLevelFilter: "all",
    problemProvinceFilter: "all",
    problemYearFilter: "all",
    problemTagFilter: "all",
    problemQuery: ""
  };

  const els = {};
  [
    "systemStatus", "sessionBox", "loginForm", "loginButton", "authMessage",
    "profileBox", "classesBox", "topicSearch", "topicCount", "roadmap",
    "problemList", "problemSearch", "problemLevelFilter", "problemProvinceFilter",
    "problemYearFilter", "problemTagFilter", "problemCount",
    "practiceTitle", "problemTopic", "problemSource", "problemLimits", "problemTitle",
    "problemStatement", "problemInput", "problemOutput", "problemConstraints",
    "sampleTests", "codeEditor", "resetCodeButton", "submitButton",
    "judgeResult", "submissionHistory", "refreshHistoryButton",
    "heroProblemCountLead", "heroProblemCountButton", "heroProblemCountStat"
  ].forEach((id) => { els[id] = document.getElementById(id); });

  const STATUS_LABELS = {
    queued: "Đang chờ chấm",
    running: "Đang chấm",
    accepted: "Accepted",
    wrong_answer: "Wrong Answer",
    compile_error: "Compile Error",
    runtime_error: "Runtime Error",
    time_limit: "Time Limit Exceeded",
    memory_limit: "Memory Limit Exceeded",
    system_error: "System Error",
    skipped: "Bỏ qua"
  };

  function escapeHtml(value) {
    return String(value ?? "")
      .replaceAll("&", "&amp;")
      .replaceAll("<", "&lt;")
      .replaceAll(">", "&gt;")
      .replaceAll('"', "&quot;")
      .replaceAll("'", "&#039;");
  }

  function formatDate(value) {
    if (!value) return "—";
    return new Intl.DateTimeFormat("vi-VN", {
      dateStyle: "short", timeStyle: "short"
    }).format(new Date(value));
  }

  function selectedProblem() {
    return state.problems.find((problem) => problem.id === state.selectedProblemId) || state.problems[0];
  }

  function topicTitle(topicId, problem) {
    const topic = state.topics.find((item) => item.id === topicId);
    if (!topic) return topicId;
    const levelNames = { basic: "Cơ bản", medium: "Trung bình", advanced: "Nâng cao" };
    const levelName = problem ? levelNames[problemLevel(problem)] : (topic.levelName || topic.level);
    return `${levelName} · ${topic.title}`;
  }

  function setSystemStatus() {
    if (!isConfigured) {
      els.systemStatus.textContent = "Trạng thái demo: chưa cấu hình Supabase/Judge0. Giao diện và đề mẫu xem được, nhưng đăng nhập và chấm thật chưa hoạt động.";
      els.systemStatus.classList.remove("is-ready");
      els.sessionBox.textContent = "Demo chưa cấu hình";
      els.loginButton.disabled = true;
      els.submitButton.disabled = true;
      els.authMessage.textContent = "Hãy điền SUPABASE_URL và SUPABASE_ANON_KEY trong assets/js/config.js sau khi tạo Supabase project.";
      return;
    }
    els.systemStatus.textContent = "Đã có cấu hình Supabase công khai. Đăng nhập để nộp bài qua Edge Function submit-code.";
    els.systemStatus.classList.add("is-ready");
    els.sessionBox.textContent = "Chưa đăng nhập";
  }

  function renderRoadmap() {
    const query = state.topicQuery.trim().toLocaleLowerCase("vi-VN");
    let visibleCount = 0;
    const html = data.LEVELS
      .filter((level) => state.levelFilter === "all" || state.levelFilter === level.id)
      .map((level) => {
        const topics = state.topics.filter((topic) =>
          topic.level === level.id &&
          (!query || topic.title.toLocaleLowerCase("vi-VN").includes(query))
        );
        visibleCount += topics.length;
        if (!topics.length) return "";
        return `
          <article class="level-card">
            <h3>${escapeHtml(level.name)}</h3>
            <p class="level-meta">${escapeHtml(level.duration)} · ${topics.length} chuyên đề hiển thị<br>${escapeHtml(level.audience)}</p>
            <ol class="topic-list">
              ${topics.map((topic) => `
                <li><span class="topic-number">${topic.position}.</span><span>${escapeHtml(topic.title)}</span></li>
              `).join("")}
            </ol>
          </article>`;
      }).join("");
    els.roadmap.innerHTML = html || '<p class="empty-state">Không tìm thấy chuyên đề phù hợp.</p>';
    els.topicCount.textContent = `Đang hiển thị ${visibleCount}/70 chuyên đề.`;
  }

  function problemLevel(problem) {
    // Cấp độ nằm ở tiền tố mã bài; một bài nâng cao có thể gắn chuyên đề
    // trung bình chứa kỹ thuật nền, nên không suy cấp độ từ chuyên đề.
    const prefix = String(problem.id || "").split("-")[0];
    if (["basic", "medium", "advanced"].includes(prefix)) return prefix;
    return state.topics.find((topic) => topic.id === problem.topicId)?.level || "basic";
  }

  // Chuẩn hóa thẻ thuật toán: gọn khoảng trắng, viết hoa chữ đầu,
  // gộp các thẻ chỉ khác hoa/thường (vd "chẵn lẻ" và "Chẵn lẻ").
  function normalizeTag(tag) {
    const text = String(tag || "").trim().replace(/\s+/g, " ");
    return text ? text.charAt(0).toLocaleUpperCase("vi-VN") + text.slice(1) : "";
  }

  function normalizeTags(tags) {
    const seen = new Set();
    return (tags || []).map(normalizeTag).filter((tag) => {
      const key = tag.toLocaleLowerCase("vi-VN");
      if (!tag || seen.has(key)) return false;
      seen.add(key);
      return true;
    });
  }

  function problemSourceLabel(problem) {
    const parts = [problem.sourceProvince, problem.sourceYear, problem.sourceGrade ? `Lớp ${problem.sourceGrade}` : ""].filter(Boolean);
    return parts.length ? `Nguồn: ${parts.join(" · ")}` : "Ngân hàng luyện tập";
  }

  function fillProblemFilter(select, values, allLabel, current) {
    const byFolded = new Map();
    values.filter(Boolean).forEach((value) => {
      const key = String(value).trim().replace(/\s+/g, " ").toLocaleLowerCase("vi-VN");
      if (!byFolded.has(key)) byFolded.set(key, value);
    });
    const unique = [...byFolded.values()].sort((a, b) => String(a).localeCompare(String(b), "vi"));
    select.innerHTML = `<option value="all">${allLabel}</option>` + unique.map((value) =>
      `<option value="${escapeHtml(value)}">${escapeHtml(value)}</option>`).join("");
    select.value = unique.includes(current) ? current : "all";
    return select.value;
  }

  function refreshProblemFilters() {
    state.problemProvinceFilter = fillProblemFilter(els.problemProvinceFilter,
      state.problems.map((p) => p.sourceProvince), "Tất cả tỉnh/thành", state.problemProvinceFilter);
    state.problemYearFilter = fillProblemFilter(els.problemYearFilter,
      state.problems.map((p) => p.sourceYear), "Tất cả năm học", state.problemYearFilter);
    state.problemTagFilter = fillProblemFilter(els.problemTagFilter,
      state.problems.flatMap((p) => normalizeTags(p.algorithmTags)), "Tất cả thuật toán", state.problemTagFilter);
  }

  function renderProblemList() {
    const query = state.problemQuery.trim().toLocaleLowerCase("vi-VN");
    const visibleProblems = state.problems.filter((problem) => {
      const matchesLevel = state.problemLevelFilter === "all" || problemLevel(problem) === state.problemLevelFilter;
      const matchesProvince = state.problemProvinceFilter === "all" || problem.sourceProvince === state.problemProvinceFilter;
      const matchesYear = state.problemYearFilter === "all" || problem.sourceYear === state.problemYearFilter;
      const matchesTag = state.problemTagFilter === "all" || normalizeTags(problem.algorithmTags).includes(normalizeTag(state.problemTagFilter));
      const haystack = `${problem.title} ${topicTitle(problem.topicId, problem)} ${problemSourceLabel(problem)} ${(problem.algorithmTags || []).join(" ")}`.toLocaleLowerCase("vi-VN");
      return matchesLevel && matchesProvince && matchesYear && matchesTag && (!query || haystack.includes(query));
    });
    els.practiceTitle.textContent = `${state.problems.length} bài luyện C++17`;
    ["heroProblemCountLead", "heroProblemCountButton", "heroProblemCountStat"].forEach((id) => {
      if (els[id]) els[id].textContent = state.problems.length;
    });
    els.problemCount.textContent = `Đang hiển thị ${visibleProblems.length}/${state.problems.length} bài.`;
    els.problemList.innerHTML = visibleProblems.length ? visibleProblems.map((problem) => `
      <button type="button" class="problem-button ${problem.id === state.selectedProblemId ? "is-active" : ""}"
        data-problem-id="${escapeHtml(problem.id)}" aria-pressed="${problem.id === state.selectedProblemId}">
        <strong>${escapeHtml(problem.title)}</strong>
        <span>${escapeHtml(topicTitle(problem.topicId, problem))}</span>
        <span>${escapeHtml(problemSourceLabel(problem))}${problem.algorithmTags?.length ? ` · ${escapeHtml(normalizeTags(problem.algorithmTags).join(", "))}` : ""}</span>
      </button>`).join("") : '<p class="empty-state">Không tìm thấy bài phù hợp.</p>';
    els.problemList.querySelectorAll("[data-problem-id]").forEach((button) => {
      button.addEventListener("click", () => {
        state.selectedProblemId = button.dataset.problemId;
        renderProblemList();
        renderProblem();
      });
    });
  }

  function renderProblem() {
    const problem = selectedProblem();
    els.problemTopic.textContent = topicTitle(problem.topicId, problem);
    els.problemSource.textContent = problemSourceLabel(problem) + (problem.algorithmTags?.length ? ` · ${normalizeTags(problem.algorithmTags).join(", ")}` : "");
    els.problemLimits.textContent = `${problem.timeLimitMs} ms · ${Math.round(problem.memoryLimitKb / 1024)} MB · C++17`;
    els.problemTitle.textContent = problem.title;
    els.problemStatement.textContent = problem.statement;
    els.problemInput.textContent = problem.inputFormat;
    els.problemOutput.textContent = problem.outputFormat;
    els.problemConstraints.textContent = problem.constraints;
    els.sampleTests.innerHTML = problem.sampleTests.map((test, index) => `
      <div class="sample-test">
        <h5>Ví dụ ${index + 1}</h5>
        <div class="sample-label">Input</div><pre>${escapeHtml(test.input)}</pre>
        <div class="sample-label">Output</div><pre>${escapeHtml(test.output)}</pre>
      </div>`).join("");
    els.codeEditor.value = problem.starterCode || data.STARTER_CODE;
  }

  function renderSession() {
    if (!isConfigured) return;
    if (!state.user) {
      els.loginForm.hidden = false;
      els.sessionBox.textContent = "Chưa đăng nhập";
      els.submitButton.disabled = true;
      els.profileBox.innerHTML = "Chưa đăng nhập. Hãy dùng tài khoản giáo viên/học sinh đã được tạo trong Supabase Auth.";
      els.classesBox.textContent = "Chưa có dữ liệu lớp.";
      els.submissionHistory.textContent = "Đăng nhập để xem lịch sử nộp bài của mình.";
      return;
    }
    const name = state.profile?.display_name || state.user.email || "Người dùng";
    els.loginForm.hidden = true;
    els.sessionBox.innerHTML = `${escapeHtml(name)} · <button id="logoutButton" type="button">Đăng xuất</button>`;
    document.getElementById("logoutButton").addEventListener("click", logout);
    els.submitButton.disabled = Boolean(state.profile?.is_locked);
    els.profileBox.innerHTML = `
      <ul class="profile-list">
        <li><span>Họ tên</span><strong>${escapeHtml(name)}</strong></li>
        <li><span>Email</span><strong>${escapeHtml(state.user.email || "—")}</strong></li>
        <li><span>Vai trò</span><strong>${escapeHtml(state.profile?.role || "student")}</strong></li>
        <li><span>Trạng thái</span><strong>${state.profile?.is_locked ? "Đã khóa" : "Đang hoạt động"}</strong></li>
      </ul>`;
  }

  async function loadProfileAndClasses() {
    if (!state.supabase || !state.user) return;
    const { data: profile, error: profileError } = await state.supabase
      .from("profiles")
      .select("id,email,display_name,role,is_locked,must_change_password")
      .eq("id", state.user.id)
      .maybeSingle();
    if (profileError) throw profileError;
    state.profile = profile;

    const { data: memberships, error: classError } = await state.supabase
      .from("class_members")
      .select("status,classes(id,name,code,teacher_id)")
      .eq("student_id", state.user.id);
    if (classError) throw classError;

    const { data: taughtClasses, error: taughtError } = await state.supabase
      .from("classes")
      .select("id,name,code")
      .eq("teacher_id", state.user.id);
    if (taughtError) throw taughtError;

    const classes = [
      ...(memberships || []).map((item) => ({ ...item.classes, relation: "Học sinh" })),
      ...(taughtClasses || []).map((item) => ({ ...item, relation: "Giáo viên" }))
    ].filter((item) => item && item.id);

    els.classesBox.innerHTML = classes.length
      ? `<ul class="class-list">${classes.map((item) => `
          <li><span>${escapeHtml(item.name)} (${escapeHtml(item.code)})</span><strong>${escapeHtml(item.relation)}</strong></li>
        `).join("")}</ul>`
      : "Chưa thuộc lớp nào. Giáo viên cần thêm tài khoản vào lớp trong Supabase.";
    renderSession();
  }

  async function loadRemoteContent() {
    if (!state.supabase) return;
    const [{ data: topics, error: topicError }, { data: problems, error: problemError }] = await Promise.all([
      state.supabase.from("topics").select("id,level,position,title").order("level").order("position"),
      state.supabase.from("problems")
        .select("*")
        .eq("is_published", true)
        .order("id")
    ]);
    if (topicError) throw topicError;
    if (problemError) throw problemError;
    if (topics?.length === 70) {
      const levelNames = { basic: "Cơ bản", medium: "Trung bình", advanced: "Nâng cao" };
      state.topics = topics.map((topic) => ({ ...topic, levelName: levelNames[topic.level] }));
    }
    if (problems?.length) {
      state.problems = problems.map((problem) => ({
        id: problem.id,
        topicId: problem.topic_id,
        title: problem.title,
        statement: problem.statement,
        inputFormat: problem.input_format,
        outputFormat: problem.output_format,
        constraints: problem.constraints,
        sampleTests: problem.sample_tests || [],
        timeLimitMs: problem.time_limit_ms,
        memoryLimitKb: problem.memory_limit_kb,
        starterCode: problem.starter_code,
        sourceProvince: problem.source_province || "",
        sourceYear: problem.source_year_label || "",
        sourceExam: problem.source_exam || "",
        sourceGrade: problem.source_grade || "",
        sourceUrl: problem.source_url || "",
        algorithmTags: normalizeTags(problem.algorithm_tags),
        difficulty: problem.difficulty || ""
      }));
      if (!state.problems.some((problem) => problem.id === state.selectedProblemId)) {
        state.selectedProblemId = state.problems[0].id;
      }
    }
    refreshProblemFilters();
    renderRoadmap();
    renderProblemList();
    renderProblem();
  }

  async function loadHistory() {
    if (!state.supabase || !state.user) return;
    els.submissionHistory.textContent = "Đang tải lịch sử…";
    const { data: submissions, error } = await state.supabase
      .from("submissions")
      .select("id,problem_id,status,score,max_score,passed_tests,total_tests,created_at")
      .eq("student_id", state.user.id)
      .order("created_at", { ascending: false })
      .limit(30);
    if (error) {
      els.submissionHistory.textContent = `Không tải được lịch sử: ${error.message}`;
      return;
    }
    if (!submissions.length) {
      els.submissionHistory.textContent = "Chưa có lần nộp bài nào.";
      return;
    }
    els.submissionHistory.innerHTML = `
      <table class="history-table">
        <thead><tr><th>Thời gian</th><th>Bài</th><th>Kết quả</th><th>Điểm</th><th>Test đạt</th></tr></thead>
        <tbody>${submissions.map((item) => `
          <tr>
            <td>${escapeHtml(formatDate(item.created_at))}</td>
            <td>${escapeHtml(state.problems.find((p) => p.id === item.problem_id)?.title || item.problem_id)}</td>
            <td><span class="status status-${escapeHtml(item.status)}">${escapeHtml(STATUS_LABELS[item.status] || item.status)}</span></td>
            <td>${item.score ?? 0}/${item.max_score ?? 0}</td>
            <td>${item.passed_tests ?? 0}/${item.total_tests ?? 0}</td>
          </tr>`).join("")}</tbody>
      </table>`;
  }

  async function refreshUser() {
    if (!state.supabase) return;
    const { data: sessionData, error: sessionError } = await state.supabase.auth.getSession();
    if (sessionError) throw sessionError;
    if (!sessionData.session) {
      state.user = null;
      state.profile = null;
      renderSession();
      return;
    }
    const { data: authData, error } = await state.supabase.auth.getUser();
    if (error) throw error;
    state.user = authData.user;
    state.profile = null;
    renderSession();
    if (state.user) {
      await loadProfileAndClasses();
      await loadHistory();
    }
  }

  async function logout() {
    if (!state.supabase) return;
    await state.supabase.auth.signOut();
    state.user = null;
    state.profile = null;
    renderSession();
  }

  function renderJudgeResult(result) {
    const submission = result.submission || result;
    const results = result.results || submission.results || [];
    const bannerClass = submission.status === "accepted" ? "accepted"
      : ["queued", "running"].includes(submission.status) ? "pending" : "failed";
    els.judgeResult.innerHTML = `
      <div class="verdict-banner ${bannerClass}">
        ${escapeHtml(STATUS_LABELS[submission.status] || submission.status)}
        · Điểm ${submission.score ?? 0}/${submission.max_score ?? submission.maxScore ?? 0}
        · Đạt ${submission.passed_tests ?? submission.passedTests ?? 0}/${submission.total_tests ?? submission.totalTests ?? results.length} test
      </div>
      ${results.length ? `
        <table class="result-table">
          <thead><tr><th>Test</th><th>Verdict</th><th>Thời gian</th><th>Bộ nhớ</th><th>Điểm</th></tr></thead>
          <tbody>${results.map((item) => `
            <tr>
              <td>#${item.test_position ?? item.testPosition}</td>
              <td><span class="status status-${escapeHtml(item.status)}">${escapeHtml(STATUS_LABELS[item.status] || item.status)}</span></td>
              <td>${item.time_ms ?? item.timeMs ?? "—"} ms</td>
              <td>${item.memory_kb ?? item.memoryKb ?? "—"} KB</td>
              <td>${item.points_awarded ?? item.pointsAwarded ?? 0}</td>
            </tr>`).join("")}</tbody>
        </table>` : ""}
      ${submission.compile_output ? `<h4>Lỗi biên dịch</h4><pre class="compile-output">${escapeHtml(submission.compile_output)}</pre>` : ""}
      ${submission.judge_message ? `<p class="muted">${escapeHtml(submission.judge_message)}</p>` : ""}`;
  }

  async function submitCode() {
    if (!isConfigured || !state.supabase) {
      els.judgeResult.innerHTML = '<div class="verdict-banner pending">Chưa cấu hình Supabase/Judge0 nên chưa thể chấm thật.</div>';
      return;
    }
    if (!state.user) {
      els.judgeResult.innerHTML = '<div class="verdict-banner pending">Hãy đăng nhập trước khi nộp bài.</div>';
      return;
    }
    const sourceCode = els.codeEditor.value;
    if (!sourceCode.trim()) {
      els.judgeResult.innerHTML = '<div class="verdict-banner failed">Mã nguồn đang trống.</div>';
      return;
    }
    if (new Blob([sourceCode]).size > 64 * 1024) {
      els.judgeResult.innerHTML = '<div class="verdict-banner failed">Mã nguồn vượt quá 64 KB.</div>';
      return;
    }

    els.submitButton.disabled = true;
    els.submitButton.textContent = "Đang chấm…";
    els.judgeResult.innerHTML = '<div class="verdict-banner pending">Đã gửi bài tới Edge Function. Hệ thống đang chấm bằng Judge0…</div>';
    try {
      const idempotencyKey = crypto.randomUUID
        ? crypto.randomUUID()
        : `${Date.now()}-${Math.random().toString(16).slice(2)}`;
      const { data: result, error } = await state.supabase.functions.invoke("submit-code", {
        body: {
          problemId: state.selectedProblemId,
          language: "cpp17",
          sourceCode,
          idempotencyKey
        }
      });
      if (error) throw error;
      if (result?.error) throw new Error(result.error);
      renderJudgeResult(result);
      await loadHistory();
    } catch (error) {
      els.judgeResult.innerHTML = `<div class="verdict-banner failed">Không chấm được bài: ${escapeHtml(error.message || error)}</div>`;
    } finally {
      els.submitButton.disabled = Boolean(state.profile?.is_locked);
      els.submitButton.textContent = "Nộp bài chấm";
    }
  }

  function bindEvents() {
    document.querySelectorAll(".filter-button").forEach((button) => {
      button.addEventListener("click", () => {
        document.querySelectorAll(".filter-button").forEach((item) => item.classList.remove("is-active"));
        button.classList.add("is-active");
        state.levelFilter = button.dataset.level;
        renderRoadmap();
      });
    });
    els.topicSearch.addEventListener("input", (event) => {
      state.topicQuery = event.target.value;
      renderRoadmap();
    });
    els.problemSearch.addEventListener("input", (event) => {
      state.problemQuery = event.target.value;
      renderProblemList();
    });
    els.problemLevelFilter.addEventListener("change", (event) => {
      state.problemLevelFilter = event.target.value;
      renderProblemList();
    });
    els.problemProvinceFilter.addEventListener("change", (event) => {
      state.problemProvinceFilter = event.target.value;
      renderProblemList();
    });
    els.problemYearFilter.addEventListener("change", (event) => {
      state.problemYearFilter = event.target.value;
      renderProblemList();
    });
    els.problemTagFilter.addEventListener("change", (event) => {
      state.problemTagFilter = event.target.value;
      renderProblemList();
    });
    els.resetCodeButton.addEventListener("click", () => {
      els.codeEditor.value = selectedProblem().starterCode || data.STARTER_CODE;
      els.codeEditor.focus();
    });
    els.codeEditor.addEventListener("keydown", (event) => {
      if (event.key !== "Tab") return;
      event.preventDefault();
      const start = els.codeEditor.selectionStart;
      const end = els.codeEditor.selectionEnd;
      els.codeEditor.setRangeText("    ", start, end, "end");
    });
    els.submitButton.addEventListener("click", submitCode);
    els.refreshHistoryButton.addEventListener("click", loadHistory);
    els.loginForm.addEventListener("submit", async (event) => {
      event.preventDefault();
      if (!state.supabase) return;
      els.loginButton.disabled = true;
      els.authMessage.className = "form-message";
      els.authMessage.textContent = "Đang đăng nhập…";
      const form = new FormData(els.loginForm);
      const { error } = await state.supabase.auth.signInWithPassword({
        email: String(form.get("email") || "").trim(),
        password: String(form.get("password") || "")
      });
      els.loginButton.disabled = false;
      if (error) {
        els.authMessage.textContent = `Đăng nhập thất bại: ${error.message}`;
        return;
      }
      els.authMessage.className = "form-message is-success";
      els.authMessage.textContent = "Đăng nhập thành công.";
      await refreshUser();
    });
  }

  async function init() {
    setSystemStatus();
    refreshProblemFilters();
    renderRoadmap();
    renderProblemList();
    renderProblem();
    bindEvents();
    if (!isConfigured) return;
    if (!window.supabase?.createClient) {
      els.systemStatus.textContent = "Không tải được thư viện Supabase từ CDN. Hãy kiểm tra kết nối mạng.";
      return;
    }
    state.supabase = window.supabase.createClient(config.SUPABASE_URL, config.SUPABASE_ANON_KEY);
    try {
      await loadRemoteContent();
      await refreshUser();
      state.supabase.auth.onAuthStateChange(async () => {
        try { await refreshUser(); } catch (error) { console.error(error); }
      });
    } catch (error) {
      els.systemStatus.textContent = `Chưa kết nối được Supabase: ${error.message || error}`;
      els.systemStatus.classList.remove("is-ready");
    }
  }

  init();
})();
