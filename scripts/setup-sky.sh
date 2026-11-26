#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
root="$PWD"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# Optional argument: an upstream branch, tag or full commit SHA.
git clone --quiet https://github.com/unvalley/ascii-sky.git "$tmp/upstream"
if [[ $# -gt 0 ]]; then git -C "$tmp/upstream" checkout --quiet "$1"; fi
mkdir -p "$tmp/output/assets"
# Compile the original vanilla TypeScript entry point; no React or renderer changes.
npx --yes esbuild@0.25.5 "$tmp/upstream/src/index.ts" --bundle --platform=browser --format=esm --target=es2022 --outfile="$tmp/output/index.js"
for file in sky.txt sky-light.webp sky-dark.webp clouds-near.webp clouds-far.webp; do
  cp "$tmp/upstream/assets/$file" "$tmp/output/assets/$file"
done
cp "$tmp/upstream/LICENSE" "$tmp/output/LICENSE"
git -C "$tmp/upstream" rev-parse HEAD > "$tmp/output/UPSTREAM_COMMIT"
mkdir -p "$root/vendor/ascii-sky/assets"
cp "$tmp/output/index.js" "$tmp/output/LICENSE" "$tmp/output/UPSTREAM_COMMIT" "$root/vendor/ascii-sky/"
cp "$tmp/output/assets/"* "$root/vendor/ascii-sky/assets/"
printf '\nASCII Sky installed. Start the site with: python3 -m http.server 8000\n'
