# skills-tooling — 讨论稿（全项目方案）

## 背景

参考 `/Users/yuweikang/dev/ykcode/yk_demo/skill-design-lab/COMPARE-yk-frontend-litemode.md`。
该文档对比 litemode 与 Anthropic 官方 skill-creator，结论：我们的 skill 是纯程序型，
资源复杂度为零；值得借鉴的三条（按投入产出排序）：

1. **确定性步骤脚本化**（worktree 创建、`_tmp` 检查、cleanup、merge 前校验都是固定逻辑）
2. **轻量验证手段**（quick_validate 式检查脚本，比全套 evals 便宜得多）
3. **硬约束补半句原因**（模型在边界情况服从度更高）

对比文档同时判定为假差距、**不做**的：评测闭环 / benchmark、agents/ 子代理、环境分支。

用户指示：方案覆盖**整个项目**，不只是 litemode。

## 现状盘点（9 个 SKILL.md，共 647 行）

跨 skill 的重复与确定性逻辑：

| 逻辑 | 现状 | 出现位置 |
|------|------|----------|
| worktree 路径推导 `REPO=$(basename "$(git rev-parse --show-toplevel)")` + 建分支 | 纯文本，每次靠模型手写 | litemode 第 1 节、fullmode 第 1 节、newmode `worktree` 节点、AGENTS.md |
| 章节符号禁令 | 逐字重复（自包含所需，**保留**） | 9 个 skill + AGENTS.md，共 10 处 |
| 提交前自检（`_tmp` 存在、无章节符号） | 无，靠模型自觉 | — |
| ctsync 闸门（`git status --porcelain` 分类 docs/非 docs） | 文本描述，含判断 | context-sync 第 2 节 |
| cleanup 候选列举（`<topic>.md` / `-v2` / `.newmode.yaml`） | 文本描述 | cleanup-docs-tmp 第 3 节 |
| 模块登记表检查 | **已脚本化**（先例） | `tools/check_module_registry.sh` |

分发事实：

- `tools/init.sh` 对 skill 目录整体 `cp -R`；`tools/` 目前只复制 `check_module_registry.sh` 一个文件
- 新增 `tools/*.sh` 需同步改 init.sh，否则骨架分发会漏

## 修改方案

### 改动 1：新增 `tools/yk_worktree.sh <topic>`

- 推导 `REPO` → 幂等创建 `../${REPO}-worktrees/<topic>` + 分支 `${REPO}/<topic>`
- 已存在（目录+分支都在）→ 跳过创建，仅打印绝对路径
- 打印约定行 `Worktree: <绝对路径>`（对齐 newmode「必报」要求）
- 失败非零退出

### 改动 2：新增 `tools/yk_check_ready.sh <topic>`

提交前 quick_validate，任一失败即非零退出并说明：

- `docs/_tmp/<topic>.md` 存在（discuss 轨要求）
- 工作区/暂存改动文件不含章节符号（Unicode U+00A7）
- 当前分支名符合 `${REPO}/<topic>` 约定（防「在错的分支上提交」）

### 改动 3：`tools/init.sh` 同步

- tools 段改为复制 `tools/*.sh`（或显式追加两个新脚本），保证骨架分发不漏

### 改动 4：SKILL.md 更新（涉及 litemode / fullmode / newmode，其余 6 个只补原因）

- litemode / fullmode 第 1 节路径块：`worktree` 节点改为调用 `bash tools/yk_worktree.sh <topic>`
- litemode / fullmode 的 `commit` 节点：先跑 `bash tools/yk_check_ready.sh <topic>`，失败则停
- newmode `worktree` / `commit` 节点：同样引用两脚本
- **全部 9 个 skill + AGENTS.md**：硬约束逐条补半句原因。示例：
  - 禁止章节符号 → 因为部分渲染器/字体会把它显示成乱码或异常空白
  - worktree 先于 discuss → 因为讨论稿要落在隔离检出里，主仓保持干净
  - 未 commit 不能 ctsync → 因为 ctsync 的改动范围取自提交 diff

### 明确不做

- 评测闭环 / benchmark / HTML viewer（单人单场景，过度工程）
- agents/ 子代理文件（流程单线程）
- 拆 `references/`（单文件最大 163 行，远低于 500 行红线，只保留红线意识）
- 章节符号条文**不去重**：skill 加载时各自独立，自包含是有意设计；改用脚本做 enforcement
- ctsync 闸门 / merge 步骤**不脚本化**：含冲突解决、影响判断等人工决策点，文本命令式更精确
- cleanup-docs-tmp 不脚本化：机械部分（列举 3 个候选路径）太小，判断部分（未迁结论则停）脚本替代不了

## 待定问题

1. 脚本放 `tools/`（推荐：有 `check_module_registry.sh` 先例、init.sh 已有 tools 分发段）
   还是放某 skill 的 `scripts/`（会被 cp -R 带上，但跨 skill 引用别扭）？
2. `yk_check_ready.sh` 的分支名检查会不会误伤 freemode/直接主仓操作的场景？
   （建议：分支不符时只警告不失败，或提供 `--no-branch-check`）

## 验收标准

- `yk_worktree.sh`：首次创建成功；重复执行幂等；输出 `Worktree: <绝对路径>`
- `yk_check_ready.sh`：缺 `_tmp` → 非零；含章节符号 → 非零；全绿 → 零
- `bash tools/init.sh <临时目录> --force` 后，临时目录 `tools/` 含全部脚本
- 全部改动文件无章节符号；`bash -n` 全部通过；有 shellcheck 则跑
- 各 SKILL.md 更新后流程节点顺序不变，仅引用脚本与补原因
