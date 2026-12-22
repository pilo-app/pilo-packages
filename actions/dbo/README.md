# DBO Studio

DBO Studio is a web client for PostgreSQL, MySQL, MongoDB, Redis, SQL Server, ClickHouse and others. Its own data (saved connections, queries, users) lives in a volume.

## Use it

1. Set `DBO_PUBLIC_URL` to the address people will open, `DBO_ADMIN_EMAIL`, and the secret `DBO_ADMIN_PASSWORD`.
2. Apply, open the `url` output and sign in. DBO asks for a new password.
3. Add a connection. For a database on this Host use `host.docker.internal`.

## Settings

| Name                 | Default                 | Meaning                                                 |
| -------------------- | ----------------------- | ------------------------------------------------------- |
| `DBO_ADMIN_EMAIL`    | none                    | Required. First administrator                           |
| `DBO_ADMIN_PASSWORD` | none                    | Required secret. 8-40 characters, a letter and a number |
| `DBO_PUBLIC_URL`     | `http://localhost:9000` | Public address; also the allowed origin                 |
| `DBO_PORT`           | `9000`                  | Host port                                               |
| `DBO_BIND`           | `127.0.0.1`             | Listen address                                          |

## Notes

- Sign-in is always on (`APP_AUTH_MODE=local`). Without it anyone who reaches the port gets an administrator session and the saved database passwords.
- DBO is marked by its authors as under active development. Check its release notes before upgrading, and back up the volume (`dbo.db` and `app_secret.key`) first.
- The seed administrator is created on first start only; later changes to these values are ignored.
- Put a TLS proxy in front before it leaves the Host. DBO keeps connection passwords, encrypted with the key in the same volume.
- Removing the Node keeps the volume.
