#!/bin/sh
# Sends one notification to Slack. The router writes the payload (schema/send.json) as JSON on stdin.
set -eu
: "${SLACK_WEBHOOK_URL:?SLACK_WEBHOOK_URL is required}"
payload="$(cat)"
timeout="${SLACK_TIMEOUT_SECONDS:-10}"

# Quotes and backslashes in a value must be escaped inside a curl config.
esc() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

# Slack treats & < > as markup, so they are escaped in text that comes from events.
body="$(printf '%s' "$payload" | jq -c '
  def esc: gsub("&";"&amp;") | gsub("<";"&lt;") | gsub(">";"&gt;");
  def icon: if .severity == "critical" then ":rotating_light:" elif .severity == "warning" then ":warning:" else ":information_source:" end;
  def link: if (.deep_link // "" | test("^https?://")) then "\n<" + .deep_link + "|Open in Pilo>" else "" end;
  {text: (icon + " *" + (.title | esc) + "*\n" + (.body | esc) + link)}')"

printf 'url = "%s"\n' "$(esc "$SLACK_WEBHOOK_URL")" | curl --silent --show-error --fail --max-time "$timeout" \
  --request POST --header 'Content-Type: application/json' --data-binary "$body" --output /dev/null --config -
