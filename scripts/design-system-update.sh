#!/usr/bin/env bash
# Puts the newest releases of the Fa Design System and fa-icons in vendor/, installs them and runs the design
# system's setup (its skill link and the component index in AGENTS.md). Prints one line per package it updated,
# nothing when both are current. Needs a GitHub token that can read both repos.
#   GH_TOKEN=… scripts/design-system-update.sh
set -euo pipefail
cd "$(dirname "$0")/.."

updated=()
# fa-icons first: the design system needs it as a peer.
for pkg in fa-icons fa-design-system; do
  tag="$(gh release view -R "startsiden/hegnar-$pkg" --json tagName -q .tagName)"
  file="$pkg-${tag#v}.tgz"
  [ -f "vendor/$file" ] && continue
  old="$(ls vendor/"$pkg"-[0-9]*.tgz 2> /dev/null || true)"
  gh release download "$tag" -R "startsiden/hegnar-$pkg" -p "$file" -D vendor
  pnpm add "./vendor/$file" > /dev/null
  [ -z "$old" ] || rm $old
  from="$(basename "${old:-none}" .tgz)"
  updated+=("$pkg ${from#"$pkg"-} → ${tag#v}")
done

[ ${#updated[@]} -gt 0 ] || exit 0
pnpm exec fa-design-system setup > /dev/null
if grep -q '"format":' package.json; then pnpm -s format > /dev/null; fi
printf '%s\n' "${updated[@]}"
