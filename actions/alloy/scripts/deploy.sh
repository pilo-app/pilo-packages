#!/bin/sh
# Writes Alloy's configuration and starts it.
set -eu
cat > config.alloy <<CONFIG
discovery.docker "host" {
  host = "unix:///var/run/docker.sock"
}

discovery.relabel "containers" {
  targets = discovery.docker.host.targets

  rule {
    source_labels = ["__meta_docker_container_name"]
    regex         = "/(.*)"
    target_label  = "container"
  }

  rule {
    source_labels = ["__meta_docker_container_label_com_docker_compose_project"]
    target_label  = "project"
  }
}

loki.source.docker "containers" {
  host       = "unix:///var/run/docker.sock"
  targets    = discovery.relabel.containers.output
  forward_to = [loki.write.default.receiver]
}

loki.write "default" {
  endpoint {
    url = "${ALLOY_LOKI_URL:-http://loki:3100}/loki/api/v1/push"
  }
}
CONFIG
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans --force-recreate
echo "loki=${ALLOY_LOKI_URL:-http://loki:3100}" > "$PILO_OUTPUT"
