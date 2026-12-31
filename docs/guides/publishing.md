[Wiki](../README.md) › Publishing your own package

# Publishing your own package

This repository holds only the packages Pilo publishes itself. Yours live wherever you keep them, and go to the
Marketplace from your computer or your CI, under your own name. You do not send a pull request here.

You need Linux or macOS, and an account on [panel.pilo.app](https://panel.pilo.app).

## 1. Install the `pilo` command

```sh
os=$(uname -s | tr A-Z a-z)
arch=$(uname -m | sed 's/x86_64/amd64/; s/aarch64/arm64/')
curl -fL -o pilo "https://panel.pilo.app/install/pilo-$os-$arch"
chmod +x pilo
sudo mv pilo /usr/local/bin/
pilo login
```

`pilo login` prints an address and a code. Open the address and approve if it shows the same code.

## 2. Create a publisher

The publisher is the first half of every package name: the publisher `acme` publishes `@acme/something`.

In Pilo, open **Settings → Publisher** and choose **Publish in the Marketplace**. Only the Owner of the organization can
do this, and only an Owner can publish.

The ID has lowercase letters, digits and dashes, and cannot be changed later. Names that look like Pilo's own, such as
`pilo-tools` or `official`, are taken.

## 3. Start a package

```sh
pilo pkg new service @acme/my-app my-app
```

This writes a working package into the folder `my-app`: an nginx container with one setting for its port. Change
`compose.yaml` to what you want to run, and `action.yaml` to say what it is. [Writing a package](writing-a-package.md)
explains every file.

Instead of `service` you can start a `workflow-step`, a script that a workflow runs, or a `template`, several packages
placed on a Board together.

After a change, check it:

```sh
pilo pkg check my-app
```

```
ok @acme/my-app@0.1.0
```

If you would rather begin with a repository that also publishes from GitHub Actions, use
[pilo-package-template](https://github.com/pilo-app/pilo-package-template).

## 4. Try it

```sh
pilo pkg dev my-app
```

The package is now in the Marketplace of one of your projects, and nobody outside that project sees it. Open the address
the command prints, add the package to the Board, place it on a Host and apply it, as your users will.

Change something and run `pilo pkg dev my-app` again. The Nodes that use the package are offered the new version.

If you have more than one project, say which: `pilo pkg dev my-app acme/platform/shop/development`. To take the package
out again, run `pilo pkg dev my-app --stop`.

Before you publish, pin each image by its digest, so that everyone gets the same one you tried:

```sh
docker buildx imagetools inspect nginx:1.29-alpine --format '{{.Manifest.Digest}}'
```

Write it behind the name in `compose.yaml`: `nginx:1.29-alpine@sha256:…`

## 5. Publish it

```sh
pilo pkg publish my-app
```

```
Published @acme/my-app@0.1.0. The Marketplace shows it within 10 minutes.
```

Every release is signed. The first time, the command makes a key on your computer, registers it with your publisher and
says where the file is. The key is never sent. On another computer, it makes another one. If a computer is lost, revoke
its key under **Settings → Publisher → Signing keys**; the releases it signed can then no longer be installed, so publish
them again under a new version.

## 6. Release a new version

A published version cannot be changed. Raise `version` in `action.yaml`, and publish again.

If a release is bad, take it back:

```sh
pilo pkg yank @acme/my-app@0.1.0 "Loses data on restart"
```

Nobody new can install it. Where it already runs, it keeps running.

A Template names the exact content of the packages it uses. After a new version of one of them, write its new digest into
`template.yaml` and release the Template too:

```sh
pilo pkg digest my-app
```

## 7. Publish from GitHub Actions

A CI has its own key and a token instead of your sign-in.

1. Make a key. The command prints its public half.

   ```sh
   pilo pkg keygen ci.key
   ```

2. Under **Settings → Publisher → Signing keys**, choose **Add…** and paste the public key. Create a token under
   **Publishing from CI**. It is shown once, and works for 30 days, 90 days or a year.
3. Give both to the repository, then keep `ci.key` somewhere safe or delete it. Do not commit it.

   ```sh
   gh secret set PILO_PUBLISH_TOKEN
   gh secret set PILO_SIGNING_KEY < ci.key
   ```

4. Use the
   [workflow of the template repository](https://github.com/pilo-app/pilo-package-template/blob/main/.github/workflows/publish.yml).
   Each push to `main` publishes the versions that are not published yet.

In another CI, the step is this:

```sh
PILO_HUB_URL=https://pilo.app PILO_PUBLISH_TOKEN=… pilo pkg publish ci.key my-app
```

## Who can install it

| Level | What it means | Who can install |
| --- | --- | --- |
| Community | Every new publisher | Organizations that allow community packages |
| Verified | We have confirmed who you are. Write to support@pilo.app | Every organization |
| Official | Packages from Pilo | Every organization |

A community package is refused until an Owner or Admin turns on **Allow community packages** under **Settings →
Organization**, for all publishers or only for yours. Tell your users this.

## Ask money for it

Under **Settings → Publisher**, give the package a price in US dollars. It is paid once for each organization. What you
have earned is on the same page, for the Owner only.

## When it does not work

| Message | What to do |
| --- | --- |
| `This version is already published.` | Raise `version` in the manifest |
| `Pin images by digest` | A warning. The release is published, but see step 4 |
| `the signing key of this computer was revoked` | Delete the key file the message names, and publish again to make a new one |
| The package is not in your Marketplace | Wait 10 minutes, then check that your organization allows community packages |
