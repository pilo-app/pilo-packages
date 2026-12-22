# Webhook

Sends each notification to an HTTP endpoint as a JSON `POST`. Use it for anything Pilo has no channel for.

## Use it

1. Install the package and set the `WEBHOOK_URL` secret.
2. Optionally set `WEBHOOK_SECRET` so the receiver can check who sent a request.
3. Run **Send test**, then pick the channel in a notification rule.

## What is sent

```json
{
  "event_type": "deploy.failed",
  "severity": "critical",
  "title": "Deploy failed: api",
  "body": "The health check did not pass.",
  "deep_link": "https://pilo.example.com/...",
  "resource_refs": { "environment": "production" },
  "occurred_at": "2026-12-22T10:00:00Z"
}
```

`dedupe_key` and `extras` appear when the event has them. A delivery succeeds on any `2xx` answer.

## Check the signature

With `WEBHOOK_SECRET` set, every request has `X-Pilo-Signature: sha256=<hex>`: the HMAC-SHA256 of the raw request body,
keyed with the secret. Compute it on the receiving side and compare in constant time.

## Notes

- The URL is a secret and is never printed or put on a command line.
- Requests have a timeout (`WEBHOOK_TIMEOUT_SECONDS`, 10 by default). Retries are the router's job.
