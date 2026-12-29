# Cómo contribuir a Introducción a los Sistemas Operativos

Para avisar de una errata, abrí un [issue](https://github.com/dperalta86/Libro-Sistemas-Operativos/issues). Indicá el capítulo, la sección y la corrección que proponés. Si citás una página, incluí el formato (A4 o B5) y la versión del archivo que figura en los créditos.

También podés aportar ejemplos en C, ejercicios resueltos, diagramas o mejoras a la compilación. Si querés reorganizar capítulos o cambiar el formato de todo el libro, conversemos primero en [Discussions](https://github.com/dperalta86/Libro-Sistemas-Operativos/discussions).

## 1. Prepará tu copia

Creá un fork en GitHub y reemplazá `TU_USUARIO` por tu usuario. En Windows, ejecutá estos comandos dentro de Ubuntu en WSL 2.

```bash
git clone https://github.com/TU_USUARIO/Libro-Sistemas-Operativos.git
cd Libro-Sistemas-Operativos
git remote add upstream https://github.com/dperalta86/Libro-Sistemas-Operativos.git
```

Para cada aporte, creá una rama desde la última versión del proyecto. Este ejemplo sirve para corregir el capítulo de procesos.

```bash
git fetch upstream
git switch -c fix/ejemplo-procesos upstream/main
```

## 2. Comprobá el entorno

Desde la raíz del repositorio, ejecutá `make` para generar el A4. Si falta GNU Make, empezá con `bash scripts/setup.sh`. En Fedora, Ubuntu y Debian, el instalador muestra los paquetes faltantes y pide confirmación. Ejecutá los comandos con tu usuario habitual.

| Si querés… | Usá |
| --- | --- |
| Ver qué falta sin instalar paquetes | `make check-deps` |
| Preparar el entorno sin generar PDF | `make setup` |
| Verificar solo las tipografías incluidas | `make check-fonts` |
| Revisar la versión de imprenta | `make print-b5` |
| Generar A4 y B5 | `make print-all` |

Si preferís compilar sin instalar TeX Live en tu equipo, la [guía de compilación](LOCAL_DEPLOY.md) explica cómo usar `make release-local` con Podman o Docker.

## 3. Editá los originales

### Texto y código

- Buscá el archivo del capítulo en el [índice del README](README.md#contenido). Por ejemplo, el capítulo 3 está en [src/procesos.md](src/procesos.md).
- Usá un título de nivel 1 para el capítulo y niveles 2 y 3 para sus secciones. Pandoc agrega la numeración.
- Indicá el lenguaje de los bloques de código, probá los ejemplos y citá las fuentes que consultaste. Para recuadros, tablas, fórmulas y pies de figura, seguí la [guía de estilo](format/style_guide.md).
- Editá los archivos en `src/`. Make vuelve a generar `libro-a4.md` y `libro-b5.md` a partir de la lista `CAPITULOS` del [Makefile](Makefile).

### Figuras y diagramas

Usá material propio o con licencia compatible e incluí la atribución que corresponda. El PDF usa las imágenes ya exportadas. **Incluí en el mismo commit el original editable y la imagen que lee el capítulo.**

Para una [figura editorial](src/figuras/README.md), modificá el SVG y exportá solo la figura que cambiaste. Este ejemplo exporta el bloque de control de un hilo.

```bash
bash scripts/exportar_figuras.sh src/figuras/hilos/thread_tcb.svg
```

El resultado queda en `src/images/hilos/thread_tcb.png`. Para un diagrama Mermaid, editá el archivo `.mmd` en `src/diagrams/` y ejecutá `make diagrams`. Ese comando regenera todos los PNG de Mermaid. Revisá el diff y seleccioná solo los archivos de tu aporte.

### Plantilla y compilación

Los formatos comparten la [plantilla de XeLaTeX](templates/eisvogel-modified.latex), el [encabezado](templates/xelatex-es.tex) y las [tipografías](templates/fonts/README.md). Cada tamaño tiene sus propios archivos `metadata-*.yaml` y `frontmatter-*.tex`. Si modificás el entorno, actualizá también [LOCAL_DEPLOY.md](LOCAL_DEPLOY.md).

## 4. Revisá el resultado

Si modificaste el libro o la compilación, generá los dos formatos y revisá el diff desde la raíz del proyecto.

```bash
make print-all
git status --short
git diff --check
```

Abrí los dos PDF de `build/`. Revisá las páginas modificadas y las siguientes, en especial los saltos de página, los pies de figura, la legibilidad de los rótulos y los cortes en el código. Si cambiaste solo documentación del repositorio, verificá los enlaces y comandos afectados.

## 5. Enviá el aporte

Usá un mensaje breve con el formato `tipo(ámbito): descripción`. Este ejemplo incluye únicamente el cambio en el capítulo de procesos.

```bash
git add src/procesos.md
git diff --cached
git commit -m "fix(procesos): corregir el ejemplo de cambio de contexto"
git push -u origin fix/ejemplo-procesos
```

Abrí un pull request desde tu rama hacia `main` del repositorio original. El [flujo de publicación](.github/workflows/makefile.yml) se ejecuta al subir un tag `v*`. La revisión del PR depende de las pruebas locales que informes.

### Plantilla para el pull request

```markdown
## Qué cambia y por qué

Indicá la sección o los archivos afectados y enlazá el issue si existe.

## Cómo lo comprobé

- Sistema operativo y comandos ejecutados
- Formatos y páginas revisadas, si corresponde
- Capturas para cambios visuales
- Pruebas pendientes o advertencias
```

Antes de integrar el cambio, quien revise el PR comprobará la precisión técnica, la ortografía, las referencias y el resultado en los formatos afectados.

## Licencias y contacto

Los aportes al contenido se publican bajo [CC BY-SA 4.0](CONTENT_LICENSE) y los cambios al código del proyecto bajo [MIT](LICENSE). Las tipografías incluidas conservan su [licencia OFL](templates/fonts/OFL.txt).

Para asuntos puntuales que no puedan tratarse en público, escribí a [dp25443@gmail.com](mailto:dp25443@gmail.com).
