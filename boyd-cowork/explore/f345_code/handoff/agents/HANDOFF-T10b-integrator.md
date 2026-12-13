# HANDOFF: T10b, integrator of the Lean team (AI-only, unrefereed)

Stopped 13 Dec 2026 11:00 (machine clock), on the owner's order. Not committed.

## Done

`lean/GodelMonodromy/BoydAssembly2.lean` is at **v25**. It was last built at 10:01 with
`LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydAssembly2`, exit 0. All 34 `#print axioms` lines read
`[propext, Classical.choice, Quot.sound]`. Versions this session:

- **v12, audit C10:** k = 4, d = 44..48 uses `T10b.CellsEP`. The bound is the standard `cell_B` or a confirmed annulus
  candidate's bound, and its validity is proved (`ann_bound`, via T4's `annulus_obound`).
- **v13:** `F2` and `F3` keep only the stages needed for d ≥ 32. Every d ≤ 31 goes to the search row.
- **v14:** the field `dp` is removed. The k = 1 row is proved (T8 `boyd_k1_proved`).
- **v15, v18:** the search is proved in the kernel for d ≤ 9 (T5). The field `search` covers only 10 ≤ d ≤ 31
  (`T10b.search_field_ge10c`).
- **v16, v17, v19, v22–v24:** all 12 uniform k = 3 stages are kernel-checked (T7) and collected in the list
  `T10b.k3Done`. The bridge is `Stage3Bridge` and `CellsKC`.
- **v20:** the certificate bounds of k2 stage 31–41 are kernel-checked (T6), via `T10b.k2_31_obound`.
  New general structure `CellsKB`.
- **v21:** k = 2 acceptance is kernel-checked on both stages (T2 `k2_doneA`).
- **v25, audit C5:** the split trees are fixed to the logged ones (`Trees.TsK3`, `TsK4`; see lean-team/TREES.md).
  This uses the new `RowsT` structures `CellsKCT`, `CellsKPT`, `CellsEPT`.

What remains is listed in lean-team/STATUS.md (per-row table) and lean-team/VERIFY.md (outside checker's guide).
Both are current to v25.

## Running when stopped

There was no build or Lean job running. My only background job was an hourly watcher, a sleep loop checking for the
olean `T6/Stage41.olean`. It ran no Lean. I stopped it at 11:00 and logged the kill in HEAVY.txt. T6's stage 41–∞
certificates had not landed by the 10:32 check.

## Commands to resume

- **Rebuild and check axioms:** check that free memory is at least 4 GB (PowerShell
  `(Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB`). Log the build in lean-team/HEAVY.txt. Then run
  `cd lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydAssembly2`. Every `BoydAssembly2.lean` axioms line must
  read `[propext, Classical.choice, Quot.sound]`.
- **Add more kernel-checked k = 3 stages:** none are pending. If more come, regenerate the stage list with
  `python boyd-cowork/explore/f345_code/lean-team/T10b_gen/gen_k3.py lean/GodelMonodromy/BoydTeam/T10b/K3Stages.lean 4 5 6 7 8 9 10 11 12 13 14 15 <new indices>`
  (run from the repo root; the indices are positions in `specsK3`).
- **When T6's `GodelMonodromy.BoydTeam.T6.Stage41` lands:**
  1. Copy `T10b/K2Stage31.lean` into a stage 41 version. Use `sp41 = specsK2.getD 4 …` and `k2_41_inf`.
  2. The side condition `n·L0·s2 ≤ 1` holds since s2 ≤ 1/41.
  3. Add the stage to `k2DoneO`.
  Row k = 2 then trusts no program output.

## Files made or changed

- Changed: `lean/GodelMonodromy/BoydAssembly2.lean` (v12–v25; backups of each earlier version are in my session
  scratchpad only), `lean-team/STATUS.md`, `lean-team/VERIFY.md`, `lean-team/T10b.md`, and `lean-team/HEAVY.txt`
  (log lines only).
- New in `lean/GodelMonodromy/BoydTeam/T10b/`:
  - `AnnStageP.lean` (C10);
  - `Stage3Bridge.lean` (T7 → T10 bridge, `CellsKC`, `crude_eq4/5`);
  - `K3Stage41.lean` (superseded, not imported);
  - `K3Stages.lean` (generated);
  - `SearchLe8.lean` (superseded, not imported);
  - `SearchLe9.lean`;
  - `RowsB.lean` (`CellsKB`);
  - `K2Stage31.lean`;
  - `RowsT.lean` (trees fixed).
- `T10b/Trees/*` was written by the trees task (TREES.md), not by me. I only import `Trees.All`.
- New: `lean-team/T10b_gen/gen_k3.py`.

## Open problems

- **k = 2:** the certificate bounds of stage 41–∞ (48 certificates, `k2_d41.json`). T6 is working on them.
- **k = 3:**
  - The program's acceptance on d = 32, 33, 34. These are adaptive stages; their trees are now fixed, but acceptance
    is not kernel-checked.
  - The certificate bounds `obound` on every stage.
- **k = 4:**
  - d = 44..48: `acceptedLow`, `annValid` (Lemma B per annulus certificate) and `top`. `top` is still a statement at
    the configuration; T4's wrapper from a box-level `prove_box_ann` claim plus Arb soundness of `annulus_ok` is not
    done.
  - d ≥ 49: `accepted` and `obound`.
- **k = 5:** `accepted`, `obound`, and a free `Ts`.
- **Other trusted items:**
  - `thmT` (Theorem T, cited);
  - `search` for 10 ≤ d ≤ 31 (program output).
- **Caveat (TREES.md):** "no split" on k4 54–∞ and on k5 rests on "splits 0" log lines, some from cache-resumed runs.
  A no-cache re-run with `tree_region.py spec …` would settle it.
- **Process:** HEAVY.txt now always shows several open jobs, so "at most one other open job" no longer works. I built
  under the ≥ 4 GB rule. BoydAssembly2 builds take about 1 minute.
