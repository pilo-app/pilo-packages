#!/bin/sh
# Starts Prometheus, waits until it is ready, and reports where it listens.
set -eu
{
  echo "global:"
  echo "  scrape_interval: 15s"
  echo "scrape_configs:"
  echo "  - job_name: prometheus"
  echo "    static_configs:"
  echo "      - targets: [\"localhost:9090\"]"
  if [ -n "${PROMETHEUS_TARGETS:-}" ]; then
    echo "  - job_name: targets"
    echo "    static_configs:"
    echo "      - targets:"
    old_ifs="$IFS"; IFS=','
    for target in $PROMETHEUS_TARGETS; do
      target="$(printf '%s' "$target" | tr -d '[:space:]"')"
      [ -n "$target" ] && echo "          - \"$target\""
    done
    IFS="$old_ifs"
  fi
} > prometheus.yml
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "url=http://${PROMETHEUS_BIND:-127.0.0.1}:${PROMETHEUS_PORT:-9090}"
} > "$PILO_OUTPUT"
