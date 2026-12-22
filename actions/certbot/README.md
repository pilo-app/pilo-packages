# Certbot

Gets a TLS certificate from Let's Encrypt (or another ACME service) and writes it to a directory on the Host. It is a job: it runs, then exits. It does not serve anything and does not run in the background.

## Use it

1. Point the domain's DNS at this Host and make sure port 80 is free and reachable from the internet (standalone), or that your web server serves `/.well-known/acme-challenge/` from `CERTBOT_WEBROOT` (webroot), or choose `dns-cloudflare` with the secret `CLOUDFLARE_API_TOKEN`.
2. Set `CERTBOT_DOMAINS`, `CERTBOT_EMAIL` and `CERTBOT_DIR`. **Try `CERTBOT_STAGING=true` first**; Let's Encrypt limits real failures to five an hour.
3. Apply. The `certificate` and `key` outputs are the files to give your web server. Run the `renew` operator on a schedule (for example with `@pilo/cron`, twice a day); it only renews certificates close to expiry.

## Settings

| Name                   | Default       | Meaning                                      |
| ---------------------- | ------------- | -------------------------------------------- |
| `CERTBOT_DOMAINS`      | none          | Required. Comma separated names              |
| `CERTBOT_EMAIL`        | none          | Required. ACME account contact               |
| `CERTBOT_DIR`          | none          | Required. Certificates directory on the Host |
| `CERTBOT_CHALLENGE`    | `standalone`  | `standalone`, `webroot` or `dns-cloudflare`  |
| `CERTBOT_HTTP_PORT`    | `80`          | Standalone challenge port                    |
| `CERTBOT_WEBROOT`      | none          | Directory for the webroot challenge          |
| `CERTBOT_STAGING`      | `false`       | Use the test service                         |
| `CERTBOT_SERVER`       | Let's Encrypt | Another ACME directory                       |
| `CERTBOT_CA_BUNDLE`    | none          | CA file for a private ACME server            |
| `CLOUDFLARE_API_TOKEN` | none          | Secret, for `dns-cloudflare`                 |

## Notes

- The standalone challenge needs port 80 free on the Host: stop or reconfigure a web server that holds it, or use `webroot`.
- Applying again does not request a new certificate while the existing one is not close to expiry (`--keep-until-expiring`), so it is safe to repeat.
- Certificates are renewed in place; reload your web server after `renew` so it picks up the new files.
- `dns-cloudflare` writes the token to `pilo/cloudflare.ini` (mode 600) inside the certificate directory, which `renew` needs. Keep that directory private.
- Real issuance needs a public domain and cannot be tried offline; staging proves the whole path without using the production limits.
