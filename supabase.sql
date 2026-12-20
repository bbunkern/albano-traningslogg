-- Kör i Supabase: SQL Editor → New query → klistra in → Run
create table if not exists public.exercises (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  name text not null,
  prog text not null,
  ord int default 0,
  s jsonb default '["","",""]',
  t text default '',
  w text default '',
  at timestamptz default now(),
  hist jsonb default '[]',
  primary key (user_id, id)
);
alter table public.exercises enable row level security;
create policy "egna rader" on public.exercises
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
