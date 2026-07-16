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
- **禁止章节符号（Unicode U+00A7 / section sign）**：聊天回复、`docs/**`、`docs/_tmp/**`、commit/PR 说明、skill 正文 **一律不得出现该字符**。章节交叉引用写 **「第 N 节」** 或直接写标题（如 `见第 11.4 节` / `见「红线」`）。细则见 `chinese-documentation` skill（若本仓有）；**本条常驻生效，不依赖用户是否触发该 skill**  
