#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

bash scripts/validate.sh
mkdir -p dist
OUT="${1:-dist/SURVIVAL-D-config.zip}"
mkdir -p "$(dirname "$OUT")"

zip -r "$OUT" \
  README.md manifest.yml LICENSE-NOTICES.md .gitignore \
  docs config plugins datapacks permissions backups scripts \
  -x '*/.DS_Store' '*/Thumbs.db' '*/world*/*' '*/logs/*' '*/backups/*'

echo "Paquete creado: $OUT"
echo "Este ZIP contiene documentación, plantillas y scripts; no incluye el servidor Purpur ni plugins/datapacks binarios."
