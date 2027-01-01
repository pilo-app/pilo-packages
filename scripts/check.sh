#!/bin/sh
# Checks every package: its manifest and schemas, the shell scripts, the Compose file and that images are pinned.
# Usage: scripts/check.sh [pilo]   without the pilo command line the manifests and schemas are not checked
set -eu
pilo="${1:-}"
root="$(cd "$(dirname "$0")/.." && pwd)"
failed=0

for dir in "$root"/actions/*/ "$root"/channels/*/ "$root"/steps/*/ "$root"/workflows/*/ "$root"/templates/*/; do
  [ -f "$dir/action.yaml" ] || [ -f "$dir/template.yaml" ] || continue
  name="$(basename "$dir")"
  echo "== $name"
  if [ -n "$pilo" ] && ! "$pilo" pkg check "$dir"; then failed=1; continue; fi
  manifest="$dir/action.yaml"; [ -f "$manifest" ] || manifest="$dir/template.yaml"
  if ! grep -q "^name: \"@pilo/$name\"$" "$manifest"; then
    echo "name must be \"@pilo/$name\" to match the directory"; failed=1
  fi
  for file in icon.svg README.md; do
    [ -f "$dir/$file" ] || { echo "missing $file"; failed=1; }
  done
  for script in $(find "$dir" -name '*.sh'); do
    sh -n "$script" || failed=1
    [ -x "$script" ] || { echo "$script is not executable"; failed=1; }
  done
  if [ -f "$dir/compose.yaml" ]; then
    docker compose -f "$dir/compose.yaml" config -q --no-interpolate || failed=1
    if grep -E '^\s*image:' "$dir/compose.yaml" | grep -v -e '@sha256:' -e '\${' | grep -q .; then
      echo "every image must be pinned by digest"; failed=1
    fi
  fi
done

[ -n "$pilo" ] || echo "manifests and schemas were not checked: no pilo command line given"
[ "$failed" -eq 0 ] && echo "all packages pass"
exit "$failed"
