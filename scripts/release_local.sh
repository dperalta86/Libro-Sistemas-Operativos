#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if command -v podman >/dev/null; then engine=podman
elif command -v docker >/dev/null; then engine=docker
else
    echo "Para la compilación aislada se necesita Podman o Docker. Usá make -j2 print-all para compilar localmente." >&2
    exit 1
fi

echo "Se preparará una imagen local de Ubuntu 24.04 con los paquetes del libro."
echo "La primera ejecución descarga Ubuntu y TeX Live. Se reutiliza la imagen en las siguientes."
if [[ ${1:-} != --yes ]]; then
    read -r -p "¿Continuar con $engine? [s/N] " answer || exit 1
    case $answer in s|S|si|sí|SI|Sí|y|Y) ;; *) exit 1 ;; esac
fi

image=libro-so-ubuntu:24.04
"$engine" build -t "$image" -f scripts/Containerfile scripts
# Transferir solo las entradas de compilación, sin montar el repositorio ni
# modificar etiquetas SELinux. Mantener las salidas separadas del make nativo.
container=$("$engine" run -d --network=none "$image" sleep infinity)
trap '"$engine" rm -f "$container" >/dev/null' EXIT
tar -cf - Makefile metadata-{a4,b5}.yaml frontmatter-{a4,b5}.tex templates src |
    "$engine" exec -i "$container" tar -xf -
"$engine" exec "$container" make -j2 print-all
mkdir -p build/ubuntu
"$engine" cp "$container:/libro/build/." build/ubuntu/
