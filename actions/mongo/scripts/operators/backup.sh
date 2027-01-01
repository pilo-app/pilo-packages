#!/bin/sh
# Writes a compressed archive of every database to BACKUP_DIR (default ./backups) and prints its path.
set -eu
dir="${BACKUP_DIR:-./backups}"
mkdir -p "$dir"
file="$dir/mongo-$(date -u +%Y%m%dT%H%M%SZ).archive.gz"
trap 'rm -f "$file.part"' EXIT
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T mongo sh -c \
  'exec mongodump --quiet -u "$MONGO_INITDB_ROOT_USERNAME" -p "$MONGO_INITDB_ROOT_PASSWORD" --authenticationDatabase admin --archive --gzip' > "$file.part"
mv "$file.part" "$file"
echo "$file"
