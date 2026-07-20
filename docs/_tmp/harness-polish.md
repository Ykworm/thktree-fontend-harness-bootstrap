# harness-polish — 讨论稿（两条工作流）

## 背景

本 topic 合并两条工作流：

- **W1 skills 工具化**：源自 `yk_demo/skill-design-lab/COMPARE-yk-frontend-litemode.md`
  （litemode vs 官方 skill-creator）。原 topic `skills-tooling` 的分支名被「文档中文化」
  工作截胡并已合入 main（PR #1），方案本身一行未实现；旧讨论稿
  `docs/_tmp/skills-tooling.md` 残留 main，本 topic 一并清理。
- **W2 test 分平台**：项目家族为 Flutter（iOS / Android / Web）+ Tauri。移动端两平台
  操作看似相同，细节差异多，不值得深入抽公共测试层；util 重复可接受——AI 时代从
  一个平台的测试代码借鉴、在另一个平台重写，成本接近于零。因此 test 按平台分开，
  不抽 common。README 现有「共享约定」一节只有原则没有这个故事，骨架也没有平台维度。

## W1：skills 工具化（沿用 skills-tooling 讨论稿结论）

### 现状盘点（9 个 SKILL.md，共 647 行）

| 逻辑 | 现状 | 出现位置 |
|------|------|----------|
| worktree 路径推导 + 建分支 | 纯文本，每次靠模型手写 | litemode、fullmode、newmode `worktree` 节点、AGENTS.md |
| 章节符号禁令 | 逐字重复（自包含所需，**保留**） | 9 个 skill + AGENTS.md |
| 提交前自检（`_tmp` 存在、无章节符号、分支名） | 无，靠模型自觉 | — |
| 模块登记表检查 | **已脚本化**（先例） | `tools/check_module_registry.sh` |

分发事实：`tools/init.sh` 对 skill 目录整体 `cp -R`；`tools/` 只复制
`check_module_registry.sh`，新增脚本需同步改 init.sh。

### 改动

1. 新增 `tools/yk_worktree.sh <topic>`：幂等建 `../${REPO}-worktrees/<topic>` +
   分支 `${REPO}/<topic>`；已存在则跳过并打印；输出 `Worktree: <绝对路径>`；失败非零
2. 新增 `tools/yk_check_ready.sh <topic>`：提交前自检，任一失败非零——
   `docs/_tmp/<topic>.md` 存在；改动文件无章节符号（U+00A7）；
   分支名符合 `${REPO}/<topic>`（不符**只警告不失败**，避免误伤 freemode）
3. `tools/init.sh`：tools 段改为复制 `tools/*.sh`
4. SKILL.md：litemode / fullmode / newmode 的 `worktree`、`commit` 节点引用两脚本；
   全部 9 个 skill + AGENTS.md 的硬约束逐条补半句原因（如：禁止章节符号，
   因为部分渲染器/字体会显示成乱码或异常空白）

### 明确不做

- 评测闭环 / benchmark、agents/ 子代理、拆 `references/`（单文件最大 163 行，远低于 500 红线）
- 章节符号条文不去重（skill 各自独立加载，自包含是有意设计；改用脚本 enforcement）
- ctsync 闸门 / merge / cleanup 不脚本化（含人工判断点，文本命令式更精确）

## W2：test 分平台

### 改动

1. **README 补故事**：「多平台 / 多项目」一节补上项目家族背景
   （Flutter iOS/Android/Web + Tauri）与「宁可重复不抽公共」的推理
   （细节差异多 → 抽取成本高；AI 借鉴重写成本低）——让原则有据可查，不是空降规矩
2. **`test-script/` 加平台维度**：`e2e/` 下按平台分子目录（如 `e2e/android/`、
   `e2e/ios/`、`e2e/web/`、`e2e/desktop/`），各平台自带 README 占位；
   `unit/` `integration/` 默认**不**分平台（纯逻辑无平台差异时），需要时自行加子目录
3. **init.sh / package.json 示例**：runner 示例改分平台命名
   （`test:e2e:android` / `test:e2e:ios` 等 TODO 占位），与 README 既有措辞对齐
4. **`test-script/README.md` / `docs/test/`**：目录表补平台分目录说明

### 明确不做

- 不抽任何跨平台公共操作层 / page object（正是本工作流反对的事）
- 不动 `config/` `support/` 现有结构
- 不替消费项目决定具体平台清单——骨架只给「分平台」的形状与命名约定

## 收尾杂项

- 删除 main 残留的 `docs/_tmp/skills-tooling.md`（内容已并入本稿）

## 实现计划（plan 节点）

按序执行；每步完成即验证，不攒到最后。

1. **W1 脚本**：新建 `tools/yk_worktree.sh`、`tools/yk_check_ready.sh`
   （bash，`set -euo pipefail`，中文输出，风格对齐 `tools/check_module_registry.sh`）
2. **脚本自测**：
   - `bash -n` 两脚本；有 shellcheck 则跑
   - `yk_worktree.sh`：对不存在 topic 创建成功；重复执行幂等；输出含 `Worktree: <绝对路径>`
     （验证用临时 topic，验完 `git worktree remove` + 删分支清理干净）
   - `yk_check_ready.sh harness-polish`：本 worktree 全绿 → 零；
     临时删掉/改名 `_tmp` 场景 → 非零；造一个含章节符号的暂存文件 → 非零
3. **init.sh**：tools 段改为复制 `tools/*.sh`；生成的 package.json 里 `test:e2e`
   占位改为分平台示例（`test:e2e:android` / `test:e2e:ios` 等 TODO echo）
4. **SKILL.md（3 个改流程引用）**：litemode 第 1/2 节、fullmode 第 1/2 节、
   newmode 第 4 节 worknode 表——`worktree` 节点写 `bash tools/yk_worktree.sh <topic>`，
   `commit` 节点写先跑 `bash tools/yk_check_ready.sh <topic>`，失败则停
5. **硬约束补原因（9 个 SKILL.md + AGENTS.md）**：逐条补半句，不重排、不改禁令本身
6. **W2 平台目录**：新建 `test-script/e2e/android/`、`e2e/ios/`、`e2e/web/`、
   `e2e/desktop/`（各带 README 占位，说明本平台 runner 与 case 归属）；
   **删除 `e2e/common/`**（与按平台分语义重叠，go-gate ② 确认可删）；
   `e2e/legacy/`、`e2e/support/` 保留不动
7. **W2 文档**：`test-script/README.md` 目录表把 `e2e/common` 行改为平台行；`test-script/e2e/README.md`
   写清「case 按平台分目录」新约定；`README.md` 多平台节补故事段落；
   `docs/test/README.md`、`docs/test/SYSTEM.md` 若提及 e2e 目录结构则小补
8. **收尾**：删除 `docs/_tmp/skills-tooling.md`（main 残留，内容已并入本稿）
9. **总验证**：全仓 grep 无章节符号；`bash tools/init.sh <临时目录> --force`
   验证分发（tools 全脚本 + 分平台 runner + e2e 平台目录），验完删临时目录
10. **commit**：一个 commit（代码+文档同属骨架改动），message 不含章节符号

注意：本 topic 的 `yk_check_ready.sh` 自验时，`_tmp` 指 `docs/_tmp/harness-polish.md`。

## 验收标准

- W1：`yk_worktree.sh` 首次创建成功、重复执行幂等；`yk_check_ready.sh` 缺 `_tmp` → 非零、
  含章节符号 → 非零、全绿 → 零；`bash tools/init.sh <临时目录> --force` 后 tools/ 含全部脚本
- W2：README 故事段落成文；`test-script/e2e/` 出现平台子目录；init.sh 生成
  分平台 runner 占位
- 全部改动文件无章节符号；`bash -n` 全过；SKILL.md 节点顺序不变，仅引用脚本与补原因
