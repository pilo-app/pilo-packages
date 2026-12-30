#!/bin/sh
# Starts OpenSearch, waits until the cluster answers, and reports its address.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "url=https://${OPENSEARCH_BIND:-127.0.0.1}:${OPENSEARCH_PORT:-9200}"
} > "$PILO_OUTPUT"
