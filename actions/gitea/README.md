# Gitea

Gitea 28 (rootless image): Git hosting, issues, pull requests, packages and Actions. Everything is in volumes, with SQLite unless you point it at PostgreSQL or MySQL.

## Use it

1. Set `GITEA_ADMIN_EMAIL`, the secret `GITEA_ADMIN_PASSWORD`, and `GITEA_DOMAIN` / `GITEA_ROOT_URL` to the address people will use.
2. Apply. The first administrator is created for you; sign in at the `url` output.
3. Clone over SSH with the `ssh` output (`ssh://git@<host>:<port>/<owner>/<repo>.git`). Add a runner with the `@pilo/gitea-runner` package.

## Settings

| Name                                   | Default                  | Meaning                          |
| -------------------------------------- | ------------------------ | -------------------------------- |
| `GITEA_ADMIN_USER`                     | `gitea_admin`            | First administrator              |
| `GITEA_ADMIN_EMAIL`                    | none                     | Required                         |
| `GITEA_ADMIN_PASSWORD`                 | none                     | Required secret                  |
| `GITEA_DOMAIN`                         | `localhost`              | Host name for clone URLs         |
| `GITEA_ROOT_URL`                       | `http://localhost:3000/` | Public URL                       |
| `GITEA_DB_TYPE`                        | `sqlite3`                | `sqlite3`, `postgres` or `mysql` |
| `GITEA_DB_HOST / NAME / USER / PASSWD` | none                     | External database settings       |
| `GITEA_HTTP_PORT`                      | `3000`                   | Host port, web                   |
| `GITEA_SSH_PORT`                       | `2222`                   | Host port, SSH                   |
| `GITEA_BIND`                           | `127.0.0.1`              | Listen address                   |

## Notes

- Set `GITEA_ROOT_URL` and `GITEA_DOMAIN` right at the start; they appear in every clone URL.
- Registration is closed; create users from the admin page.
- SQLite is fine for one person or a small team. Choose PostgreSQL for more, and create the database first (see `@pilo/postgres`).
- The Gitea secret key and tokens are generated once and live in the config volume. Back up both volumes together.
- Removing the Node keeps the volumes.
