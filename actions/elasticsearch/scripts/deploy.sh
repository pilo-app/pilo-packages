#!/bin/sh
# Starts Elasticsearch, waits until the cluster answers, and reports its address.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "url=http://${ELASTICSEARCH_BIND:-127.0.0.1}:${ELASTICSEARCH_PORT:-9200}"
} > "$PILO_OUTPUT"
