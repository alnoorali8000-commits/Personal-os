-- Run this SQL in Supabase SQL Editor
create table if not exists public.personal_os_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.personal_os_data enable row level security;
create policy "Users can read own data" on public.personal_os_data
for select to authenticated using (auth.uid() = user_id);
create policy "Users can insert own data" on public.personal_os_data
for insert to authenticated with check (auth.uid() = user_id);
create policy "Users can update own data" on public.personal_os_data
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
