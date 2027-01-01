#!/bin/sh
# Starts PostgreSQL, waits until it accepts connections, and reports where it listens.
set -eu
version="${POSTGRES_VERSION:-19}"
case "$version" in
  15) export POSTGRES_IMAGE="postgres:15-alpine@sha256:9b8a3e9df409af98166c2faa940273f65a7a09fe4d5639c12027106aaaf3f8c1" ;;
  16) export POSTGRES_IMAGE="postgres:16-alpine@sha256:e7642ac3e515e24afb33f63eb6a21f3326e4c0ae6110129f5ef206ee48502c93" ;;
  17) export POSTGRES_IMAGE="postgres:17-alpine@sha256:84962f84a57fd2e6333de040999ad81cb6497e10bbf428579955fec06c5db325" ;;
  18) export POSTGRES_IMAGE="postgres:18-alpine@sha256:8b91ad9fee480dd9c050dd82285299bd6922db2a7cf19afb00fdb936ec561ce5" ;;
  19) export POSTGRES_IMAGE="postgres:19.0-alpine@sha256:6b82e2d3451fb17269ec8993e3aaad8e02f8d729c8c207a0a3cb83a3e938b6b8" ;;
  *) echo "POSTGRES_VERSION must be one of 15, 16, 17, 18, 19" >&2; exit 1 ;;
esac
# A new major version cannot read the data of another one, and starting it would show an empty database.
found="$(docker compose -p "$PILO_PROJECT" -f compose.yaml run --rm -T --no-deps --entrypoint sh postgres \
  -c 'cd /var/lib/postgresql && for f in */docker/PG_VERSION; do [ -f "$f" ] && echo "${f%%/*}"; done; true')"
if [ -n "$found" ] && ! printf '%s\n' "$found" | grep -qx "$version"; then
  echo "the volume holds PostgreSQL $(echo $found), not $version: back up, and restore into a new Node" >&2
  exit 1
fi
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${POSTGRES_BIND:-127.0.0.1}"
  echo "port=${POSTGRES_PORT:-5432}"
  echo "database=${POSTGRES_DB:-app}"
  echo "user=${POSTGRES_USER:-postgres}"
} > "$PILO_OUTPUT"
