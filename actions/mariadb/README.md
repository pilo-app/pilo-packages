# MariaDB

MariaDB 12.3 (a long-term support release) in a container, with its data on a named volume.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `MARIADB_ROOT_PASSWORD` and `MARIADB_PASSWORD` secrets.
3. Apply. The Node is ready when MariaDB passes the image's own health check.

Other Nodes read the `host`, `port`, `database` and `user` outputs and bind the same password secret. Applications
should use the application user, not root.

## Settings

| Name               | Default     | Meaning                                               |
| ------------------ | ----------- | ----------------------------------------------------- |
| `MARIADB_DATABASE` | `app`       | Database created on first start                       |
| `MARIADB_USER`     | `app`       | User created on first start, with all rights on it    |
| `MARIADB_PORT`     | `3306`      | Host port                                             |
| `MARIADB_BIND`     | `127.0.0.1` | Listen address. Use `0.0.0.0` only behind a firewall. |

## Backup and restore

- `backup` writes `BACKUP_DIR/<db>-<time>.sql.gz` (default `./backups`).
- `restore` loads the file named by `BACKUP_FILE` into the database.

## Versions

This package follows MariaDB's long-term support line (12.3), which the official image tags `lts`. MariaDB also
publishes a newer rolling line (13.1 at the time of writing) that is supported for a shorter time.
`MARIADB_AUTO_UPGRADE` is on, so a new minor version upgrades the system tables on start.

The image is pinned by digest. Removing the Node never deletes the data volume.
