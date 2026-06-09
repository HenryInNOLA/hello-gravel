-- ============================================================
-- HELLO GRAVEL — global leaderboard setup
-- Run this once in your Supabase project: SQL Editor -> New query -> paste -> Run
-- ============================================================

-- 1. The scores table
create table if not exists public.scores (
  id          bigint generated always as identity primary key,
  name        text not null check (char_length(name) <= 3),
  score       integer not null check (score >= 0 and score <= 100000),
  created_at  timestamptz not null default now()
);

-- index so "top 10 by score" stays fast as the board grows
create index if not exists scores_score_idx on public.scores (score desc);

-- 2. Row Level Security: let the public anon key READ the board and ADD a score,
--    but never update or delete existing rows.
alter table public.scores enable row level security;

drop policy if exists "anyone can read scores" on public.scores;
create policy "anyone can read scores"
  on public.scores for select
  using (true);

drop policy if exists "anyone can insert a score" on public.scores;
create policy "anyone can insert a score"
  on public.scores for insert
  with check (
    char_length(name) between 1 and 3
    and score >= 0 and score <= 100000
  );

-- That's it. Now copy your Project URL + anon public key from
-- Project Settings -> API into the top of hellogravel.html.
