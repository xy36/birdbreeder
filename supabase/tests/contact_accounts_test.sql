-- Contacts linked to app accounts (issue #134): contact codes, linking by
-- code and by transfer, direct transfers and the recipient's list.
begin;
create extension if not exists pgtap with schema extensions;
select plan(17);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000000f1', 'seller@test.local'),
  ('00000000-0000-0000-0000-0000000000f2', 'buyer@test.local'),
  ('00000000-0000-0000-0000-0000000000f3', 'other@test.local');

create function pg_temp.act_as(who text) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub',
    '00000000-0000-0000-0000-0000000000f' || who,
    'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

create temporary table codes (who text, code text);
create temporary table made (t jsonb);
grant all on codes, made to authenticated;

select pg_temp.act_as('1');
select public.ensure_my_workspace('31111111-1111-1111-1111-111111111111');
insert into codes select '1', public.my_contact_code('Anna', 'A-1');
select is(public.my_contact_code('Anna', 'A-1'),
  (select code from codes where who = '1'), 'the code stays the same');
reset role;

select pg_temp.act_as('2');
select public.ensure_my_workspace('32222222-2222-2222-2222-222222222222');
insert into codes select '2', public.my_contact_code(' Ben ', '');
reset role;
select is(length((select code from codes where who = '2')), 10,
  'a code has ten characters');

select pg_temp.act_as('1');
select throws_ok($$ select public.link_contact('c-ben', 'NOPE234567') $$,
  'P0002', null, 'an unknown code is refused');
select throws_ok(format($$ select public.link_contact('c-me', %L) $$,
  (select code from codes where who = '1')), 'P0001', null,
  'the own code is refused');
select is(public.link_contact('c-ben',
    (select code from codes where who = '2')),
  '{"contact_id": "c-ben", "name": "Ben", "breeder_number": null}'::jsonb,
  'linking returns the shared name, trimmed, and no empty number');
select is(public.list_contact_links()->0->>'contact_id', 'c-ben',
  'the link is listed');
select throws_ok($$ select public.create_transfer('bird-1', '{}', null, null,
  '{}', 'c-nobody') $$, 'P0001', null,
  'a direct transfer needs a linked contact');
insert into made select public.create_transfer('bird-1', '{}', null, null,
  '{}', 'c-ben');
select is((select t->>'to_contact' from made), 'c-ben',
  'the transfer names the contact');
select is(jsonb_array_length(public.list_incoming_transfers()), 0,
  'the seller has nothing incoming');
reset role;

select pg_temp.act_as('3');
select throws_ok(format($$ select public.accept_transfer(%L, null) $$,
  (select t->>'code' from made)), 'P0002', null,
  'another account cannot accept a direct transfer');
reset role;

select pg_temp.act_as('2');
select is(public.list_incoming_transfers()->0->>'from_name', 'Anna',
  'the recipient sees it with the seller name');
select is(public.list_incoming_transfers()->0->>'from_breeder_number', 'A-1',
  'and the breeder number');
select public.accept_transfer((select t->>'code' from made), null);
select is(jsonb_array_length(public.list_incoming_transfers()), 0,
  'an accepted transfer is no longer incoming');
reset role;

select pg_temp.act_as('1');
select public.unlink_contact('c-ben');
select is(jsonb_array_length(public.list_contact_links()), 0,
  'unlinking removes the link');
select public.link_contact_from_transfer('c-buyer', (select (t->>'id')::uuid
  from made));
select is(public.list_contact_links()->0->>'contact_id', 'c-buyer',
  'an accepted transfer links the buyer contact');
reset role;

select pg_temp.act_as('3');
select is(jsonb_array_length(public.list_contact_links()), 0,
  'links of another Bestand stay hidden');
reset role;

set local role anon;
select throws_ok($$ select public.my_contact_code('x', null) $$, '42501',
  null, 'anonymous callers are refused');
reset role;

select * from finish();
rollback;
