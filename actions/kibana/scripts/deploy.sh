#!/bin/sh
# Gives Elasticsearch's kibana_system user its password, then starts Kibana and waits until it is ready.
set -eu
: "${ELASTIC_PASSWORD:?ELASTIC_PASSWORD is required}"
: "${KIBANA_PASSWORD:?KIBANA_PASSWORD is required}"
es="${KIBANA_ELASTICSEARCH_URL:-http://elasticsearch:9200}"
case "$KIBANA_PASSWORD" in *\"*|*\\*) echo "KIBANA_PASSWORD must not hold a quote or a backslash" >&2; exit 1 ;; esac
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --remove-orphans --force-recreate
# The passwords go in on stdin, so they are not in any process list.
printf 'user = "elastic:%s"\ndata = "{\\"password\\":\\"%s\\"}"\n' "$ELASTIC_PASSWORD" "$KIBANA_PASSWORD" |
  docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T kibana \
    curl -fsS --retry 60 --retry-delay 3 --retry-all-errors -K - -H 'Content-Type: application/json' \
    -o /dev/null "$es/_security/user/kibana_system/_password"
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 900
echo "url=${KIBANA_URL:-http://localhost:5601}" > "$PILO_OUTPUT"
