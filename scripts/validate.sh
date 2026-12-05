#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "[SURVIVAL D] Validando estructura y sintaxis..."
for path in README.md manifest.yml docs/SECURITY.md config/server.properties.template plugins/README.md datapacks/README.md; do
  test -s "$path" || { echo "Falta archivo requerido: $path" >&2; exit 1; }
done

grep -Eq '^online-mode=true$' config/server.properties.template || {
  echo "La plantilla debe mantener online-mode=true." >&2
  exit 1
}
grep -Eq '^max-players=3$' config/server.properties.template
grep -Eq '^view-distance=6$' config/server.properties.template
grep -Eq '^simulation-distance=4$' config/server.properties.template

for script in scripts/*.sh; do\n  bash -n "$script" || { echo "Sintaxis inválida: $script" >&2; exit 1; }\ndone\n\nif find . -type f \( -name '*.jar' -o -name '*.db' -o -name '*.sqlite' -o -name 'ops.json' -o -name 'whitelist.json' -o -name '.env' \) -not -path './.git/*' | grep -q .; then
  echo "Se encontraron binarios o datos privados que no deben versionarse." >&2
  exit 1
fi

echo "Validación básica correcta."
