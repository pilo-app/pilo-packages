#!/bin/sh
# Sends one notification to Telegram. The router writes the payload (schema/send.json) as JSON on stdin.
set -eu
: "${TELEGRAM_BOT_TOKEN:?TELEGRAM_BOT_TOKEN is required}"
: "${TELEGRAM_CHAT_ID:?TELEGRAM_CHAT_ID is required}"
payload="$(cat)"
api="${TELEGRAM_API_URL:-https://api.telegram.org}"
timeout="${TELEGRAM_TIMEOUT_SECONDS:-10}"

# Quotes and backslashes in a value must be escaped inside a curl config.
esc() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

# sendMessage takes 1 to 4096 characters of text. Plain text, so nothing in an event can break formatting.
body="$(printf '%s' "$payload" | jq -c --arg chat "$TELEGRAM_CHAT_ID" '
  def tag: if .severity == "critical" then "CRITICAL" elif .severity == "warning" then "WARNING" else "INFO" end;
  def link: if (.deep_link // "" | test("^https?://")) then "\n\n" + .deep_link else "" end;
  {chat_id: $chat, disable_web_page_preview: true, text: (("[" + tag + "] " + .title + "\n\n" + .body + link)[0:4096])}')"

# The token is part of the address, so the address goes in through a config on stdin.
printf 'url = "%s/bot%s/sendMessage"\n' "$(esc "$api")" "$(esc "$TELEGRAM_BOT_TOKEN")" | curl --silent --show-error --fail \
  --max-time "$timeout" --request POST --header 'Content-Type: application/json' --data-binary "$body" \
  --output /dev/null --config -
