# Secrets template (SAFE TO COMMIT)  
# 密钥模板（可提交仓库）

> ⚠️ **This file is NOT where secrets go.**  
> ⚠️ **本文件不是放密钥的地方。**  
>
> Committed **template** only (field names + placeholders).  
> 仅作可提交 **模板**（字段名 + 占位符）。  
>
> Real keys → copy to the gitignored file **`docs/test/secrets.keys.md`**, fill **that** file only.  
> 真密钥 → 复制为 gitignore 的 **`docs/test/secrets.keys.md`**，**只**在那份里填写。

## Naming / 命名

| File / 文件 | Git | Purpose / 用途 |
|-------------|-----|----------------|
| `docs/test/secrets.example.md` | commit | Template / 模板 |
| `docs/test/secrets.keys.md` | **ignore** | Real API keys / 真 API key |
| `.env` | **ignore** | Runtime env materialised from keys file / 由密钥文件物化 |

Do **not** name the keys file `requirements*`.  
密钥文件 **不要**再叫 `requirements*`。

## Steps / 步骤

1. Copy this file → `docs/test/secrets.keys.md`.  
   复制本文件 → `docs/test/secrets.keys.md`。  
2. Paste real values **only** in `docs/test/secrets.keys.md`.  
   **只**在 `docs/test/secrets.keys.md` 里贴真实值。  
3. Bootstrap-env reads **`docs/test/secrets.keys.md`** → writes `.env`.  
   Bootstrap-env 读 **`docs/test/secrets.keys.md`** → 写 `.env`。  
4. Never put real keys back into **this** example file.  
   **永远不要**把真密钥写回本 example。

## Placeholder fields / 占位字段（保持占位，勿改成真值）

```text
API_KEY: <paste only in docs/test/secrets.keys.md / 仅写入 secrets.keys.md>
BASE_URL: https://...
MODEL: ...
```
