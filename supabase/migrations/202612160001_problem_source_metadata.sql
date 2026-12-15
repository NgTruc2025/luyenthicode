-- Metadata nguồn đề tỉnh/thành và phân loại thuật toán cho ngân hàng bài.
-- Chạy một lần trong Supabase SQL Editor; chạy lại an toàn.

alter table public.problems
  add column if not exists source_province text not null default '',
  add column if not exists source_year_label text not null default '',
  add column if not exists source_exam text not null default '',
  add column if not exists source_grade text not null default '',
  add column if not exists source_url text not null default '',
  add column if not exists algorithm_tags text[] not null default '{}',
  add column if not exists difficulty text not null default '';

create index if not exists idx_problems_source_province
  on public.problems(source_province);
create index if not exists idx_problems_source_year
  on public.problems(source_year_label);
create index if not exists idx_problems_algorithm_tags
  on public.problems using gin(algorithm_tags);

comment on column public.problems.source_province is 'Tỉnh/thành nguồn đề, ví dụ Cà Mau, Bắc Giang, Nghệ An';
comment on column public.problems.source_year_label is 'Năm học nguồn đề, ví dụ 2024-2025';
comment on column public.problems.source_exam is 'Tên kỳ thi nguồn, ví dụ HSG cấp tỉnh lớp 11';
comment on column public.problems.algorithm_tags is 'Nhãn thuật toán để lọc, ví dụ Quy hoạch động, Đồ thị, Hai con trỏ';
