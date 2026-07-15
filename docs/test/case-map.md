# Test case map (registry)  
# 测试用例映射（注册表）

> Rules for layers / E2E / secrets: **`docs/test/SYSTEM.md`**.  
> 分层 / E2E / 密钥规则见 **docs/test/SYSTEM.md**。  
>
> Status enum: `planned` | `unit` | `contract` | `live` | `e2e-ui` | `waived` | **`example`**

---

## Example rows (skeleton only) / 示例行（仅骨架）

> **AUTO-DELETE CONTRACT / 自动删除约定**  
> Rows with `Status = example` or Case id prefix `EXAMPLE-` are teaching samples.  
> 教学样例。  
>
> When the **first non-example** case is added → **auto-delete all example rows**  
> (and preferably this whole Example section).  
> 第一条真实 case 写入时 → **自动删除全部示例行**（最好整段 Example 删掉）。  
>
> Hook: skill rule (and later a small helper if needed). See system doc section 5–6.

| Case id | Intent / 意图 | Layer / 层 | File / anchor | Status |
|---------|---------------|------------|---------------|--------|
| `EXAMPLE-unit-title-sanitize` | Sanitize empty/illegal title to fallback / 非法标题归一 | unit | `test-script/unit/titleSanitize.test.ts` · `// case: EXAMPLE-unit-title-sanitize` | example |
| `EXAMPLE-live-stream-chat` | Stream chat true API returns non-empty text / 真 API 流式非空 | live | `test-script/live/` · needs `.env` | example |
| `EXAMPLE-e2e-theme-chat-send` | True-shell UI: theme → chat → send → reply / 真壳 UI 主题→聊→发→回复 | e2e-ui | `test-script/e2e/common/theme_chat.spec.ts` | example |

---

## Real cases / 真实用例

> After first real row, Example section above should be gone.  
> 首条真实行后，上方 Example 应已自动消失。

| Case id | Intent / 意图 | Layer / 层 | File / anchor | Status |
|---------|---------------|------------|---------------|--------|
| _(none yet — add first real case here / 尚无)_ | | | | planned |
