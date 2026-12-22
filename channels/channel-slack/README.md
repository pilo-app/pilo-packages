# Slack

Posts notifications to a Slack channel through an incoming webhook.

## Use it

1. In Slack, create an app, turn on **Incoming Webhooks**, add a webhook to the channel you want, and copy its URL.
2. Install the package and set the `SLACK_WEBHOOK_URL` secret.
3. Run **Send test**, then pick the channel in a notification rule.

The webhook decides the channel. Slack does not let a message choose another channel, name or icon, so create one webhook
per channel.

## Settings

| Name                    | Default | Meaning                                       |
| ----------------------- | ------- | --------------------------------------------- |
| `SLACK_TIMEOUT_SECONDS` | `10`    | How long to wait for Slack                    |

Messages show the severity as an emoji, the title in bold, the body, and an **Open in Pilo** link. Text from events is
escaped, so `<` and `&` in an error message appear as written.

## What is sent

Each notification carries its severity, title, body, a link back to the Board and the time it happened. A delivery
succeeds when the service answers with success; anything else fails and is reported to the router, which decides whether
to retry. Secrets are never printed or put on a command line.
