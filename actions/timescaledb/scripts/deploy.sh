#!/bin/sh
# Starts TimescaleDB, waits until it accepts connections, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "host=${POSTGRES_BIND:-127.0.0.1}"
  echo "port=${POSTGRES_PORT:-5432}"
} > "$PILO_OUTPUT"
