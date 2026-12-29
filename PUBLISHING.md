# Publishing

Packages are checked on every pull request and published by CI after a merge to `main`, as the Hub publisher `@pilo`.
Nobody publishes from a laptop.

## What CI does

1. **check** builds the `pilo` command line from the Pilo repository and runs `scripts/check.sh`: manifest and schemas, shell syntax,
   Compose structure, images pinned by digest, and that each directory matches its package name.
2. **publish** (only on `main`) runs `scripts/publish.sh`: it packs each package, signs it with the `@pilo` key and posts
   it to Hub. A version Hub already has is skipped, because releases are immutable. To ship a change, bump `version`.

Until `PILO_REPO_TOKEN` is set (below), CI cannot build it: it checks everything except the manifests and schemas,
warns, and does not publish. Without `HUB_URL` it checks everything and does not publish.

Run the check yourself with `scripts/check.sh <path to pilo>`.

## One-time setup

Hub has to know the `@pilo` publisher and trust its key before the first publish. A Pilo staff member does this once:

1. **Create the official publisher.** `pilo` is a reserved slug, so it cannot be claimed in the portal. On the Hub
   server run `publisher:official <email>` (`docker compose exec web /app/app publisher:official <email>`), where `<email>` is the Pilo account that will manage `@pilo`.
2. **Sign in to the developer portal** with that account. The publisher is already `official`, which gives the packages
   the Official badge.
3. **Create a signing key.** On a trusted machine run `pilo pkg keygen pilo-signing.key`. It prints the public key and
   the key ID. Register the public key on the `@pilo` publisher in the portal. Keep the key file out of the repository.
4. **Create a publisher token** for `@pilo` in the portal.
5. **Configure this repository** (Settings, Secrets and variables, Actions):

   | Where                           | Name                 | Value                                           |
   | ------------------------------- | -------------------- | ----------------------------------------------- |
   | Secret                          | `PILO_REPO_TOKEN`    | A token that can read `pilo-app/pilo`           |
   | Environment `publish`, secret   | `PILO_SIGNING_KEY`   | The content of `pilo-signing.key`               |
   | Environment `publish`, secret   | `PILO_PUBLISH_TOKEN` | The publisher token                             |
   | Environment `publish`, variable | `HUB_URL`            | The Hub's origin, such as `https://hub.example` |

   Add required reviewers to the `publish` environment so a merge alone does not publish.

## Rotating

- A leaked token: revoke it in the portal and create a new one.
- A leaked key: revoke the key in the portal, create a new one, register it and update `PILO_SIGNING_KEY`. Releases signed
  with a revoked key stop being accepted.
