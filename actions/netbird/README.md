# NetBird

[NetBird](https://netbird.io), a self-hosted private network with its panel, sign-in and HTTPS.

## Use it

1. Point a domain at the Host. Open TCP ports 80 and 443 and UDP port 3478. Nothing else may use 80 and 443.
2. Add the package, set `NETBIRD_DOMAIN` and the three secrets.
3. Apply.
4. Open the `setup_url` output right away and make the first account: whoever opens it first owns the server.
5. Add users in the panel. Connect a device with `netbird up --management-url https://<your domain>`.

## People and devices

NetBird has users, groups and access rules between them, and can sign people in with an outside identity provider.

## Limits

- The package takes ports 80 and 443, so it cannot share a Host with another proxy on them.
- Connections that cannot go direct are relayed by this server.
- The database is SQLite: one server only.

## Data

Accounts, devices and the certificate live on volumes; removing the Node never deletes them. Keep `NETBIRD_STORE_KEY`
somewhere safe: without it the database cannot be read.
