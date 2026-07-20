#!/usr/bin/env bash
# yk_check_ready.sh — commit 节点前的轻量自检（quick_validate）。
# 用法: bash tools/yk_check_ready.sh <topic>
# 检查项:
#   1) docs/_tmp/<topic>.md 存在（discuss 轨要求，无稿则实现失去对齐依据）
#   2) 工作区/暂存改动文件不含章节符号 U+00A7（部分渲染器/字体会显示成乱码）
#   3) 分支名符合 <repo>/<topic> 约定（仅警告不失败；freemode 等允许在别处提交）
# 任一硬检查失败即非零退出。
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "用法: bash tools/yk_check_ready.sh <topic>"
  exit 1
fi

TOPIC="$1"
ROOT="$(git rev-parse --show-toplevel)"
COMMON="$(cd "$(git rev-parse --git-common-dir)" && pwd)"
MAIN_ROOT="$(dirname "$COMMON")"
REPO="$(basename "$MAIN_ROOT")"

FAILED=0

# 1) _tmp 讨论稿必须存在
if [[ -f "$ROOT/docs/_tmp/${TOPIC}.md" ]]; then
  echo "OK: docs/_tmp/${TOPIC}.md exists"
else
  echo "FAIL: missing docs/_tmp/${TOPIC}.md"
  FAILED=1
fi

# 2) 改动文件不得含章节符号 U+00A7（UTF-8 字节序列 0xC2 0xA7）
CHANGED="$(git -C "$ROOT" status --porcelain | sed 's/^...//' || true)"
HITS=""
while IFS= read -r f; do
  [[ -z "$f" ]] && continue
  # rename 行形如 "old -> new"，只取新路径
  f="${f##* -> }"
  if [[ -f "$ROOT/$f" ]] && LC_ALL=C grep -q $'\xc2\xa7' "$ROOT/$f" 2>/dev/null; then
    HITS="${HITS}${f}"$'\n'
  fi
done <<< "$CHANGED"

if [[ -n "$HITS" ]]; then
  echo "FAIL: section sign (U+00A7) found in changed files:"
  echo "$HITS" | sed '/^$/d' | sed 's/^/  - /'
  FAILED=1
else
  echo "OK: no section sign in changed files"
fi

# 3) 分支名约定（仅警告）
BRANCH="$(git -C "$ROOT" branch --show-current)"
if [[ "$BRANCH" == "${REPO}/${TOPIC}" ]]; then
  echo "OK: branch ${BRANCH}"
else
  echo "WARN: branch '${BRANCH}' != expected '${REPO}/${TOPIC}' (warning only)"
fi

if [[ "$FAILED" -ne 0 ]]; then
  exit 1
fi
echo "OK: check_ready passed."
