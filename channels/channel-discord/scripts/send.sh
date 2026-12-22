#!/bin/sh
# Sends one notification to Discord. The router writes the payload (schema/send.json) as JSON on stdin.
set -eu
: "${DISCORD_WEBHOOK_URL:?DISCORD_WEBHOOK_URL is required}"
payload="$(cat)"
timeout="${DISCORD_TIMEOUT_SECONDS:-10}"

# Quotes and backslashes in a value must be escaped inside a curl config.
esc() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

# Embed limits: title 256 characters, description 4096. Mentions in event text never ping anyone.
body="$(printf '%s' "$payload" | jq -c '
  def color: if .severity == "critical" then 15158332 elif .severity == "warning" then 16753920 else 3447003 end;
  {
    allowed_mentions: {parse: []},
    embeds: [{
      title: (.title[0:256]),
      description: (.body[0:4096]),
      color: color,
      timestamp: .occurred_at,
      footer: {text: .event_type[0:2048]}
    } + (if (.deep_link // "" | test("^https?://")) then {url: .deep_link} else {} end)]
  }')"

printf 'url = "%s"\n' "$(esc "$DISCORD_WEBHOOK_URL")" | curl --silent --show-error --fail --max-time "$timeout" \
  --request POST --header 'Content-Type: application/json' --data-binary "$body" --output /dev/null --config -
