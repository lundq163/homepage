-- Supabase schema for the instructions pages' progress tracking.
-- Run once in a new Supabase project: Dashboard -> SQL Editor -> New query -> paste -> Run.
--
-- What it creates:
--   participants    one row per browser (anonymous random ID): page, checked steps, URL, timestamps.
--                   Written only via track_progress(); readable only with the secret/service_role key
--                   (used by progress_admin.html).
--   submissions     URLs people choose to share on the completion box. Anyone can insert; nobody
--                   but the secret key can read.
--   track_progress  RPC called by instructions*.html every minute and on every checkbox change.

create table if not exists public.participants (
  id          uuid primary key,
  page        text        not null,
  steps       int[]       not null default '{}',
  url         text,
  first_seen  timestamptz not null default now(),
  last_seen   timestamptz not null default now()
);

create table if not exists public.submissions (
  id          bigint generated always as identity primary key,
  url         text        not null,
  created_at  timestamptz not null default now()
);

-- Row Level Security: with RLS on and no SELECT policy, the public (anon) key cannot read anything.
-- The secret / service_role key bypasses RLS, which is what the admin dashboard uses.
alter table public.participants enable row level security;
alter table public.submissions  enable row level security;

drop policy if exists "anyone can submit a url" on public.submissions;
create policy "anyone can submit a url" on public.submissions
  for insert to anon with check (char_length(url) <= 500);

grant insert on public.submissions to anon;
grant select on public.participants, public.submissions to service_role;

-- Upsert a participant's progress. SECURITY DEFINER lets the anon key write through this
-- function only, without direct access to the table.
create or replace function public.track_progress(
  p_id    uuid,
  p_page  text,
  p_steps int[],
  p_url   text default null
) returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if p_page not in ('students', 'ceo') then
    raise exception 'unknown page %', p_page;
  end if;
  if p_url is not null and char_length(p_url) > 500 then
    raise exception 'url too long';
  end if;

  insert into participants (id, page, steps, url)
  values (p_id, p_page, coalesce(p_steps, '{}'), p_url)
  on conflict (id) do update
    set page      = excluded.page,
        steps     = excluded.steps,
        url       = coalesce(excluded.url, participants.url),
        last_seen = now();
end;
$$;

revoke all on function public.track_progress(uuid, text, int[], text) from public;
grant execute on function public.track_progress(uuid, text, int[], text) to anon;
