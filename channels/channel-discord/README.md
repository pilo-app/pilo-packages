# Discord

Posts notifications to a Discord channel through a webhook, as embeds coloured by severity: blue for info, orange for
warning, red for critical.

## Use it

1. In Discord, open the channel's **Integrations** settings, create a webhook, and copy its URL.
2. Install the package and set the `DISCORD_WEBHOOK_URL` secret.
3. Run **Send test**, then pick the channel in a notification rule.

## Settings

| Name                      | Default | Meaning                       |
| ------------------------- | ------- | ----------------------------- |
| `DISCORD_TIMEOUT_SECONDS` | `10`    | How long to wait for Discord  |

The title is the embed title and links to the Board, the body is the description, and the event type is in the footer.
Long text is cut to Discord's limits (256 characters for the title, 4096 for the description). Mentions such as
`@everyone` in event text are shown but never ping anyone.

## What is sent

Each notification carries its severity, title, body, a link back to the Board and the time it happened. A delivery
succeeds when the service answers with success; anything else fails and is reported to the router, which decides whether
to retry. Secrets are never printed or put on a command line.
