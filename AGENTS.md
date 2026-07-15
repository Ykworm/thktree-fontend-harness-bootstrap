# Agents — thktree-fontend-harness-bootstrap

## 路径推导

```bash
REPO=$(basename "$(git rev-parse --show-toplevel)")
# worktree: ../${REPO}-worktrees/<topic>
# branch:   ${REPO}/<topic>
```

## Skills（全部在 `.agents/skills/`）

| 触发 | skill |
|------|--------|
| litemode（默认） | `yk-frontend-litemode/` |
| fullmode | `yk-frontend-fullmode/` |
| freemode | `yk-frontend-freemode/` |
| newmode | `yk-frontend-newmode/`（组合 step → 生成 `docs/_tmp/<topic>.newmode.yaml`） |
| merge | `yk-frontend-merge/` |
| ctsync | `yk-frontend-context-sync/` · `yk-frontend-ctsync/` |
| 清理 `docs/_tmp` 讨论稿 | `yk-frontend-cleanup-docs-tmp/` |
| **测试** unit / integration / e2e | **`yk-frontend-project-test/`** |

## 三轨

| 轨 | 路径 |
|----|------|
| Chat | `docs/_tmp/<topic>.md` |
| Dev | `docs/dev/` · **`docs/dev/war-stories/`** |
| Test | `docs/test/` · `test-script/` · **`docs/test/war-stories/`** |

## 硬规则

- E2E 完成只认：`npm run test:e2e` 真壳 + 零 mock  
- `test:integration` ≠ E2E  
- 模块 id 只认 `docs/modules/README.md`  
- `npm run check:modules` 或 `bash tools/check_module_registry.sh`  
