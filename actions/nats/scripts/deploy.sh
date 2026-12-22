#!/bin/sh
# Starts NATS, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${NATS_BIND:-127.0.0.1}"
  echo "port=${NATS_PORT:-4222}"
  echo "url=nats://${NATS_BIND:-127.0.0.1}:${NATS_PORT:-4222}"
  echo "user=${NATS_USER:-pilo}"
} > "$PILO_OUTPUT"
