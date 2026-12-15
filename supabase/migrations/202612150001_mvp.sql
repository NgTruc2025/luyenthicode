-- MVP Luyện thi CP: schema tối thiểu cho đăng nhập, lớp học và chấm C++17.
-- Chạy file này trước supabase/seed.sql.
-- Test ẩn nằm ở public.problem_tests_private và không có policy cho anon/authenticated.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  display_name text not null default '',
  role text not null default 'student' check (role in ('student', 'teacher', 'admin')),
  is_locked boolean not null default false,
  must_change_password boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.classes (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  code text not null unique,
  teacher_id uuid not null references public.profiles(id) on delete restrict,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.class_members (
  class_id uuid not null references public.classes(id) on delete cascade,
  student_id uuid not null references public.profiles(id) on delete cascade,
  status text not null default 'active' check (status in ('pending', 'active', 'locked')),
  joined_at timestamptz not null default now(),
  primary key (class_id, student_id)
);

create table if not exists public.topics (
  id text primary key,
  level text not null check (level in ('basic', 'medium', 'advanced')),
  position integer not null check (position > 0),
  title text not null,
  created_at timestamptz not null default now(),
  unique (level, position)
);

create table if not exists public.problems (
  id text primary key,
  topic_id text not null references public.topics(id) on delete restrict,
  title text not null,
  statement text not null,
  input_format text not null,
  output_format text not null,
  constraints text not null,
  sample_tests jsonb not null default '[]'::jsonb check (jsonb_typeof(sample_tests) = 'array'),
  time_limit_ms integer not null default 1000 check (time_limit_ms between 100 and 15000),
  memory_limit_kb integer not null default 262144 check (memory_limit_kb between 16384 and 1048576),
  starter_code text not null default '',
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Bảng này chỉ service_role trong Edge Function được đọc.
-- Không tạo policy SELECT/INSERT/UPDATE/DELETE cho anon hoặc authenticated.
create table if not exists public.problem_tests_private (
  id uuid primary key default gen_random_uuid(),
  problem_id text not null references public.problems(id) on delete cascade,
  position integer not null check (position > 0),
  stdin text not null default '',
  expected_output text not null default '',
  points numeric(10,2) not null default 1 check (points >= 0),
  created_at timestamptz not null default now(),
  unique (problem_id, position)
);

create table if not exists public.submissions (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.profiles(id) on delete cascade,
  problem_id text not null references public.problems(id) on delete restrict,
  language text not null default 'cpp17' check (language = 'cpp17'),
  source_code text not null check (octet_length(source_code) <= 65536),
  status text not null default 'queued' check (status in (
    'queued', 'running', 'accepted', 'wrong_answer', 'compile_error',
    'runtime_error', 'time_limit', 'memory_limit', 'system_error'
  )),
  score numeric(10,2) not null default 0,
  max_score numeric(10,2) not null default 0,
  passed_tests integer not null default 0,
  total_tests integer not null default 0,
  compile_output text,
  judge_message text,
  idempotency_key text not null,
  created_at timestamptz not null default now(),
  started_at timestamptz,
  finished_at timestamptz,
  unique (student_id, idempotency_key)
);

create table if not exists public.submission_results (
  id uuid primary key default gen_random_uuid(),
  submission_id uuid not null references public.submissions(id) on delete cascade,
  test_position integer not null check (test_position > 0),
  status text not null check (status in (
    'accepted', 'wrong_answer', 'compile_error', 'runtime_error',
    'time_limit', 'memory_limit', 'system_error', 'skipped'
  )),
  time_ms integer,
  memory_kb integer,
  points_awarded numeric(10,2) not null default 0,
  judge_status_id integer,
  judge_message text,
  created_at timestamptz not null default now(),
  unique (submission_id, test_position)
);

create table if not exists public.audit_logs (
  id uuid primary key default gen_random_uuid(),
  actor_id uuid references public.profiles(id) on delete set null,
  action text not null,
  entity_type text not null,
  entity_id text,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists idx_classes_teacher_id on public.classes(teacher_id);
create index if not exists idx_class_members_student_id on public.class_members(student_id);
create index if not exists idx_problems_topic_id on public.problems(topic_id);
create index if not exists idx_private_tests_problem_position on public.problem_tests_private(problem_id, position);
create index if not exists idx_submissions_student_created on public.submissions(student_id, created_at desc);
create index if not exists idx_submissions_problem_created on public.submissions(problem_id, created_at desc);
create index if not exists idx_submission_results_submission on public.submission_results(submission_id, test_position);
create index if not exists idx_audit_logs_actor_created on public.audit_logs(actor_id, created_at desc);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists trg_profiles_updated_at on public.profiles;
create trigger trg_profiles_updated_at
before update on public.profiles
for each row execute function public.set_updated_at();

drop trigger if exists trg_classes_updated_at on public.classes;
create trigger trg_classes_updated_at
before update on public.classes
for each row execute function public.set_updated_at();

drop trigger if exists trg_problems_updated_at on public.problems;
create trigger trg_problems_updated_at
before update on public.problems
for each row execute function public.set_updated_at();

-- Khi tạo user trong Supabase Auth, tự tạo profile học sinh.
-- Không nhận role từ metadata để tránh học sinh tự nâng quyền thành giáo viên.
-- Giáo viên/admin được nâng quyền bằng SQL quản trị sau khi tạo tài khoản.
create or replace function public.handle_new_auth_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, email, display_name, role)
  values (
    new.id,
    coalesce(new.email, ''),
    coalesce(new.raw_user_meta_data ->> 'display_name', ''),
    'student'
  )
  on conflict (id) do update set email = excluded.email;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute function public.handle_new_auth_user();

create or replace function public.current_profile_role()
returns text
language sql
stable
security definer
set search_path = public
as $$
  select role from public.profiles where id = auth.uid();
$$;

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select coalesce(public.current_profile_role() = 'admin', false);
$$;

create or replace function public.is_teacher_of_class(target_class_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.classes
    where id = target_class_id and teacher_id = auth.uid()
  );
$$;

create or replace function public.is_member_of_class(target_class_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.class_members
    where class_id = target_class_id
      and student_id = auth.uid()
      and status = 'active'
  );
$$;

create or replace function public.teacher_can_view_student(target_student_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.class_members cm
    join public.classes c on c.id = cm.class_id
    where cm.student_id = target_student_id
      and c.teacher_id = auth.uid()
  );
$$;

-- Ngăn người dùng tự đổi role/trạng thái khóa qua policy update profile.
create or replace function public.guard_profile_privileged_fields()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if current_user in ('postgres', 'supabase_admin', 'service_role')
     or auth.role() = 'service_role'
     or public.is_admin() then
    return new;
  end if;
  if new.role is distinct from old.role
     or new.is_locked is distinct from old.is_locked
     or new.email is distinct from old.email
     or new.must_change_password is distinct from old.must_change_password then
    raise exception 'Không được tự thay đổi vai trò, email, trạng thái khóa hoặc yêu cầu đổi mật khẩu.';
  end if;
  return new;
end;
$$;

drop trigger if exists trg_guard_profile_privileged_fields on public.profiles;
create trigger trg_guard_profile_privileged_fields
before update on public.profiles
for each row execute function public.guard_profile_privileged_fields();

alter table public.profiles enable row level security;
alter table public.classes enable row level security;
alter table public.class_members enable row level security;
alter table public.topics enable row level security;
alter table public.problems enable row level security;
alter table public.problem_tests_private enable row level security;
alter table public.submissions enable row level security;
alter table public.submission_results enable row level security;
alter table public.audit_logs enable row level security;

-- Thu hồi quyền mặc định ở bảng nhạy cảm; service_role vẫn bỏ qua RLS theo cơ chế Supabase.
revoke all on public.problem_tests_private from anon, authenticated;
revoke all on public.audit_logs from anon, authenticated;
grant select on public.topics, public.problems to anon, authenticated;
grant select, insert, update, delete on public.profiles, public.classes, public.class_members,
  public.submissions, public.submission_results to authenticated;
grant select, insert, update, delete on public.topics, public.problems to authenticated;

-- Profiles
drop policy if exists profiles_select_own_or_teacher on public.profiles;
create policy profiles_select_own_or_teacher on public.profiles
for select to authenticated
using (
  id = auth.uid()
  or public.is_admin()
  or public.teacher_can_view_student(id)
);

drop policy if exists profiles_update_own on public.profiles;
create policy profiles_update_own on public.profiles
for update to authenticated
using (id = auth.uid() or public.is_admin())
with check (id = auth.uid() or public.is_admin());

-- Classes: học sinh chỉ thấy lớp mình thuộc, giáo viên chỉ lớp mình quản lý.
drop policy if exists classes_select_member_or_teacher on public.classes;
create policy classes_select_member_or_teacher on public.classes
for select to authenticated
using (
  teacher_id = auth.uid()
  or public.is_member_of_class(id)
  or public.is_admin()
);

drop policy if exists classes_insert_teacher on public.classes;
create policy classes_insert_teacher on public.classes
for insert to authenticated
with check (
  teacher_id = auth.uid()
  and public.current_profile_role() in ('teacher', 'admin')
);

drop policy if exists classes_update_teacher on public.classes;
create policy classes_update_teacher on public.classes
for update to authenticated
using (teacher_id = auth.uid() or public.is_admin())
with check (teacher_id = auth.uid() or public.is_admin());

drop policy if exists classes_delete_teacher on public.classes;
create policy classes_delete_teacher on public.classes
for delete to authenticated
using (teacher_id = auth.uid() or public.is_admin());

-- Class members: học sinh xem bản ghi của mình; giáo viên quản lý lớp của mình.
drop policy if exists class_members_select_self_or_teacher on public.class_members;
create policy class_members_select_self_or_teacher on public.class_members
for select to authenticated
using (
  student_id = auth.uid()
  or public.is_teacher_of_class(class_id)
  or public.is_admin()
);

drop policy if exists class_members_manage_teacher on public.class_members;
create policy class_members_manage_teacher on public.class_members
for all to authenticated
using (public.is_teacher_of_class(class_id) or public.is_admin())
with check (public.is_teacher_of_class(class_id) or public.is_admin());

-- Nội dung công khai: chỉ chuyên đề và bài đã xuất bản.
drop policy if exists topics_select_public on public.topics;
create policy topics_select_public on public.topics
for select to anon, authenticated
using (true);

drop policy if exists topics_manage_teacher on public.topics;
create policy topics_manage_teacher on public.topics
for all to authenticated
using (public.current_profile_role() in ('teacher', 'admin'))
with check (public.current_profile_role() in ('teacher', 'admin'));

drop policy if exists problems_select_published on public.problems;
create policy problems_select_published on public.problems
for select to anon, authenticated
using (is_published = true or public.current_profile_role() in ('teacher', 'admin'));

drop policy if exists problems_manage_teacher on public.problems;
create policy problems_manage_teacher on public.problems
for all to authenticated
using (public.current_profile_role() in ('teacher', 'admin'))
with check (public.current_profile_role() in ('teacher', 'admin'));

-- Submissions: học sinh chỉ xem bài của mình; giáo viên xem bài học sinh trong lớp mình.
-- Client không được tự cập nhật verdict; Edge Function dùng service_role để ghi kết quả.
drop policy if exists submissions_select_own_or_teacher on public.submissions;
create policy submissions_select_own_or_teacher on public.submissions
for select to authenticated
using (
  student_id = auth.uid()
  or public.teacher_can_view_student(student_id)
  or public.is_admin()
);

drop policy if exists submissions_insert_own_queued on public.submissions;
create policy submissions_insert_own_queued on public.submissions
for insert to authenticated
with check (
  student_id = auth.uid()
  and status = 'queued'
  and score = 0
  and passed_tests = 0
);

drop policy if exists submission_results_select_own_or_teacher on public.submission_results;
create policy submission_results_select_own_or_teacher on public.submission_results
for select to authenticated
using (
  exists (
    select 1 from public.submissions s
    where s.id = submission_results.submission_id
      and (
        s.student_id = auth.uid()
        or public.teacher_can_view_student(s.student_id)
        or public.is_admin()
      )
  )
);

-- Audit logs: chỉ admin đọc qua API; ghi bằng service_role trong Edge Function.
drop policy if exists audit_logs_select_admin on public.audit_logs;
create policy audit_logs_select_admin on public.audit_logs
for select to authenticated
using (public.is_admin());
grant select on public.audit_logs to authenticated;

comment on table public.problem_tests_private is 'Test ẩn: chỉ service_role trong Edge Function được truy cập, không có RLS policy cho anon/authenticated.';
comment on table public.submissions is 'Bài nộp C++17; verdict do Edge Function ghi bằng service_role.';
