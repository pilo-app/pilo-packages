#!/bin/sh
# Starts the runner, which registers on its first start, and waits until GitLab accepts it.
set -eu
cat > entry.sh <<'ENTRY'
set -eu
if ! grep -q '\[\[runners\]\]' /etc/gitlab-runner/config.toml 2>/dev/null; then
  gitlab-runner register --non-interactive --executor docker
fi
exec gitlab-runner run
ENTRY
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --remove-orphans --force-recreate
i=0
until docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T runner gitlab-runner verify >/dev/null 2>&1 &&
  docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T runner grep -q 'runners' /etc/gitlab-runner/config.toml; do
  i=$((i + 1))
  if [ "$i" -gt 45 ]; then
    echo "the runner did not register with GitLab" >&2
    docker compose -p "$PILO_PROJECT" -f compose.yaml logs --tail 20 >&2
    exit 1
  fi
  sleep 2
done
echo "name=${GITLAB_RUNNER_NAME:-pilo-runner}" > "$PILO_OUTPUT"
