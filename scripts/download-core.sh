#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/build/server}"
MC_VERSION="1.21.4"
PURPUR_BUILD="2416"
MODRINTH_VERSION_ID="Gu9qNQfD"

command -v curl >/dev/null || { echo "Falta curl." >&2; exit 1; }
command -v jq >/dev/null || { echo "Falta jq." >&2; exit 1; }
mkdir -p "$OUT/plugins" "$OUT/world/datapacks"

echo "[1/2] Descargando Purpur $MC_VERSION build $PURPUR_BUILD..."
curl --fail --location --retry 3 \
  "https://api.purpurmc.org/v2/purpur/$MC_VERSION/$PURPUR_BUILD/download" \
  --output "$OUT/purpur-$MC_VERSION-$PURPUR_BUILD.jar"

echo "[2/2] Descargando Dungeons and Taverns v4.6.3 desde Modrinth..."
META="$(curl --fail --silent --show-error \
  "https://api.modrinth.com/v2/version/$MODRINTH_VERSION_ID")"
FILE_URL="$(printf '%s' "$META" | jq -r '.files[] | select(.primary == true) | .url' | head -n1)"
FILE_NAME="$(printf '%s' "$META" | jq -r '.files[] | select(.primary == true) | .filename' | head -n1)"
EXPECTED_SHA512="$(printf '%s' "$META" | jq -r '.files[] | select(.primary == true) | .hashes.sha512' | head -n1)"

if [[ -z "$FILE_URL" || "$FILE_URL" == "null" || -z "$FILE_NAME" || "$FILE_NAME" == "null" ]]; then
  echo "No se pudo resolver el archivo oficial de Modrinth." >&2
  exit 1
fi

curl --fail --location --retry 3 "$FILE_URL" --output "$OUT/world/datapacks/$FILE_NAME"
if [[ -n "$EXPECTED_SHA512" && "$EXPECTED_SHA512" != "null" ]]; then
  ACTUAL_SHA512="$(sha512sum "$OUT/world/datapacks/$FILE_NAME" | awk '{print $1}')"
  [[ "$ACTUAL_SHA512" == "$EXPECTED_SHA512" ]] || {
    echo "El SHA-512 del datapack no coincide; archivo rechazado." >&2
    rm -f "$OUT/world/datapacks/$FILE_NAME"
    exit 1
  }
fi

cat <<EOF
Descargas base listas en: $OUT

- Servidor: purpur-$MC_VERSION-$PURPUR_BUILD.jar
- Datapack: world/datapacks/$FILE_NAME

Falta instalar los plugins desde sus páginas oficiales y probarlos en el hosting.
GraveVault sigue pendiente de validar con dos cuentas antes de usarlo.
No subas este directorio ni mundos/datos privados al repositorio.
EOF
