# test-script/

**Single in-repo harness root** (no git sub-repository for tests).

| Path | Role |
|------|------|
| `config/` `support/` | env, keys, spawn |
| `unit/` | optional pure tests |
| `integration/` | mid-layer (`test:integration`) — **not** E2E |
| `e2e/common/` | **true-shell UI E2E** (`test:e2e`) |
| `e2e/legacy/` | experiments only — not E2E done |

| Script | Layer | User E2E? |
|--------|-------|-----------|
| `test:unit` | Unit | No |
| `test:integration` | Integration | **No** |
| `test:e2e` | True shell UI | **Yes** (100% real path) |

See `docs/test/SYSTEM.md`.
