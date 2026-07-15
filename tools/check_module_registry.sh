#!/usr/bin/env bash
# Desktop: fail if docs/modules/<id> dir exists but not in README table.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
README="$ROOT/docs/modules/README.md"
MOD_DIR="$ROOT/docs/modules"

if [[ ! -f "$README" ]]; then
  echo "ERROR: missing $README"
  exit 1
fi

TABLE_IDS=$(grep -E '^\| `' "$README" | sed -E 's/^\| `([^`]+)`.*/\1/' | grep -v '^id$' || true)

# Only check real subdirs (ignore if only README at modules root)
ORPHANS=""
shopt -s nullglob
for d in "$MOD_DIR"/*/; do
  base="$(basename "$d")"
  if ! echo "$TABLE_IDS" | grep -qx "$base"; then
    ORPHANS="${ORPHANS}${base}"$'\n'
  fi
done

if [[ -n "${ORPHANS// }" ]]; then
  echo "ERROR: docs/modules/ has directories NOT in registry:"
  echo "$ORPHANS" | sed '/^$/d' | sed 's/^/  - /'
  exit 1
fi

echo "OK: module registry check passed."
