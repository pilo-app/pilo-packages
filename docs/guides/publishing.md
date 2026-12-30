[Wiki](../README.md) › Publishing your own package

# Publishing your own package

This repository holds only the packages Pilo publishes itself. Yours live in your own repository and go to
[pilo.app](https://pilo.app) from your machine or your CI, under your publisher name. You do not send a pull request here.

You need Linux or macOS, and Docker to try your package before you publish it.

## 1. Install the `pilo` command

```sh
os=$(uname -s | tr A-Z a-z)
arch=$(uname -m | sed 's/x86_64/amd64/; s/aarch64/arm64/')
curl -fL -o pilo "https://github.com/pilo-app/pilo-packages/releases/latest/download/pilo-$os-$arch"
chmod +x pilo
sudo mv pilo /usr/local/bin/
pilo version
```

## 2. Create a publisher

1. Sign up at <https://pilo.app/signup> and confirm your email address.
2. Open <https://pilo.app/publishers> and press **New publisher**.
3. Choose a handle. It is the first half of every package name: with the handle `acme` your packages are
   `@acme/something`.

A handle uses lowercase letters, digits and dashes. `pilo`, names starting with `pilo-` and a few others such as
`official` or `support` are reserved. One account can own 10 publishers.

## 3. Make a signing key

Every release is signed, so nobody else can publish as you.

```sh
pilo pkg keygen ~/pilo-acme.key
```

It prints a public key. On your publisher's page open **Signing keys**, press **Add signing key** and paste it.

The file is the private key. Keep a copy somewhere safe and never commit it. If you lose it, add a new key; if someone
else gets it, revoke it on the same page.

## 4. Get a publishing token

On your publisher's page open **Publishing tokens** and press **Create publishing token**. It lasts 7, 30, 90 or 365
days and is shown once. Only the publisher's owner sees this tab.

```sh
read -rs PILO_PUBLISH_TOKEN && export PILO_PUBLISH_TOKEN
export PILO_HUB_URL=https://pilo.app
```

Paste the token after the first line. This way it does not end up in your shell history.

## 5. Start a package

The quickest way to a working repository is
[pilo-package-template](https://github.com/pilo-app/pilo-package-template): press **Use this template**, then replace
`your-name` with your handle.

To start from nothing instead:

```sh
pilo pkg scaffold service @acme/my-app ./my-app
```

The kind is `service` (containers), `template` (several packages placed on a Board together) or `workflow-step` (a
script a workflow runs). A scaffolded service passes the checks but is not finished: pin its image by digest and write
its deploy script. [Writing a package](writing-a-package.md) explains every file.

To find the digest of an image:

```sh
docker buildx imagetools inspect nginx:1.30-alpine --format '{{.Manifest.Digest}}'
```

## 6. Try it

Run the deploy script the way a Host would:

```sh
cd my-app
PILO_PROJECT=try-my-app PILO_OUTPUT=$(mktemp) sh scripts/deploy.sh
docker compose -p try-my-app down -v
```

Settings and secrets are environment variables, so put them in front of the command to try other values.

## 7. Check and publish

```sh
pilo pkg check ./my-app
pilo pkg publish ~/pilo-acme.key ./my-app
```

```
published @acme/my-app@0.1.0 sha256:…
```

Hub runs these checks on every upload:

| Check | Fails when |
| --- | --- |
| Signature | the key is not registered for your publisher, or is revoked |
| Manifest | `action.yaml` or `template.yaml` is wrong; `pilo pkg check` shows the same problems |
| Secrets | the package contains a private key or an access token |
| Images | never fails, but warns about an image that is not pinned by digest |
| Dependencies | a pinned package is missing, not published, or has another digest |

Releases and their checks are listed under **Releases** on your publisher's page.

## 8. Release a new version

A published version cannot be changed or deleted. Fix the package, raise `version` and publish again.

To stop new installs of a bad release, use **Yank** next to it. People who already have it are warned.

A Template pins the digest of each package it uses. After releasing a new version of one, update the Template's
`dependencies` with the digest `pilo pkg pack <dir> out.tgz` prints, and release the Template too.

## 9. Publish from GitHub Actions

The template repository already has the
[workflow](https://github.com/pilo-app/pilo-package-template/blob/main/.github/workflows/publish.yml). Add two secrets
to your repository:

```sh
gh secret set PILO_PUBLISH_TOKEN
gh secret set PILO_SIGNING_KEY < ~/pilo-acme.key
```

Every push to `main` then publishes the versions Hub does not have yet.

## Who can install it

| Level | How you get it | Who can install |
| --- | --- | --- |
| Community | Every new publisher | Organizations that allow community packages |
| Verified | Pilo confirms who you are and reviews each release; write to support@pilo.app | Every organization |
| Official | Packages from Pilo | Every organization |

For a community package, an Owner or Admin of the organization turns on **Allow community packages** in the
organization's Marketplace settings, and can limit it to certain publishers. Tell your users this. A new release shows
up in their Pilo within about ten minutes.

## Errors

| Message | What to do |
| --- | --- |
| `set PILO_HUB_URL and PILO_PUBLISH_TOKEN` | Export both, as in step 4 |
| `The token is unknown, revoked or expired.` | Create a new token |
| `The package's name is not in this publisher's namespace.` | The name must start with `@` and your handle |
| `This version is already published.` | Raise `version` |
| `The signing key ... is not registered for this publisher.` | Add the public key in step 3 |
