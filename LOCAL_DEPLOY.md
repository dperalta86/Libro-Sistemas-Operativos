# Compilación local

Desde la raíz del repositorio, con Bash y GNU Make, ejecutá `make`. La primera vez se muestran los componentes faltantes y se pide confirmación antes de instalar. Si todavía no tenés Make, empezá con `bash scripts/setup.sh`.

## Entornos

- En **Fedora** se usa DNF con dependencias débiles desactivadas. Los nombres `tex(archivo.sty)` permiten que DNF elija el paquete que contiene cada archivo de la plantilla.
- En **Ubuntu y Debian** se usa APT sin paquetes recomendados.
- En **Windows** usá Ubuntu en WSL 2. Si hace falta, ejecutá `wsl --install -d Ubuntu` en PowerShell como administrador. Abrí Ubuntu, cloná el proyecto dentro de tu carpeta personal y ejecutá los comandos de esta guía allí. Git Bash y PowerShell nativos quedan fuera del flujo de compilación.

Los gestores de paquetes usan `sudo` cuando corresponde. No ejecutes Make como administrador. Si ya tenés las dependencias, podés compilar sin permisos de instalación.

## Dependencias

| Comando | Resultado |
| --- | --- |
| `make check-fonts` | Verifica la integridad de las ocho fuentes del repositorio. |
| `make check-deps` | Diagnóstico sin cambios. Falla si falta algo. |
| `make setup` o `make install-deps` | Pide confirmación si hay faltantes y vuelve a verificar al terminar. |
| `bash scripts/setup.sh --yes` | Autoriza la instalación sin preguntas para CI. |

Sin terminal interactiva, la instalación requiere `--yes`. El workflow de tags `v*` usa Ubuntu 24.04 y verifica ambos PDF. El release conserva el A4 como única descarga del libro.

## Exportaciones

| Comando | Uso | Archivo en `build/` |
| --- | --- | --- |
| `make`, `make pdf` o `make print-a4` | A4 digital e impresión | `Introduccion_a_los_Sistemas_Operativos.pdf` |
| `make print` o `make print-b5` | B5 para imprenta | `Introduccion_a_los_Sistemas_Operativos-b5.pdf` |
| `make print-all` | Ambos formatos | Los dos anteriores |

El A4 conserva la misma configuración para pantalla e impresión. `make clean` elimina los PDF y los archivos intermedios y conserva las fuentes y las imágenes del repositorio.

## Fuentes y revisión antes del tag

Todos los formatos usan [Source Sans 3](templates/fonts/) para texto y títulos y Source Code Pro para código. XeLaTeX lee los archivos OpenType del repositorio. No hace falta instalar fuentes de Adobe en el sistema. Las fórmulas conservan las fuentes matemáticas de TeX Live.

`make` comprueba las sumas SHA-256 antes de exportar. Si falla la comprobación, revisá los archivos en `templates/fonts/` y recuperá la versión correcta desde Git. Para una actualización tipográfica intencional, revisá la licencia, actualizá los OTF y ejecutá `sha256sum templates/fonts/*.otf > templates/fonts/SHA256SUMS`. Revisá ambos PDF antes de incorporar los cambios.

Para revisar la paginación antes de enviar a imprenta, ejecutá `make release-local` con Podman o Docker. Tras confirmar, se prepara una imagen local de Ubuntu 24.04 con el mismo Containerfile y el mismo script que usa GitHub Actions. Los dos PDF se guardan en `build/ubuntu/`. Esta opción no publica nada y no requiere instalar TeX en el anfitrión.

Para la prueba final, revisá los PDF de `build/ubuntu/` con el commit que vas a etiquetar. La versión de Pandoc y los paquetes de TeX Live pueden cambiar la paginación incluso con las mismas fuentes. La imagen local se reutiliza y los paquetes de Ubuntu pueden actualizarse entre compilaciones.

## Diagramas

La compilación usa los PNG versionados. Si modificaste un archivo Mermaid, ejecutá `make diagrams` y revisá los cambios en los PNG antes de incorporarlos al repositorio. Este paso opcional usa Node.js, npm y el navegador de Puppeteer. `make fix-mermaid` prepara la herramienta local con `npm ci` cuando falta. Si falla un render, se conservan los PNG anteriores.

## Datos editoriales

```bash
make check-datos
make edit-datos
make sync-datos
```

Sugerencia de flujo:

1. Revisar faltantes con make check-datos.
2. Completar datos en datos-editoriales.yaml con make edit-datos.
3. Sincronizar a metadata con make sync-datos.
4. Regenerar B5 con make print-b5.

Para revisar los pendientes usá `make list-todos`. Para abrir el B5 usá `make view-frontmatter`.
