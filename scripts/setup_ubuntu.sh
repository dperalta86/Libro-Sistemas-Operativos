#!/usr/bin/env bash
manager=apt-get
plan() {
    local xetex=0 spanish=0 lm=0 extra=0
    packages=()
    for item in "${missing[@]}"; do
        case $item in
            make|pandoc|npm) packages+=("$item") ;;
            node) packages+=(nodejs) ;;
            mermaid) echo "Se instalará Mermaid localmente con npm ci y su navegador." ;;
            xelatex|kpsewhich) xetex=1 ;;
            pzdr.tfm) packages+=(texlive-fonts-recommended) ;;
            spanish.ldf|hyph-es.tex) spanish=1 ;;
            lmodern.sty|latinmodern-math.otf) lm=1 ;;
            *.sty|*.cls) extra=1 ;;
        esac
    done
    if (( xetex )); then packages+=(texlive-xetex); fi
    if (( spanish )); then packages+=(texlive-lang-spanish); fi
    if (( lm )); then packages+=(lmodern); fi
    if (( extra )); then packages+=(texlive-latex-extra); fi
}

install_packages() {
    "${admin[@]}" apt-get update
    if (( ${#packages[@]} )); then
        "${admin[@]}" env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "${packages[@]}"
    fi
}
