#!/bin/sh
# Restores the dump named by BACKUP_FILE into the database. Existing objects in the dump are replaced.
set -eu
: "${BACKUP_FILE:?BACKUP_FILE is required}"
gunzip -c "$BACKUP_FILE" | docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T postgres \
  psql -v ON_ERROR_STOP=1 -U "${POSTGRES_USER:-postgres}" -d "${POSTGRES_DB:-app}"
