-- VÍ DỤ GIẢ LẬP — KHÔNG DÙNG CHO BÀI THẬT.
-- Không đổi tên file này thành seed_private.sql rồi commit lên GitHub.
-- Khi triển khai thật, nhập test ẩn trực tiếp trong Supabase SQL Editor/Table Editor
-- hoặc qua quy trình riêng ngoài repo. Dữ liệu dưới đây chỉ minh họa cấu trúc.

insert into public.problem_tests_private (problem_id, position, stdin, expected_output, points)
values
  ('basic-sum-two', 1, '100 200', '300', 1),
  ('basic-sum-two', 2, '-50 50', '0', 1)
on conflict (problem_id, position) do update set
  stdin = excluded.stdin,
  expected_output = excluded.expected_output,
  points = excluded.points;
