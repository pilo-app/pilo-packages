#!/bin/sh
# Starts Memcached, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${MEMCACHED_BIND:-127.0.0.1}"
  echo "port=${MEMCACHED_PORT:-11211}"
} > "$PILO_OUTPUT"
