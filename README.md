<div align="right">

English · **[中文](README_zh-CN.md)**

</div>

# thktree-fontend-harness-bootstrap

Frontend / 全栈项目 **约定骨架**（协作 skill · 双轨 docs · test-script harness）。

> **Status：** 已从 `thktree-tauri/tmp/bootstrap-greenfield-sim` **迁出为独立仓**。  
> 用途：新项目 bootstrap 对照树 / 约定真源之一；产品仓（如 `thktree-tauri`）按此结构对齐。

---

## Start here / 从这里开始

1. **`AGENTS.md`** — pick **test** vs **dev** agent track / 先分清测试轨还是开发轨  
2. **Your** progress / **自己的** 进度：  
   - Test → `docs/test/PROGRESS.md`  
   - Dev → `docs/dev/PROGRESS.md` · `docs/_tmp/`  
3. Test constitution → `docs/test/SYSTEM.md`  
4. Run tests → skill **`yk-frontend-project-test`** · `npm run test:unit|integration|e2e`  

---

## Parallel agents / 并行 agent

| Track | Progress | Docs | Skills（均在 `.agents/skills/`） |
|-------|----------|------|----------------------------------|
| Test | `docs/test/PROGRESS.md` | `docs/test/*` · war-stories | **`yk-frontend-project-test`** |
| Dev | `docs/dev/PROGRESS.md` | `docs/dev/*` · `_tmp` · modules | **`yk-frontend-*`** |

Do not mark the other track’s slices complete.  
不要勾另一条线的完成条。

---

## Scripts (names) / 脚本名

| Script | Layer / 层 |
|--------|------------|
| `npm run test:unit` | Unit, no network / 无网 |
| `npm run test:integration` | Mid-layer (`test-script/integration`) / 中间层 |
| `npm run test:e2e` | **E2E complete bar** = true shell + UI + **100% real + zero mock** |

Integration ≠ E2E done. Mock shell/IPC ≠ E2E done.

---

## Secrets / 密钥

| File | Git | Role |
|------|-----|------|
| `docs/test/secrets.example.md` | commit | Template only / 仅模板 |
| `docs/test/secrets.keys.md` | **ignore** | Real keys / 真密钥 |
| `.env` | **ignore** | Runtime / 运行时 |

Never put real keys in the example. / 真密钥不要写进 example。

---

## Bootstrap roles / Bootstrap 职责

- **Project bootstrap（总入口）:** `README.md`, `AGENTS.md`, `docs/dev/`，`.agents/skills/`，再 **调用** test skeleton。  
- **`bootstrap-test-skeleton`（叶子）:** `docs/test/`、**`test-script/`**、`yk-frontend-project-test` skill（**无** test sub-repo）。  

---

## Multi-platform & multi-project: share **conventions only**  
## 多平台 / 多项目：默认只做「共享约定」

This section is a **standing principle** of the bootstrap product.  
本节是 bootstrap 产品的 **常设原则**（日后原样或略改迁入真正 bootstrap 仓的 README）。

### 1. What we share by default / 默认共享什么

| Share / 共享 | Examples / 例子 |
|--------------|-----------------|
| **Conventions / 约定** | Test layers (unit / integration / E2E=true shell+100% real); **`test-script/`**；`docs/test` vs `docs/dev`；war-stories 双轨；skill 全在 `.agents/skills/`；case-map；secrets；**no default test sub-repo** |
| **Templates / 模板** | This scaffold’s file shapes (SYSTEM, PROGRESS, case-map examples, gitignore patterns) |
| **Vocabulary / 词汇** | What “E2E done” means; `EXAMPLE-*` auto-delete; section refs as `section N` |

| Do **not** force-share by default / 默认不强行共享 |
|-----------------------------------------------------|
| High-churn UI operation layers (taps, drivers, permission wizards) / 高频变更的 UI 操作封装 |
| Platform-specific flaky waits and selectors / 各端 flaky 等待与选择器 |
| A git **submodule / sub-repo** of “all common test code” as the default architecture / 默认用 sub-repo 扛全部测试 common |

### 2. Why “conventions only” (not a fat shared code repo)  
### 为什么只做「共享约定」（而不是胖公共代码仓）

Teams often want: lots of `common` / `util` + platform-specific ops + put shared code in a **git sub-repository**.  
团队常想：大量 common/util + 操作层按平台拆 + 共享代码丢进 **git 子仓**。

That structure **looks** DRY. In practice it taxes humans and release trains:

| Tax / 税 | What happens / 发生什么 |
|----------|-------------------------|
| **Merge tax / 合并税** | One change to common → merge in sub-repo **and** every consumer app/platform |
| **Verify tax / 验证税** | After merge, **both** Android and iOS (or desktop + mobile, etc.) must re-run → slower dev & release |
| **Pit tax / 坑税** | Each platform has different flaky points; a fix for A often breaks B |
| **Coord tax / 协调税** | Version pins, dual PRs, “please bump the submodule” |
| **Human fatigue / 人累** | Developers babysit dual-platform CI instead of shipping features |

**AI era changes the balance / AI 时代改变了天平：**

1. **Patterns, tools, utils can be borrowed across projects** (AI ports a util from project A → B cheaply).  
   **模式 / tools / util 可以跨项目借鉴**（AI 移植成本低）。  
2. **Merge + dual-platform re-test remains expensive** — AI does not remove CI minutes or release coupling.  
   **合并 + 双端重跑仍然很贵** — AI 省不了 CI 时间和发布耦合。  
3. Therefore the default is:  
   **Share how we test and what we call things; do not force-share every line of how we tap the UI.**  
   **共享「怎么测、测什么、叫什么」；不强行共享「每一行怎么点控件」。**

### 3. Three depths of sharing (pick shallow by default)  
### 共享深度三档（默认选浅）

| Depth | What / 内容 | When / 何时 | Dual-run pressure |
|-------|-------------|-------------|-------------------|
| **A. Conventions only（默认）** | SYSTEM rules, case-map, PROGRESS split, script **names**, secrets policy | Almost always / 几乎总是 | Low |
| **B. Slow-moving pure libs（慎选）** | Pure functions, fixture builders, env bootstrap helpers; **rare** version bumps | Proven duplication + stable API | Medium (only on bump) |
| **C. Fat shared ops + sub-repo（默认不选）** | Page objects, drivers, all E2E ops in one submodule | Only if one team, one stack, proven ROI | **High** (the fatigue case) |

Bootstrap itself implements **A**. Consumers may later add **B** deliberately. **C** needs an explicit written exception.

### 4. Multi-platform (e.g. Flutter Android + iOS) under this principle  
### 多平台（如 Flutter 双端）在本原则下怎么做

- **One** `docs/test/` constitution + **one** test PROGRESS + **one** case-map.  
  **一份** 测试宪法 / 测试进度 / case-map。  
- **Shared** scenario names (user journeys); **optional** thin `platform/android` · `platform/ios` ops.  
  **场景名共用**；操作层可按平台薄拆。  
- **Separate run scripts / CI jobs** (`test:e2e:android` / `test:e2e:ios`) — tooling differs.  
  **运行入口可拆**（工具链不同）。  
- **Not** two agent identities (test-android vs test-ios) unless orgs are truly split.  
  **不是** 两个测试 agent（除非组织真拆成两队）。  
- Platform is a **matrix under the test track**, not a second bootstrap product.  
  平台是 **测试轨下的矩阵**，不是第二套 bootstrap。

### 5. How to avoid “every merge retests both platforms”  
### 如何避免「每次 merge 都双端重跑到累死」

Even with a little shared code:

1. **Path-filtered CI** — touch only iOS ops → don’t require full Android E2E on that PR (and vice versa). Common bumps that claim cross-platform impact → then both.  
   **按路径分流 CI** — 只动一侧操作层就不要强绑另一侧全量 E2E。  
2. **Pyramid** — daily unit + thin mid-layer; device E2E few and sharp; full matrix on nightly / release gate.  
   **金字塔** — 日常 unit；设备 E2E 少而狠；全矩阵放夜间或发版门禁。  
3. **No inverted pyramid** — do not make “every PR = full dual-platform E2E” the default.  
   **禁止倒金字塔** — 不要默认每个 PR 双端完整 E2E。  
4. **Shared lib changes must answer:** which cases? must this PR run both platforms?  
   **改 shared 必须能回答：** 影响哪些 case？本 PR 是否必须双端？  

### 6. Decision checklist (for humans & agents)  
### 决策清单（人与 agent）

Before adding a shared package or sub-repo, answer **yes** to all or stop:

- [ ] Is this **slow-changing** and **platform-agnostic**?  
  是否 **少改** 且 **与平台无关**？  
- [ ] Would AI-style **copy/adapt** across projects be enough for the next year?  
  若只靠跨项目 **借鉴/移植**，是否已够用一年？  
- [ ] Can consumers **version-pin** and avoid synchronized releases?  
  消费方能否 **钉版本**、避免强同步发版？  
- [ ] Is dual-platform E2E on every consumer merge **explicitly funded** (time/CI)?  
  每次消费方 merge 的双端 E2E 是否 **有人愿意付 CI/时间成本**？  

If any answer is no → **keep it convention-level or local to the platform/repo**.  
任一为否 → **停在约定层，或留在本平台/本仓**。

### 7. One-liner / 一句话

> **Bootstrap shares the testing constitution, not a monorepo of flaky UI helpers.**  
> **Bootstrap 共享的是测试宪法，不是一堆易碎 UI 辅助的巨型公共仓。**  
> Cross-project learning is encouraged; **forced code merge across platforms is not the default.**  
> 鼓励跨项目学习；**跨平台强行合代码不是默认。**

---

## Layout sketch / 目录速览

```text
AGENTS.md
README.md
.agents/skills/           ← yk-frontend-* + project-test（unit/integration/e2e）
docs/
  test/                   ← test 轨 + war-stories/
  dev/                    ← dev 轨 + war-stories/
  _tmp/ · modules/
test-script/              ← harness（无 sub-repo）
```

See `00-SIM-MANIFEST.md` for call graph and file inventory.  
调用关系与文件清单见 `00-SIM-MANIFEST.md`。
