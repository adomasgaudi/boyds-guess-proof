# HANDOFF — T7 (Schur-remainder branch and bound in the Lean kernel). AI-only, unrefereed. 13 Dec 2026, ~11:00.

Full report: `boyd-cowork/explore/f345_code/lean-team/T7.md`. Every Lean file below is under `lean/GodelMonodromy/BoydTeam/T7/`.
All theorems listed as done use only [propext, Classical.choice, Quot.sound] (`#print axioms` in the build logs). No sorry, no
new axiom, no native_decide.

## 1. Done (built, kernel-checked)
- **Interval arithmetic and enclosures.** `Itv` (integer mantissas on a 2^-40 grid), `Slope` (expressions with let-binding;
  plain + slope enclosure, `ev_sound`, `ub_sound`), `SlopeDen` (`ub_den`: no denominator vanishes on the box), `SinhCosh`.
- **m = 3.** `Rem3` defines the statement `RemBound3` and proves `check3T_sound`. `Wire3` proves `hbb_of_rem3` (gives `Mode.bb`).
  `Inst3` checks the code's self-test cell.
- **Stage machinery.** `Region3` (exact-rational `cellBQ` = spec_region `cell_B`, `crudeQ`, `cellTasks`, `bbTasks`), `Region3Std`,
  `Tasks3`, `Acc3`, `AccTree` (written, not built: see §2).
- **All 12 uniform k = 3 stages.** `K3S04` … `K3S09` (d = 35..40), `K3S10` (41–44), `K3S11` (44–50), `K3S12` (50–60),
  `K3S13` (60–80), `K3S14` (80–120), `K3S15` (120–∞). Each has `<dir>.Acc` → `stage_ok`: every grid cell is accepted and every
  m = 3 branch-and-bound task holds.
- **m = 4, 5 soundness.** `Rem4.check4T_sound` (→ T3's `RemBound4`), `Rem5.check5T_sound` (→ `RemBound5`). `BBGen` holds the
  generic checker.
- **m = 4 closed form.** `Rem4CF.check4CF_sound` eliminates γ3 in closed form (vertex / convex-endpoint cases). The real m = 4
  cell is proved twice: `Inst4.inst_q4p` (1024 leaves, 577 s) and `Inst4CF.inst_q4p_cf` (90 leaves, 49 s).
- **k = 4 task machinery.** `Tasks4` (`RemBoundT4`, `taskOK4_sound`, `allOK4_sound`). `K4Probe` checks 5 m = 4 tasks of
  d = 54..55 (timing probe).

## 2. Running when stopped (all of my processes are killed; each kill is logged in lean-team/HEAVY.txt)
- **k = 4, stage d = 54..55 (`T7/K4S06/`, 113 part files + All + Acc).** Built: all 24 m = 3 parts `P3_00..P3_23` and m = 4
  parts `P4_00..P4_05`. `P4_06` was interrupted mid-build; not built: `P4_06..P4_88`, `All`, `Acc`. Log:
  `lean-team/T7_scripts/loop4.log`.
- **Queued, not started: adaptive k = 3 stages d = 32, 33, 34.** Generated: `T7/K3T32` (18 parts), `T7/K3T33` (14),
  `T7/K3T34` (11), each with `All.lean` and `Acc.lean`. These use T10b's `Trees.K3D3x` data. `AccTree.lean` is not built yet.
  Queue script: `lean-team/T7_scripts/loop5.sh`.
- Also stopped: the memory watchdog (`wd.sh`) and the T7.md watcher (`reporter.sh`).

## 3. Commands to resume
Run from `lean/`, one module at a time. Check free memory first (≥ 5 GB), log every build in HEAVY.txt, and use
`LEAN_NUM_THREADS=1`.
- **Rebuild a done stage, or check it:** `lake build GodelMonodromy.BoydTeam.T7.K3S10.Acc` (any of K3S04..K3S15). This builds
  the stage's parts first, about 30–80 min per stage.
- **Finish k = 4, d = 54..55:** `bash boyd-cowork/explore/f345_code/lean-team/T7_scripts/loop4.sh K4S06`. Built modules are
  cached, so it resumes at `P4_06`; about 4.5 h remain. The script still references my scratchpad paths for its log; edit
  `SC=` if needed.
- **Adaptive k = 3 stages:** `lake build GodelMonodromy.BoydTeam.T7.AccTree`, then for `st` in K3T32, K3T33, K3T34: each
  `GodelMonodromy.BoydTeam.T7.$st.PartNN`, then `$st.All`, then `$st.Acc`. Or run `loop5.sh`; it waits for `loop4.log` to
  contain ALLDONE.
- **Further k = 4 stages:** edit the `#eval` line in `T7/Gen4Stage.lean`, for example
  `#eval emitStage4 "K4S07" "BoydTeam.T7.K4S07" 7 10 4 "Row k = 4, stage d = 56..60"` (indices 6..12 = d ≥ 54). Generate with
  `lake env lean GodelMonodromy/BoydTeam/T7/Gen4Stage.lean`, then build as above.
- **Generators:** `Gen3`, `Gen3Real` (k = 3 uniform), `Gen3Tree` (adaptive), `Gen4`, `Gen4CF`, `Gen4Part`, `Gen4Stats`,
  `Gen4Stage`. They are compiled Lean `#eval`, imported by nothing, and not part of any proof.

## 4. Files made or changed
- **New Lean files (all mine):** under `lean/GodelMonodromy/BoydTeam/T7/`. `Itv`, `Slope`, `SlopeDen`, `SinhCosh`, `Rem3`,
  `Wire3`, `Inst3`, `Region3`, `Region3Std`, `Tasks3`, `Acc3`, `AccTree`, `BBGen`, `Rem4`, `Rem5`, `Inst4`, `Rem4CF`,
  `Inst4CF`, `Tasks4`, `K4Probe`, the generators above, and the directories `K3S04..K3S15`, `K3T32..K3T34`, `K4S06`.
- **Reports:** `boyd-cowork/explore/f345_code/lean-team/T7.md`, plus lines appended to `lean-team/HEAVY.txt`.
- **Scripts and logs:** `boyd-cowork/explore/f345_code/lean-team/T7_scripts/` holds `loop2/3/4/5.sh`, `wd.sh`, `watch.ps1`,
  `reporter.sh`, `mkacc.py`, and `loop3.log`, `loop4.log`.
- I edited no existing file of others.

## 5. Open problems
- **Remaining k = 4 stages.** d = 56..∞ need about 3–5 kernel-hours each (T7.md table). d = 49..53 needs the adaptive trees
  (T10b has `K4D49`). d = 44..48 needs the annulus mode.
- **Closed form, m = 4.** The concave case with the vertex outside the γ3 interval still uses the vertex value (sound but weaker).
  An m = 5 closed form (C5 is quadratic in γ4) is not written.
- **Task-count mismatch.** For k = 3, d = 44..50, Lean's task list has 362 tasks; unified/region.log says 242 "B&B calls". The
  proof is unaffected; probably the certificate file changed.
- **Wiring.** The `stage_ok` theorems are not yet wired into BoydAssembly2 (T10b wires them). For k = 4 the integrator needs
  `RemBoundT4` → `Mode.bb` via T3's `datum_bb4`.
- **Memory.** m = 4 kernel checks need ≤ 48-leaf (closed form: ≤ 12) pieces per declaration to stay under about 6 GB; m = 3 tasks
  need one declaration per task.
