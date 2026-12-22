#!/bin/sh
# Writes the runner config, starts the runner and waits until it has registered.
set -eu
cat > config.yaml <<YAML
log:
  level: info
runner:
  file: /data/.runner
  capacity: 1
  timeout: 3h
container:
  network: ""
  privileged: false
YAML
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --remove-orphans
i=0
until docker compose -p "$PILO_PROJECT" exec -T runner test -s /data/.runner 2>/dev/null; do
  i=$((i + 1))
  if [ "$i" -gt 30 ]; then
    echo "the runner did not register with Gitea" >&2
    docker compose -p "$PILO_PROJECT" logs --tail 20 >&2
    exit 1
  fi
  sleep 2
done
{
  echo "name=${GITEA_RUNNER_NAME:-pilo-runner}"
} > "$PILO_OUTPUT"
