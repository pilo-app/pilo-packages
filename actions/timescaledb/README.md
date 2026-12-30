# TimescaleDB

PostgreSQL 18 with the TimescaleDB 2.32 extension for time-series data.

## Use it

1. Set the `POSTGRES_PASSWORD` secret.
2. Apply.
3. Connect like to any PostgreSQL and turn a table into a hypertable.

## Settings

| Name | Meaning |
| --- | --- |
| `POSTGRES_PORT` | Host port |
| `POSTGRES_USER` | Superuser |
| `POSTGRES_DB` | Database |

## Notes

`backup` writes a dump of the database. `restore` **drops the database** and builds it again from the dump, so stop the applications that use it first. Restore into the same TimescaleDB version that made the dump.
