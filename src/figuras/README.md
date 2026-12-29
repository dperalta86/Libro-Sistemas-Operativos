# Figuras editoriales de Sistemas Operativos

Cada SVG es un original editable. Su ruta relativa coincide con la de la imagen en `src/images/`. Se exporta a PNG salvo `memoria-real/02.svg` y `procesos/layout-memoria.svg`, que conservan las referencias JPG de sus capítulos. Los originales se diseñaron a partir de los conceptos y ejemplos numéricos del texto. No contienen imágenes incrustadas ni enlaces externos.

## Edición y exportación

Para editar en Inkscape, usá las variantes regular y negrita de Source Sans 3 incluidas en `templates/fonts/`. Dejá los rótulos como texto. Para exportar desde la raíz del proyecto, usá Inkscape 1.x con Fontconfig y, para los JPG, ImageMagick 7.

```bash
# Una figura
bash scripts/exportar_figuras.sh src/figuras/hilos/thread_tcb.svg

# Toda la serie
bash scripts/exportar_figuras.sh

# Revisar los dos tamaños de página
make print-all
```

El script usa las tipografías locales del proyecto y prepara los archivos en un directorio temporal antes de actualizar las imágenes. La compilación habitual usa los PNG y JPG ya exportados, sin requerir Inkscape ni ImageMagick.

## Criterios de lectura

- El azul oscuro identifica estructuras y encabezados. El verde destaca el dato o recorrido seleccionado.
- El rayado gris marca espacio sin asignar en los mapas de memoria. El naranja identifica espacio desperdiciado dentro de una asignación o un acceso rechazado.
- Las figuras 09 a 13 mantienen la misma escala y el mismo orden de procesos. Las figuras del sistema de bloques compañeros se leen en el orden 22, 26, 23, 24 y 25.
- La numeración corresponde a los nombres de archivo existentes. En el libro, la posición de cada figura depende de la referencia del capítulo.
