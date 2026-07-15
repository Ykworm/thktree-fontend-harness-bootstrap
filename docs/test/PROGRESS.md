# Test Implementation Progress / 测试进度

> **Test agent breakpoint.** Separate from dev so agents can run in parallel.  
> **测试 agent 断点真源。** 与开发进度分开，便于 dev / test 并行。  
>
> Dev progress: `product Next action + docs/_tmp link`  
> Full test rules: `docs/test/SYSTEM.md`  
>
> Do not redo `[x]` slices. / 已 `[x]` 禁止重做。  
> Last update: SIMULATION only.

## Legend / 图例

- `[ ]` planned · `[~]` in progress · `[x]` done

## Goal / E2E mandate (template)

1. Real keys only in gitignored `docs/test/secrets.keys.md`.  
   `docs/test/secrets.example.md` = template only.  
2. Agent materializes `.env`; never commit keys.  
3. **E2E complete only when** `npm run test:e2e` exits 0 (**true shell + 100% real path + zero mock**).  
   Integration green ≠ E2E done. Browser+IPC mock ≠ E2E done.
4. Do **not** claim test done from `product Next action + docs/_tmp link` — only this file.  
   测试完成状态 **只** 写在本文件，不写在 dev PROGRESS。

## Already landed / 已落地

- [x] Test system skeleton (`docs/test/`, **`test-script/`**)  
- [x] Single system doc `docs/test/SYSTEM.md`  
- [x] Split progress: `docs/test/PROGRESS.md` vs `product Next action + docs/_tmp link`  
- [x] Harness layout: `test-script/{unit,live,e2e}` — no test sub-repo  

## Next action / 下一步

- [ ] First unit case + register in `docs/test/case-map.md` (auto-delete EXAMPLE rows)  
- [ ] Wire real runners under `test-script/`: `test:unit` / `test:integration` / `test:e2e`  
- [ ] First **true-shell** UI flow when product UI exists (not browser+mock)  
