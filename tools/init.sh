#!/usr/bin/env bash
# init.sh — 一键初始化 frontend harness 骨架到新项目
# 用法: bash tools/init.sh /path/to/new-project [--force]
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

usage() {
  echo "用法: bash tools/init.sh <目标项目路径> [--force]"
  echo ""
  echo "  --force    覆盖已存在的文件（默认跳过）"
  exit 1
}

[[ $# -lt 1 ]] && usage

TARGET="$1"
FORCE=false
[[ "${2:-}" == "--force" ]] && FORCE=true

BOOTSTRAP_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if [[ ! -d "$TARGET" ]]; then
  echo -e "${RED}错误: 目标路径不存在: $TARGET${NC}"
  exit 1
fi

copied=0
skipped=0

copy_item() {
  local src="$1"
  local dst="$2"
  local name="$(basename "$src")"

  if [[ -e "$dst" ]]; then
    if $FORCE; then
      rm -rf "$dst"
    else
      echo -e "  ${YELLOW}SKIP${NC}  $name (已存在)"
      skipped=$((skipped + 1))
      return
    fi
  fi

  cp -R "$src" "$dst"
  echo -e "  ${GREEN}COPY${NC}  $name"
  copied=$((copied + 1))
}

echo "=== 初始化 frontend harness 骨架 ==="
echo "目标: $TARGET"
echo ""

# --- skills (via ykskill symlink) ---
echo "[skills]"
YKSKILL_ROOT="${YKSKILL_ROOT:-}"
if [[ -z "$YKSKILL_ROOT" ]]; then
  echo -e "${RED}错误: 未设置 YKSKILL_ROOT（ykskill 仓库根目录）${NC}"
  exit 1
fi
LINK_SCRIPT="$YKSKILL_ROOT/tools/link-skills.sh"
LOCK_TEMPLATE="$YKSKILL_ROOT/skills-lock.frontend-harness.json"

if [[ ! -f "$LINK_SCRIPT" ]]; then
  echo -e "${RED}错误: 找不到 ykskill link 脚本: $LINK_SCRIPT${NC}"
  exit 1
fi

mkdir -p "$TARGET/.agents/skills"
if [[ -e "$TARGET/skills-lock.json" ]] && ! $FORCE; then
  echo -e "  ${YELLOW}SKIP${NC}  skills-lock.json (已存在，仍尝试 link)"
else
  cp "$LOCK_TEMPLATE" "$TARGET/skills-lock.json"
  # 模板 lock 可能带机器绑定路径，落盘前用当前 YKSKILL_ROOT 重写
  sed -i.bak "s#\"ykskillRoot\": \"[^\"]*\"#\"ykskillRoot\": \"$YKSKILL_ROOT\"#" "$TARGET/skills-lock.json"
  rm -f "$TARGET/skills-lock.json.bak"
  echo -e "  ${GREEN}COPY${NC}  skills-lock.json"
  copied=$((copied + 1))
fi
bash "$LINK_SCRIPT" "$TARGET" ${FORCE:+--force}
echo ""

# --- AGENTS.md ---
echo "[root]"
copy_item "$BOOTSTRAP_DIR/AGENTS.md" "$TARGET/AGENTS.md"
echo ""

# --- docs ---
echo "[docs]"
mkdir -p "$TARGET/docs"

for subdir in dev test _tmp modules; do
  src="$BOOTSTRAP_DIR/docs/$subdir"
  [[ -d "$src" ]] && copy_item "$src" "$TARGET/docs/$subdir"
done
echo ""

# --- test-script ---
echo "[test-script]"
mkdir -p "$TARGET/test-script"

for subdir in unit integration e2e config support; do
  src="$BOOTSTRAP_DIR/test-script/$subdir"
  [[ -d "$src" ]] && copy_item "$src" "$TARGET/test-script/$subdir"
done
echo ""

# --- tools ---
echo "[tools]"
mkdir -p "$TARGET/tools"
for tool in "$BOOTSTRAP_DIR"/tools/*.sh; do
  copy_item "$tool" "$TARGET/tools/$(basename "$tool")"
done
echo ""

# --- .env.example ---
echo "[config]"
copy_item "$BOOTSTRAP_DIR/.env.example" "$TARGET/.env.example"
echo ""

# --- package.json (生成简化版) ---
echo "[package.json]"
PKG_DST="$TARGET/package.json"
if [[ -e "$PKG_DST" ]] && ! $FORCE; then
  echo -e "  ${YELLOW}SKIP${NC}  package.json (已存在)"
  skipped=$((skipped + 1))
else
  PROJECT_NAME="$(basename "$TARGET")"
  cat > "$PKG_DST" <<PKGJSON
{
  "name": "${PROJECT_NAME}",
  "private": true,
  "description": "Frontend project (bootstrapped from frontend-harness-bootstrap)",
  "scripts": {
    "test:unit": "echo \"TODO: unit runner\"",
    "test:integration": "echo \"TODO: integration mid-layer (contracts + true-net)\"",
    "test:integration:live": "echo \"TODO: true-net only\"",
    "test:e2e": "echo \"TODO: true-shell UI E2E only\"",
    "test:e2e:android": "echo \"TODO: true-shell UI E2E (android)\"",
    "test:e2e:ios": "echo \"TODO: true-shell UI E2E (ios)\"",
    "test:integration:bootstrap": "echo \"TODO: docs/test/secrets.keys.md -> .env (no commit)\"",
    "check:modules": "bash tools/check_module_registry.sh"
  }
}
PKGJSON
  echo -e "  ${GREEN}COPY${NC}  package.json (generated)"
  copied=$((copied + 1))
fi
echo ""

# --- Summary ---
echo "=== 完成 ==="
echo -e "  复制: ${copied} 项"
echo -e "  跳过: ${skipped} 项"
echo ""
echo "下一步:"
echo "  1. cd $TARGET"
echo "  2. 编辑 package.json 中的 test:* 脚本为真实 runner"
echo "  3. 编辑 docs/modules/README.md 添加你的模块"
echo "  4. 按需创建 docs/test/secrets.keys.md（勿 commit）"
