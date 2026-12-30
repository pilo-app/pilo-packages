#!/bin/sh
# Drops the database and restores it from the dump named by BACKUP_FILE.
set -eu
: "${BACKUP_FILE:?BACKUP_FILE is required}"
[ -s "$BACKUP_FILE" ] || { echo "$BACKUP_FILE is missing or empty" >&2; exit 1; }
user="${POSTGRES_USER:-postgres}"
db="${POSTGRES_DB:-app}"
run() { docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T timescaledb "$@"; }
sql() { run psql -v ON_ERROR_STOP=1 -q -U "$user" -d "$1" -c "$2" > /dev/null; }
# Reading the table of contents fails on a file that is not a dump, before anything is dropped.
run pg_restore --list < "$BACKUP_FILE" > /dev/null
sql template1 "DROP DATABASE IF EXISTS \"$db\" WITH (FORCE)"
sql template1 "CREATE DATABASE \"$db\""
sql "$db" "CREATE EXTENSION IF NOT EXISTS timescaledb"
sql "$db" "SELECT timescaledb_pre_restore()"
status=0
run pg_restore -U "$user" -d "$db" --exit-on-error < "$BACKUP_FILE" || status=$?
sql "$db" "SELECT timescaledb_post_restore()"
exit "$status"
