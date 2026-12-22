#!/bin/sh
# Starts pgAdmin, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "url=http://${PGADMIN_BIND:-127.0.0.1}:${PGADMIN_HTTP_PORT:-5050}"
  echo "user=$PGADMIN_DEFAULT_EMAIL"
} > "$PILO_OUTPUT"
