#!/usr/bin/env bash
# Exporta informe.md a PDF con pandoc + typst, en formato compacto de 3 páginas.
# Ejecuta desde la raíz del repositorio:
#   bash scripts/exportar_pdf.sh
#
# Requiere: pandoc y typst. Las figuras se leen de figuras/ y el PDF resultante
# es informe_ENTREGA.pdf.

set -euo pipefail

if [ ! -f informe.md ] || [ ! -d figuras ]; then
  echo "Ejecuta este script desde la raíz del repositorio." >&2
  exit 1
fi

if ! command -v pandoc >/dev/null 2>&1; then
  echo "Falta pandoc." >&2
  exit 1
fi

if ! command -v typst >/dev/null 2>&1; then
  if [ -x /opt/miniforge/bin/typst ]; then
    export PATH="/opt/miniforge/bin:$PATH"
  else
    echo "Falta typst." >&2
    exit 1
  fi
fi

metadata=$(mktemp --suffix=.yaml)
trap 'rm -f "$metadata"' EXIT
cat > "$metadata" <<'YAML'
papersize: a4
margin:
  x: 2.1cm
  y: 2.1cm
fontsize: 10.5pt
mainfont: "Libertinus Serif"
linestretch: 1.0
YAML

pandoc --from=markdown --to=typst --pdf-engine=typst \
  --metadata-file="$metadata" informe.md -o informe_ENTREGA.pdf

echo "Generado informe_ENTREGA.pdf"
