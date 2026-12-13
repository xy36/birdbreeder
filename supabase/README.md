# Supabase

Server side of Birdbreeder's optional sync (plan: `docs/plans/multi-device-sync/`,
chapter 04). Today it holds the prototype of the own sync from Phase 0
(package 0.2, B-15a): Bestände, their members, `birds` and `bird_images`, and
the RPCs `link_workspace`, `sync_push` and `sync_pull`.

## Local development

The Supabase CLI and Docker are needed. Only the database, auth and the API
are started; the sync needs nothing else:

```bash
supabase start -x realtime,studio,imgproxy,vector,logflare,supavisor,edge-runtime,mailpit,storage-api,postgres-meta
```

```bash
supabase db reset
```

```bash
supabase db lint --level warning --fail-on warning
```

```bash
supabase test db
```

`db reset` applies `migrations/` to a fresh database; `test db` runs the
pgTAP tests in `tests/`. CI runs lint and tests on every pull request.

## Rules for migrations

- Migrations only add. A mistake is fixed with a new migration, never by
  editing one that has been applied to `dev` or `prod`.
- Every table has row level security. Business tables are written only
  through the RPCs.
- Business columns mirror the Drift tables, with the types from chapter 03.
  They are nullable on the server because a push carries only the fields that
  changed.
- Keys never live in this folder. The local keys that `supabase start` prints
  are the public demo keys of the local stack.
