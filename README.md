<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="frontend-harness-bootstrap：给大前端新项目铺好协作 skill、双轨 docs 与 test-script harness">
</p>

# frontend-harness-bootstrap

![Status: Pre-Alpha](https://img.shields.io/badge/status-pre--alpha-orange) ![Version](https://img.shields.io/badge/version-0.0.1--dev-blue) ![License: MIT](https://img.shields.io/badge/license-MIT-green)

大前端项目的**约定骨架**模板：把「协作 skill · 双轨 docs · test-script harness」一键铺进新项目。

> 说在前面：这还不是 beta，是一份工作草稿。它想解决的问题，是「怎么协作」这件小事——先把话说清楚，再谈别的。

---

## 这是什么

一句话：一个**不绑任何产品、平台或技术栈**的骨架。你拿到手的是三样东西：

| 你拿到 | 它是什么 | 帮你省掉什么 |
|--------|----------|--------------|
| **协作 skill** | `.agents/skills/` 下的 `yk-frontend-*` + `yk-frontend-project-test` | 每次都要重新发明的 agent 工作流 |
| **双轨 docs** | `docs/_tmp/`（协作轨）+ `docs/test/`（测试轨） | 协作讨论与测试证据混在一处、进度说不清 |
| **test-script harness** | `test-script/` 的 unit / integration / e2e 骨架 | 从零搭测试分层的纠结 |

---

## 先讲个故事：为什么会有它

你有没有过这种时刻：新项目刚建好，一行代码还没写，先被一堆「怎么开始」的问题堵住——

- 测试怎么分层？E2E 做到什么程度才算「完成」？
- 进度记在哪？「聊」和「证」两条线，会不会互相打架？
- agent 的 skills，到底是复制一份进项目，还是放在别处？

以前我也纠结。后来想通了：与其每个项目都从零发明一套规矩，不如把「规矩」做成一套**骨架**，一次搭好、到处复用；把「Skill」集中放进一个**中央仓库**，每个项目只挂一个链接。

于是就有了这个模板。它只做两件事：

1. **骨架，一键铺** — 新项目来了，跑一句 `bash tools/init.sh 新项目路径`，AGENTS.md、双轨 docs、test-script 骨架全部就位。
2. **Skill，是「借」的** — `.agents/skills/` 里放的不是 Skill 的副本，而是指向中央 Skill 库的链接。Skill 升级只改一处，所有项目跟着生效，不用挨个去同步。

<p align="center">
  <img src="./assets/readme/central-skills.svg" width="100%" alt="中央 Skill 库：Skill 只存一份，各项目在 .agents/skills/ 挂链接借用，改一处处处生效">
</p>

就像楼下新开了一家公共图书馆：新店开张，不用自己囤一屋子书，办张卡就能借。书更新了，卡还是那张卡，新书照样借得到。

这就是「**中央 Skill 管理**」——**Skill 归 Skill 库管，项目只管用。** 剩下的，交给骨架和链接。

而这套 Skill 库里最常被翻的，是「怎么和 AI 一起干活」的四种方式——**litemode、fullmode、freemode、newmode**（图上那些小标签就是它们）。按活的大小挑一本，挑错了还能换。它们就是这个骨架的主角，下一节讲。

---

## 四种协作模式：和 AI 一起干活

骨架里最值钱的不是文件，而是**和 AI 一起干活的方式**——一共四种，按活的大小挑一个：

<p align="center">
  <img src="./assets/readme/modes.svg" width="100%" alt="四种协作模式：litemode（默认）、fullmode、freemode、newmode，约束度各不相同，newmode 可自由组合 yk-* Skill">
</p>

| 模式 | 一句话 | worktree | 什么时候用 |
|------|--------|----------|-----------|
| **litemode**（默认） | 日常微改的轻量闭环：讨论 → 计划 → 实现 + unit → 提交 → 问你要不要同步文档 | **强制**（路径 + merge） | 微改、默认日常 |
| **fullmode** | 完整闭环：计划 → 实现 → 集成 + E2E（真壳零 mock）→ 同步文档 → 合并 | **强制**（路径 + merge） | 架构、高风险、大活 |
| **freemode** | 全自由：不强制规划、测试、合并，怎么舒服怎么来 | 可选 | 实验、头脑风暴、不收尾 |
| **newmode** | 自定义流程：自由组合 `yk-*` Skill，生成 YAML 照着执行 | 按 step 定 | 特殊流程、「帮我组个流程」 |

- **模式是剧本，`yk-*` Skill 是积木**：litemode / fullmode / freemode 就是现成剧本（一组 Skill 按固定顺序跑）；`newmode` 是让你自己拼剧本——把 `yk-frontend-merge`、`yk-frontend-context-sync`（ctsync）、`yk-frontend-cleanup-docs-tmp`、`yk-frontend-project-test` 这些积木按你的顺序排，生成 YAML 照着走。
- **worktree 是什么**：每个任务一个独立的「工位」——单独分支 + 目录，互不污染。`bash tools/yk_worktree.sh <topic>` 一键建好，做完 merge 回主仓。litemode / fullmode 走这条路，freemode 可绕过，newmode 由你点的 step 说了算。
- **共同点**：都认同一套动作——「聊 → 做 → 证 → 收」；区别只在**多少强制、多少自动**（freemode 可能一条都不走，newmode 由你点）。
- **挑错了不慌：中途怎么切**。切换不是重启，是「同一场活，换个规矩继续」——直接说一句模式名（或触发词）就行，agent 接手现状（worktree、分支、`docs/_tmp/<topic>.md` 三种模式共用同一套路径），从当前节点起按新模式的流程走：
  - **freemode → litemode / fullmode**：实验出了有用结果，说「升 litemode 收尾」，把成果正式落盘 + 合入。
  - **litemode ↔ fullmode**：活变大（要写集成/E2E 测试、文档必须同步）→ 升 fullmode；活变小 → 回 litemode。
  - **→ newmode**：说「这单我们自定义流程」，报出 step 清单（或 `newmode file: <yaml>`），agent 生成 YAML 按序执行。
  - 跳过的步骤不用重来：freemode 没建的 worktree / `_tmp`，切到强制模式后由对应节点补建（`_tmp` 无则先写最短稿）。
- **触发方式**：直接说模式名（litemode / fullmode / freemode / newmode），或说「微改 / 完整流程 / 全自由 / 帮我组个流程」。

**剧本 × 积木，一张图说清：**

<p align="center">
  <img src="./assets/readme/skill-modes.svg" width="100%" alt="模式是剧本、yk-* Skill 是积木：litemode/fullmode/freemode 现成剧本，newmode 自由排序；merge、context-sync、ctsync、cleanup-docs-tmp、project-test 是积木">
</p>

四个模式本身也是 `yk-*` Skill（剧本 Skill）；下面那排是拼剧本的单件积木。现成剧本把积木排好固定顺序，`newmode` 把顺序交给你。

这四个就是骨架的「主角」——前面那张图里的 litemode、fullmode、freemode、newmode 这些 Skill，干的就是这事。

---

## 从这里开始

按顺序走，四步就够：

1. **把骨架铺过去** — 新项目不用从零搭：

   ```bash
   export YKSKILL_ROOT=/path/to/ykskill
   bash tools/init.sh /path/to/new-project
   ```

   `YKSKILL_ROOT` 指向你的中央 Skill 库——就是故事里那家「图书馆」。

2. **读 `AGENTS.md`** — 它像一张新手村地图，先分清协作轨（`docs/_tmp/`）和测试轨（`docs/test/`）往哪走。
3. **翻一遍测试宪法** — `docs/test/SYSTEM.md`，测试的规矩都写在里面。
4. **跑一把测试** — `npm run test:unit|integration|e2e`（skill：`yk-frontend-project-test`）。

---

## 双轨：协作轨与测试轨

「想法」和「证据」是两件事：想法在协作轨聊，证据在测试轨记。两条线各记各的，谁也不许在别处勾测试的完成条：

| 轨道 | 进度 | 文档 | Skills |
|------|------|------|--------|
| 协作轨 | `docs/_tmp/<topic>.md` | 讨论稿，Chat 连续性不靠聊天记忆 | `yk-frontend-*` 流程 |
| 测试轨 | `docs/test/PROGRESS.md` | `docs/test/*` · `test-script/` · war-stories | **`yk-frontend-project-test`** |

实现进度单独走 dev 指针（Next action + `_tmp` 链接），不再单列一条轨。

**war-stories**：每条轨都有一本「经验账」——**任何难解决的问题**，解决完写一篇放进去，当经验积累。它不是丢脸的记录，是给下一个撞上同一堵墙的人留的路标。

拆开的好处是：你随时说得清「聊到哪了」和「证到哪了」分别是怎样的状态，而不是混成一句含糊的「差不多了」。

---

## 工作原理

<p align="center">
  <img src="./assets/readme/workflow.svg" width="100%" alt="从模板到产品：init.sh 把 AGENTS.md、双轨 docs、test-script 与 tools 铺进新项目">
</p>

这张图就是全部的故事：

- **Project bootstrap（总入口）**：`README.md` · `AGENTS.md` · `docs/dev/` · `.agents/skills/`，它们负责把骨架立起来，再**调用**测试骨架。
- **test 骨架（叶子）**：`docs/test/` · **`test-script/`** · `yk-frontend-project-test` skill（**没有** test sub-repo，少一层要同步的东西）。

更细的调用关系与文件清单，见 `00-SIM-MANIFEST.md`。

---

## 三种测试，别被名字骗了

同一个词「测试」，在这个骨架里其实是三种不同分量的证据：

| 脚本 | 层 |
|------|-----|
| `npm run test:unit` | 单元层，无网络 |
| `npm run test:integration` | 中间层（`test-script/integration`） |
| `npm run test:e2e` | **E2E 完成标准** = 真壳 + UI + **100% 真实 + 零 mock** |

这个骨架是从 Flutter 项目里长出来的，Flutter 是它的母语——同样三种证据，在 Flutter 里长这样：

| 层 | Flutter 玩法 |
|----|--------------|
| Unit | `flutter test test/unit/` —— 纯 Dart，快，无网络 |
| Integration | `flutter test test/widget/` + 契约测试 —— 真 widget 树，**不是** E2E |
| **E2E** | `flutter test integration_test/`（真机/模拟器 + 真后端）或 `flutter drive` —— **真壳 + 零 mock** |

换别的技术栈也一样：命令可以变，证据分量不换——Unit 是快、Integration 是契约、E2E 是「用户的路真的通」。

记住一条：集成测试 ≠ E2E 完成，Mock shell/IPC ≠ E2E 完成。**E2E 完成只有一种定义——真壳、真 UI、零 mock。** 那是唯一能证明「用户的路真的通」的证据。

---

## 工具与脚本：谁在干活

骨架里除了文档，还有几把顺手的小工具：

| 工具 | 做什么 |
|------|--------|
| `tools/init.sh` | 一键把骨架铺进新项目（AGENTS、docs、test-script、tools、.env.example），并把 Skill 挂进来（见下） |
| `tools/yk_worktree.sh <topic>` | 幂等建「工位」：worktree + 分支，重复跑安全 |
| `tools/yk_check_ready.sh <topic>` | commit 前自检：`_tmp` 讨论稿在不在、改动里有没有章节符号、分支名对不对 |
| `tools/check_module_registry.sh` | 校验模块注册表（等价 `npm run check:modules`） |
| **`link-skills.sh`**（在 ykskill 里，`init.sh` 调用） | 读 `skills-lock.json`，把中央 Skill 库的 Skill **以软链接**挂进项目的 `.agents/skills/`——不是复制（可选 `--mirror-to .claude/skills` 建目录级镜像，见下） |
| **ctsync**（`yk-frontend-context-sync` 触发词） | 「代码 → 文档」单向同步：把**已 commit** 的改动按 `docs/modules/README.md` 注册表映射，回写进 `docs/`（详情见下） |

**Skill 是「挂」进来的**：`.agents/skills/` 里每一项都是指向中央 Skill 库的软链接（symlink）。这就是故事里「图书馆借书」的真实动作——Skill 升级只改中央一处，项目下次打开就是新版。想让 Claude Code 等工具也读到同一批 Skill，给 `link-skills.sh` 传 `--mirror-to .claude/skills` 即可：它会建一条**目录级**软链（`.claude/skills` → `.agents/skills`），Skill 仍只存一份、两边共用；重跑 `--force` 会自动重建这条链。`.claude` 那套「复制规则」的玩法（比如把 `.ai/` 规则复制进 `.claude/commands/`）不在此列。

**ctsync（`yk-frontend-context-sync`）**：把**已 commit** 的代码/测试改动，按 `docs/modules/README.md` 注册表映射，回写进 `docs/`。它是「代码 → 文档」的单向同步——不 commit 文档、不发明模块名。litemode 里是「做完问你要不要」，fullmode 里是「必做」。

---

## 钥匙放在哪

真密钥只有一种正确的放法，别让它进 example：

| 文件 | Git | 角色 |
|------|-----|------|
| `docs/test/secrets.example.md` | 提交 | 仅模板 |
| `docs/test/secrets.keys.md` | **忽略** | 真密钥 |
| `.env` | **忽略** | 运行时 |

模板是给大家看的，钥匙只给你自己。

---

## 三条红线

破一条，文档和代码之间就会长出对不上的裂缝：

- **E2E 完成只认 `npm run test:e2e` 真壳 + 零 mock** — 这是唯一能证明用户路径真通的证据。
- **模块 id 只认 `docs/modules/README.md`** — id 是全仓的词汇表，自创 id 会让文档和代码各说各话。
- **禁止章节符号（Unicode U+00A7）** — 聊天回复、`docs/**`、`docs/_tmp/**`、commit/PR 说明里都不能出现；交叉引用写「第 N 节」或直接写标题。

---

## 多平台 / 多项目：共享约定，不共享操作层

这是这个模板的**常设原则**，值得你花两分钟读完。

> 先对齐一个词：**「双端重跑」** = 一次改动，让两个平台（移动端 + 桌面端，或 iOS + Android）的测试各重新跑一遍验证——尤其指 **E2E**，因为它要真机/模拟器 + 真后端（真壳 + 零 mock），最贵也最慢。后面说「双跑压力」「双端代价」，说的都是它。

### 背景：为什么 test 要按平台分开写

先说清两种「双端」长什么样：

- **原生（Swift + Java / iOS + Android）**：两套代码库，测试脚本天然各写各的。「双端重跑」不是共享代码引起的，而是**需求**引起的——凡是要两端行为一致的改动（契约、后端、功能），两端都得各自跑一遍验证。
- **Flutter（一个代码库）**：代码共用，但 iOS 和 Android 的**测试脚本仍然分开**（`test-script/e2e/ios/`、`test-script/e2e/android/`）——手势、权限、键盘、安全区、flaky 点处处不同，合在一处只会互相踩。改动跨端时，两个平台的脚本各自重跑。

所以不管原生还是 Flutter，结论一样：**test 按平台分目录**（`test-script/e2e/<platform>/`），即使 util 重复也接受。AI 时代，从一个平台的脚本借鉴、在另一个平台重写，成本接近零；而公共层一旦抽错，两个平台都被拖住。

### 默认共享什么，不强行共享什么

| 共享 | 例子 |
|------|------|
| **约定** | 测试分层（unit / integration / E2E=真壳+100% 真实）；**`test-script/`**；docs/_tmp vs docs/test；war-stories 分轨；skill 全在 `.agents/skills/`；case-map；secrets；**默认无 test sub-repo** |
| **模板** | 骨架的文件形状（SYSTEM、PROGRESS、case-map 示例、gitignore 模式） |
| **词汇** | "E2E done" 的含义；`EXAMPLE-*` 自动删除；交叉引用写「第 N 节」 |

| 默认**不强行**共享 |
|-------------------|
| 高频变更的 UI 操作封装（taps, drivers, permission wizards） |
| 各端 flaky 等待与选择器 |
| 默认用 git sub-repo 扛全部测试 common |

### 为什么不做「胖公共代码仓」

团队常常会想：common/util 一大堆 + 操作层按平台拆 + 共享代码丢进 git 子仓，看起来很 DRY。但现实会给每个人收税：

| 负担 | 发生什么 |
|------|---------|
| **合并税** | 改 common → 子仓 **和** 每个消费方 app/平台都要合并 |
| **验证税** | 合并后两端都重跑 → 开发和发布变慢 |
| **坑税** | 各平台 flaky 点不同；修 A 往往破 B |
| **协调税** | 版本钉、双 PR、"请 bump 子模块" |
| **人累** | 开发者照看双平台 CI，而不是发功能 |

**AI 时代改变了天平：** 模式 / tools / util 可以跨项目借鉴（移植成本低）；但合并 + 双端重跑仍然很贵。所以默认是：**共享「怎么测、测什么、叫什么」；不强行共享「每一行怎么点控件」。**

### 共享深度三档（默认选浅）

画面还是那个：移动端 + 桌面端，测试代码到底共享多少？答案分三档——共享越多，双端重跑的代价越大。

**A 档 · 只对暗号，不交家底（默认）**
两边测试各写各的，但**规矩完全一样**：分层怎么分、case 怎么登记（`case-map`）、进度记在哪、脚本叫什么名、密钥放哪（secrets 策略）。就像两家人各做各的饭，但都认同一句话：「火是火、水是水，熟了才叫熟」。几乎不用双端重跑，风险最低。

**B 档 · 共用几个耐用的工具（慎选）**
把「逻辑纯粹、难得变」的小件——纯函数、fixture builders、env bootstrap helpers——放进公共抽屉。只有已经证明两边真的重复、且 API 稳定时才值得；因为不容易变，双端代价只在 bump 时出现一次。

**C 档 · 连锅碗瓢盆都公用（默认不选）**
把 page objects、drivers、所有 E2E 操作全塞进一个公共仓库，两端一起用。看着最省，但改一次两边都要重跑验证——「合并税、验证税、坑税」全来。只有单一团队、单一技术栈、已证明划算时才考虑，还得书面审批。

**Bootstrap 只做 A 档**：共享「怎么测、测什么、叫什么」，不共享「每一行怎么点控件」。想加 B，请谨慎；想上 C，先拿审批。

| 档 | 一句话 | 双端代价 |
|----|--------|---------|
| A · 仅约定（默认） | 规矩共享，代码各写 | 低 |
| B · 低变更纯库（慎选） | 共享几个耐用的纯工具 | 中（仅 bump 时） |
| C · 胖共享 + sub-repo（默认不选） | 操作层全部公用一个仓 | **高** |

### 多平台怎么做

- **一份** 测试宪法 / 测试进度 / case-map。
- **场景名共用**；操作层按平台薄拆。
- **运行入口可拆**：如 `test:e2e:android` / `test:e2e:ios`。
- **不是** 两个测试 agent（除非组织真拆成两队）。
- 平台是 **测试轨下的矩阵**，不是第二套 bootstrap。

### 决策清单（人和 agent 通用）

想加共享包或 sub-repo？下面四个问题**全部为是**才继续，否则停下：

- [ ] 是否**少改**且**与平台无关**？
- [ ] 若只靠跨项目**借鉴/移植**，是否已够用一年？
- [ ] 消费方能否**钉版本**、避免强同步发版？
- [ ] 每次消费方 merge 的双端 E2E 是否**有人愿意付 CI/时间成本**？

任一为否 → **停在约定层，或留在本平台/本仓**。

### 一句话

> **Bootstrap 共享的是「怎么一起干活」——协作模式、双轨约定、测试宪法；不是一堆易碎 UI 辅助的巨型公共仓。**
> 鼓励跨项目学习；**跨平台强行合代码不是默认。**

---

## 目录速览

把上面说的落到文件上，长这样：

```text
AGENTS.md
README.md
LICENSE
.agents/skills/           ← yk-frontend-* + project-test（unit/integration/e2e）
docs/
  test/                   ← 测试轨 + war-stories/
  _tmp/                   ← 协作轨（Chat 讨论稿）
  dev/                    ← 实现进度指针（Next action）
  modules/
test-script/              ← harness（无 sub-repo）
tools/                    ← init.sh · yk_worktree.sh · yk_check_ready.sh
assets/readme/            ← README 视觉资产（hero · modes · skill-modes · workflow · central-skills）
```

---

## License

MIT © 2026 余伟康（Ykworm）。见 [LICENSE](LICENSE)。
