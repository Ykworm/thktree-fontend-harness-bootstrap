# test-script/e2e/

用户定义 **E2E** = 真应用壳 + UI 自动化 + **全链路真测**（任何环节禁 mock）。

| 路径 | 职责 |
|------|------|
| `<platform>/` | 用户旅程 case，按平台分目录（android / ios / web / desktop）；不抽跨平台公共层，util 重复有意接受 |
| `support/` | 真壳连接 fixtures、选择器（`data-testid`） |
| `legacy/` | 仅浏览器/shim 实验——**不可**标 E2E 完成 |

命令：`npm run test:e2e`（**唯一**用户 E2E 完成入口；分平台实现为 `test:e2e:<platform>`）。
驱动可选 Playwright / WebdriverIO 等；**被测对象**必须是真实产品二进制/壳。
