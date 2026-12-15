import { readFileSync, readdirSync, statSync } from "node:fs";
import { join, relative } from "node:path";
import { createRequire } from "node:module";

const root = new URL("..", import.meta.url).pathname;
const require = createRequire(import.meta.url);
const data = require(join(root, "assets/js/data.js"));

function assert(condition, message) {
  if (!condition) throw new Error(message);
}

assert(data.LEVELS.length === 3, "Phải có đúng 3 cấp độ");
assert(data.LEVELS[0].topics.length === 20, "Cơ bản phải có 20 chuyên đề");
assert(data.LEVELS[1].topics.length === 25, "Trung bình phải có 25 chuyên đề");
assert(data.LEVELS[2].topics.length === 25, "Nâng cao phải có 25 chuyên đề");
assert(data.TOPICS.length === 70, "Tổng số chuyên đề phải là 70");
assert(new Set(data.TOPICS.map((topic) => topic.id)).size === 70, "Mã chuyên đề bị trùng");
assert(data.PROBLEMS.length === 5, "MVP phải có đúng 5 bài mẫu");
assert(new Set(data.PROBLEMS.map((problem) => problem.id)).size === 5, "Mã bài mẫu bị trùng");
for (const problem of data.PROBLEMS) {
  assert(data.TOPICS.some((topic) => topic.id === problem.topicId), `Bài ${problem.id} sai topicId`);
  assert(problem.sampleTests.length >= 2, `Bài ${problem.id} cần ít nhất 2 test mẫu`);
  assert(problem.starterCode.includes("int main()"), `Bài ${problem.id} thiếu template C++17`);
}

const seed = readFileSync(join(root, "supabase/seed.sql"), "utf8");
for (const topic of data.TOPICS) assert(seed.includes(`'${topic.id}'`), `seed.sql thiếu ${topic.id}`);
for (const problem of data.PROBLEMS) assert(seed.includes(`'${problem.id}'`), `seed.sql thiếu ${problem.id}`);

const forbiddenPatterns = [
  /SUPABASE_SERVICE_ROLE_KEY\s*=\s*["'][^"']+["']/,
  /JUDGE0_API_KEY\s*=\s*["'][^"']+["']/,
  /sk-[A-Za-z0-9_-]{20,}/,
  /ghp_[A-Za-z0-9]{20,}/,
  /github_pat_[A-Za-z0-9_]{20,}/
];

function walk(dir) {
  return readdirSync(dir).flatMap((name) => {
    const path = join(dir, name);
    return statSync(path).isDirectory() ? walk(path) : [path];
  });
}

for (const file of walk(root)) {
  if (file.endsWith("validate.mjs")) continue;
  const text = readFileSync(file, "utf8");
  for (const pattern of forbiddenPatterns) {
    assert(!pattern.test(text), `Phát hiện mẫu secret trong ${relative(root, file)}`);
  }
}

console.log(`OK: ${data.TOPICS.length} chuyên đề, ${data.PROBLEMS.length} bài mẫu, seed và rà soát secret cơ bản đạt.`);
