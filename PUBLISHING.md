# Publishing the official packages

This is for the people who work on Pilo. To publish a package of your own, read
[Publishing your own package](docs/guides/publishing.md).

The packages here are published as `@pilo`, by [CI](.github/workflows/ci.yml) and never from a laptop:

- **check** runs on every push and pull request: manifests and schemas, shell scripts, Compose files, images pinned by
  digest, and that the wiki is up to date.
- **publish** runs on `main` after it. It packs and signs each package and sends the versions that are not published yet.
  A published version cannot be changed: to ship a change, raise `version`.

Until the setup below is done, CI only checks.

## Set it up once

You need an organization on [panel.pilo.app](https://panel.pilo.app) that will own `@pilo`, access to the server, and
the right to change this repository's settings.

1. In Pilo, open **Settings → Organization** and copy the **Organization ID**.
2. On the server, make the publisher:

   ```sh
   cd /home/projects/pilo-hub/releases/current
   runuser -u pilo-hub -- ./app publisher:official <organization ID>
   ```

3. On a machine you trust, make the signing key and a copy of it somewhere else. It prints the public key.

   ```sh
   pilo pkg keygen pilo-signing.key
   ```

4. In Pilo, under **Settings → Publisher → Signing keys**, choose **Add…** and paste the public key. Create a token under
   **Publishing from CI**. The token ends after a year at most: put the date in your calendar.
5. In this repository, make an environment called `publish`, with a required reviewer, and give it the key and the token:

   ```sh
   gh secret set PILO_REPO_TOKEN                                # reads pilo-app/pilo, to build the command line
   gh secret set PILO_SIGNING_KEY --env publish < pilo-signing.key
   gh secret set PILO_PUBLISH_TOKEN --env publish
   gh variable set HUB_URL --env publish --body https://pilo.app
   ```

6. Run the workflow on `main` and approve the publish step. Each package prints `published @pilo/<name>: <version>
   published`, and is in the Marketplace within 10 minutes.

## Change a secret

- **The token has leaked or ended:** revoke it on the same page, create another and set `PILO_PUBLISH_TOKEN`.
- **The key has leaked:** revoke it. Nobody can then install what it signed, so set a new key, raise the version of every
  package and publish them all.

## Try it with a local Hub

"The Marketplace" in [docs/setup/local.md](https://github.com/pilo-app/pilo-hub/blob/main/docs/setup/local.md) of
`pilo-hub` publishes these packages to a Hub on your machine. To try one package in a Pilo you already have,
`pilo pkg dev actions/redis` is enough.

## If it fails

| Output | Cause |
| --- | --- |
| `HTTP 401` or `HTTP 403` | The token is wrong, has ended, was revoked, or belongs to another publisher |
| `The signing key ... is not registered for this publisher.` | Add the public key of `PILO_SIGNING_KEY` under **Signing keys** |
| `published ... rejected` | A check failed. **Settings → Publisher** says which |
| `already published` | The version exists. Raise `version` to ship a change |
