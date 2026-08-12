# Agent 与测试体系（唯一活文档）

> 绿地宪法。交叉引用写 **第 N 节**。

## 1. 阅读顺序

1. `docs/test/PROGRESS.md`
2. **本文件**
3. `docs/test/case-map.md`
4. `docs/modules/README.md` — **模块 id 注册表**（ctsync / 归属用）
5. `docs/test/secrets.example.md` — 需要密钥时再读

## 2. 先对齐再写代码

仅讨论，直到完成标准 / 非目标 / 验证方式清楚。  
有冲突 → 停下 → 列出 → 用户拍板。

## 3. 分层与目录

| 层 | 命令 | 含义 | Flutter 玩法（骨架母语） |
|----|------|------|--------------------------|
| Unit | `test:unit` | 快，无网络 | `flutter test test/unit/` |
| Integration | `test:integration` | 中间层真 API / 契约 — **不是** E2E | `flutter test test/widget/` + 契约测试 |
| **E2E** | `test:e2e` | 真壳 UI + **100% 真实 + 零 mock** | `flutter test integration_test/`（真机/模拟器 + 真后端）或 `flutter drive` |

```text
docs/
  test/                 # 测试轨
  modules/README.md     # ★ 模块注册表
  _tmp/<topic>.md       # ★ chat 轨
test-script/
  unit/ integration/ e2e/
    e2e/<platform>/   # 真壳 E2E 按平台分目录（android / ios / web / desktop）；不抽跨平台公共层
```

## 4. 硬规则

1. **E2E 完成** 仅当 `npm run test:e2e` 全绿（真壳 + 零 mock）。
2. Integration 全绿 ≠ E2E 完成。
3. 模块 id **只认** `docs/modules/README.md`。
4. 新模块：登记表增行 → FEATURES → mkdir → 代码。禁止静默发明名字。
5. 两人同功能并行：先合并的 slug 胜出。
6. 密钥只放 gitignore 的 `docs/test/secrets.keys.md` → `.env`。
7. Chat 连续性：`docs/_tmp/<topic>.md`（不靠聊天记忆）。
8. topic = worktree 目录名 = 分支 slug。

## 5. 协作模式（≠ 测试分层）

| 模式 | 默认 | worktree | 文档 |
|------|------|----------|------|
| litemode | 是 | 是 + 路径 + merge | 有 `_tmp` 则读；需要时读真源 |
| fullmode | 否 | 是 + 路径 + merge | 写 `_tmp` + 计划 + **ctsync** |
| freemode | 否 | 可选 | 不强制 |

## 6. 流程全景与门禁

```text
topic → _tmp 讨论 → go-gate → worktree → 实现（读模块 README）
  → fullmode: ctsync（diff + 注册表 + 确认）→ commits → merge
```

| 失败场景 | 守卫 |
|----------|------|
| 新 chat 无记忆 | 读 `_tmp/<topic>.md` |
| 同一模块两个名字 | 注册表；先合并的 id |
| ctsync 写错目录 | 只认注册表 + 人工确认 |
| 假 E2E 完成 | 只认 `test:e2e` 真壳 |
| 未合并的工作 | yk-frontend-litemode/fullmode 必须 merge |
| 验收不清 | go-gate 停下 |

## 7. ctsync（摘要）

1. git diff
2. 读 `docs/modules/README.md`
3. 路径 → 仅映射已登记 id
4. 影响清单 → 用户确认 → 改 doc
5. 不 commit

## 8. 变更日志

### 2026-07-15 — 模块注册表 + 流程门禁 + 去掉 docs/dev 空轨

- `docs/modules/README.md` 模板；移除空的 docs/dev 轨。
- Chat = `_tmp`；测试 = `docs/test`；实现 = 进度指针 + `_tmp` 链接。
- ctsync：注册表优先；禁止发明模块目录。
