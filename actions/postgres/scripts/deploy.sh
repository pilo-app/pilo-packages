#!/bin/sh
# Starts PostgreSQL, waits until it accepts connections, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${POSTGRES_BIND:-127.0.0.1}"
  echo "port=${POSTGRES_PORT:-5432}"
  echo "database=${POSTGRES_DB:-app}"
  echo "user=${POSTGRES_USER:-postgres}"
} > "$PILO_OUTPUT"
