-- Zusje voor Zoey: database voor Supabase.
-- Plak dit in Supabase → SQL Editor → New query → Run. Je kunt het veilig vaker draaien.
--
-- Beveiliging:
-- - Alleen ingelogde gebruikers zien iets. Nieuwe aanmeldingen zet je uit in Supabase,
--   en jullie twee e-mailadressen voeg je zelf toe (zie SETUP.md).
-- - Iedereen schrijft alleen in zijn eigen rij. Er is geen verwijderregel, dus de app kan
--   geen swipes of eigen namen wissen.

create table if not exists public.swipes (
  user_id      uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  display_name text not null default '' check (char_length(display_name) <= 30),
  liked        text[] not null default '{}',
  top          text[] not null default '{}',
  nope         text[] not null default '{}',
  updated_at   timestamptz not null default now()
);

create table if not exists public.custom_names (
  name       text primary key check (char_length(name) between 1 and 30),
  meaning    text not null default '' check (char_length(meaning) <= 60),
  added_by   uuid not null default auth.uid() references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.swipes enable row level security;
alter table public.custom_names enable row level security;

drop policy if exists "swipes lezen" on public.swipes;
drop policy if exists "eigen swipes toevoegen" on public.swipes;
drop policy if exists "eigen swipes wijzigen" on public.swipes;
create policy "swipes lezen" on public.swipes
  for select to authenticated using (true);
create policy "eigen swipes toevoegen" on public.swipes
  for insert to authenticated with check (user_id = (select auth.uid()));
create policy "eigen swipes wijzigen" on public.swipes
  for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

drop policy if exists "eigen namen lezen" on public.custom_names;
drop policy if exists "eigen namen toevoegen" on public.custom_names;
create policy "eigen namen lezen" on public.custom_names
  for select to authenticated using (true);
create policy "eigen namen toevoegen" on public.custom_names
  for insert to authenticated with check (added_by = (select auth.uid()));

-- Live updates naar de telefoon van je partner.
do $$
begin
  if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and tablename = 'swipes') then
    alter publication supabase_realtime add table public.swipes;
  end if;
  if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime' and tablename = 'custom_names') then
    alter publication supabase_realtime add table public.custom_names;
  end if;
end $$;
