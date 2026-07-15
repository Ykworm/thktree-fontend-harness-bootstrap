# Agent & test system (one living doc)

> Greenfield constitution. Cross-refs use **section N**.

## 1. Read order

1. `docs/test/PROGRESS.md`  
2. **This file**  
3. `docs/test/case-map.md`  
4. `docs/modules/README.md` — **module id registry** (for ctsync / ownership)  
5. `docs/test/secrets.example.md` — keys only when needed  

## 2. Align before code

Discuss-only until completion criteria / non-goals / verification clear.  
Conflict → stop → list → user decides.

## 3. Layers & folders

| Layer | Command | Meaning |
|-------|---------|---------|
| Unit | `test:unit` | Fast, no network |
| Integration | `test:integration` | Mid-layer true API / contracts — **not** E2E |
| **E2E** | `test:e2e` | True shell UI + **100% real + zero mock** |

```text
docs/
  test/                 # test track
  modules/README.md     # ★ module registry
  _tmp/<topic>.md       # ★ chat track
test-script/
  unit/ integration/ e2e/
```

## 4. Hard rules

1. **E2E complete only** when `npm run test:e2e` green (true shell + zero mock).  
2. Integration green ≠ E2E.  
3. Module ids **only** from `docs/modules/README.md`.  
4. New module: register in table → FEATURES → mkdir → code. No silent invent names.  
5. Dual dev same feature: first merged slug wins.  
6. Keys only in gitignored `docs/test/secrets.keys.md` → `.env`.  
7. Chat continuity: `docs/_tmp/<topic>.md` (not chat memory).  
8. topic = worktree dir = branch slug.  

## 5. Collaboration modes (≠ test layers)

| Mode | Default | worktree | docs |
|------|---------|----------|------|
| litemode | yes | yes + path + merge | read `_tmp` if any; true-source if needed |
| fullmode | no | yes + path + merge | write `_tmp` + plan + **ctsync** |
| freemode | no | optional | none required |

## 6. Flow panorama & gates

```text
topic → _tmp discuss → go-gate → worktree → implement (read module README)
  → fullmode: ctsync (diff + registry + confirm) → commits → merge
```

| Failure | Guard |
|---------|--------|
| New chat no memory | Read `_tmp/<topic>.md` |
| Two names for one module | Registry; first-merged id |
| ctsync wrong folder | Registry only + human confirm |
| Fake E2E done | Only `test:e2e` true shell |
| Unmerged work | yk-frontend-litemode/fullmode must merge |
| Unclear acceptance | Stop at go-gate |

## 7. ctsync (summary)

1. git diff  
2. Read `docs/modules/README.md`  
3. Map paths → registered ids only  
4. Impact list → user confirm → edit docs  
5. No commit  

## 8. Changelog

### 2026-07-15 — Module registry + flow gates + no docs/dev

- `docs/modules/README.md` template; remove empty docs/dev track.  
- Chat = `_tmp`; test = `docs/test`; implement = progress pointer + `_tmp` link.  
- ctsync: registry-first; no invent module folders.  
