<div align="right">

English · **[中文](README_zh-CN.md)**

</div>

# thktree-fontend-harness-bootstrap

Frontend project **convention skeleton** (collaboration skills · dual-track docs · test-script harness).

> **Status:** Migrated from `thktree-tauri/tmp/bootstrap-greenfield-sim` into a **standalone repo**.  
> Purpose: Bootstrap reference tree for new projects / single source of truth for conventions; product repos (e.g. `thktree-tauri`) align to this structure.

---

## Start here

1. **`AGENTS.md`** — pick **test** vs **dev** agent track
2. Your progress:
   - Test → `docs/test/PROGRESS.md`
   - Dev → `docs/dev/PROGRESS.md` · `docs/_tmp/`
3. Test constitution → `docs/test/SYSTEM.md`
4. Run tests → skill **`yk-frontend-project-test`** · `npm run test:unit|integration|e2e`

---

## Parallel agents

| Track | Progress | Docs | Skills (in `.agents/skills/`) |
|-------|----------|------|-------------------------------|
| Test | `docs/test/PROGRESS.md` | `docs/test/*` · war-stories | **`yk-frontend-project-test`** |
| Dev | `docs/dev/PROGRESS.md` | `docs/dev/*` · `_tmp` · modules | **`yk-frontend-*`** |

Do not mark the other track's slices complete.

---

## Scripts

| Script | Layer |
|--------|-------|
| `npm run test:unit` | Unit, no network |
| `npm run test:integration` | Mid-layer (`test-script/integration`) |
| `npm run test:e2e` | **E2E complete bar** = true shell + UI + **100% real + zero mock** |

Integration ≠ E2E done. Mock shell/IPC ≠ E2E done.

---

## Secrets

| File | Git | Role |
|------|-----|------|
| `docs/test/secrets.example.md` | commit | Template only |
| `docs/test/secrets.keys.md` | **ignore** | Real keys |
| `.env` | **ignore** | Runtime |

Never put real keys in the example.

---

## Bootstrap roles

- **Project bootstrap (main entry):** `README.md`, `AGENTS.md`, `docs/dev/`, `.agents/skills/`, then **calls** test skeleton.
- **`bootstrap-test-skeleton` (leaf):** `docs/test/`, **`test-script/`**, `yk-frontend-project-test` skill (no test sub-repo).

---

## Multi-platform & multi-project: share conventions only

This section is a **standing principle** of the bootstrap product.

### 1. What we share by default

| Share | Examples |
|-------|----------|
| **Conventions** | Test layers (unit / integration / E2E=true shell+100% real); **`test-script/`**; `docs/test` vs `docs/dev`; war-stories dual-track; skills in `.agents/skills/`; case-map; secrets; **no default test sub-repo** |
| **Templates** | This scaffold's file shapes (SYSTEM, PROGRESS, case-map examples, gitignore patterns) |
| **Vocabulary** | What "E2E done" means; `EXAMPLE-*` auto-delete; section refs as `section N` |

| Do **not** force-share by default |
|-----------------------------------|
| High-churn UI operation layers (taps, drivers, permission wizards) |
| Platform-specific flaky waits and selectors |
| A git submodule of "all common test code" as the default architecture |

### 2. Why "conventions only" (not a fat shared code repo)

Teams often want: lots of `common` / `util` + platform-specific ops + put shared code in a **git sub-repository**.

That structure **looks** DRY. In practice it taxes humans and release trains:

| Tax | What happens |
|-----|--------------|
| **Merge tax** | One change to common → merge in sub-repo **and** every consumer app/platform |
| **Verify tax** | After merge, **both** Android and iOS (or desktop + mobile, etc.) must re-run → slower dev & release |
| **Pit tax** | Each platform has different flaky points; a fix for A often breaks B |
| **Coord tax** | Version pins, dual PRs, "please bump the submodule" |
| **Human fatigue** | Developers babysit dual-platform CI instead of shipping features |

**AI era changes the balance:**

1. **Patterns, tools, utils can be borrowed across projects** (AI ports a util from project A → B cheaply).
2. **Merge + dual-platform re-test remains expensive** — AI does not remove CI minutes or release coupling.
3. Therefore the default is: **Share how we test and what we call things; do not force-share every line of how we tap the UI.**

### 3. Three depths of sharing (pick shallow by default)

| Depth | What | When | Dual-run pressure |
|-------|------|------|-------------------|
| **A. Conventions only (default)** | SYSTEM rules, case-map, PROGRESS split, script **names**, secrets policy | Almost always | Low |
| **B. Slow-moving pure libs (careful)** | Pure functions, fixture builders, env bootstrap helpers; **rare** version bumps | Proven duplication + stable API | Medium (only on bump) |
| **C. Fat shared ops + sub-repo (avoid by default)** | Page objects, drivers, all E2E ops in one submodule | Only if one team, one stack, proven ROI | **High** (the fatigue case) |

Bootstrap itself implements **A**. Consumers may later add **B** deliberately. **C** needs an explicit written exception.

### 4. Multi-platform (e.g. Flutter Android + iOS) under this principle

- **One** `docs/test/` constitution + **one** test PROGRESS + **one** case-map.
- **Shared** scenario names (user journeys); **optional** thin `platform/android` · `platform/ios` ops.
- **Separate run scripts / CI jobs** (`test:e2e:android` / `test:e2e:ios`) — tooling differs.
- **Not** two agent identities (test-android vs test-ios) unless orgs are truly split.
- Platform is a **matrix under the test track**, not a second bootstrap product.

### 5. How to avoid "every merge retests both platforms"

Even with a little shared code:

1. **Path-filtered CI** — touch only iOS ops → don't require full Android E2E on that PR (and vice versa). Common bumps that claim cross-platform impact → then both.
2. **Pyramid** — daily unit + thin mid-layer; device E2E few and sharp; full matrix on nightly / release gate.
3. **No inverted pyramid** — do not make "every PR = full dual-platform E2E" the default.
4. **Shared lib changes must answer:** which cases? must this PR run both platforms?

### 6. Decision checklist (for humans & agents)

Before adding a shared package or sub-repo, answer **yes** to all or stop:

- [ ] Is this **slow-changing** and **platform-agnostic**?
- [ ] Would AI-style **copy/adapt** across projects be enough for the next year?
- [ ] Can consumers **version-pin** and avoid synchronized releases?
- [ ] Is dual-platform E2E on every consumer merge **explicitly funded** (time/CI)?

If any answer is no → **keep it convention-level or local to the platform/repo**.

### 7. One-liner

> **Bootstrap shares the testing constitution, not a monorepo of flaky UI helpers.**
> Cross-project learning is encouraged; **forced code merge across platforms is not the default.**

---

## Layout sketch

```text
AGENTS.md
README.md
.agents/skills/           ← yk-frontend-* + project-test (unit/integration/e2e)
docs/
  test/                   ← test track + war-stories/
  dev/                    ← dev track + war-stories/
  _tmp/ · modules/
test-script/              ← harness (no sub-repo)
```

See `00-SIM-MANIFEST.md` for call graph and file inventory.
