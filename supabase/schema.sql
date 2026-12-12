-- Koban cloud backup: one row per signed-in user, protected by row-level security.
-- Run this once in the Supabase dashboard: SQL Editor -> New query -> paste -> Run.

create table if not exists public.user_data (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  positions  jsonb not null default '[]'::jsonb,
  settings   jsonb not null default '{}'::jsonb,
  recent     jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;

create policy "users read own data"   on public.user_data for select using (auth.uid() = user_id);
create policy "users insert own data" on public.user_data for insert with check (auth.uid() = user_id);
create policy "users update own data" on public.user_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "users delete own data" on public.user_data for delete using (auth.uid() = user_id);
