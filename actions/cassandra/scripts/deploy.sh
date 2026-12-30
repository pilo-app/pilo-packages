#!/bin/sh
# Starts Cassandra, replaces the default account with yours, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T cassandra sh -s < scripts/account.sh
{
  echo "host=${CASSANDRA_BIND:-127.0.0.1}"
  echo "port=${CASSANDRA_PORT:-9042}"
} > "$PILO_OUTPUT"
