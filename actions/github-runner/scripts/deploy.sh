#!/bin/sh
# Starts the runner, which registers on its first start, and waits until it listens for jobs.
set -eu
cat > entry.sh <<'ENTRY'
set -eu
cd /home/runner
if [ -f /state/.runner ]; then
  cp /state/.runner /state/.credentials /state/.credentials_rsaparams .
else
  ./config.sh --unattended --replace --url "$GITHUB_URL" --token "$GITHUB_RUNNER_TOKEN" \
    --name "$GITHUB_RUNNER_NAME" --labels "$GITHUB_RUNNER_LABELS"
  cp .runner .credentials .credentials_rsaparams /state/
fi
exec ./run.sh
ENTRY
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --remove-orphans --force-recreate
i=0
until docker compose -p "$PILO_PROJECT" -f compose.yaml logs runner 2>/dev/null | grep -q "Listening for Jobs"; do
  i=$((i + 1))
  if [ "$i" -gt 60 ]; then
    echo "the runner did not connect to GitHub" >&2
    docker compose -p "$PILO_PROJECT" -f compose.yaml logs --tail 20 >&2
    exit 1
  fi
  sleep 2
done
echo "name=${GITHUB_RUNNER_NAME:-pilo-runner}" > "$PILO_OUTPUT"
