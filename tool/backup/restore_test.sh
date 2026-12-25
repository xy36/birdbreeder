#!/usr/bin/env bash
# Proves that a backup of a Supabase project can be put back (B-57).
#
#   tool/backup/restore_test.sh
#
# Backs the project up, adds a marker account, restores the backup into the
# same project and compares every table and file with the state before. The
# marker has to be gone and everything else unchanged.
#
# Nobody may use the project meanwhile: what is written between backup and
# restore is lost, and any other change makes the comparison fail.
#
# The backup is encrypted with a key that exists only during the test and
# lies in a folder of its own (restore-test/), which is emptied at the end.
# So the real private key stays offline and the real backups are untouched.
#
# Environment: that of server_backup.sh and server_restore.sh.
set -euo pipefail

: "${DATABASE_URL:?set DATABASE_URL}"
: "${BACKUP_BUCKET:?set BACKUP_BUCKET}"
: "${BACKUP_S3_ENDPOINT:?set BACKUP_S3_ENDPOINT}"
here=$(cd "$(dirname "$0")" && pwd)
marker=00000000-0000-4000-8000-00000000feed
folder="s3://$BACKUP_BUCKET/restore-test/"
work=$(mktemp -d)

# The logs of a public repository are public: no row content in errors.
printf '\\set VERBOSITY terse\n\\set SHOW_CONTEXT never\n' > "$work/psqlrc"
export PSQLRC="$work/psqlrc"

s3() { aws s3 "$@" --endpoint-url "$BACKUP_S3_ENDPOINT"; }
sql() { psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -qAt "$@"; }

clean_up() {
  sql -c "DELETE FROM auth.users WHERE id = '$marker'" || true
  s3 rm --recursive --only-show-errors "$folder" || true
  rm -rf "$work"
}
trap clean_up EXIT

# One line per table, sequence and bucket: name, count and checksum.
fingerprint() {
  sql <<'SQL'
SELECT format(
  'SELECT %L, count(*), md5(coalesce(string_agg(md5(t::text), '''' '
  'ORDER BY md5(t::text)), '''')) FROM %I.%I t;',
  schemaname || '.' || tablename, schemaname, tablename)
FROM pg_tables
WHERE schemaname IN ('auth', 'public')
  AND (schemaname, tablename) NOT IN
    (('auth', 'audit_log_entries'), ('public', 'rate_limits'))
  AND has_table_privilege(format('%I.%I', schemaname, tablename), 'SELECT')
ORDER BY 1
\gexec
SELECT schemaname || '.' || sequencename, last_value FROM pg_sequences
WHERE schemaname = 'public' ORDER BY 1;
SELECT 'files in ' || bucket_id, count(*),
  md5(string_agg(name || (metadata ->> 'size'), '' ORDER BY name))
FROM storage.objects GROUP BY 1 ORDER BY 1;
SQL
}

age-keygen -o "$work/key" 2> /dev/null
age-keygen -y "$work/key" > "$work/recipients"

echo "1. Back up"
started=$(sql -c "SELECT now()")
fingerprint > "$work/before"
RECIPIENTS="$work/recipients" KEEP=1 "$here/server_backup.sh" restore-test
archive=$(s3 ls "$folder" | awk '$4 ~ /\.tar\.gz\.age$/ { print $4 }' \
  | sort | tail -1)
s3 cp --only-show-errors "$folder$archive" "$work/archive"
# Stops here, before anything is replaced, if somebody uses the project.
fingerprint > "$work/during"
if ! cmp -s "$work/before" "$work/during"; then
  echo "The project changed during the backup, nothing was restored:" >&2
  diff "$work/before" "$work/during" | grep '^[<>]' | cut -d'|' -f1,2 >&2
  exit 1
fi

echo "2. Add a marker account"
sql --single-transaction -c "SET session_replication_role = replica" \
  -c "INSERT INTO auth.users (id, email)
      VALUES ('$marker', 'restore-test@example.invalid')"

echo "3. Restore"
"$here/server_restore.sh" "$work/archive" "$work/key"

echo "4. Compare"
fingerprint > "$work/after"
if ! cmp -s "$work/before" "$work/after"; then
  echo "The restored project differs:" >&2
  diff "$work/before" "$work/after" | grep '^[<>]' | cut -d'|' -f1,2 >&2
  exit 1
fi
files=$(sql -c "SELECT count(*) FROM storage.objects")
uploaded=$(sql -c "SELECT count(*) FROM storage.objects
  WHERE updated_at > '$started'")
if [ "$files" != "$uploaded" ]; then
  echo "Only $uploaded of $files files were uploaded again." >&2
  exit 1
fi
rows=$(grep -E '^(auth|public)\..*\|.*\|' "$work/after" \
  | awk -F'|' '{ sum += $2 } END { print sum }')
echo "Restore test passed: $rows rows and $files files are back as before."
