# Phase 4 · Build loop (per feature)

1. Implement on `main` (solo) or a worktree branch (risky or competing approaches → "ready to merge" report).
2. `just check` (format, lint, types, tests) passes.
3. Verify for real: loopback/integration test of the main flow; screenshots for UI; **real devices** for hardware/network features (report "not tested on hardware" when it wasn't).
4. Commit: one per finished feature, `Area: what changed`, after `just check`. Never commit secrets; commit the lockfile.
5. Update `TODO.md`/`PLAN.md` when a decision, failure or follow-up appears.
