#!/bin/sh
# Starts ClickHouse, waits until it answers a query, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "host=${CLICKHOUSE_BIND:-127.0.0.1}"
  echo "port=${CLICKHOUSE_PORT:-8123}"
} > "$PILO_OUTPUT"
