#!/usr/bin/env bash
# 桌面端校验：若 docs/modules/<id> 目录存在但未登记在 README 表格中，则失败退出。
set -euo pipefail

# 脚本所在目录的上级即为项目根目录
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
# 模块注册表（README 中的表格）
README="$ROOT/docs/modules/README.md"
# 各模块文档所在目录
MOD_DIR="$ROOT/docs/modules"

if [[ ! -f "$README" ]]; then
  echo "ERROR: missing $README"
  exit 1
fi

# 从 README 表格行（形如 | `id` | ...）提取已登记的模块 id，排除表头 id
TABLE_IDS=$(grep -E '^\| `' "$README" | sed -E 's/^\| `([^`]+)`.*/\1/' | grep -v '^id$' || true)

# 遍历 docs/modules 下的真实子目录（忽略 modules 根目录仅有 README 的情况）
ORPHANS=""
shopt -s nullglob
for d in "$MOD_DIR"/*/; do
  base="$(basename "$d")"
  # 目录名不在注册表中则视为孤儿模块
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
