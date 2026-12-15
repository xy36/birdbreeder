-- Package 4.8: requests from apps below the minimum version are refused.
begin;
create extension if not exists pgtap with schema extensions;
select plan(10);

select ok(public.version_below('1.19.9', '1.20.0'), 'a lower version is below');
select ok(public.version_below('1.9.0', '1.20.0'),
  'versions compare by number, not by text');
select ok(not public.version_below('1.20.0', '1.20.0'),
  'the minimum itself is allowed');
select ok(not public.version_below('1.20.0+31', '1.20.0'),
  'a build suffix is ignored');
select ok(not public.version_below('banana', '1.20.0'),
  'a version that does not parse is let through');

create function pg_temp.request(version text, platform text)
returns void language sql as $$
  select set_config('request.headers', json_build_object(
    'x-birdbreeder-version', version,
    'x-birdbreeder-platform', platform)::text, true);
$$;

insert into public.app_config (key, value) values
  ('min_version', '{"android": "1.20.0", "web": "1.21.0"}');

select pg_temp.request('1.19.0', 'android');
select throws_ok($$ select public.check_client_version() $$, 'PT426',
  'app version too old', 'an old Android app is refused');
select pg_temp.request('1.20.0', 'web');
select throws_ok($$ select public.check_client_version() $$, 'PT426',
  'app version too old', 'each platform has its own minimum');
select pg_temp.request('1.20.0', 'android');
select lives_ok($$ select public.check_client_version() $$,
  'a current app passes');
select pg_temp.request('1.0.0', 'ios');
select lives_ok($$ select public.check_client_version() $$,
  'a platform without a minimum passes');
select set_config('request.headers', '{}', true);
select lives_ok($$ select public.check_client_version() $$,
  'requests without the headers pass');

select * from finish();
rollback;
