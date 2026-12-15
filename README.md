# Luyện thi CP — MVP GitHub + Supabase + Judge0

Ứng dụng ôn thi lập trình giai đoạn MVP kỹ thuật: frontend tĩnh trên GitHub Pages, đăng nhập/dữ liệu bằng Supabase, chấm chương trình **C++17 thật** bằng Judge0 Cloud thông qua Supabase Edge Function.

> **Trạng thái hiện tại:** frontend đã live trên GitHub Pages, Supabase và Edge Function `submit-code` đã cấu hình, dịch vụ chấm pilot là OnlineCompiler.io gói Free. Nghiệm thu ngày 15/12/2026 đạt CE 0/10, AC 10/10, WA cố ý 1/10 và mã C++17 dùng structured bindings/`std::optional` Accepted 10/10.

## Tính năng MVP

- Lộ trình 3 cấp độ, đủ **70 chuyên đề**: Cơ bản 20, Trung bình 25, Nâng cao 25.
- Tìm kiếm và lọc chuyên đề theo cấp độ.
- Tìm kiếm/lọc bài luyện theo cấp độ; danh sách cuộn riêng để dùng được với ngân hàng 71 bài.
- **5 bài mẫu C++17** thuộc chuyên đề cơ bản, có đề, giới hạn, template và test mẫu công khai.
- Đăng nhập Supabase Auth bằng email/mật khẩu.
- Đọc hồ sơ, lớp học, chuyên đề, bài tập và lịch sử nộp theo Row Level Security (RLS).
- Nộp mã nguồn qua Edge Function `submit-code`; trình duyệt không gọi Judge0 và không nhìn thấy test ẩn.
- Hiển thị verdict từng test, điểm, thời gian, bộ nhớ và lỗi biên dịch.
- Rate limit cơ bản, idempotency key chống nộp trùng, giới hạn mã nguồn 64 KB.

## Kiến trúc

```text
Học sinh / Giáo viên
        │
        ▼
GitHub Pages (HTML/CSS/JavaScript tĩnh)
        │  Supabase URL + anon/publishable key
        ▼
Supabase Auth + Postgres + RLS
        │  JWT học sinh
        ▼
Edge Function submit-code
        │  service_role đọc test ẩn
        │  Judge0 API key trong secret phía máy chủ
        ▼
Judge0 Cloud (sandbox C++17, stdin/stdout)
        │
        ▼
submission_results + submissions → giao diện hiển thị verdict
```

GitHub Actions chỉ kiểm tra và deploy frontend. GitHub Actions **không** chấm bài nộp của học sinh.

## Cấu trúc thư mục

```text
.
├── index.html
├── assets/
│   ├── css/styles.css
│   └── js/
│       ├── config.js          # Chỉ URL + anon key công khai
│       ├── data.js            # 70 chuyên đề + 5 bài mẫu công khai
│       └── app.js
├── supabase/
│   ├── config.toml
│   ├── migrations/
│   │   └── 202612150001_mvp.sql
│   ├── seed.sql               # Seed công khai 70 topics + 5 problems
│   ├── seed_problem_bank.sql  # Seed công khai 71 bài ngân hàng
│   ├── seed_private.example.sql
│   └── functions/submit-code/index.ts
├── scripts/
│   ├── validate.mjs
│   └── build-problem-bank.mjs  # Kiểm chứng lời giải, sinh SQL public/private
├── .github/workflows/deploy-pages.yml
├── .env.example               # Chỉ tên biến, không có giá trị thật
└── .gitignore
```

## Nguyên tắc bảo mật bắt buộc

Repo `NgTruc2025/luyenthicode` hiện **public** theo lựa chọn để bật GitHub Pages trên gói GitHub hiện tại. Tuyệt đối không commit:

- `SUPABASE_SERVICE_ROLE_KEY`, Judge0 API key hoặc bất kỳ secret nào.
- Test ẩn thật, expected output của test ẩn.
- Lời giải giáo viên.
- Danh sách học sinh, email/mật khẩu tạm hoặc dữ liệu cá nhân.
- File `seed_private.sql` thật. `.gitignore` đã chặn mẫu file này.

Frontend chỉ được chứa `SUPABASE_URL` và `SUPABASE_ANON_KEY` (anon/publishable key). Anon key không thay thế RLS: mọi bảng nhạy cảm đều bật RLS, riêng `problem_tests_private` không có policy cho `anon`/`authenticated`.

## Bước 1 — Chuyển repo sang private

1. Mở repo `NgTruc2025/luyenthicode` trên GitHub.
2. Vào **Settings → General → Danger Zone → Change repository visibility**.
3. Chọn **Private** và xác nhận theo hướng dẫn GitHub.
4. Kiểm tra lại cộng tác viên/quyền truy cập; chỉ cấp quyền cho người thật sự cần quản trị mã nguồn.

Lưu ý: GitHub Pages với repo private phụ thuộc gói GitHub hiện tại. Nếu tài khoản không hỗ trợ Pages cho repo private, có thể giữ repo private và chuyển frontend sang Vercel/Cloudflare Pages, hoặc tách repo frontend public chỉ chứa `index.html` + `assets/` đã rà soát. Không vì Pages mà đưa secret/test ẩn lên repo public.

## Bước 2 — Tạo Supabase Free project

1. Đăng nhập Supabase, tạo project mới cho pilot.
2. Chọn region gần Việt Nam nhất trong các lựa chọn khả dụng.
3. Lưu mật khẩu database ở trình quản lý mật khẩu, không gửi qua chat và không commit.
4. Trong **Project Settings → API**, lấy:
   - Project URL → điền vào `SUPABASE_URL` trong `assets/js/config.js`.
   - anon/publishable key → điền vào `SUPABASE_ANON_KEY` trong `assets/js/config.js`.
   - service_role key → chỉ nhập vào Edge Function secrets, không đưa vào frontend/repo.
5. Trong **Authentication → Providers → Email**, bật đăng nhập email/mật khẩu. MVP chưa mở đăng ký tự do trên giao diện.

## Bước 3 — Chạy migration và seed công khai

Trong Supabase Dashboard, mở **SQL Editor** và chạy lần lượt:

1. Toàn bộ `supabase/migrations/202612150001_mvp.sql`.
2. Toàn bộ `supabase/seed.sql`.

Sau khi chạy, kiểm tra:

- `topics` có 70 dòng.
- `problems` có 5 dòng đã `is_published = true`.
- `problem_tests_private` chưa có test thật cho tới khi giáo viên nhập riêng.
- RLS đang bật cho mọi bảng trong schema `public` của MVP.

Nếu dùng Supabase CLI, có thể dùng quy trình migration/seed của CLI sau khi liên kết project; không đưa access token vào repo.

## Bước 4 — Tạo tài khoản giáo viên và học sinh thử

1. Vào **Authentication → Users → Add user**, tạo tài khoản giáo viên thử bằng email/mật khẩu tạm mạnh.
2. Tạo thêm 1–2 tài khoản học sinh thử.
3. Trigger sẽ tự tạo `profiles` với vai trò `student`.
4. Nâng quyền giáo viên bằng SQL Editor, thay email mẫu bằng email thật của tài khoản thử:

```sql
update public.profiles
set role = 'teacher', display_name = 'Giáo viên thử'
where email = 'teacher@example.com';
```

5. Tạo lớp thử và thêm học sinh bằng SQL Editor hoặc Table Editor. Ví dụ cấu trúc:

```sql
insert into public.classes (name, code, teacher_id)
select 'Đội tuyển thử', 'CP-TEST', id
from public.profiles
where email = 'teacher@example.com';
```

Sau đó lấy `classes.id` và `profiles.id` của học sinh để insert vào `class_members`. Không đưa danh sách lớp thật lên GitHub.

## Bước 5 — Nhập test ẩn thật ngoài repo

Mỗi bài cần ít nhất một test trong `problem_tests_private` mới chấm được. Nhập trực tiếp bằng Supabase Table Editor/SQL Editor từ dữ liệu giáo viên giữ riêng.

File `supabase/seed_private.example.sql` chỉ là ví dụ giả lập cấu trúc, **không dùng làm test thật** và không đổi tên thành file seed thật để commit.

Khi nhập test:

- `position` bắt đầu từ 1, không trùng trong cùng bài.
- `stdin` và `expected_output` đúng định dạng stdin/stdout.
- `points` là điểm của từng test.
- Kiểm tra bằng lời giải chuẩn của giáo viên trước khi cho học sinh nộp.
- Không gửi expected output/input test ẩn về frontend; Edge Function chỉ trả verdict, thời gian, bộ nhớ và điểm.

## Bước 6 — Đăng ký Judge0 Cloud và lấy language ID

1. Đăng ký Judge0 Cloud hoặc kênh phân phối Judge0 mà thầy chọn.
2. Lấy API base URL, API key và API host nếu dùng RapidAPI.
3. Gọi endpoint `/languages` của Judge0 bằng công cụ quản trị để tìm đúng language ID cho **C++17** trong gói/dịch vụ đang dùng. Không đoán ID từ tài liệu cũ vì ID có thể khác theo phiên bản/gói.
4. Kiểm tra quota, giới hạn submission, thời gian chờ và chi phí pilot trước khi mở cho lớp.

## Bước 7 — Deploy Edge Function và nhập secrets

Cài Supabase CLI trên máy quản trị, đăng nhập và liên kết project theo hướng dẫn chính thức. Sau đó deploy function:

```bash
supabase functions deploy submit-code
```

Nhập secrets qua Supabase Dashboard **Edge Functions → Secrets** hoặc CLI từ máy quản trị. Tên biến cần có:

```text
SUPABASE_URL
SUPABASE_ANON_KEY
SUPABASE_SERVICE_ROLE_KEY
ALLOWED_ORIGIN
JUDGE0_API_URL
JUDGE0_API_KEY
JUDGE0_API_HOST
JUDGE0_CPP17_LANGUAGE_ID
```

- `ALLOWED_ORIGIN` nên là origin GitHub Pages thật, ví dụ `https://ngtruc2025.github.io`. Khi thử cục bộ có thể tạm dùng origin máy phát triển.
- `JUDGE0_API_HOST` chỉ cần khi Judge0 đi qua RapidAPI; nếu dùng Judge0 Cloud trực tiếp, để trống/không tạo biến này và function gửi Bearer token.
- Không gửi các giá trị secret qua chat, không chụp màn hình chứa secret, không commit file `.env` thật.

## Bước 8 — Bật GitHub Pages

1. Đẩy mã nguồn lên nhánh `main` sau khi đã rà soát.
2. Trong repo, vào **Settings → Pages**.
3. Chọn nguồn **GitHub Actions**.
4. Workflow `.github/workflows/deploy-pages.yml` sẽ:
   - kiểm tra cú pháp JavaScript;
   - chạy `scripts/validate.mjs` để đếm 70 chuyên đề/5 bài và rà soát mẫu secret;
   - chỉ đóng gói `index.html`, `.nojekyll`, `assets/css`, `assets/js` vào `_site`;
   - deploy frontend lên Pages.
5. Mở URL Pages, kiểm tra trang tải, đăng nhập và trạng thái cấu hình.

## Nghiệm thu 5 bài mẫu

Chỉ nghiệm thu chấm thật sau khi đã có Supabase, Edge Function secrets, Judge0 và test ẩn thật.

| Bài | Kiểm tra tối thiểu |
|---|---|
| Tổng hai số nguyên | Lời giải đúng đạt AC; cộng sai nhận WA; lỗi cú pháp nhận CE |
| Chẵn hay lẻ | Số âm chẵn/lẻ đúng; in sai chữ hoa/thường nhận WA |
| Tổng từ 1 đến n | `n` lớn không tràn `int`; vòng lặp quá chậm có thể nhận TLE tùy test |
| Phần tử lớn nhất | Dãy toàn số âm; nhiều phần tử bằng nhau |
| Đếm nguyên âm | Chữ hoa/chữ thường; xâu không có nguyên âm |

Kiểm tra thêm:

- Học sinh A không xem được submission của học sinh B.
- Học sinh không truy vấn được `problem_tests_private` bằng anon/authenticated key.
- Giáo viên chỉ xem được học sinh thuộc lớp mình quản lý.
- Nộp quá 5 lần trong 1 phút bị chặn 429.
- Gửi lại cùng `idempotencyKey` không tạo submission trùng.
- Mã nguồn trên 64 KB bị chặn.
- Judge0 lỗi/quá quota trả `system_error`, không làm lộ test ẩn hay API key.

## Chạy và kiểm chứng cục bộ

```bash
node --check assets/js/data.js
node --check assets/js/config.js
node --check assets/js/app.js
node scripts/validate.mjs
python3 -m http.server 8000
```

Sau đó mở `http://localhost:8000`. Ở trạng thái placeholder, trang là demo giao diện/lộ trình/đề mẫu, chưa đăng nhập hoặc chấm thật.

## Chuyển ngân hàng 71 bài sang chấm thật

Xuất ngân hàng bài từ ứng dụng Muse thành JSON gồm `id`, `topicId`, đề bài, `tests` và `solutionCpp`. Sau đó chạy:

```bash
node scripts/build-problem-bank.mjs \
  /duong-dan-ngoai-repo/problem-bank.json \
  supabase/seed_problem_bank.sql \
  /duong-dan-ngoai-repo/problem-bank-private.sql
```

Script biên dịch từng lời giải bằng `g++ -std=c++17`, chạy toàn bộ test, kiểm tra mã bài/chuyên đề trùng và từ chối ghi file test ẩn trong repo. Chạy SQL công khai trước, SQL test ẩn sau trong Supabase SQL Editor; không commit JSON xuất, lời giải giáo viên hoặc SQL test ẩn.

## Giới hạn MVP chưa làm

- Chưa tạo Supabase/Judge0 thật, chưa nhập test ẩn thật, chưa nghiệm thu chấm thật.
- Chỉ C++17; chưa có Python.
- Chưa có giao diện quản trị lớp, nhập CSV, giao bài, dashboard giáo viên, bản đồ nhiệt.
- Chưa có trắc nghiệm và thi thử trên bản deploy; ngân hàng 71 bài/382 test được nạp riêng, giữ 5 bài mẫu nên tổng hiển thị 76 bài.
- Chưa có đăng ký bằng mã lớp, quên mật khẩu qua email, chống sao chép mã nguồn.
- Rate limit hiện đếm submission trong database; production cần thêm giới hạn theo IP/thiết bị và cảnh báo quota.
- Supabase Free phù hợp pilot, có giới hạn tài nguyên và chính sách tạm dừng khi không hoạt động; production cần đánh giá gói trả phí/sao lưu.

## Hướng phát triển sau MVP

1. Pilot 1 lớp nhỏ với 5 bài, đo thời gian chấm, lỗi Judge0 và chi phí.
2. Chuyển toàn bộ 71 bài/382 test sang stdin/stdout, tách test mẫu/test ẩn và kiểm chứng lại lời giải.
3. Thêm quản trị lớp, nhập CSV, giao bài, dashboard và báo cáo.
4. Thêm Python sau khi C++17 ổn định.
5. Đánh giá Judge0 self-host trên VPS riêng nếu dùng thường xuyên/toàn trường.
