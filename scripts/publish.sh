#!/bin/sh
# Publishes every package to Pilo Hub as @pilo. A version that is already published is skipped: releases are immutable.
# Usage: scripts/publish.sh <pilo>
# Needs: HUB_URL, PILO_PUBLISH_TOKEN (a publisher token for @pilo), PILO_SIGNING_KEY (the key file's content), jq, curl.
set -eu
pilo="$1"
: "${HUB_URL:?HUB_URL is required}"
: "${PILO_PUBLISH_TOKEN:?PILO_PUBLISH_TOKEN is required}"
: "${PILO_SIGNING_KEY:?PILO_SIGNING_KEY is required}"
root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
(umask 077; printf '%s\n' "$PILO_SIGNING_KEY" > "$work/key")
failed=0

for dir in "$root"/actions/*/ "$root"/channels/*/ "$root"/steps/*/ "$root"/workflows/*/ "$root"/templates/*/; do
  [ -f "$dir/action.yaml" ] || [ -f "$dir/template.yaml" ] || continue
  name="$(basename "$dir")"
  "$pilo" pkg pack "$dir" "$work/$name.tgz" > /dev/null
  sig="$("$pilo" pkg sign "$work/key" "$work/$name.tgz")"
  # The token goes in through a config on stdin, so it does not appear in the process list.
  status="$(printf 'header = "Authorization: Bearer %s"\n' "$PILO_PUBLISH_TOKEN" | curl --silent --show-error \
    --config - --output "$work/response" --write-out '%{http_code}' --request POST \
    --header 'Content-Type: application/gzip' \
    --header "Pilo-Signature-Key-Id: $(printf '%s' "$sig" | jq -r .keyId)" \
    --header "Pilo-Signature: $(printf '%s' "$sig" | jq -r .sig)" \
    --data-binary "@$work/$name.tgz" "$HUB_URL/api/v1/publisher/publishers/pilo/releases")"
  case "$status" in
    201) echo "published @pilo/$name: $(jq -r '.version + " " + .status' "$work/response")" ;;
    409) if [ "$(jq -r .code "$work/response")" = "version_exists" ]; then echo "skipped @pilo/$name: already published"
         else echo "@pilo/$name: $(cat "$work/response")"; failed=1; fi ;;
    *) echo "@pilo/$name: HTTP $status: $(cat "$work/response")"; failed=1 ;;
  esac
done
exit "$failed"
