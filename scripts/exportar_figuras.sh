#!/usr/bin/env bash
# Regenera las ilustraciones editoriales desde los originales SVG.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Fontconfig resuelve las fuentes del proyecto sin instalarlas en el sistema.
ln -s "$PWD/templates/fonts" "$work/fonts"
cat > "$work/fonts.conf" <<XML
<fontconfig>
  <dir>$work/fonts</dir>
  <cachedir>$work/cache</cachedir>
  <include>/etc/fonts/fonts.conf</include>
</fontconfig>
XML
export FONTCONFIG_FILE="$work/fonts.conf"
export INKSCAPE_PROFILE_DIR="$work/inkscape"

if (( $# == 0 )); then set -- src/figuras/*/*.svg; fi
declare -a outputs=()
for svg in "$@"; do
    [[ $svg == src/figuras/*/*.svg && -f $svg ]] || { echo "SVG inválido: $svg" >&2; exit 1; }
    rel=${svg#src/figuras/}
    png="$work/${rel%.svg}.png"
    mkdir -p "$(dirname "$png")"
    inkscape "$svg" --export-dpi=216 --export-filename="$png"
    out=${rel%.svg}.png
    if [[ $rel == memoria-real/02.svg || $rel == procesos/layout-memoria.svg ]]; then
        out=${rel%.svg}.jpg
        # Mantener el formato usado en el capítulo.
        magick "$png" -background white -alpha remove -sampling-factor 4:4:4 -quality 98 "$work/$out"
    fi
    outputs+=("$out")
done

# Si falla algún render, conservar toda la serie anterior.
for out in "${outputs[@]}"; do
    cp "$work/$out" "src/images/$out"
done
