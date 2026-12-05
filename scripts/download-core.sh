#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${1:-$ROOT/build/server}"
MC_VERSION="1.21.4"
PURPUR_BUILD="2416"
DATAPACK_VERSION_ID="Gu9qNQfD"
PLUGIN_VERSIONS=(
  "EssentialsX|SKQwLLoQ"
  "LuckPerms|b0mk8uS6"
  "CoreProtect-CE|anOhDobp"
  "AuraSkills|fRvQaJjA"
)

command -v curl >/dev/null || { echo "Falta curl." >&2; exit 1; }
command -v jq >/dev/null || { echo "Falta jq." >&2; exit 1; }
command -v sha512sum >/dev/null || { echo "Falta sha512sum." >&2; exit 1; }
mkdir -p "$OUT/plugins" "$OUT/world/datapacks"

echo "[1/3] Descargando Purpur $MC_VERSION build $PURPUR_BUILD..."
curl --fail --location --retry 3 \
  "https://api.purpurmc.org/v2/purpur/$MC_VERSION/$PURPUR_BUILD/download" \
  --output "$OUT/purpur-$MC_VERSION-$PURPUR_BUILD.jar"

echo "[2/3] Descargando plugins fijados desde Modrinth..."
for entry in "${PLUGIN_VERSIONS[@]}"; do
  name="${entry%%|*}"
  version_id="${entry##*|}"
  META="$(curl --fail --silent --show-error "https://api.modrinth.com/v2/version/$version_id")"
  FILE_URL="$(printf '%s' "$META" | jq -r '.files[] | select(.primary == true) | .url' | head -n1)"
  FILE_NAME="$(printf '%s' "$META" | jq -r '.files[] | select(.primary == true) | .filename' | head -n1)"
  EXPECTED_SHA512="$(printf '%s' "$META" | jq -r '.files[] | select(.primary == true) | .hashes.sha512' | head -n1)"
  if [[ -z "$FILE_URL" || "$FILE_URL" == "null" || -z "$FILE_NAME" || "$FILE_NAME" == "null" ]]; then
    echo "No se pudo resolver el archivo oficial para $name ($version_id)." >&2
    exit 1
  fi
  echo "  - $name ($version_id)"
  curl --fail --location --retry 3 "$FILE_URL" --output "$OUT/plugins/$FILE_NAME"
  if [[ -n "$EXPECTED_SHA512" && "$EXPECTED_SHA512" != "null" ]]; then
    ACTUAL_SHA512="$(sha512sum "$OUT/plugins/$FILE_NAME" | awk '{print $1}')"
    [[ "$ACTUAL_SHA512" == "$EXPECTED_SHA512" ]] || {
      echo "SHA-512 incorrecto para $name; archivo rechazado." >&2
      rm -f "$OUT/plugins/$FILE_NAME"
      exit 1
    }
  fi
done

echo "[3/3] Descargando Dungeons and Taverns v4.6.3 desde Modrinth..."
META="$(curl --fail --silent --show-error "https://api.modrinth.com/v2/version/$DATAPACK_VERSION_ID")"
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

Plugins descargados: EssentialsX 2.21.0, LuckPerms 5.5.71 Bukkit, CoreProtect CE 23.0 y AuraSkills 2.2.8.
GraveVault sigue pendiente de validar con dos cuentas antes de usarlo.
No subas este directorio ni mundos/datos privados al repositorio.
EOF
