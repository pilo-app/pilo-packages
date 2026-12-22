# phpMyAdmin

phpMyAdmin 5.2 (Apache image) in front of one MySQL or MariaDB server. It stores nothing; people sign in with a database account.

## Use it

1. Set `PMA_HOST` to the database. For a database published on this Host use `host.docker.internal`.
2. Apply, then open the `url` output.
3. Sign in with a database user, not a Pilo account.

## Settings

| Name               | Default     | Meaning                       |
| ------------------ | ----------- | ----------------------------- |
| `PMA_HOST`         | none        | Required. The database server |
| `PMA_PORT`         | `3306`      | Database port                 |
| `PMA_UPLOAD_LIMIT` | `64M`       | Largest import file           |
| `PMA_HTTP_PORT`    | `8081`      | Host port                     |
| `PMA_BIND`         | `127.0.0.1` | Listen address                |

## Notes

- Keep it on `127.0.0.1` and put a proxy with TLS in front; the sign-in form sends database passwords.
- It manages one server. Add another Node for a second server.
