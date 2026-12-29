#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

case $(uname -s) in
    MINGW*|MSYS*|CYGWIN*|Windows*)
        echo "En Windows abrí Ubuntu en WSL 2 y ejecutá make allí. Ver LOCAL_DEPLOY.md." >&2
        exit 1 ;;
esac

mode=${1:-build}
case $mode in build|--check|--yes|--mermaid) ;; *) exit 2 ;; esac
ID=unknown
ID_LIKE=
if [[ -r /etc/os-release ]]; then source /etc/os-release; fi
case " $ID ${ID_LIKE:-} " in
    *" fedora "*) source scripts/setup_fedora.sh ;;
    *" ubuntu "*|*" debian "*) source scripts/setup_ubuntu.sh ;;
    *) manager=manual ;;
esac
echo "Sistema: ${PRETTY_NAME:-$ID} ($manager)"
# Los nombres son los archivos usados por la plantilla con XeLaTeX.
styles=(amsmath amssymb babel bookmark booktabs caption csquotes etoolbox
    footnotebackref footnotehyper fontspec geometry graphicx hyperref iftex
    listings lmodern longtable mdframed microtype pagecolor parskip
    scrlayer-scrpage setspace tcolorbox tikz titling unicode-math xcolor
    afterpage array calc upquote xurl scrhack setspaceenhanced pdfcol tikzfill.image)
has_tex() { command -v kpsewhich >/dev/null && kpsewhich "$1" >/dev/null; }
inspect() {
    missing=()
    tex=()
    if [[ $mode == --mermaid ]]; then
        if [[ ! -x node_modules/.bin/mmdc ]] || ! node_modules/.bin/mmdc --version >/dev/null 2>&1; then
            for cmd in node npm; do command -v "$cmd" >/dev/null || missing+=("$cmd"); done
            missing+=(mermaid)
        fi
        return
    fi
    for cmd in make pandoc xelatex kpsewhich; do
        command -v "$cmd" >/dev/null || missing+=("$cmd")
    done
    for file in scrbook.cls pzdr.tfm spanish.ldf hyph-es.tex latinmodern-math.otf "${styles[@]/%/.sty}"; do
        has_tex "$file" || tex+=("$file")
    done
    missing+=("${tex[@]}")
}

inspect
if (( ${#missing[@]} )); then
    echo "Faltan: ${missing[*]}" >&2
    [[ $manager != manual ]] || { echo "Instalá estos componentes manualmente." >&2; exit 1; }
    plan
    if (( ${#packages[@]} )); then echo "Paquetes ($manager): ${packages[*]}"; fi
    [[ $mode != --check ]] || exit 1
    if [[ $mode != --yes ]]; then
        if [[ ! -t 0 ]]; then
            echo "Sin terminal. Ejecutá make setup en una terminal o bash scripts/setup.sh --yes para CI." >&2
            exit 1
        fi
        read -r -p "¿Instalar lo indicado? [s/N] " answer || exit 1
        case $answer in s|S|si|sí|SI|Sí|y|Y) ;; *) echo "Instalación cancelada."; exit 1 ;; esac
    fi
    admin=()
    if (( EUID != 0 )); then admin=(sudo); fi
    install_packages
    if [[ $mode == --mermaid ]]; then npm ci --include=dev; fi
    inspect
    if (( ${#missing[@]} )); then echo "Aún faltan: ${missing[*]}" >&2; exit 1; fi
fi
echo "Dependencias verificadas."
