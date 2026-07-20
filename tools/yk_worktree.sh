#!/usr/bin/env bash
# yk_worktree.sh — 幂等创建 yk-frontend 流程的 topic worktree 与分支。
# 用法: bash tools/yk_worktree.sh <topic>
# 约定: worktree 在 ../<repo>-worktrees/<topic>，分支名 <repo>/<topic>。
# 已存在则跳过创建，只打印路径；重复执行安全。
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "用法: bash tools/yk_worktree.sh <topic>"
  exit 1
fi

TOPIC="$1"
# 从 git 公共目录反推主仓根：在主仓或任一 worktree 里跑都得到同一结果
COMMON="$(cd "$(git rev-parse --git-common-dir)" && pwd)"
MAIN_ROOT="$(dirname "$COMMON")"
REPO="$(basename "$MAIN_ROOT")"
WORKTREE_DIR="$(dirname "$MAIN_ROOT")/${REPO}-worktrees/${TOPIC}"
BRANCH="${REPO}/${TOPIC}"

if [[ -d "$WORKTREE_DIR" ]] && git worktree list --porcelain | grep -qx "worktree ${WORKTREE_DIR}"; then
  echo "SKIP: worktree already exists"
  echo "Worktree: ${WORKTREE_DIR}"
  exit 0
fi

if git show-ref --verify --quiet "refs/heads/${BRANCH}"; then
  git worktree add "$WORKTREE_DIR" "$BRANCH"
else
  git worktree add "$WORKTREE_DIR" -b "$BRANCH"
fi

echo "Worktree: ${WORKTREE_DIR}"
