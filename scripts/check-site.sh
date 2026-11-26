#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
missing=0
for file in vendor/ascii-sky/{index.js,LICENSE,UPSTREAM_COMMIT} vendor/ascii-sky/assets/{sky.txt,sky-light.webp,sky-dark.webp,clouds-near.webp,clouds-far.webp} assets/fonts/inter/inter-latin-{400,500,600}-normal.woff2 assets/fonts/ibm-plex-mono/ibm-plex-mono-latin-{400,500}-normal.woff2 assets/fonts/{inter,ibm-plex-mono}/LICENSE; do
  if [[ ! -s "$file" ]]; then printf 'Missing: %s\n' "$file"; missing=1; fi
done
if [[ "$missing" == 1 ]]; then printf 'Run the two setup scripts before publishing.\n'; exit 1; fi
printf 'Sky and font files present.\n'
for file in assets/images/portrait.jpg files/cv.pdf; do
  if [[ ! -s "$file" ]]; then printf 'Add your own: %s\n' "$file"; fi
done
if grep -q 'YOUR-USERNAME' index.html; then printf 'Replace the LinkedIn placeholder in index.html.\n'; fi
