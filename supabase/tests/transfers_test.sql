-- Transfers on the server (package 3.4): create, accept, revoke, list,
-- acknowledge, expire, the public page and file access.
begin;
create extension if not exists pgtap with schema extensions;
select plan(28);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test.local'),
  ('00000000-0000-0000-0000-00000000000b', 'b@test.local'),
  ('00000000-0000-0000-0000-00000000000c', 'c@test.local');

create function pg_temp.act_as(who text) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub',
    '00000000-0000-0000-0000-00000000000' || who,
    'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

select pg_temp.act_as('b');
select public.link_workspace('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb');
reset role;
select pg_temp.act_as('a');
select throws_ok(
  $$ select public.create_transfer('bird-1', '{}', null, null, '{}') $$,
  'P0002', 'no Bestand linked', 'a transfer needs a linked Bestand');
select public.link_workspace('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');

create temporary table made (n int, t jsonb);
grant all on made to authenticated, service_role;
insert into made select 1, public.create_transfer('bird-1',
  '{"ancestors": 3}', 120, 'EUR', '{"ringnumber": "DE 1"}');

select matches((select t->>'code' from made where n = 1),
  '^[A-HJKMNP-TV-Z2-9]{10}$', 'the code has ten unambiguous characters');
select is((select t->>'status' from made where n = 1), 'open',
  'a new transfer is open');
select ok((select (t->>'expires_at')::timestamptz between
  now() + interval '6 days 23 hours' and now() + interval '7 days 1 hour'
  from made where n = 1), 'it expires in seven days');
select is(jsonb_array_length(public.list_my_transfers()), 1,
  'the seller lists it');
select ok(public.can_write_transfer_file(
  (select t->>'package_path' from made where n = 1)),
  'the seller may upload the package');
select ok(not public.can_write_transfer_file(
  (select (t->>'id') || '/other.zip' from made where n = 1)),
  'but no other file name');
select throws_ok(format($$ select public.accept_transfer(%L, null) $$,
  (select t->>'code' from made where n = 1)),
  'P0001', 'own transfer', 'a seller cannot accept their own transfer');

reset role;
select pg_temp.act_as('b');
select is(jsonb_array_length(public.list_my_transfers()), 0,
  'the buyer has no transfers of their own');
select ok(not public.can_read_transfer_file(
  (select t->>'package_path' from made where n = 1)),
  'the buyer cannot read the package before accepting');
select is_empty($$ select 1 from public.transfers $$,
  'nor see the open transfer');
select throws_ok($$ select public.accept_transfer('ABCDEFGHJK', null) $$,
  'P0002', 'unknown code', 'an unknown code is refused');
select is(public.accept_transfer(
  (select lower(substr(t->>'code', 1, 5) || '-' || substr(t->>'code', 6))
   from made where n = 1),
  '{"name": "Max", "breeder_number": "DE-B2"}')->>'status', 'accepted',
  'the buyer accepts with the code in any case and with a dash');
select is(public.accept_transfer((select t->>'code' from made where n = 1),
  null)->>'status', 'accepted', 'accepting again returns the transfer');
select ok(public.can_read_transfer_file(
  (select t->>'package_path' from made where n = 1)),
  'after accepting, the buyer reads the package');
select ok(not public.can_write_transfer_file(
  (select t->>'package_path' from made where n = 1)),
  'but cannot write it');

reset role;
select pg_temp.act_as('c');
select public.link_workspace('cccccccc-cccc-cccc-cccc-cccccccccccc');
select throws_ok(format($$ select public.accept_transfer(%L, null) $$,
  (select t->>'code' from made where n = 1)),
  'P0001', 'transfer is accepted', 'nobody else can accept it');

reset role;
select pg_temp.act_as('a');
select is(public.list_my_transfers()->0->'buyer_profile',
  '{"name": "Max", "breeder_number": "DE-B2"}'::jsonb,
  'the seller sees the profile the buyer shared');
select lives_ok(format($$ select public.ack_transfer(%L) $$,
  (select t->>'id' from made where n = 1)),
  'the seller acknowledges the sale');
select throws_ok(format($$ select public.revoke_transfer(%L) $$,
  (select t->>'id' from made where n = 1)),
  'P0002', 'no open transfer of yours', 'an accepted transfer stays');

insert into made select 2, public.create_transfer('bird-2', '{}', null,
  null, '{}');
select public.revoke_transfer((select (t->>'id')::uuid from made where n = 2));
reset role;
select is((select count(*)::int from public.storage_cleanup
  where path like (select t->>'id' from made where n = 2) || '/%'), 2,
  'revoking queues both files for deletion');

-- Expiry and the public page --------------------------------------------------

select pg_temp.act_as('a');
insert into made select 3, public.create_transfer('bird-3', '{}', null,
  null, '{"ringnumber": "DE 3"}');
insert into made select 4, public.create_transfer('bird-4', '{}', null,
  null, '{}');
reset role;
update public.transfers set expires_at = now() - interval '1 minute'
where id = (select (t->>'id')::uuid from made where n = 4);
select is(public.expire_transfers(), 1, 'the hourly job closes one');

set local role service_role;
select is(public.public_transfer((select t->>'code' from made where n = 3),
  false)->'preview', '{"ringnumber": "DE 3"}'::jsonb,
  'the public page shows the preview');
select is(public.public_transfer((select t->>'code' from made where n = 4),
  false), null, 'but nothing for an expired code');
select isnt(public.public_transfer((select t->>'code' from made where n = 3),
  true), null, 'a download hands out the package');
select is(public.public_transfer((select t->>'code' from made where n = 3),
  false), null, 'after which the code is used');
reset role;

select pg_temp.act_as('a');
select throws_ok($$ select public.public_transfer('X', false) $$, '42501',
  null, 'users cannot call the public lookup directly');

reset role;
insert into public.transfers (code, from_workspace, created_by, bird_id,
  expires_at)
select public.new_transfer_code(), 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
  '00000000-0000-0000-0000-00000000000a', 'x', now() + interval '1 day'
from generate_series(1, 50);
select pg_temp.act_as('a');
select throws_ok($$ select public.create_transfer('x', '{}', null, null,
  '{}') $$, 'P0001', 'too many open transfers',
  'at most 50 transfers are open at once');

select * from finish();
rollback;
