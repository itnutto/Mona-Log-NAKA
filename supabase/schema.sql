-- Strawberry Diary: fresh database setup
-- Run this entire script in Supabase Dashboard > SQL Editor.

create table if not exists public.diary_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_date date not null,
  start_time time not null,
  end_time time not null,
  title text not null check (char_length(trim(title)) between 1 and 100),
  note text not null default '' check (char_length(note) <= 500),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists diary_entries_user_date_idx
  on public.diary_entries(user_id, activity_date desc, start_time);

alter table public.diary_entries enable row level security;

drop policy if exists "Users can read own diary" on public.diary_entries;
drop policy if exists "Users can insert own diary" on public.diary_entries;
drop policy if exists "Users can update own diary" on public.diary_entries;
drop policy if exists "Users can delete own diary" on public.diary_entries;

create policy "Users can read own diary"
on public.diary_entries for select to authenticated
using ((select auth.uid()) = user_id);

create policy "Users can insert own diary"
on public.diary_entries for insert to authenticated
with check ((select auth.uid()) = user_id);

create policy "Users can update own diary"
on public.diary_entries for update to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "Users can delete own diary"
on public.diary_entries for delete to authenticated
using ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.diary_entries to authenticated;
revoke all on public.diary_entries from anon;
