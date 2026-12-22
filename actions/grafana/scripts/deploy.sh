#!/bin/sh
# Starts Grafana, waits until it is ready, and reports where it listens.
set -eu
mkdir -p provisioning/datasources
rm -f provisioning/datasources/prometheus.yaml
if [ -n "${GRAFANA_PROMETHEUS_URL:-}" ]; then
  cat > provisioning/datasources/prometheus.yaml <<YAML
apiVersion: 1
datasources:
  - name: Prometheus
    type: prometheus
    access: proxy
    url: ${GRAFANA_PROMETHEUS_URL}
    isDefault: true
YAML
fi
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "url=${GRAFANA_ROOT_URL:-http://${GRAFANA_BIND:-127.0.0.1}:${GRAFANA_PORT:-3000}}"
  echo "user=${GF_SECURITY_ADMIN_USER:-admin}"
} > "$PILO_OUTPUT"
