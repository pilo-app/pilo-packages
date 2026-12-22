# HTTP service

Runs a container image that serves HTTP. Use it for your own application when there is no dedicated package.

## Use it

1. Set `APP_IMAGE` to your image, pinned by digest: `registry.example.com/app@sha256:...`.
2. Set `APP_CONTAINER_PORT` to the port the application listens on inside the container.
3. Apply. The `url` output is where it is published on the Host.

## Settings

| Name                 | Default     | Meaning                                                |
| -------------------- | ----------- | ------------------------------------------------------ |
| `APP_IMAGE`          | none        | Required. The image to run                             |
| `APP_CONTAINER_PORT` | `8080`      | The port inside the container                          |
| `APP_PORT`           | `8080`      | Host port                                              |
| `APP_BIND`           | `127.0.0.1` | Listen address. Put a proxy in front to expose it.     |

## Notes

- The Node counts as ready when its container is running. Add a `HEALTHCHECK` to your image if you need more.
- This package passes no environment variables or secrets to the container. If your application needs them, copy the
  package and extend it, or use a package made for it.
- A private registry needs `docker login` on the Host first.
- Removing the Node removes the container; the image is left on the Host.
