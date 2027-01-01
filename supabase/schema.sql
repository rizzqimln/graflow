-- =============================================================================
-- Graflow — Milestone 3A Database Schema (Supabase / PostgreSQL)
-- Matches PRD.md Section 6 Data Model & AGENTS.md security rules
-- =============================================================================

create extension if not exists pgcrypto;

-- -----------------------------------------------------------------------------
-- 1. public.users (extends auth.users)
-- -----------------------------------------------------------------------------
create table if not exists public.users (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  proficiency_score numeric(5, 2) not null default 0
    check (proficiency_score >= 0 and proficiency_score <= 100),
  estimated_cefr text not null default 'A1'
    check (estimated_cefr in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  estimated_toefl text not null default '310 – 399',
  reminder_enabled boolean not null default false,
  reminder_time time not null default '19:30',
  created_at timestamptz not null default now()
);

-- -----------------------------------------------------------------------------
-- 2. public.courses (grammar modules, lessons, and mini quizzes)
-- -----------------------------------------------------------------------------
create table if not exists public.courses (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  sort_order integer not null unique check (sort_order > 0),
  title text not null,
  description text not null,
  difficulty_level text not null
    check (difficulty_level in ('Beginner', 'Intermediate', 'Advanced')),
  difficulty_weight numeric(3, 1) not null
    check (difficulty_weight in (1.0, 1.5, 2.0)),
  cefr_band text not null,
  estimated_minutes integer not null default 5 check (estimated_minutes > 0),
  grammar_tags text[] not null default '{}',
  content_body jsonb not null default '[]'::jsonb,
  quiz_data jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);

-- -----------------------------------------------------------------------------
-- 3. public.doing_courses (user course progress & best mini-quiz score)
-- -----------------------------------------------------------------------------
create table if not exists public.doing_courses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users(id) on delete cascade,
  course_id uuid not null references public.courses(id) on delete cascade,
  status text not null default 'in_progress'
    check (status in ('in_progress', 'completed')),
  best_quiz_score integer not null default 0
    check (best_quiz_score >= 0 and best_quiz_score <= 100),
  updated_at timestamptz not null default now(),
  constraint doing_courses_user_course_unique unique (user_id, course_id)
);

create index if not exists idx_doing_courses_user_id
  on public.doing_courses (user_id);

-- -----------------------------------------------------------------------------
-- 4. public.tasks_reminders (daily habit tasks & optional reminder time)
-- -----------------------------------------------------------------------------
create table if not exists public.tasks_reminders (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users(id) on delete cascade,
  title text not null,
  description text not null default '',
  is_completed boolean not null default false,
  reminder_time time,
  due_date date not null default current_date,
  created_at timestamptz not null default now(),
  constraint tasks_reminders_user_due_title_unique unique (user_id, due_date, title)
);

create index if not exists idx_tasks_reminders_user_due
  on public.tasks_reminders (user_id, due_date);

-- -----------------------------------------------------------------------------
-- Triggers & Helper Functions
-- -----------------------------------------------------------------------------

-- Automatically create a public.users profile when a user signs up via Supabase Auth
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.users (id, full_name)
  values (
    new.id,
    coalesce(nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''), split_part(coalesce(new.email, ''), '@', 1))
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Enforce Best Score Rule & preserve completed status on doing_courses updates
create or replace function public.handle_doing_courses_before_update()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.best_quiz_score := greatest(old.best_quiz_score, new.best_quiz_score);

  if old.status = 'completed' then
    new.status := 'completed';
  end if;

  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists doing_courses_before_update on public.doing_courses;
create trigger doing_courses_before_update
  before update on public.doing_courses
  for each row execute function public.handle_doing_courses_before_update();

-- -----------------------------------------------------------------------------
-- Row Level Security (RLS)
-- -----------------------------------------------------------------------------

alter table public.users enable row level security;
alter table public.courses enable row level security;
alter table public.doing_courses enable row level security;
alter table public.tasks_reminders enable row level security;

-- public.users policies (users can only read/create/update their own profile)
drop policy if exists "users_select_own" on public.users;
create policy "users_select_own"
  on public.users for select
  to authenticated
  using (auth.uid() = id);

drop policy if exists "users_insert_own" on public.users;
create policy "users_insert_own"
  on public.users for insert
  to authenticated
  with check (auth.uid() = id);

drop policy if exists "users_update_own" on public.users;
create policy "users_update_own"
  on public.users for update
  to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

-- public.courses policies (publicly readable free curriculum; write-protected)
drop policy if exists "courses_select_all" on public.courses;
create policy "courses_select_all"
  on public.courses for select
  to anon, authenticated
  using (true);

-- public.doing_courses policies (strictly scoped to auth.uid() = user_id)
drop policy if exists "doing_courses_select_own" on public.doing_courses;
create policy "doing_courses_select_own"
  on public.doing_courses for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "doing_courses_insert_own" on public.doing_courses;
create policy "doing_courses_insert_own"
  on public.doing_courses for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "doing_courses_update_own" on public.doing_courses;
create policy "doing_courses_update_own"
  on public.doing_courses for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "doing_courses_delete_own" on public.doing_courses;
create policy "doing_courses_delete_own"
  on public.doing_courses for delete
  to authenticated
  using (auth.uid() = user_id);

-- public.tasks_reminders policies (strictly scoped to auth.uid() = user_id)
drop policy if exists "tasks_reminders_select_own" on public.tasks_reminders;
create policy "tasks_reminders_select_own"
  on public.tasks_reminders for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "tasks_reminders_insert_own" on public.tasks_reminders;
create policy "tasks_reminders_insert_own"
  on public.tasks_reminders for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "tasks_reminders_update_own" on public.tasks_reminders;
create policy "tasks_reminders_update_own"
  on public.tasks_reminders for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "tasks_reminders_delete_own" on public.tasks_reminders;
create policy "tasks_reminders_delete_own"
  on public.tasks_reminders for delete
  to authenticated
  using (auth.uid() = user_id);

-- -----------------------------------------------------------------------------
-- Role Grants (RLS policies above enforce row-level ownership)
-- -----------------------------------------------------------------------------
grant usage on schema public to anon, authenticated;
grant select on public.courses to anon, authenticated;
grant select, insert, update on public.users to authenticated;
grant select, insert, update, delete on public.doing_courses to authenticated;
grant select, insert, update, delete on public.tasks_reminders to authenticated;
