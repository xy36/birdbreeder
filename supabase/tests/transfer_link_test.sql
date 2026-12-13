-- Transfers by link without sync (package 3.5): the Bestand an account gets
-- for a transfer, and the buyer's list of accepted transfers.
begin;
create extension if not exists pgtap with schema extensions;
select plan(8);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000000e1', 'seller@test.local'),
  ('00000000-0000-0000-0000-0000000000e2', 'buyer@test.local');

create function pg_temp.act_as(who text) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub',
    '00000000-0000-0000-0000-0000000000e' || who,
    'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

select pg_temp.act_as('1');
select is(
  public.ensure_my_workspace('11111111-1111-1111-1111-111111111111'),
  '11111111-1111-1111-1111-111111111111'::uuid,
  'an account without a Bestand links the local one');
select is(
  public.ensure_my_workspace('22222222-2222-2222-2222-222222222222'),
  '11111111-1111-1111-1111-111111111111'::uuid,
  'a second device keeps the existing Bestand');
reset role;
select is(
  (select count(*)::int from public.workspaces
   where owner_id = '00000000-0000-0000-0000-0000000000e1'),
  1, 'no second Bestand was created');

select pg_temp.act_as('1');
create temporary table made (t jsonb);
grant all on made to authenticated;
insert into made select public.create_transfer('bird-1', '{}', null, null,
  '{}');
reset role;

select pg_temp.act_as('2');
select is(jsonb_array_length(public.list_received_transfers()), 0,
  'nothing received before accepting');
select public.accept_transfer((select t->>'code' from made), null);
select is(jsonb_array_length(public.list_received_transfers()), 1,
  'the buyer lists the accepted transfer');
select is(public.list_received_transfers()->0->>'id',
  (select t->>'id' from made), 'with its id and paths');
reset role;

select pg_temp.act_as('1');
select is(jsonb_array_length(public.list_received_transfers()), 0,
  'the seller does not see it as received');
reset role;

set local role anon;
select throws_ok($$ select public.list_received_transfers() $$, '42501',
  null, 'anonymous callers are refused');
reset role;

select * from finish();
rollback;
