#!/bin/sh
# Writes the pipeline, starts Logstash and waits until it is ready.
set -eu
cat > logstash.conf <<'PIPELINE'
input {
  beats { port => 5044 }
  tcp {
    port => 5000
    codec => json_lines
  }
}
output {
  elasticsearch {
    hosts => ["${ELASTICSEARCH_URL}"]
    user => "elastic"
    password => "${ELASTIC_PASSWORD}"
  }
}
PIPELINE
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans --force-recreate
{
  echo "beats=${LOGSTASH_BIND:-127.0.0.1}:${LOGSTASH_BEATS_PORT:-5044}"
  echo "json=${LOGSTASH_BIND:-127.0.0.1}:${LOGSTASH_JSON_PORT:-5000}"
} > "$PILO_OUTPUT"
