# Manifest — frontend harness bootstrap 约定骨架

> 仓路径：`frontend-harness-bootstrap`  
> 从产品仓 `tmp/bootstrap-greenfield-sim` **迁出** 为独立模板仓。  
> 约定来自真实产品实践定稿；产品仓对齐本仓结构，不必在产品仓 `tmp/` 再维护第二份。

---

## 调用关系

```text
bootstrap-project
│
├─ README.md · AGENTS.md
├─ .agents/skills/          # 全部 skill（yk-frontend-*）
├─ docs/dev/                # 实现进度指针（Next action + _tmp 链接）
├─ docs/test/               # 测试轨
├─ docs/_tmp/               # 协作轨（Chat 讨论稿）· docs/modules/
├─ test-script/             # unit / integration / e2e harness
└─ tools/
```

---

## 并行 agent

| Agent | Progress | Docs | Skill |
|-------|----------|------|--------|
| **Dev** | `docs/dev/PROGRESS.md` | `docs/dev/*` · `_tmp` · modules | `yk-frontend-*` |
| **Test** | `docs/test/PROGRESS.md` | `docs/test/*` · `test-script/` | **`yk-frontend-project-test`** |

进度必须拆开，禁止抢同一 Next action。  
Skill **一律** `.agents/skills/`。

---

## 目录树

```text
.agents/
  skills/
    yk-frontend-litemode/ yk-frontend-fullmode/ yk-frontend-freemode/ yk-frontend-newmode/
    yk-frontend-merge/ yk-frontend-context-sync/ yk-frontend-ctsync/ yk-frontend-cleanup-docs-tmp/
    yk-frontend-project-test/

docs/
  _tmp/
  modules/
  dev/
    PROGRESS.md
    README.md
    war-stories/
  test/
    PROGRESS.md
    SYSTEM.md
    case-map.md
    secrets.example.md
    war-stories/

test-script/
  unit/ integration/ e2e/ config/ support/
```

---

## 审阅

```bash
find . -type f -not -path './.git/*' | sort
```
