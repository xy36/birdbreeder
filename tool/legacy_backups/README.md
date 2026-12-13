# Backups of earlier releases

`test/fixtures/backups/` holds backups written by the real code of earlier
releases, so `test/backup/legacy_backups_test.dart` can check that this
version restores them with every record (B-19a, roadmap package 1.11).

| File | Release | Backup format | Database schema |
|---|---|---|---|
| `v1_13.bbb.zip` | v1.13.0 | 2 | 5 |
| `v1_18.bbb.zip` | v1.18.0 | 2 | 8 |

The data is made up: v1.13 gets a small hand-made flock with a pedigree, a
sale, a brood, an egg, a booking and a photo; v1.18 gets that release's demo
data plus three photos. No real user data is in these files.

## Making them again

The scripts here run only inside a checkout of the matching tag, because
they use that release's own repositories and `BackupService`. This
repository's analysis skips this folder.

```bash
git worktree add ../bb113 v1.13.0
```

```bash
mkdir -p ../bb113/test/legacy && cp tool/legacy_backups/make_v1_13_backup_test.dart ../bb113/test/legacy/
```

```bash
cd ../bb113 && flutter pub get && BACKUP_OUT=$OLDPWD/test/fixtures/backups/v1_13.bbb.zip flutter test test/legacy/make_v1_13_backup_test.dart
```

For v1.18 do the same with `v1.18.0` and `make_v1_18_backup_test.dart`.
The release's own Flutter version is not needed: both build with the one in
`.fvmrc`.

## Real backups

A real backup from a user goes through `tool/anonymize_backup.dart` first and
is added here only with the user's consent.
