#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
root="$PWD"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
for family in inter ibm-plex-mono; do
  mkdir -p "$tmp/$family" "$root/assets/fonts/$family"
  (cd "$tmp/$family"; npm pack --silent "@fontsource/$family" > archive.txt; tar -xzf "$(cat archive.txt)")
  cp "$tmp/$family/package/LICENSE" "$root/assets/fonts/$family/LICENSE"
  weights=(400 500)
  if [[ "$family" == inter ]]; then weights+=(600); fi
  for weight in "${weights[@]}"; do
    cp "$tmp/$family/package/files/$family-latin-$weight-normal.woff2" "$root/assets/fonts/$family/"
  done
done
cat > "$root/assets/css/fonts.css" <<'CSS'
@font-face { font-family: 'Inter'; font-style: normal; font-weight: 400; font-display: swap; src: url('../fonts/inter/inter-latin-400-normal.woff2') format('woff2'); }
@font-face { font-family: 'Inter'; font-style: normal; font-weight: 500; font-display: swap; src: url('../fonts/inter/inter-latin-500-normal.woff2') format('woff2'); }
@font-face { font-family: 'Inter'; font-style: normal; font-weight: 600; font-display: swap; src: url('../fonts/inter/inter-latin-600-normal.woff2') format('woff2'); }
@font-face { font-family: 'IBM Plex Mono'; font-style: normal; font-weight: 400; font-display: swap; src: url('../fonts/ibm-plex-mono/ibm-plex-mono-latin-400-normal.woff2') format('woff2'); }
@font-face { font-family: 'IBM Plex Mono'; font-style: normal; font-weight: 500; font-display: swap; src: url('../fonts/ibm-plex-mono/ibm-plex-mono-latin-500-normal.woff2') format('woff2'); }
CSS
printf 'Local fonts installed.\n'
