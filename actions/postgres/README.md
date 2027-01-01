# PostgreSQL

PostgreSQL 19 in a container, with its data on a named volume.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `POSTGRES_PASSWORD` secret.
3. Apply. The Node is ready when PostgreSQL accepts connections.

Other Nodes read the `host`, `port`, `database` and `user` outputs. The password is not an output: bind the same
secret into the Node that needs it.

## Settings

| Name            | Default     | Meaning                                                     |
| --------------- | ----------- | ----------------------------------------------------------- |
| `POSTGRES_DB`   | `app`       | Database created on first start                             |
| `POSTGRES_USER` | `postgres`  | User created on first start                                 |
| `POSTGRES_PORT` | `5432`      | Host port                                                   |
| `POSTGRES_BIND` | `127.0.0.1` | Listen address. Use `0.0.0.0` only behind a firewall.       |

## Secrets

- `POSTGRES_PASSWORD` (required). It is applied when the data volume is created. To change it afterwards, run
  `ALTER USER` in `psql`.

## Backup and restore

- `backup` writes `BACKUP_DIR/<db>-<time>.sql.gz` (default `./backups`).
- `restore` loads the file named by `BACKUP_FILE`.

## Choosing a version

`POSTGRES_VERSION` picks 15, 16, 17, 18 or 19. Choose it before the first deploy. A deploy that would point another
major version at existing data is refused.

## Upgrade

The image is pinned by digest. A minor update keeps the data volume.

Since PostgreSQL 18 the official image keeps its data in a folder named after the major version
(`/var/lib/postgresql/19/docker`) and the volume is mounted one level up, at `/var/lib/postgresql`. A new major version
therefore needs a dump and restore: back up, remove the Node (the volume stays), apply the new version, restore. Do not
point this package at a volume that an older (16 or 17) version of it created: those keep their data in `data/`.

Removing the Node never deletes the data volume.
