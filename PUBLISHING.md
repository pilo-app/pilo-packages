# Publishing

There are two ways to put these packages into a Pilo Hub:

| Hub | How |
| --- | --- |
| A local Hub, for testing | [From your machine](#publish-to-a-local-hub) with `scripts/publish.sh` |
| The production Hub | [CI](#publish-to-the-production-hub) publishes after a merge to `main`, as `@pilo`. Nobody publishes to it from a laptop |

## Publish to a local Hub

You need Docker, `jq`, `curl`, and the `pilo` and `pilo-hub` repositories next to this one.

1. **Start Hub** (in `pilo-hub`; the first time, follow its `docs/setup/local.md`):

   ```sh
   docker compose up -d --wait
   go run . migrate
   bun run dev                       # http://localhost:8000
   ```

   If Pilo's own `bun run dev` already holds port 5432, do not start a second PostgreSQL: run
   `docker exec pilo-dev-postgres-1 createdb -U pilo pilo_hub` once instead of `docker compose up`.

2. **Make an account.** Sign up at <http://localhost:8000/signup> and open the confirmation link that the log prints.

3. **Create `@pilo`** (in `pilo-hub`, once):

   ```sh
   go run . publisher:official you@example.com
   ```

4. **Build the `pilo` command line and a signing key** (in this repository, once). Keep the key outside every repository:

   ```sh
   (cd ../pilo/apps/cli && go build -o /tmp/pilo ./cmd/pilo)
   /tmp/pilo pkg keygen ~/pilo-dev-signing.key      # prints the public key
   ```

5. **Register the key and make a token** on the `@pilo` page at <http://localhost:8000/publishers>: add the public key
   that step 4 printed, then create a token. The token is shown only once.

6. **Publish:**

   ```sh
   read -rs PILO_PUBLISH_TOKEN && export PILO_PUBLISH_TOKEN     # paste the token; it stays out of the shell history
   HUB_URL=http://localhost:8000 PILO_SIGNING_KEY="$(cat ~/pilo-dev-signing.key)" scripts/publish.sh /tmp/pilo
   ```

   Each package prints `published @pilo/<name>: <version> published`. Releases of the official publisher need no review.

7. **See them** in a Control Plane: follow "With a local Hub and Marketplace" in `docs/setup/local.md` of `pilo`.

### Publishing again

A published version never changes. `skipped @pilo/<name>: already published` means Hub keeps what it has, **even if you
changed the files**, including the icon. Raise `version` in the manifest to ship a change. On a throwaway local Hub you can
instead empty the database with `go run . migrate:fresh`, which deletes **all** its data, and repeat from step 2.

## Publish to the production Hub

### What CI does

1. **check** builds the `pilo` command line from the Pilo repository and runs `scripts/check.sh`: manifest and schemas, shell syntax,
   Compose structure, images pinned by digest, and that each directory matches its package name.
2. **publish** (only on `main`) runs `scripts/publish.sh`: it packs each package, signs it with the `@pilo` key and posts
   it to Hub. A version Hub already has is skipped, because releases are immutable. To ship a change, bump `version`.

Until `PILO_REPO_TOKEN` is set (below), CI cannot build it: it checks everything except the manifests and schemas,
warns, and does not publish. Without `HUB_URL` it checks everything and does not publish.

Run the check yourself with `scripts/check.sh <path to pilo>`.

The Hub itself has to be running first: see `docs/setup/production.md` of `pilo-hub`.

### One-time setup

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

### Rotating

- A leaked token: revoke it in the portal and create a new one.
- A leaked key: revoke the key in the portal, create a new one, register it and update `PILO_SIGNING_KEY`. Releases signed
  with a revoked key stop being accepted.

## If it fails

| Output | Cause |
| --- | --- |
| `HTTP 401` or `HTTP 403` | The token is wrong, expired or revoked, or belongs to another publisher |
| `The signing key ... is not registered for this publisher.` | Register the public key of `PILO_SIGNING_KEY` on `@pilo` |
| `published ... rejected` | A check failed (manifest, secrets, images); the release page in the portal says which |
| `already published` | See [Publishing again](#publishing-again) |
