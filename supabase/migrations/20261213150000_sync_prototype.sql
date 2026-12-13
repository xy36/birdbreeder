-- Prototype of the own sync (B-15a, package 0.2): a Bestand, its members,
-- birds and bird_images with per-field timestamps, and the push/pull RPCs.
--
-- Business tables mirror the Drift tables (snake_case names, types after
-- chapter 03). Their business columns are nullable here: a push carries only
-- the fields that changed, and the app validates records, not the server.

-- Bestände and who may use them ------------------------------------------

create table public.workspaces (
  id uuid primary key,
  owner_id uuid not null references auth.users on delete cascade,
  plan text not null default 'free',
  sync_paused boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.workspace_members (
  workspace_id uuid not null references public.workspaces on delete cascade,
  user_id uuid not null references auth.users on delete cascade,
  role text not null default 'owner',
  primary key (workspace_id, user_id)
);

-- Whether the signed-in user belongs to the Bestand [ws].
create function public.is_member(ws uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.workspace_members m
    where m.workspace_id = ws and m.user_id = auth.uid()
  );
$$;

-- Registers the local Bestand [ws] for the signed-in user (first device).
-- Does nothing when it is already theirs; fails when it belongs to someone
-- else.
create function public.link_workspace(ws uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  me uuid := auth.uid();
  owner uuid;
begin
  if me is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  select w.owner_id into owner from public.workspaces w where w.id = ws;
  if owner is null then
    insert into public.workspaces (id, owner_id) values (ws, me);
    insert into public.workspace_members (workspace_id, user_id)
      values (ws, me);
  elsif owner <> me then
    raise exception 'workspace belongs to another user' using errcode = '42501';
  end if;
end;
$$;

-- Synced tables -------------------------------------------------------------

-- Orders every accepted change. Pushes to one Bestand run one after another
-- (see sync_push), so within a Bestand the numbers follow commit order and a
-- pull from a cursor never skips a change.
create sequence public.sync_seq;

create table public.birds (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  ringnumber text,
  species text,
  color text,
  sex text,
  father text,
  mother text,
  cage text,
  brood text,
  laid_at timestamptz,
  hatched_at timestamptz,
  fledged_at timestamptz,
  born_at timestamptz,
  died_at timestamptz,
  death_cause text,
  sale_status text,
  listed_at timestamptz,
  sold_at timestamptz,
  asking_price double precision,
  final_price double precision,
  bought_at timestamptz,
  bought_price double precision,
  notes text,
  bought_from text,
  sold_to text,
  owner text,
  breeder text,
  unknown_lifecycle boolean,
  origin_bird_id text,
  origin_workspace_id text,
  origin_breeder text,
  is_external boolean,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);

create table public.bird_images (
  workspace_id uuid not null references public.workspaces on delete cascade,
  id text not null,
  bird text,
  hash text,
  position integer,
  created timestamptz,
  updated timestamptz,
  deleted timestamptz,
  field_ts jsonb not null default '{}',
  server_seq bigint not null default nextval('public.sync_seq'),
  primary key (workspace_id, id)
);

create index birds_seq on public.birds (workspace_id, server_seq);
create index bird_images_seq on public.bird_images (workspace_id, server_seq);
create index bird_images_bird on public.bird_images (workspace_id, bird);

-- Access --------------------------------------------------------------------

alter table public.workspaces enable row level security;
alter table public.workspace_members enable row level security;
alter table public.birds enable row level security;
alter table public.bird_images enable row level security;

create policy "members read their Bestand" on public.workspaces
  for select to authenticated using (public.is_member(id));
create policy "users read their memberships" on public.workspace_members
  for select to authenticated using (user_id = auth.uid());
create policy "members read birds" on public.birds
  for select to authenticated using (public.is_member(workspace_id));
create policy "members read bird images" on public.bird_images
  for select to authenticated using (public.is_member(workspace_id));

-- Writes go through the RPCs only.
revoke insert, update, delete on public.workspaces, public.workspace_members,
  public.birds, public.bird_images from anon, authenticated;
revoke all on public.workspaces, public.workspace_members, public.birds,
  public.bird_images from anon;

-- Push and pull ---------------------------------------------------------------

-- The synced tables and the columns a client may write.
create function public.sync_columns(tbl text)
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
    and tbl in ('birds', 'bird_images')
    and c.column_name not in ('workspace_id', 'id', 'field_ts', 'server_seq');
$$;

-- Applies changes from a device (B-15a).
--
-- [changes] is a JSON array of
-- `{"table", "workspace_id", "id", "fields": {column: value},
--   "ts": {column: hybrid timestamp}}`.
-- A field is taken only when its timestamp is newer than the stored one, so
-- the order in which devices push does not matter. Hybrid timestamps are
-- fixed-width text and compare as text. Returns how many fields were taken
-- and how many were older than what the server has.
create function public.sync_push(changes jsonb)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  change jsonb;
  tbl text;
  ws uuid;
  row_id text;
  allowed text[];
  stored jsonb;
  incoming_ts jsonb;
  accepted jsonb;
  accepted_ts jsonb;
  col text;
  locked uuid[] := array[]::uuid[];
  taken int := 0;
  stale int := 0;
begin
  if auth.uid() is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;

  for change in select * from jsonb_array_elements(changes) loop
    tbl := change->>'table';
    allowed := public.sync_columns(tbl);
    if cardinality(allowed) = 0 then
      raise exception 'table % is not synced', tbl using errcode = '22023';
    end if;
    ws := (change->>'workspace_id')::uuid;
    row_id := change->>'id';
    if row_id is null then
      raise exception 'change without id' using errcode = '22023';
    end if;

    if not ws = any (locked) then
      if not public.is_member(ws) then
        raise exception 'not a member of %', ws using errcode = '42501';
      end if;
      if (select w.sync_paused from public.workspaces w where w.id = ws) then
        raise exception 'sync paused for %', ws using errcode = 'P0001';
      end if;
      -- One push per Bestand at a time keeps server_seq in commit order.
      perform pg_advisory_xact_lock(hashtextextended(ws::text, 0));
      locked := locked || ws;
    end if;

    execute format(
      'insert into public.%I (workspace_id, id) values ($1, $2) '
      'on conflict do nothing', tbl)
      using ws, row_id;
    execute format(
      'select field_ts from public.%I where workspace_id = $1 and id = $2 '
      'for update', tbl)
      into stored using ws, row_id;

    incoming_ts := coalesce(change->'ts', '{}');
    accepted := '{}';
    accepted_ts := '{}';
    for col in select jsonb_object_keys(coalesce(change->'fields', '{}')) loop
      if not col = any (allowed) then
        raise exception 'column % is not synced', col using errcode = '22023';
      end if;
      if incoming_ts->>col is null then
        raise exception 'field % without timestamp', col using errcode = '22023';
      end if;
      if stored->>col is null or incoming_ts->>col > stored->>col then
        accepted := accepted || jsonb_build_object(col, change->'fields'->col);
        accepted_ts := accepted_ts
          || jsonb_build_object(col, incoming_ts->col);
        taken := taken + 1;
      else
        stale := stale + 1;
      end if;
    end loop;

    if accepted <> '{}' then
      execute format(
        'update public.%I t set %s, field_ts = t.field_ts || $3, '
        'server_seq = nextval(''public.sync_seq'') '
        'from jsonb_populate_record(null::public.%I, $4) r '
        'where t.workspace_id = $1 and t.id = $2',
        tbl,
        (select string_agg(format('%I = r.%I', k, k), ', ')
           from jsonb_object_keys(accepted) k),
        tbl)
        using ws, row_id, accepted_ts, accepted;
    end if;
  end loop;

  return jsonb_build_object('taken', taken, 'stale', stale);
end;
$$;

-- Returns the changes of Bestand [ws] after [cursor], oldest first, at most
-- [max_rows]. Each change is the whole row with its field timestamps;
-- `cursor` in the answer is where the next pull starts.
create function public.sync_pull(ws uuid, cursor bigint, max_rows int default 500)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  rows jsonb;
begin
  if not public.is_member(ws) then
    raise exception 'not a member of %', ws using errcode = '42501';
  end if;
  select coalesce(jsonb_agg(c order by (c->>'seq')::bigint), '[]')
  into rows
  from (
    select x.c from (
      select jsonb_build_object(
        'table', 'birds', 'id', b.id, 'seq', b.server_seq,
        'ts', b.field_ts,
        'fields', to_jsonb(b) - 'workspace_id' - 'id' - 'field_ts'
          - 'server_seq') as c, b.server_seq as seq
      from public.birds b
      where b.workspace_id = ws and b.server_seq > cursor
      union all
      select jsonb_build_object(
        'table', 'bird_images', 'id', i.id, 'seq', i.server_seq,
        'ts', i.field_ts,
        'fields', to_jsonb(i) - 'workspace_id' - 'id' - 'field_ts'
          - 'server_seq'), i.server_seq
      from public.bird_images i
      where i.workspace_id = ws and i.server_seq > cursor
      order by 2
      limit greatest(1, least(max_rows, 1000))
    ) x
  ) y(c);
  return jsonb_build_object(
    'changes', rows,
    'cursor', coalesce((select max((r->>'seq')::bigint)
                        from jsonb_array_elements(rows) r), cursor));
end;
$$;

revoke execute on function public.is_member(uuid), public.link_workspace(uuid),
  public.sync_columns(text), public.sync_push(jsonb),
  public.sync_pull(uuid, bigint, int) from public, anon;
grant execute on function public.link_workspace(uuid), public.sync_push(jsonb),
  public.sync_pull(uuid, bigint, int), public.is_member(uuid) to authenticated;
