-- Photos in Storage (package 4.3): who may write and read them, which paths
-- are valid, which files the weekly job finds orphaned, and that deleting an
-- account removes them.
begin;
create extension if not exists pgtap with schema extensions;
select plan(14);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test.local'),
  ('00000000-0000-0000-0000-00000000000b', 'b@test.local');

create function pg_temp.act_as(who text) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub',
    '00000000-0000-0000-0000-00000000000' || who,
    'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

select pg_temp.act_as('a');
select public.link_workspace('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa');
reset role;
select pg_temp.act_as('b');
select public.link_workspace('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb');
reset role;

select results_eq(
  $$ select public, file_size_limit, allowed_mime_types
     from storage.buckets where id = 'bird-images' $$,
  $$ values (false, 2097152::bigint, array['image/jpeg']) $$,
  'a private bucket for JPEGs up to 2 MB');

select is(public.bird_image_workspace(
  'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/thumbs/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg'),
  'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa'::uuid, 'reads the Bestand of a preview path');
select is(public.bird_image_hash(
  'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg'), 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', 'reads the hash');
select is(public.bird_image_workspace('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/x.jpg'),
  null, 'rejects paths of another shape');

select pg_temp.act_as('a');
select ok(public.can_use_bird_image(
  'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg'), 'a member may use the photo');
select ok(not public.can_use_bird_image(
  'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg'), 'another Bestand is closed');
select ok(not public.can_use_bird_image('../aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg'), 'odd paths are closed');
select lives_ok($$ insert into storage.objects (bucket_id, name, owner_id)
  values ('bird-images', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg',
          '00000000-0000-0000-0000-00000000000a') $$,
  'a member uploads into the own Bestand');
select throws_ok($$ insert into storage.objects (bucket_id, name, owner_id)
  values ('bird-images', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg',
          '00000000-0000-0000-0000-00000000000a') $$,
  '42501', null, 'but not into another');
reset role;

-- Orphans: a referenced, a recently trashed, a long trashed and an unknown
-- photo, all older than a day.
insert into public.bird_images (workspace_id, id, bird, hash, deleted)
values ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'i1', 'b1', 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', null),
       ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'i2', 'b1', 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb',
        now() - interval '3 days'),
       ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'i3', 'b1', 'cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc',
        now() - interval '40 days');
insert into storage.objects (bucket_id, name, created_at) values
  ('bird-images', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/thumbs/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg',
   now() - interval '2 days'),
  ('bird-images', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb.jpg',
   now() - interval '2 days'),
  ('bird-images', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc.jpg',
   now() - interval '2 days'),
  ('bird-images', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/thumbs/cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc.jpg',
   now() - interval '2 days'),
  ('bird-images', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg',
   now() - interval '2 days');
update storage.objects set created_at = now() - interval '2 days'
where bucket_id = 'bird-images';

select is(public.queue_orphaned_bird_images(), 3,
  'queues the long trashed photo and the one no row of its Bestand uses');
select set_eq(
  $$ select path from public.storage_cleanup where bucket = 'bird-images' $$,
  array['aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc.jpg',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/thumbs/cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc.jpg',
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa.jpg'],
  'keeps referenced and recently trashed photos');

select public.storage_cleanup_done('bird-images',
  array['aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc.jpg']);
select is((select count(*)::int from public.storage_cleanup
  where bucket = 'bird-images'), 2, 'removed paths leave the queue');

select is((select count(*)::int from public.account_files(
  '00000000-0000-0000-0000-00000000000b') where bucket = 'bird-images'),
  1, 'deleting an account finds its photos');

-- A contact's photo is no orphan, one of a long trashed contact is.
delete from public.storage_cleanup;
insert into public.contacts (workspace_id, id, photo_hash, deleted)
values ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'c1', repeat('d', 64), null),
       ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'c2', repeat('e', 64),
        now() - interval '40 days');
insert into storage.objects (bucket_id, name, created_at)
select 'bird-images', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/' || repeat(c, 64)
  || '.jpg', now() - interval '2 days' from unnest(array['d', 'e']) c;
select public.queue_orphaned_bird_images();
select results_eq(
  $$ select path from public.storage_cleanup
     where path ~ '(d{64}|e{64})\.jpg$' $$,
  $$ values ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa/' || repeat('e', 64)
    || '.jpg') $$,
  'keeps the photo of a contact');

select * from finish();
rollback;
