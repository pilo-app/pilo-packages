#!/bin/sh
# Starts Worker, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "replicas=${WORKER_REPLICAS:-1}"
} > "$PILO_OUTPUT"
