-- Run in Supabase SQL Editor. Enable Authentication > Providers > Anonymous sign-ins.
create table if not exists public.teachers (
 user_id uuid primary key references auth.users(id) on delete cascade
);
create table if not exists public.tests (
 id text primary key,
 title text not null check (length(title) between 1 and 120),
 level text not null,
 questions jsonb not null check (jsonb_typeof(questions)='array' and jsonb_array_length(questions)=20),
 created_at timestamptz not null default now()
);
create table if not exists public.results (
 id uuid primary key default gen_random_uuid(),
 student_id uuid not null references auth.users(id) on delete cascade,
 student_name text not null check (length(student_name) between 1 and 80),
 test_id text not null,
 test_name text not null,
 correct integer not null check (correct between 0 and 20),
 total integer not null check (total=20),
 wrong integer not null check (wrong between 0 and 20 and wrong+correct=total),
 level text,
 misses jsonb not null default '[]'::jsonb,
 created_at timestamptz not null default now()
);
alter table public.results
 add column if not exists mood text check (mood in ('excellent', 'good', 'bad'));

-- Refresh PostgREST's schema cache after changing the results table.
notify pgrst, 'reload schema';
create table if not exists public.settings (
 id integer primary key check(id=1),
 hide_default boolean not null default false
);
insert into public.settings(id,hide_default) values(1,false) on conflict(id) do nothing;
create or replace function public.is_teacher() returns boolean language sql stable security definer set search_path=public as $$
 select exists(select 1 from public.teachers where user_id=(select auth.uid()));
$$;
revoke all on function public.is_teacher() from public;
grant execute on function public.is_teacher() to authenticated;
alter table public.teachers enable row level security;
alter table public.tests enable row level security;
alter table public.results enable row level security;
alter table public.settings enable row level security;
create policy "teacher self view" on public.teachers for select to authenticated using(user_id=(select auth.uid()));
create policy "tests read" on public.tests for select to authenticated using(true);
create policy "tests teacher insert" on public.tests for insert to authenticated with check(public.is_teacher());
create policy "tests teacher delete" on public.tests for delete to authenticated using(public.is_teacher());
create policy "results teacher read" on public.results for select to authenticated using(public.is_teacher());
create policy "results student insert" on public.results for insert to authenticated with check(student_id=(select auth.uid()) and not public.is_teacher());
create policy "settings read" on public.settings for select to authenticated using(true);
create policy "settings teacher update" on public.settings for update to authenticated using(public.is_teacher()) with check(public.is_teacher());
-- IMPORTANT: In Supabase Authentication > Users, create a teacher email/password user.
-- Then run the following with that user's actual UUID (replace example):
-- insert into public.teachers(user_id) values('YOUR-TEACHER-AUTH-USER-UUID');
-- Do not put the service_role key or teacher password in index.html.
