#!/bin/sh
# Restores the archive named by BACKUP_FILE. Existing documents with the same _id are replaced.
set -eu
: "${BACKUP_FILE:?BACKUP_FILE is required}"
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T mongo sh -c \
  'exec mongorestore --quiet -u "$MONGO_INITDB_ROOT_USERNAME" -p "$MONGO_INITDB_ROOT_PASSWORD" --authenticationDatabase admin --archive --gzip --drop' < "$BACKUP_FILE"
