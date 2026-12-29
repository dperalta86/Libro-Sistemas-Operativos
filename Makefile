.PHONY: all pdf print print-a4 print-b5 print-all setup install-deps check-deps fedora
.PHONY: clean debug structure diagrams fix-mermaid check-datos edit-datos sync-datos view-frontmatter list-todos
.DEFAULT_GOAL := all
.DELETE_ON_ERROR:

# Configuración del libro
BOOK_NAME = Introduccion_a_los_Sistemas_Operativos
OUTPUT_DIR = build
SRC_DIR = src

# Lista de capítulos en orden
CAPITULOS = $(SRC_DIR)/prefacio.md \
	$(SRC_DIR)/arquitectura-de-computadores.md \
	$(SRC_DIR)/fundamentos-SO.md \
	$(SRC_DIR)/procesos.md \
	$(SRC_DIR)/planificacion.md \
	$(SRC_DIR)/hilos.md \
	$(SRC_DIR)/sincronizacion.md \
	$(SRC_DIR)/interbloqueo.md \
	$(SRC_DIR)/memoria-real.md \
	$(SRC_DIR)/memoria-virtual.md \
	$(SRC_DIR)/filesystem.md \
	$(SRC_DIR)/io.md \
	$(SRC_DIR)/apendice.md \
	$(SRC_DIR)/glosario.md

TEMPLATE = templates/eisvogel-modified.latex
A4 = $(OUTPUT_DIR)/$(BOOK_NAME).pdf
B5 = $(OUTPUT_DIR)/$(BOOK_NAME)-b5.pdf
DIAGRAMS := $(wildcard $(SRC_DIR)/diagrams/*.mmd)
IMAGES := $(wildcard src/images/*.* src/images/*/*.* src/diagrams/*.png src/diagrams/*.jpeg)
FONTS = $(wildcard templates/fonts/*.otf) templates/fonts/SHA256SUMS

.PHONY: check-fonts
check-fonts:
	@sha256sum --check --quiet templates/fonts/SHA256SUMS || { echo "Revisá los archivos de templates/fonts/."; exit 1; }

all pdf print-a4 fedora: $(A4)
print print-b5: $(B5)
print-all: print-a4 print-b5

setup: install-deps
install-deps: check-fonts
	@bash scripts/setup.sh

check-deps: check-fonts
	@bash scripts/setup.sh --check

fix-mermaid:
	@bash scripts/setup.sh --mermaid

diagrams: fix-mermaid
	@bash scripts/render_diagrams.sh $(DIAGRAMS)

libro-%.md: metadata-%.yaml $(CAPITULOS) Makefile
	@set -e; { printf '%s\n' '---'; cat "$<"; printf '\n...\n'; \
		for capitulo in $(CAPITULOS); do \
			printf '\n\n'; cat "$$capitulo"; printf '\n'; \
		done; } > "$@"

$(A4): formato = a4
$(B5): formato = b5
$(A4): libro-a4.md frontmatter-a4.tex
$(B5): libro-b5.md frontmatter-b5.tex

$(A4) $(B5): $(TEMPLATE) $(FONTS) templates/xelatex-es.tex $(IMAGES) Makefile | setup
	@mkdir -p "$(OUTPUT_DIR)"
	pandoc libro-$(formato).md -o "$@" --from markdown \
		--metadata-file metadata-$(formato).yaml --template $(TEMPLATE) \
		--include-in-header=templates/xelatex-es.tex \
		--pdf-engine=xelatex --top-level-division=chapter --number-sections \
		--highlight-style tango --listings \
		-V include-before='\input{frontmatter-$(formato).tex}'
	@echo "PDF generado en $@"

# ===========================
# Primeras Páginas y Datos Editoriales
# ===========================

# Verificar qué datos faltan completar
check-datos:
	@echo "🔍 Verificando datos editoriales..."
	@chmod +x ./scripts/verificar_datos.sh
	@./scripts/verificar_datos.sh

# Editar archivo de datos editoriales
edit-datos:
	@echo "📝 Editando datos editoriales..."
	nano datos-editoriales.yaml

# Sincronizar datos desde datos-editoriales.yaml a metadata-*.yaml
sync-datos:
	@echo "🔄 Sincronizando datos editoriales a primeras páginas..."
	@chmod +x ./scripts/sync_datos.sh
	@./scripts/sync_datos.sh
	@echo ""
	@echo "✅ Datos sincronizados. Ahora ejecuta:"
	@echo "   make print-b5"

# Ver las primeras páginas del PDF generado
view-frontmatter: print-b5
	@echo "👁️  Abriendo las primeras páginas..."
	@if command -v evince >/dev/null 2>&1; then \
		evince $(OUTPUT_DIR)/$(BOOK_NAME)-b5.pdf & \
	elif command -v okular >/dev/null 2>&1; then \
		okular $(OUTPUT_DIR)/$(BOOK_NAME)-b5.pdf & \
	else \
		echo "📖 Abre manualmente: $(OUTPUT_DIR)/$(BOOK_NAME)-b5.pdf"; \
	fi

# Listar qué placeholders faltan completar
list-todos:
	@echo "📋 Placeholders pendientes:"
	@echo ""
	@echo "En metadata-b5.yaml:"
	@grep -n "COMPLETAR_CON" metadata-b5.yaml || echo "  ✓ Ninguno"
	@echo ""
	@echo "En datos-editoriales.yaml:"
	@grep -n "\[COMPLETAR_CON_" datos-editoriales.yaml | head -20 || echo "  ✓ Ninguno"

# ===========================
# Utilidades
# ===========================
debug: libro-a4.md
	@wc -l $<
	@echo "Diagramas: $(DIAGRAMS)"

clean:
	rm -f libro-completo.md libro-a4.md libro-b5.md pandoc.log
	rm -f "$(A4)" "$(B5)"
	rm -f build/ubuntu/$(BOOK_NAME).pdf build/ubuntu/$(BOOK_NAME)-b5.pdf

structure:
	@echo "📂 Estructura actual del proyecto:"
	@find . -name "*.md" -o -name "*.yaml" -o -name "*.latex" -o -name "*.jpeg" -o -name "*.jpg" -o -name "*.png" -o -name "*.mmd" -o -name "*.html" | sort

.PHONY: release-local
release-local:
	@bash scripts/release_local.sh
