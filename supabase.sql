-- Gemensam rösträknare för Bredbandsdemokraterna.
-- Klistra in allt i Supabase: SQL Editor, New query, Run.

create table if not exists public.bbd_roster (
  id int primary key check (id = 1),
  antal bigint not null default 0
);
insert into public.bbd_roster (id, antal) values (1, 0) on conflict (id) do nothing;

-- Tabellen är låst. Besökare når den bara genom de två funktionerna.
alter table public.bbd_roster enable row level security;
revoke all on public.bbd_roster from anon, authenticated;

create or replace function public.antal_roster() returns bigint
language sql stable security definer set search_path = ''
as $$ select antal from public.bbd_roster where id = 1 $$;

create or replace function public.rosta() returns bigint
language sql volatile security definer set search_path = ''
as $$ update public.bbd_roster set antal = antal + 1 where id = 1 returning antal $$;

revoke all on function public.antal_roster(), public.rosta() from public;
grant execute on function public.antal_roster(), public.rosta() to anon, authenticated;

-- Nollställ före festen:
-- update public.bbd_roster set antal = 0 where id = 1;
