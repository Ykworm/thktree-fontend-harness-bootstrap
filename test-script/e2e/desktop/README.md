# test-script/e2e/desktop/

桌面壳（如 Tauri）的真壳 UI E2E case 与操作层。

- case 按平台分目录：平台间操作看似相同，细节差异多，**不抽跨平台公共层**
- util 重复是有意接受的：AI 时代从其他平台借鉴重写，成本低于维护公共抽取
- runner 入口：`npm run test:e2e:desktop`（占位，接真 runner 后替换）
- 真壳 + 零 mock；任何环节禁 mock
