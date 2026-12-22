#!/bin/sh
# Restores the dump named by BACKUP_FILE into the database.
set -eu
: "${BACKUP_FILE:?BACKUP_FILE is required}"
gunzip -c "$BACKUP_FILE" | docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T mysql sh -c \
  'exec mysql -uroot -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE"'
