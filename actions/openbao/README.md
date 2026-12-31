# OpenBao

OpenBao keeps the secrets of your services in one place, decides who may read each, and records every reading. It is the
open source fork of HashiCorp Vault and speaks the same API.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set two secrets: `BAO_SEAL_KEY`, from `openssl rand -hex 32`, and `BAO_ADMIN_PASSWORD`. Keep a copy of the seal key
   outside this Host.
3. Apply. OpenBao sets itself up, and the Node is ready when it is unsealed.
4. Open the `url` output and sign in with the method **Username**, as `admin`. Secrets go under `secret/`.

## Use its secrets in Pilo

The package creates a role named `pilo` that can read everything under `secret/` and change nothing.

1. In OpenBao, open the console at the top of the page and run `write -f auth/approle/role/pilo/secret-id`. Copy the
   `secret_id`.
2. In Pilo, open **Variables → Secret managers → Connect a manager** and choose **OpenBao**. Enter the address, `pilo` as
   the Role ID, and the Secret ID.

Pilo must be able to open that address. Pilo Cloud needs an `https` address on the internet. To let Pilo read less, edit
the policy `pilo` in OpenBao.

## After a restart

OpenBao starts sealed: it cannot read its own data until it gets the seal key. This package gives it the key on every
start, so it opens by itself after a restart or a reboot.

That means whoever controls Docker on the Host, or can read `BAO_SEAL_KEY`, can open the data. If the key is lost, the
data and every backup are lost with it. Do not change the key after the first start: OpenBao would not open.

## Settings

| Name             | Default                 | Meaning                                                |
| ---------------- | ----------------------- | ------------------------------------------------------ |
| `BAO_PORT`       | `8200`                  | Host port                                              |
| `BAO_BIND`       | `127.0.0.1`             | Listen address                                         |
| `BAO_URL`        | `http://127.0.0.1:8200` | The address people and Pilo open                       |
| `BAO_ADMIN_USER` | `admin`                 | The first user, created on the first start only        |

OpenBao itself listens without TLS. To reach it from another machine, leave `BAO_BIND` as it is and put a proxy with a
certificate in front, such as `@pilo/caddy`.

## Backup and restore

`backup` writes a snapshot to `BACKUP_DIR`. It stays encrypted under the seal key. `restore` replaces everything with the
snapshot named by `BACKUP_FILE`, on this server or on a new one that has the same seal key.

Both sign in as the administrator with `BAO_ADMIN_PASSWORD`. If you change the password in OpenBao, change the secret too.

## Notes

- There is no root token: it is used once, for the setup, and revoked. The administrator can do everything.
- Every request is recorded in the log of the container. Secret values are hashed there.
- It runs as one server. Removing the Node never deletes the data volume.
