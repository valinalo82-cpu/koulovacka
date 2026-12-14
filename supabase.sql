-- Spusť jednou v Supabase: SQL Editor → New query → vlož → Run
create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 16),
  time integer not null check (time between 1000 and 3600000),
  elf integer not null default 0 check (elf between 0 and 200),
  final integer not null check (final >= 0 and final <= time),
  at bigint not null,
  created_at timestamptz not null default now()
);
create index if not exists scores_final_idx on public.scores (final);

alter table public.scores enable row level security;

-- Kdokoli může žebříček číst a přidat výsledek, ale nikdo ho nemůže měnit ani mazat.
drop policy if exists "cist zebricek" on public.scores;
create policy "cist zebricek" on public.scores for select to anon using (true);
drop policy if exists "pridat vysledek" on public.scores;
create policy "pridat vysledek" on public.scores for insert to anon
  with check (final = greatest(0, time - elf * 3000));

-- Práva pro veřejnou roli (nové projekty Supabase je nedávají automaticky)
grant select, insert on public.scores to anon;
grant usage on sequence public.scores_id_seq to anon;
