# Tipografías del libro

| Uso | Familia | Versión OpenType |
| --- | --- | --- |
| Texto y títulos | Source Sans 3 | 3.052 |
| Código | Source Code Pro | 2.042 en redonda y negrita, 1.062 en cursiva y negrita cursiva |

Son los archivos OpenType de Adobe distribuidos con TeX Live en Fedora 45, sin modificaciones, bajo [SIL Open Font License 1.1](OFL.txt). Se incluyen únicamente las cuatro variantes de cada familia que usa la plantilla.

La [plantilla de exportación](../eisvogel-modified.latex) carga estos archivos por ruta. Desde la raíz del repositorio, `make check-fonts` compara los archivos con [SHA256SUMS](SHA256SUMS). Consultá la [guía de compilación](../../LOCAL_DEPLOY.md) para actualizar las fuentes y verificar la paginación.
