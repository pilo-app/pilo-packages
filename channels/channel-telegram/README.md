# Telegram

Sends notifications to a Telegram chat, group or channel through a bot.

## Use it

1. In Telegram, talk to **@BotFather**, create a bot, and copy its token.
2. Add the bot to the group or channel (a channel needs it as an administrator), or start a chat with it.
3. Install the package, set `TELEGRAM_CHAT_ID` and the `TELEGRAM_BOT_TOKEN` secret.
4. Run **Send test**, then pick the channel in a notification rule.

To find a chat ID, send the bot a message and open `https://api.telegram.org/bot<token>/getUpdates`. Groups and
channels have negative numbers; a public channel can also be written as `@channelname`.

## Settings

| Name                       | Default                    | Meaning                                |
| -------------------------- | -------------------------- | -------------------------------------- |
| `TELEGRAM_CHAT_ID`         | none                       | Required. The chat to send to          |
| `TELEGRAM_API_URL`         | `https://api.telegram.org` | Change only to use your own Bot API server |
| `TELEGRAM_TIMEOUT_SECONDS` | `10`                       | How long to wait for Telegram          |

Messages are plain text: `[SEVERITY] title`, the body, and the link. Text is cut at Telegram's limit of 4096 characters.

## What is sent

Each notification carries its severity, title, body, a link back to the Board and the time it happened. A delivery
succeeds when the service answers with success; anything else fails and is reported to the router, which decides whether
to retry. Secrets are never printed or put on a command line.
