#!/usr/bin/env bash
set -euo pipefail
# No reemplazar los PNG versionados si falla alguno de los renders.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for src in "$@"; do
    name=${src##*/}
    out="$tmp/${name%.mmd}.png"
    node_modules/.bin/mmdc -i "$src" -o "$out" --backgroundColor white --theme neutral
    test -s "$out"
done
mv "$tmp"/*.png src/diagrams/
