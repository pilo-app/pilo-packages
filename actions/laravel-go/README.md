# Laravel for Go

Runs a [Laravel for Go](https://go.laravel.com) application from an image you built: the web server, and if you ask for
them the queue worker, the scheduler and the migrations. All of them run the same image with the same settings and share
the `storage` directory.

## Use it

1. Build your image and pin it in `LARAVEL_GO_IMAGE`.
2. Set the secrets `APP_KEY`, `DATABASE_URL` and `REDIS_URL`. A database on the same Host is reached through
   `host.docker.internal`, so it has to listen on the Docker bridge address (usually `172.17.0.1`), not on `127.0.0.1`.
3. Put the application's other settings in a file on the Host and point `LARAVEL_GO_ENV_FILE` at it.
4. Turn on `LARAVEL_GO_MIGRATE`, `LARAVEL_GO_QUEUE` and `LARAVEL_GO_SCHEDULER` as needed. Apply, then open the `url`
   output.

The queue and the cache are in Redis unless you change `QUEUE_CONNECTION` or `CACHE_STORE`. Add a `@pilo/redis` Node,
put both in one Network, and set the secret `REDIS_URL` to `redis://:<password>@<the Redis Node's name>:6379`.

## What the image needs

- The entrypoint is the application binary, so that `serve` and `queue:work` are its arguments.
- The working directory is `/app`, with the built assets in `public/` and a `storage/` directory the image's user can
  write.
- `wget` for the health check, which asks for `/up`. Alpine has it.

```dockerfile
FROM golang:1.27.5-alpine AS build
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 go build -o /out/app .

FROM alpine:3.22
RUN adduser -D -u 10001 app
WORKDIR /app
COPY --from=build /out/app /app/app
# With a front end, build it in a stage of its own and copy public/ here.
COPY public /app/public
RUN mkdir -p storage && chown -R app:app storage
USER app
ENTRYPOINT ["/app/app"]
```

## Console

The `console` operator runs one command of your application: set `CONSOLE_ARGS`, for example `migrate:status`.

## Notes

- `storage` is a volume on the Host. To run on several Hosts, keep uploads in object storage.
- Put a TLS proxy (for example `@pilo/caddy`) in front; keep `LARAVEL_GO_BIND` on an address the internet cannot reach.
