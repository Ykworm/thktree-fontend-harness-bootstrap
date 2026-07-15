# 模块登记表（模板）

> Bootstrap 生成物中的 **合法模块 id 真源**。  
> ctsync **只认**本表；禁止静默 `mkdir docs/modules/<发明名>`。  
> 产品落地时用真实 feature 目录填充下表。

## 登记表（示例 — 生成时替换）

| id | 主代码路径 | 文档路径 | 一句话职责 |
|----|------------|----------|------------|
| `example` | `src/features/example/` | `docs/modules/example/` | 示例模块（删掉并换成真实模块） |
| `_shared` | `src/shared/` · `docs/_shared/` | `docs/_shared/` | 跨模块共享 |

## 新模块登记（执行顺序）

① 定 slug → ② 本表增行 → ③ FEATURES 模块列 → ④ mkdir README → ⑤ 代码  

禁止先 mkdir 野目录。校验：`bash tools/check_module_registry.sh`（生成后提供）。

## ctsync

读本表 → diff → registry check → 确认 → 改 doc。
