#!/bin/sh
# Starts InfluxDB, waits until it answers with the admin token, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "host=${INFLUXDB_BIND:-127.0.0.1}"
  echo "port=${INFLUXDB_PORT:-8181}"
} > "$PILO_OUTPUT"
