#!/bin/sh
# Starts Redis, waits until it answers PING, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${REDIS_BIND:-127.0.0.1}"
  echo "port=${REDIS_PORT:-6379}"
} > "$PILO_OUTPUT"
