# Laravel

Runs a Laravel application from an image you built. Choose how it is served with `LARAVEL_RUNTIME`:

| Runtime                | What runs                                                | Needs in your image                                                                                                  |
| ---------------------- | -------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `frankenphp` (default) | Laravel Octane on FrankenPHP                             | The `dunglas/frankenphp` image as base (the binary is in it) and `laravel/octane`                                    |
| `roadrunner`           | Laravel Octane on RoadRunner (the Go application server) | `laravel/octane`, `spiral/roadrunner-http`, `spiral/roadrunner-cli` and the `rr` binary in the application directory |
| `swoole`               | Laravel Octane on Swoole                                 | `laravel/octane` and the `swoole` PHP extension                                                                      |
| `fpm`                  | PHP-FPM behind Nginx                                     | A `php:*-fpm` based image                                                                                            |

There is no Rust based Octane server; the Octane servers Laravel supports are FrankenPHP, RoadRunner, Swoole and Open Swoole. Open Swoole works with the `swoole` runtime and `--server=swoole`.

## Use it

1. Build your image from your code and push it, then pin it by digest in `LARAVEL_IMAGE`. Example Dockerfiles are below.
2. Set the secrets `APP_KEY` (`php artisan key:generate --show`) and `REDIS_URL`, and set `APP_URL`.
3. Put database and cache settings in a file on the Host and point `LARAVEL_ENV_FILE` at it.
4. Turn on `LARAVEL_MIGRATE`, `LARAVEL_QUEUE` and `LARAVEL_SCHEDULER` as needed. Apply, then open the `url` output.

The queue and the cache are in Redis unless you change `QUEUE_CONNECTION` or `CACHE_STORE`. Add a `@pilo/redis` Node,
put both in one Network, and set the secret `REDIS_URL` to `redis://:<password>@<the Redis Node's name>:6379`.

## Example images

FrankenPHP (Octane):

```dockerfile
FROM dunglas/frankenphp:1.14-php8.4-alpine
RUN install-php-extensions pdo_mysql pdo_pgsql redis pcntl opcache
WORKDIR /app
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY . /app
RUN composer install --no-dev --optimize-autoloader --no-interaction
```

PHP-FPM (also set `LARAVEL_APP_PATH` to `/var/www/html`, or to your `WORKDIR`):

```dockerfile
FROM php:8.4-fpm-alpine
RUN apk add --no-cache $PHPIZE_DEPS && docker-php-ext-install pdo_mysql opcache
WORKDIR /var/www/html
COPY . .
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
RUN composer install --no-dev --optimize-autoloader --no-interaction
RUN chown -R www-data:www-data storage bootstrap/cache
```

## Settings

| Name                                      | Default                 | Meaning                                       |
| ----------------------------------------- | ----------------------- | --------------------------------------------- |
| `LARAVEL_IMAGE`                           | none                    | Required. Your image                          |
| `APP_KEY`                                 | none                    | Required secret                               |
| `LARAVEL_RUNTIME`                         | `frankenphp`            | `frankenphp`, `roadrunner`, `swoole` or `fpm` |
| `APP_URL`                                 | `http://localhost:8000` | Public URL                                    |
| `APP_ENV` / `APP_DEBUG`                   | `production` / `false`  | Laravel settings                              |
| `LARAVEL_ENV_FILE`                        | none                    | Host file of `KEY=value` lines                |
| `LARAVEL_WORKERS`                         | `auto`                  | Octane workers                                |
| `LARAVEL_MAX_REQUESTS`                    | `500`                   | Octane worker recycle                         |
| `LARAVEL_APP_PATH`                        | `/var/www/html`         | fpm: application path in the image            |
| `LARAVEL_UPLOAD_LIMIT`                    | `32M`                   | fpm: Nginx body limit                         |
| `LARAVEL_MIGRATE`                         | `false`                 | Migrate before start                          |
| `LARAVEL_QUEUE` / `LARAVEL_QUEUE_COMMAND` | `false` / `queue:work`  | Queue worker                                  |
| `LARAVEL_SCHEDULER`                       | `false`                 | `schedule:work`                               |
| `LARAVEL_PORT` / `LARAVEL_BIND`           | `8000` / `127.0.0.1`    | Host port and address                         |

The `artisan` operator runs one command in your image: set `ARTISAN_ARGS`, for example `migrate:status`.

## Notes

- Octane keeps the application in memory: after a code change you must apply a new image, not just restart.
- Octane's `--max-requests` limits memory growth; leave it on.
- The `fpm` runtime copies `public/` out of the image on every deploy so Nginx serves the exact assets of that image. `public/storage` links to a directory Nginx cannot see, so uploaded files are not served by it: use object storage (S3) or serve them from a route.
- Several runtimes share one image and one environment, so a queue worker and scheduler run the same code and settings as the web process.
- Keep `APP_DEBUG` false anywhere people can reach.
- Put a TLS proxy (for example `@pilo/caddy`) in front; keep `LARAVEL_BIND` on `127.0.0.1`.
