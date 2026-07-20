# test-script/

**仓库内唯一测试根目录**（测试不单独建 git 子仓库）。

| 路径 | 职责 |
|------|------|
| `config/` `support/` | 环境、密钥、进程启动 |
| `unit/` | 可选纯逻辑单测 |
| `integration/` | 中间层（`test:integration`）——**不算** E2E |
| `e2e/<platform>/` | **真壳 UI E2E**，按平台分目录（android / ios / web / desktop；`test:e2e:<platform>`）；不抽跨平台公共层 |
| `e2e/legacy/` | 仅实验路径——不算 E2E 完成 |

| 脚本 | 层级 | 用户 E2E？ |
|------|------|-----------|
| `test:unit` | Unit | 否 |
| `test:integration` | Integration | **否** |
| `test:e2e` | 真壳 UI | **是**（100% 真路径） |

详见 `docs/test/SYSTEM.md`。
