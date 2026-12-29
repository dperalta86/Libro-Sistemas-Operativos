#!/usr/bin/env bash
# También admite la invocación histórica directa.
if [[ ${BASH_SOURCE[0]} == "$0" ]]; then exec bash "$(dirname "$0")/setup.sh" "$@"; fi
manager=dnf
plan() {
    packages=()
    for item in "${missing[@]}"; do
        case $item in
            make|pandoc) packages+=("$item") ;;
            xelatex) packages+=(texlive-xetex texlive-latex) ;;
            kpsewhich) packages+=(texlive-kpathsea) ;;
            node) packages+=(nodejs) ;;
            npm) packages+=(npm) ;;
            mermaid) echo "Se instalará Mermaid localmente con npm ci y su navegador." ;;
            *) packages+=("tex($item)") ;;
        esac
    done
}

install_packages() {
    if (( ${#packages[@]} )); then
        "${admin[@]}" dnf install -y --setopt=install_weak_deps=False "${packages[@]}"
    fi
}
