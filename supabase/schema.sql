-- Zusje voor Zoey: database voor Supabase.
-- Plak dit in Supabase → SQL Editor → New query → Run. Je kunt het veilig vaker draaien.
--
-- Beveiliging:
-- - Alleen e-mailadressen op de gastenlijst (private.allowed_emails) krijgen een account;
--   elk ander adres wordt bij het inloggen geweigerd. Alleen ingelogde gebruikers zien iets.
-- - Iedereen schrijft alleen in zijn eigen rij. Er is geen verwijderregel, dus de app kan
--   geen swipes of eigen namen wissen.

create table if not exists public.swipes (
  user_id      uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  display_name text not null default '' check (char_length(display_name) <= 30),
  liked        text[] not null default '{}',
  top          text[] not null default '{}',
  nope         text[] not null default '{}',
  veto         text[] not null default '{}',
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

alter table public.swipes add column if not exists veto text[] not null default '{}';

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

-- Gastenlijst: alleen deze e-mailadressen kunnen inloggen. De app kan deze lijst niet lezen.
create schema if not exists private;
revoke all on schema private from public, anon, authenticated;

create table if not exists private.allowed_emails (
  email text primary key check (email = lower(email))
);
revoke all on private.allowed_emails from public, anon, authenticated;

create or replace function private.only_allowed_emails()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.email is null or not exists (select 1 from private.allowed_emails a where a.email = lower(new.email)) then
    raise exception 'Dit e-mailadres staat niet op de gastenlijst';
  end if;
  return new;
end;
$$;
revoke all on function private.only_allowed_emails() from public, anon, authenticated;

drop trigger if exists only_allowed_emails on auth.users;
create trigger only_allowed_emails
  before insert on auth.users
  for each row execute function private.only_allowed_emails();

-- Iemand toegang geven (kleine letters):
-- insert into private.allowed_emails (email) values ('jij@example.com'), ('partner@example.com');
