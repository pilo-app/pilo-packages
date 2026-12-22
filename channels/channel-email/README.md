# Email

Sends notifications as email through any SMTP server.

## Use it

1. Get SMTP details from your mail provider (a transactional service or your own relay).
2. Install the package and set `SMTP_HOST`, `SMTP_FROM`, `SMTP_TO` and, if the server needs a sign-in, `SMTP_USER` and
   the `SMTP_PASSWORD` secret.
3. Run **Send test**, then pick the channel in a notification rule.

## Settings

| Name                   | Default    | Meaning                                                          |
| ---------------------- | ---------- | ---------------------------------------------------------------- |
| `SMTP_HOST`            | none       | Required. The SMTP server                                        |
| `SMTP_PORT`            | `587`      | 587 for STARTTLS, 465 for TLS, 25 for none                       |
| `SMTP_SECURITY`        | `starttls` | `starttls`, `tls` or `none`                                      |
| `SMTP_USER`            | empty      | Sign-in name; empty means no sign-in                             |
| `SMTP_FROM`            | none       | Required. The sender address                                     |
| `SMTP_TO`              | none       | Required. One or more recipients, comma-separated                |
| `SMTP_TIMEOUT_SECONDS` | `10`       | How long to wait for the server                                  |

## Security

With `starttls` the connection must upgrade to TLS or the message is not sent, so a password is never sent in the clear.
Use `none` only for a relay on a trusted network. The subject is `[SEVERITY] title`; the body has the text, a link to the
Board, the event type, the time and the resources involved.

## What is sent

Each notification carries its severity, title, body, a link back to the Board and the time it happened. A delivery
succeeds when the service answers with success; anything else fails and is reported to the router, which decides whether
to retry. Secrets are never printed or put on a command line.
