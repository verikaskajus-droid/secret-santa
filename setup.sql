-- Įklijuok visą šį failą į Supabase > SQL Editor > New query ir paspausk Run.
create extension if not exists pgcrypto;

create table if not exists public.secret_santa_games (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now()
);
create table if not exists public.secret_santa_participants (
  id uuid primary key default gen_random_uuid(),
  game_id uuid not null references public.secret_santa_games(id) on delete cascade,
  giver_name text not null,
  recipient_name text not null,
  token uuid not null unique default gen_random_uuid()
);

alter table public.secret_santa_games enable row level security;
alter table public.secret_santa_participants enable row level security;
revoke all on public.secret_santa_games from anon, authenticated;
revoke all on public.secret_santa_participants from anon, authenticated;

create or replace function public.create_secret_santa_game(p_names text[])
returns json
language plpgsql
security definer
set search_path = public, extensions
as $$
declare
  n int;
  shuffled text[];
  i int;
  attempts int := 0;
  game_uuid uuid;
  output json;
begin
  if p_names is null then raise exception 'Trūksta vardų.'; end if;
  n := coalesce(array_length(p_names,1),0);
  if n < 2 then raise exception 'Reikia bent 2 dalyvių.'; end if;
  if n > 40 then raise exception 'Daugiausia 40 dalyvių.'; end if;
  if exists (select 1 from unnest(p_names) x where length(trim(x))=0) then
    raise exception 'Vardai negali būti tušti.';
  end if;
  if (select count(distinct lower(trim(x))) from unnest(p_names) x) <> n then
    raise exception 'Vardai turi nesikartoti.';
  end if;

  loop
    attempts := attempts + 1;
    select array_agg(v order by random()) into shuffled from unnest(p_names) v;
    exit when not exists (
      select 1 from generate_subscripts(p_names,1) s
      where lower(trim(p_names[s])) = lower(trim(shuffled[s]))
    );
    if attempts > 10000 then raise exception 'Nepavyko sumaišyti vardų.'; end if;
  end loop;

  insert into secret_santa_games default values returning id into game_uuid;
  for i in 1..n loop
    insert into secret_santa_participants(game_id,giver_name,recipient_name)
    values(game_uuid,trim(p_names[i]),trim(shuffled[i]));
  end loop;

  select json_agg(json_build_object('name',giver_name,'token',token::text) order by id)
    into output
    from secret_santa_participants where game_id=game_uuid;
  return output;
end;
$$;

create or replace function public.get_secret_santa_result(p_token uuid)
returns table(giver_name text, recipient_name text)
language sql
security definer
set search_path = public
as $$
  select p.giver_name, p.recipient_name
  from secret_santa_participants p
  where p.token = p_token
  limit 1;
$$;

revoke all on function public.create_secret_santa_game(text[]) from public;
revoke all on function public.get_secret_santa_result(uuid) from public;
grant execute on function public.create_secret_santa_game(text[]) to anon, authenticated;
grant execute on function public.get_secret_santa_result(uuid) to anon, authenticated;