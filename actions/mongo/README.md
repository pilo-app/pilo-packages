# MongoDB

MongoDB 9 in a container, with authentication on and its data on named volumes.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `MONGO_INITDB_ROOT_PASSWORD` secret.
3. Apply. The Node is ready when `mongosh` can log in and ping.

Other Nodes read `host`, `port`, `database`, `user` and `auth_source` (the database the user is defined in: `admin`)
and bind the same password secret. A connection URL looks like
`mongodb://USER:PASSWORD@HOST:PORT/DATABASE?authSource=admin`.

## Settings

| Name                         | Default     | Meaning                                               |
| ---------------------------- | ----------- | ----------------------------------------------------- |
| `MONGO_INITDB_ROOT_USERNAME` | `root`      | Admin user created on first start                     |
| `MONGO_INITDB_DATABASE`      | `app`       | Database the scripts and URL start in                 |
| `MONGO_PORT`                 | `27017`     | Host port                                             |
| `MONGO_BIND`                 | `127.0.0.1` | Listen address. Use `0.0.0.0` only behind a firewall. |

The admin user is created the first time the volume is empty; changing its name or password later does not change it.
Create a user for each application with `db.createUser` instead of using the admin one.

## Backup and restore

- `backup` writes a compressed archive `BACKUP_DIR/mongo-<time>.archive.gz` (default `./backups`).
- `restore` loads the archive named by `BACKUP_FILE`.

## Versions

MongoDB 9.0 is the current release at the time of writing. The image is pinned by digest. Removing the Node never
deletes the data volumes.
