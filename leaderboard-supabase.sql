-- Ranking público do Doce Natal
-- Execute uma vez no SQL Editor do seu projeto Supabase.

create table if not exists public.game_scores (
  id bigint generated always as identity primary key,
  player_name text not null check (char_length(trim(player_name)) between 1 and 10),
  score integer not null check (score between 1 and 100000),
  elapsed_seconds integer not null check (elapsed_seconds between 0 and 86400),
  created_at timestamptz not null default now()
);

alter table public.game_scores enable row level security;
grant select, insert on public.game_scores to anon, authenticated;

drop policy if exists "Anyone can read scores" on public.game_scores;
create policy "Anyone can read scores"
  on public.game_scores for select to anon, authenticated
  using (true);

drop policy if exists "Anyone can submit scores" on public.game_scores;
create policy "Anyone can submit scores"
  on public.game_scores for insert to anon, authenticated
  with check (
    char_length(trim(player_name)) between 1 and 10
    and score between 1 and 100000
    and elapsed_seconds between 0 and 86400
  );
