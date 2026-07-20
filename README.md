# thktree-fontend-harness-bootstrap

![Status: Pre-Alpha](https://img.shields.io/badge/status-pre--alpha-orange) ![Version](https://img.shields.io/badge/version-0.0.1--dev-blue)

大前端项目 **约定骨架**（协作 skill · 双轨 docs · test-script harness）。

> **这不是 beta。** 这是一份工作草稿 / 概念验证，用于约定对齐。

---

## 从这里开始

1. **`AGENTS.md`** — 先分清测试轨还是开发轨
2. **自己的** 进度：
   - 测试轨 → `docs/test/PROGRESS.md`
   - 开发轨 → `docs/dev/PROGRESS.md` · `docs/_tmp/`
3. 测试宪法 → `docs/test/SYSTEM.md`
4. 运行测试 → skill **`yk-frontend-project-test`** · `npm run test:unit|integration|e2e`

---

## 并行 Agent

| 轨道 | 进度 | 文档 | Skills（均在 `.agents/skills/`） |
|------|------|------|----------------------------------|
| 测试轨 | `docs/test/PROGRESS.md` | `docs/test/*` · war-stories | **`yk-frontend-project-test`** |
| 开发轨 | `docs/dev/PROGRESS.md` | `docs/dev/*` · `_tmp` · modules | **`yk-frontend-*`** |

不要勾另一条线的完成条。

---

## 脚本名

| 脚本 | 层 |
|------|-----|
| `npm run test:unit` | 单元层，无网络 |
| `npm run test:integration` | 中间层 (`test-script/integration`) |
| `npm run test:e2e` | **E2E 完成标准** = 真壳 + UI + **100% 真实 + 零 mock** |

集成测试 ≠ E2E 完成。Mock shell/IPC ≠ E2E 完成。

---

## 密钥

| 文件 | Git | 角色 |
|------|-----|------|
| `docs/test/secrets.example.md` | 提交 | 仅模板 |
| `docs/test/secrets.keys.md` | **忽略** | 真密钥 |
| `.env` | **忽略** | 运行时 |

真密钥不要写进 example。

---

## Bootstrap 职责

- **Project bootstrap（总入口）:** `README.md`, `AGENTS.md`, `docs/dev/`，`.agents/skills/`，再 **调用** test skeleton。
- **`bootstrap-test-skeleton`（叶子）:** `docs/test/`、**`test-script/`**、`yk-frontend-project-test` skill（**无** test sub-repo）。

---

## 多平台 / 多项目：默认只做「共享约定」

本节是 bootstrap 产品的 **常设原则**（日后原样或略改迁入真正 bootstrap 仓的 README）。

### 0. 背景：项目家族与「分平台」决定

本约定服务的项目家族：**Flutter（iOS / Android / Web）+ Tauri 桌面**。

移动端两个平台的操作看似大量相同，但细节差异足够多（手势、权限、键盘、安全区、flaky 点各不相同），深入抽公共测试层的研究与维护成本一直高于收益。因此决定：**test 按平台分开写**（`test-script/e2e/<platform>/`），即使 util 重复也接受——AI 时代从一个平台的测试代码借鉴、在另一个平台重写，成本接近于零，而公共抽取一旦抽错，两个平台都被拖住。

这就是下面「只做共享约定」原则的由来：共享「怎么测、测什么、叫什么」，不共享「每一行怎么点控件」。

### 1. 默认共享什么

| 共享 | 例子 |
|------|------|
| **约定** | 测试分层 (unit / integration / E2E=true shell+100% 真实)；**`test-script/`**；`docs/test` vs `docs/dev`；war-stories 双轨；skill 全在 `.agents/skills/`；case-map；secrets；**默认无 test sub-repo** |
| **模板** | 本骨架的文件形状（SYSTEM、PROGRESS、case-map 示例、gitignore 模式） |
| **词汇** | "E2E done" 的含义；`EXAMPLE-*` 自动删除；章节交叉引用写「第 N 节」 |

| 默认**不强行**共享 |
|-------------------|
| 高频变更的 UI 操作封装（taps, drivers, permission wizards） |
| 各端 flaky 等待与选择器 |
| 默认用 git sub-repo 扛全部测试 common |

### 2. 为什么只做「共享约定」（而不是胖公共代码仓）

团队常想：大量 common/util + 操作层按平台拆 + 共享代码丢进 **git 子仓**。

这种结构**看起来**很 DRY。实际上却给人和发布流程带来负担：

| 负担 | 发生什么 |
|------|---------|
| **合并税** | 改 common → 需要在子仓 **和** 每个消费方 app/平台都合并 |
| **验证税** | 合并后 **两端** Android 和 iOS（或桌面 + 移动等）都要重跑 → 开发和发布变慢 |
| **坑税** | 每个平台有不同的 flaky 点；修 A 往往破 B |
| **协调税** | 版本钉、双 PR、"请 bump 子模块" |
| **人累** | 开发者照看双平台 CI，而不是发功能 |

**AI 时代改变了天平：**

1. **模式 / tools / util 可以跨项目借鉴**（AI 移植成本低）。
2. **合并 + 双端重跑仍然很贵** — AI 省不了 CI 时间和发布耦合。
3. 因此默认是：**共享「怎么测、测什么、叫什么」；不强行共享「每一行怎么点控件」。**

### 3. 共享深度三档（默认选浅）

| 深度 | 内容 | 何时 | 双跑压力 |
|------|------|------|---------|
| **A. 仅约定（默认）** | SYSTEM 规则、case-map、PROGRESS 分轨、脚本**名**、secrets 策略 | 几乎总是 | 低 |
| **B. 低变更纯库（慎选）** | 纯函数、fixture builders、env bootstrap helpers；**少有**版本变更 | 已证明重复 + API 稳定 | 中（仅在 bump 时） |
| **C. 胖共享操作 + sub-repo（默认不选）** | Page objects、drivers、所有 E2E 操作放在一个 submodule | 仅当一个团队、一个技术栈、已证明 ROI | **高**（累死人的那种） |

Bootstrap 本身实现 **A**。消费方可审慎添加 **B**。**C** 需要书面例外审批。

### 4. 多平台（如 Flutter 双端）在本原则下怎么做

- **一份** 测试宪法 / 测试进度 / case-map。
- **场景名共用**；操作层可按平台薄拆。
- **运行入口可拆**（工具链不同，如 `test:e2e:android` / `test:e2e:ios`）。
- **不是** 两个测试 agent（除非组织真拆成两队）。
- 平台是 **测试轨下的矩阵**，不是第二套 bootstrap。

### 5. 如何避免「每次 merge 都双端重跑到累死」

即使有一点共享代码：

1. **按路径分流 CI** — 只动一侧操作层就不要强绑另一侧全量 E2E。声明跨平台影响的公共变更才双跑。
2. **金字塔** — 日常 unit + 薄中间层；设备 E2E 少而狠；全矩阵放夜间或发版门禁。
3. **禁止倒金字塔** — 不要默认每个 PR 双端完整 E2E。
4. **改 shared 必须能回答：** 影响哪些 case？本 PR 是否必须双端？

### 6. 决策清单（人与 agent）

添加共享包或 sub-repo 前，以下问题**全部为是**才能继续，否则停下：

- [ ] 是否**少改**且**与平台无关**？
- [ ] 若只靠跨项目**借鉴/移植**，是否已够用一年？
- [ ] 消费方能否**钉版本**、避免强同步发版？
- [ ] 每次消费方 merge 的双端 E2E 是否**有人愿意付 CI/时间成本**？

任一为否 → **停在约定层，或留在本平台/本仓**。

### 7. 一句话

> **Bootstrap 共享的是测试宪法，不是一堆易碎 UI 辅助的巨型公共仓。**
> 鼓励跨项目学习；**跨平台强行合代码不是默认。**

---

## 目录速览

```text
AGENTS.md
README.md
.agents/skills/           ← yk-frontend-* + project-test（unit/integration/e2e）
docs/
  test/                   ← 测试轨 + war-stories/
  dev/                    ← 开发轨 + war-stories/
  _tmp/ · modules/
test-script/              ← harness（无 sub-repo）
```

调用关系与文件清单见 `00-SIM-MANIFEST.md`。
