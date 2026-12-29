# Introducción a los Sistemas Operativos

> Fundamentos teóricos, ejercicios y código de ejemplo en C  
> Diseñado para estudiantes de Ingeniería que quieren entender los Sistemas Operativos — no solo aprobar.

**Daniel Isaías Peralta** · 1ª edición, mayo 2026 · ISBN 978-631-01-5312-4

---

## Descargar

[![📄 Descargar PDF](https://img.shields.io/github/v/release/dperalta86/Libro-Sistemas-Operativos?label=Descargar%20PDF&style=for-the-badge&color=blue)](https://github.com/dperalta86/Libro-Sistemas-Operativos/releases/latest/download/Introduccion_a_los_Sistemas_Operativos.pdf)

El libro es **gratuito y libre**. La descarga no requiere registro ni suscripción.  
Sitio web del libro: [dperalta.com.ar/pages/introduccion-a-los-sistemas-operativos.html](https://www.dperalta.com.ar/pages/introduccion-a-los-sistemas-operativos.html)

---

## Sobre el libro

Este material nace en el contexto de la materia **Sistemas Operativos** de la carrera de
Ingeniería en Sistemas de Información (UTN-FRBA), con el objetivo de cubrir un vacío real:
libros de referencia en inglés o apuntes fragmentados, pero poco material en español que
combine teoría rigurosa, código funcional y preparación concreta para evaluaciones.

> **Nota:** Este es un material de elaboración independiente. No constituye material oficial
> de la cátedra ni de la Universidad Tecnológica Nacional — FRBA.

**Qué encontrás en el libro:**

- Conceptos explicados desde lo concreto hacia lo abstracto
- Código C funcional y comentado — compilable, ejecutable, experimentable
- Syscalls de Unix/Linux explicadas línea por línea
- Ejercicios tipo parcial resueltos paso a paso
- Síntesis al final de cada capítulo para conectar los temas

**Datos editoriales:**

| | |
|---|---|
| Autor | Daniel Isaías Peralta |
| Edición | 1ª ed. — Longchamps, 2026 |
| ISBN | 978-631-01-5312-4 |
| Licencia contenido | CC BY-SA 4.0 |
| Licencia código | MIT |
| Formato | Libro digital, PDF |

---

## Contenido

- [Capítulo 1 — Repaso Arquitectura de Computadores](src/arquitectura-de-computadores.md)
- [Capítulo 2 — Fundamentos de los Sistemas Operativos](src/fundamentos-SO.md)
- [Capítulo 3 — Procesos](src/procesos.md)
- [Capítulo 4 — Planificación de Procesos](src/planificacion.md)
- [Capítulo 5 — Hilos (Threads)](src/hilos.md)
- [Capítulo 6 — Sincronización](src/sincronizacion.md)
- [Capítulo 7 — Interbloqueo (Deadlock)](src/interbloqueo.md)
- [Capítulo 8 — Gestión de Memoria Real](src/memoria-real.md)
- [Capítulo 9 — Gestión de Memoria Virtual](src/memoria-virtual.md)
- [Capítulo 10 — Sistema de Archivos (File System)](src/filesystem.md)
- [Capítulo 11 — I/O — Gestión de Dispositivos](src/io.md)

---

## Compilación local

En Fedora, Ubuntu o Debian, abrí una terminal en la raíz del repositorio. En Windows, usá Ubuntu dentro de WSL 2. Si todavía no tenés GNU Make, ejecutá primero `bash scripts/setup.sh`.

```bash
make
```

Este comando genera el **PDF A4**. Comprueba las fuentes incluidas en el repositorio y las dependencias de Pandoc y XeLaTeX. Si falta algún paquete, muestra la lista y pide confirmación antes de instalarlo. Para hacer solo el diagnóstico, usá `make check-deps`.

| Para generar | Comando | Archivo en `build/` |
| --- | --- | --- |
| A4 para pantalla e impresión | `make` | `Introduccion_a_los_Sistemas_Operativos.pdf` |
| B5 para imprenta | `make print-b5` | `Introduccion_a_los_Sistemas_Operativos-b5.pdf` |
| Ambos formatos | `make print-all` | Los dos PDF anteriores |

Las imágenes ya están exportadas. Solo necesitás herramientas de dibujo o Mermaid si vas a modificar los diagramas.

Para revisar la paginación con el entorno de GitHub Actions, usá `make release-local` con Podman o Docker. Genera ambos PDF en `build/ubuntu/` sin publicar nada. La [guía de compilación](LOCAL_DEPLOY.md) detalla la instalación, los comandos y las comprobaciones previas al tag.

---

## Contribuir

Las contribuciones son bienvenidas. Este es un proyecto colaborativo y abierto.

**Formas de contribuir:**

- **Contenido** — mejorar explicaciones, agregar ejemplos, corregir errores
- **Erratas** — abrir un [issue](https://github.com/dperalta86/Libro-Sistemas-Operativos/issues)
- **Diagramas** — crear o mejorar visualizaciones
- **Ejercicios** — agregar casos resueltos

Ver [CONTRIBUTING.md](CONTRIBUTING.md) para guías de estilo y flujo de trabajo.  
Canal principal de discusión: [GitHub Discussions](https://github.com/dperalta86/Libro-Sistemas-Operativos/discussions)

---

## Licencias

| Componente | Licencia |
|---|---|
| Contenido del libro (textos, ejercicios, diagramas) | [CC BY-SA 4.0](CONTENT_LICENSE) |
| Código del proyecto (scripts, Makefile, configuraciones) | [MIT](LICENSE) |
| [Source Sans 3 y Source Code Pro](templates/fonts/README.md) | [SIL Open Font License 1.1](templates/fonts/OFL.txt) |

El contenido puede ser compartido, copiado y adaptado libremente, siempre que se cite al
autor y los trabajos derivados mantengan la misma licencia.

---

## Reconocimientos

**Autor principal:** Daniel Peralta — fundador del proyecto.

**Contribuidores:** ver la lista completa en
[Contributors](https://github.com/dperalta86/Libro-Sistemas-Operativos/graphs/contributors).

**Material de referencia:**

- Stallings, W. — *Operating Systems: Internals and Design Principles*
- Silberschatz, A. — *Operating System Concepts*
- Tanenbaum, A.S. — *Modern Operating Systems*

---

## Estadísticas

![GitHub stars](https://img.shields.io/github/stars/dperalta86/Libro-Sistemas-Operativos?style=social)
![GitHub forks](https://img.shields.io/github/forks/dperalta86/Libro-Sistemas-Operativos?style=social)
![GitHub contributors](https://img.shields.io/github/contributors/dperalta86/Libro-Sistemas-Operativos)
![GitHub last commit](https://img.shields.io/github/last-commit/dperalta86/Libro-Sistemas-Operativos)
![Downloads](https://img.shields.io/github/downloads/dperalta86/Libro-Sistemas-Operativos/total?style=flat-square&label=Descargas%20totales)

---

## Apoyar el proyecto

El libro es y seguirá siendo gratuito. Si te resultó útil:

- ⭐ Dale una estrella al repositorio
- 📢 Compartilo con tus compañeros
- 🤝 Sumate como contribuidor

Si además querés hacer una contribución monetaria voluntaria:

- ☕ [Ko-fi](https://ko-fi.com/dperalta86)
- 💳 [PayPal](https://paypal.me/dperalta86)
- 🇦🇷 Transferencia / Mercado Pago: `dperalta86`

---

<p align="center">
  Hecho con ❤️ por y para la comunidad estudiantil<br>
  <em>¡Esperamos que este libro te ayude a dominar los Sistemas Operativos!</em>
</p>
