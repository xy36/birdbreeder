-- Full server schema (package 3.1, chapter 04): every business table of the
-- app, the administration tables, plan limits and usage, and the pull over
-- all synced tables.
--
-- Business tables follow the prototype migration: Drift column names, types
-- after chapter 03, nullable business columns, per-field timestamps.

-- Administration ------------------------------------------------------------

alter table public.workspaces
  add column plan_expires_at timestamptz,
  add column over_limit_since timestamptz,
  add column deletion_due_at timestamptz,
  add column deletion_notified jsonb not null default '{}';

create table public.profiles (
  user_id uuid primary key references auth.users on delete cascade,
  display_name text,
  locale text not null default 'de',
  created_at timestamptz not null default now()
);

-- Limits per plan (B-09, B-21); null means unlimited. `internal` serves
-- support and tests and is never sold.
create table public.plan_limits (
  plan text primary key,
  max_active_birds int,
  max_images_per_bird int
);
insert into public.plan_limits (plan, max_active_birds, max_images_per_bird)
values
  ('free', 10, 1),
  ('sync_s', 50, 3),
  ('sync_m', 200, 5),
  ('sync_l', null, 10),
  ('internal', null, null);

create table public.devices (
  id uuid primary key,
  user_id uuid not null references auth.users on delete cascade,
  platform text,
  app_version text,
  push_token text,
  last_seen_at timestamptz
);

create table public.app_config (
  key text primary key,
  value jsonb not null
);

create table public.subscription_events (
  event_id text primary key,
  user_id uuid,
  event_type text,
  payload jsonb,
  received_at timestamptz not null default now()
);

create table public.rate_limits (
  key text not null,
  window_start timestamptz not null,
  count int not null default 0,
  primary key (key, window_start)
);

create table public.storage_cleanup (
  bucket text not null,
  path text not null,
  queued_at timestamptz not null default now(),
  primary key (bucket, path)
);

-- Every new account gets a profile.
create function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (user_id, locale)
  values (new.id, coalesce(new.raw_user_meta_data->>'locale', 'de'))
  on conflict do nothing;
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Business tables -----------------------------------------------------------

create table public.contacts (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  number text,
  phone text,
  cell_phone_number text,
  title text,
  first_name text,
  last_name text,
  email text,
  address text,
  city text,
  country text,
  postal_code text,
  website text,
  is_app_user boolean,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index contacts_seq on public.contacts (workspace_id, server_seq);

create table public.species (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  name text,
  lat_name text,
  image_url text,
  incubation_days bigint,
  fledge_days bigint,
  endangered boolean,
  reportable boolean,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index species_seq on public.species (workspace_id, server_seq);

create table public.bird_colors (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  name text,
  hex text,
  inheritance text,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index bird_colors_seq on public.bird_colors (workspace_id, server_seq);

create table public.cages (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  name text,
  description text,
  width bigint,
  height bigint,
  depth bigint,
  type text,
  location text,
  capacity bigint,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index cages_seq on public.cages (workspace_id, server_seq);

create table public.finance_categories (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  name text,
  color text,
  kind text,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index finance_categories_seq on public.finance_categories (workspace_id, server_seq);

create table public.breeding_pairs (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  father text,
  mother text,
  status text,
  cage text,
  start timestamptz,
  "end" timestamptz,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index breeding_pairs_seq on public.breeding_pairs (workspace_id, server_seq);

create table public.broods (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  breeding_pair text,
  cage text,
  start timestamptz,
  "end" timestamptz,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index broods_seq on public.broods (workspace_id, server_seq);

create table public.eggs (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  brood text,
  number bigint,
  laid_at timestamptz,
  hatched_at timestamptz,
  fertilized_at timestamptz,
  unfertilized_at timestamptz,
  fledged_at timestamptz,
  died_at timestamptz,
  status text,
  ringnumber text,
  color text,
  cage text,
  species text,
  bird_id text,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index eggs_seq on public.eggs (workspace_id, server_seq);

create table public.finances (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  category text,
  title text,
  amount double precision,
  notes text,
  bird text,
  date timestamptz,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index finances_seq on public.finances (workspace_id, server_seq);

create table public.health_records (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  bird text,
  kind text,
  date timestamptz,
  name text,
  dose text,
  weight_grams double precision,
  ends_at timestamptz,
  notes text,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);
create index health_records_seq on public.health_records (workspace_id, server_seq);

create index birds_owner on public.birds (workspace_id, owner);
create index contacts_app_user on public.contacts (workspace_id)
  where is_app_user;

-- The tables devices synchronize, in no particular order.
create function public.synced_tables()
returns text[]
language sql
immutable
set search_path = ''
as $$
  select array[
    'contacts', 'species', 'bird_colors', 'cages', 'finance_categories',
    'birds', 'breeding_pairs', 'broods', 'eggs', 'finances',
    'health_records', 'bird_images'
  ];
$$;

create or replace function public.sync_columns(tbl text)
returns text[]
language sql
stable
set search_path = ''
as $$
  select coalesce(array_agg(c.column_name::text order by c.ordinal_position),
    '{}')
  from information_schema.columns c
  where c.table_schema = 'public'
    and c.table_name = tbl
    and tbl = any (public.synced_tables())
    and c.column_name not in ('workspace_id', 'id', 'field_ts', 'server_seq');
$$;

-- Returns the changes of Bestand [ws] after [cursor] across all synced
-- tables, oldest first, at most [max_rows]; see the prototype migration.
create or replace function public.sync_pull(
  ws uuid,
  cursor bigint,
  max_rows int default 500
)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  parts text;
  rows jsonb;
begin
  if not public.is_member(ws) then
    raise exception 'not a member of %', ws using errcode = '42501';
  end if;
  select string_agg(format(
    'select jsonb_build_object(''table'', %L, ''id'', t.id, '
    '''seq'', t.server_seq, ''ts'', t.field_ts, ''fields'', to_jsonb(t) '
    '- ''workspace_id'' - ''id'' - ''field_ts'' - ''server_seq'') as c, '
    't.server_seq as seq from public.%I t '
    'where t.workspace_id = $1 and t.server_seq > $2', name, name),
    ' union all ')
  into parts
  from unnest(public.synced_tables()) name;
  execute format(
    'select coalesce(jsonb_agg(u.c order by u.seq), ''[]'') from ('
    'select c, seq from (%s) a order by seq limit $3) u', parts)
    into rows
    using ws, cursor, greatest(1, least(max_rows, 1000));
  return jsonb_build_object(
    'changes', rows,
    'cursor', coalesce((select max((r->>'seq')::bigint)
                        from jsonb_array_elements(rows) r), cursor));
end;
$$;

-- Plans and usage -----------------------------------------------------------

-- Active birds (B-07, B-28) and the most photos on one bird of Bestand [ws].
-- Active: owned by the own contact, alive, not sold, not an external
-- ancestor, not in the trash.
create function public.workspace_usage(ws uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'active_birds', (
      select count(*) from public.birds b
      join public.contacts c
        on c.workspace_id = b.workspace_id and c.id = b.owner
      where b.workspace_id = ws
        and c.is_app_user and c.deleted is null
        and b.deleted is null and b.died_at is null
        and coalesce(b.sale_status, '') <> 'sold'
        and not coalesce(b.is_external, false)),
    'max_images_on_a_bird', coalesce((
      select max(n) from (
        select count(*) as n from public.bird_images i
        where i.workspace_id = ws and i.deleted is null
        group by i.bird) per_bird), 0));
$$;

-- The signed-in user's Bestand with plan, limits, usage and pause state, or
-- null before the first device linked one.
create function public.get_my_workspace()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'id', w.id,
    'plan', w.plan,
    'plan_expires_at', w.plan_expires_at,
    'sync_paused', w.sync_paused,
    'over_limit_since', w.over_limit_since,
    'limits', jsonb_build_object(
      'max_active_birds', l.max_active_birds,
      'max_images_per_bird', l.max_images_per_bird),
    'usage', public.workspace_usage(w.id))
  from public.workspace_members m
  join public.workspaces w on w.id = m.workspace_id
  left join public.plan_limits l on l.plan = w.plan
  where m.user_id = auth.uid()
  order by w.created_at
  limit 1;
$$;

-- Starts or ends the grace period of a Bestand over its bird limit (B-08).
-- The daily job pauses sync once the grace period is over.
create function public.refresh_over_limit(ws uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  allowed int;
  active bigint;
begin
  select l.max_active_birds into allowed
  from public.workspaces w join public.plan_limits l on l.plan = w.plan
  where w.id = ws;
  active := (public.workspace_usage(ws)->>'active_birds')::bigint;
  update public.workspaces w
  set over_limit_since = case
    when allowed is not null and active > allowed
      then coalesce(w.over_limit_since, now())
    end
  where w.id = ws;
end;
$$;

create function public.enforce_bird_quota()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  ws uuid;
begin
  for ws in select distinct workspace_id from changed loop
    perform public.refresh_over_limit(ws);
  end loop;
  return null;
end;
$$;

create trigger enforce_bird_quota_insert
  after insert on public.birds
  referencing new table as changed
  for each statement execute function public.enforce_bird_quota();
create trigger enforce_bird_quota_update
  after update on public.birds
  referencing new table as changed
  for each statement execute function public.enforce_bird_quota();

-- Counts a call under [key] and says whether it stays within [max_calls] per
-- [per] (B-64). Windows start at multiples of [per].
create function public.check_rate_limit(key text, max_calls int, per interval)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
#variable_conflict use_column
declare
  this_window timestamptz := to_timestamp(
    floor(extract(epoch from now()) / extract(epoch from per))
      * extract(epoch from per));
  calls int;
begin
  insert into public.rate_limits as r (key, window_start, count)
  values (check_rate_limit.key, this_window, 1)
  on conflict (key, window_start) do update set count = r.count + 1
  returning r.count into calls;
  return calls <= max_calls;
end;
$$;

-- Columns and types of the synced tables, for the schema comparison test.
create function public.sync_schema()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_object_agg(t.name, (
    select jsonb_object_agg(c.column_name, c.data_type)
    from information_schema.columns c
    where c.table_schema = 'public' and c.table_name = t.name)), '{}')
  from unnest(public.synced_tables()) t(name);
$$;

-- Access --------------------------------------------------------------------

alter table public.contacts enable row level security;
create policy "members read contacts" on public.contacts
  for select to authenticated using (public.is_member(workspace_id));
alter table public.species enable row level security;
create policy "members read species" on public.species
  for select to authenticated using (public.is_member(workspace_id));
alter table public.bird_colors enable row level security;
create policy "members read bird colors" on public.bird_colors
  for select to authenticated using (public.is_member(workspace_id));
alter table public.cages enable row level security;
create policy "members read cages" on public.cages
  for select to authenticated using (public.is_member(workspace_id));
alter table public.finance_categories enable row level security;
create policy "members read finance categories" on public.finance_categories
  for select to authenticated using (public.is_member(workspace_id));
alter table public.breeding_pairs enable row level security;
create policy "members read breeding pairs" on public.breeding_pairs
  for select to authenticated using (public.is_member(workspace_id));
alter table public.broods enable row level security;
create policy "members read broods" on public.broods
  for select to authenticated using (public.is_member(workspace_id));
alter table public.eggs enable row level security;
create policy "members read eggs" on public.eggs
  for select to authenticated using (public.is_member(workspace_id));
alter table public.finances enable row level security;
create policy "members read finances" on public.finances
  for select to authenticated using (public.is_member(workspace_id));
alter table public.health_records enable row level security;
create policy "members read health records" on public.health_records
  for select to authenticated using (public.is_member(workspace_id));
revoke insert, update, delete on public.contacts, public.species, public.bird_colors, public.cages, public.finance_categories, public.breeding_pairs, public.broods, public.eggs, public.finances, public.health_records
  from anon, authenticated;
revoke all on public.contacts, public.species, public.bird_colors, public.cages, public.finance_categories, public.breeding_pairs, public.broods, public.eggs, public.finances, public.health_records from anon;

alter table public.profiles enable row level security;
alter table public.devices enable row level security;
alter table public.plan_limits enable row level security;
alter table public.app_config enable row level security;
alter table public.subscription_events enable row level security;
alter table public.rate_limits enable row level security;
alter table public.storage_cleanup enable row level security;

create policy "users read their profile" on public.profiles
  for select to authenticated using (user_id = auth.uid());
create policy "users update their profile" on public.profiles
  for update to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "users manage their devices" on public.devices
  for all to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "signed-in users read plan limits" on public.plan_limits
  for select to authenticated using (true);
create policy "signed-in users read app config" on public.app_config
  for select to authenticated using (true);

revoke all on public.profiles, public.devices, public.plan_limits,
  public.app_config, public.subscription_events, public.rate_limits,
  public.storage_cleanup from anon;
revoke insert, delete on public.profiles from authenticated;
revoke insert, update, delete on public.plan_limits, public.app_config
  from authenticated;
revoke all on public.subscription_events, public.rate_limits,
  public.storage_cleanup from authenticated;

revoke execute on function public.synced_tables(), public.workspace_usage(uuid),
  public.get_my_workspace(), public.refresh_over_limit(uuid),
  public.enforce_bird_quota(), public.check_rate_limit(text, int, interval),
  public.sync_schema(), public.handle_new_user()
  from public, anon, authenticated;
grant execute on function public.get_my_workspace() to authenticated;
grant execute on function public.sync_schema() to service_role;
