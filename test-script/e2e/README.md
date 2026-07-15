# test-script/e2e/

User-defined **E2E** = true app shell + UI automation + **100% real path** (no mock at any step).  
用户定义 **E2E** = 真应用壳 + UI 自动化 + **全链路真测**（任何环节禁 mock）。

| Path | Role |
|------|------|
| `common/` | User-journey specs (theme→chat→send→reply, …) |
| `support/` | True-shell connect fixtures, selectors (`data-testid`) |
| `legacy/` | Browser/shim experiments only — **never** mark E2E done |

Command: `npm run test:e2e`（**唯一**用户 E2E 完成入口）.  
Driver may be Playwright / WebdriverIO / etc.; **subject under test** must be the real product binary/shell.
