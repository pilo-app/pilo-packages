# PHP-FPM

PHP 8.4 as a FastCGI server on port 9000. A web server such as Nginx or Caddy sends `.php` requests to it.

## Use it

1. Set `PHP_APP_DIR` to your code directory.
2. Apply. The `address` output is the FastCGI endpoint.
3. In the web server use the same path for the code (`/var/www/html`) and send `fastcgi_pass <address>` (Nginx) or `php_fastcgi <address>` (Caddy).

## Settings

| Name               | Default                     | Meaning                                                        |
| ------------------ | --------------------------- | -------------------------------------------------------------- |
| `PHP_APP_DIR`      | none                        | Required. Code directory, mounted read-only at `/var/www/html` |
| `PHP_IMAGE`        | pinned `php:8.4-fpm-alpine` | The image. Use your own for extra extensions                   |
| `PHP_MEMORY_LIMIT` | `256M`                      | `memory_limit`                                                 |
| `PHP_UPLOAD_LIMIT` | `32M`                       | Upload and POST size                                           |
| `PHP_FPM_PORT`     | `9000`                      | Host port                                                      |
| `PHP_FPM_BIND`     | `127.0.0.1`                 | Listen address                                                 |

## Notes

- The official image has few extensions (no `pdo_mysql`, `gd`, `redis`). Build your own image `FROM` it, add them with `docker-php-ext-install`, and set `PHP_IMAGE`.
- The code mount is read-only. Write storage and caches elsewhere (a volume, or the database).
- The FastCGI port takes any script path from whoever can reach it. Never expose it to the internet.
