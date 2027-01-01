#!/bin/sh
# Starts the exporter and waits until it answers.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans --force-recreate
echo "url=http://${NODE_EXPORTER_BIND:-127.0.0.1}:${NODE_EXPORTER_PORT:-9100}/metrics" > "$PILO_OUTPUT"
