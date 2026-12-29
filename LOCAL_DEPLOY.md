# Compilación local

Desde la raíz del repositorio, con Bash y GNU Make, ejecutá `make`. En cada ejecución se comprueba el entorno. Si falta algo, se muestran los componentes faltantes y se pide confirmación antes de instalar. Si todavía no tenés Make, empezá con `bash scripts/setup.sh`.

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
| `make`, `make all`, `make pdf` o `make print-a4` | A4 digital e impresión | `Introduccion_a_los_Sistemas_Operativos.pdf` |
| `make print` o `make print-b5` | B5 para imprenta | `Introduccion_a_los_Sistemas_Operativos-b5.pdf` |
| `make print-all` | Ambos formatos | Los dos anteriores |

El A4 conserva la misma configuración para pantalla e impresión. El alias histórico `make fedora` también genera el A4. El sistema operativo se detecta automáticamente.

Make vuelve a generar los PDF cuando cambian sus entradas. Para compilar los dos formatos en paralelo podés usar `make -j2 print-all`. Si necesitás diagnosticar un problema, usá estas herramientas.

| Comando | Resultado |
| --- | --- |
| `make debug` | Prepara `libro-a4.md`, cuenta sus líneas y lista los originales Mermaid. |
| `make structure` | Lista archivos del proyecto. No valida su contenido. |
| `make clean` | Elimina los Markdown combinados, `pandoc.log` y los PDF A4 y B5 tanto de `build/` como de `build/ubuntu/`. |

## Fuentes y revisión antes del tag

Todos los formatos usan [Source Sans 3](templates/fonts/) para texto y títulos y Source Code Pro para código. XeLaTeX lee los archivos OpenType del repositorio. No hace falta instalar fuentes de Adobe en el sistema. Las fórmulas conservan las fuentes matemáticas de TeX Live.

`make` comprueba las sumas SHA-256 antes de exportar. Si falla la comprobación, revisá los archivos en `templates/fonts/` y recuperá la versión correcta desde Git. Para una actualización tipográfica intencional, revisá la licencia, actualizá los OTF y ejecutá `sha256sum templates/fonts/*.otf > templates/fonts/SHA256SUMS`. Revisá ambos PDF antes de incorporar los cambios.

Para revisar la paginación antes de enviar a imprenta, ejecutá `make release-local` con Podman o Docker. Tras confirmar, se prepara una imagen local de Ubuntu 24.04 con el mismo Containerfile y el mismo script que usa GitHub Actions. Los dos PDF se guardan en `build/ubuntu/`. Esta opción no publica nada y no requiere instalar TeX en el anfitrión.

Para la prueba final, revisá los PDF de `build/ubuntu/` con el commit que vas a etiquetar. La versión de Pandoc y los paquetes de TeX Live pueden cambiar la paginación incluso con las mismas fuentes. La imagen local se reutiliza y los paquetes de Ubuntu pueden actualizarse entre compilaciones.

1. Comprobá con `git status --short` qué cambios hay en tu copia. El [script local](scripts/release_local.sh) copia los archivos de trabajo al contenedor, incluidos los cambios sin commit.
2. Ejecutá `make release-local` después del último cambio. Una compilación con `make print-all` solo actualiza `build/` y puede dejar una versión anterior en `build/ubuntu/`.
3. Abrí las dos salidas de Ubuntu y comprobá créditos, índice, saltos de página y figuras. El [workflow](.github/workflows/makefile.yml) comprueba que ambos archivos existan y tengan contenido antes de publicar el A4.

## Figuras y diagramas

La compilación habitual usa las imágenes incluidas en el repositorio. Tanto `make print-all` como `make release-local` requieren que hayas exportado las imágenes si modificaste sus originales.

- **SVG**. Seguí la [guía de figuras editoriales](src/figuras/README.md). La exportación usa Inkscape 1.x y Fontconfig. Para los JPG también requiere ImageMagick 7.
- **Mermaid**. Ejecutá `make diagrams` para regenerar los PNG de todos los `.mmd` en `src/diagrams/`. El comando incluye `make fix-mermaid`, que prepara la herramienta local con Node.js, npm y el navegador de Puppeteer. Si falla un render, se conservan los PNG anteriores.

Revisá los archivos modificados con `git status --short` y volvé a generar ambos PDF.

## Datos editoriales y primeras páginas

Para cambiar los créditos, revisá [frontmatter-a4.tex](frontmatter-a4.tex) y [frontmatter-b5.tex](frontmatter-b5.tex) junto con [datos-editoriales.yaml](datos-editoriales.yaml). La versión del archivo que aparece en los créditos y el tag de Git se definen por separado.

| Comando | Alcance |
| --- | --- |
| `make check-datos` | Ejecuta la verificación de datos editoriales. |
| `make list-todos` | Busca marcadores pendientes en `metadata-b5.yaml` y `datos-editoriales.yaml`. |
| `make edit-datos` | Abre `datos-editoriales.yaml` con Nano. |
| `make sync-datos` | Sustituye marcadores pendientes en los metadatos. Los campos ya completos y los archivos `frontmatter-*.tex` quedan sin cambios. |
| `make view-frontmatter` | Genera el B5 si hace falta y lo abre con Evince u Okular si están disponibles. |

Después de modificar las primeras páginas, ejecutá `make print-all` y revisá los créditos en ambos formatos.
