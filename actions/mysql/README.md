# MySQL

MySQL 9.7 (a long-term support release) in a container, with its data on a named volume.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `MYSQL_ROOT_PASSWORD` and `MYSQL_PASSWORD` secrets.
3. Apply. The Node is ready when MySQL accepts connections.

Other Nodes read the `host`, `port`, `database` and `user` outputs. Passwords are not outputs: bind the same secret into
the Node that needs it. Applications should use the application user, not root.

## Settings

| Name             | Default     | Meaning                                                |
| ---------------- | ----------- | ------------------------------------------------------ |
| `MYSQL_DATABASE` | `app`       | Database created on first start                        |
| `MYSQL_USER`     | `app`       | User created on first start, with all rights on it     |
| `MYSQL_PORT`     | `3306`      | Host port                                              |
| `MYSQL_BIND`     | `127.0.0.1` | Listen address. Use `0.0.0.0` only behind a firewall.  |

## Secrets

- `MYSQL_ROOT_PASSWORD` and `MYSQL_PASSWORD` (both required). They are applied when the data volume is created; to
  change them later, use `ALTER USER`.

## Backup and restore

- `backup` writes `BACKUP_DIR/<db>-<time>.sql.gz` (default `./backups`).
- `restore` loads the file named by `BACKUP_FILE` into the database.

## Versions

This package follows MySQL's long-term support line (9.7), which Oracle recommends for production. MySQL now also
ships an Innovation release every quarter (26.10 at the time of writing); it is supported only until the next one.
Moving to another LTS line is supported one line at a time (8.4 to 9.7), not by skipping one.

The image is pinned by digest. Removing the Node never deletes the data volume.

## Choosing a version

`MYSQL_VERSION` picks the 8.4 or the 9.7 long-term support line. Going from 8.4 to 9.7 upgrades the data when MySQL
starts, so back up first. Going back is refused.
