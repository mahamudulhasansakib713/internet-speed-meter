-- Run this in Supabase: Dashboard → SQL Editor → New Query → paste and Run

create table if not exists public.speed_tests (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  ip text,
  user_agent text,
  ping_ms integer,
  jitter_ms integer,
  download_mbps numeric,
  upload_mbps numeric
);

-- Turn on Row Level Security (required so the public anon key can't be
-- misused to do anything except insert new test results)
alter table public.speed_tests enable row level security;

-- Anyone (the public website, using the anon key) can INSERT a new result...
create policy "Public can insert test results"
  on public.speed_tests
  for insert
  to anon
  with check (true);

-- ...but only a logged-in (authenticated) user — i.e. you, the admin —
-- can SELECT (read) the stored results.
create policy "Only authenticated users can read test results"
  on public.speed_tests
  for select
  to authenticated
  using (true);
