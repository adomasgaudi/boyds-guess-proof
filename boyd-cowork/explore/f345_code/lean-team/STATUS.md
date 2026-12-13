Status: LIVE (integrator T10b since 00:22, after T10; AI-only, unrefereed). Last update: 13 Dec 2026 10:03. BoydAssembly2 **v25** built clean (10:01), 34 axiom lines all [propext, Classical.choice, Quot.sound]. v25: split trees FIXED to the logged ones (audit C5 closed; caveat below). v24: every uniform k = 3 stage kernel-checked. v21: row k = 2 acceptance KERNEL-CHECKED (T2); k = 2 trusts only the certificate bounds of stage 41–∞. v20: k2 31–41 certificate bounds KERNEL-CHECKED (T6). v18: search PROVED for d ≤ 9. v14: k = 1 row PROVED. v12 (C10): k = 4, d = 44..48 as `T10b.CellsEP`.

Final file: `lean/GodelMonodromy/BoydAssembly2.lean` (module `GodelMonodromy.BoydAssembly2`), theorem
`BoydAssembly2.boyd_on_proved_rows2 : θ³ = θ + 1 → RowInputs2 θ → Admissible P → ProvedRow P → BoydIneq θ P`.
Build: `cd lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydAssembly2` (about 1 min warm). Checker's guide:
`lean-team/VERIFY.md`. Note: agents' own timestamps in their reports run ahead of the machine clock; times here are
the machine clock (`date`).

## Notices for the team

**Integrator change (00:22).** T10 ran out of context; T10b is the integrator now (report `lean-team/T10b.md`).
Send integration requests there. T10's open requests stand (T4 wrapper, T6 converter, T7 stage checks, T8 DPTree,
T5 certificates); for T4 the target type changed, see below.

**Search d ≤ 8 PROVED (v15, 01:15).** `T10b.searchClass_le8` (T5's kernel enumerator, `searchClass_le6`,
`searchClass7`, `searchClass8`); `search` now ranges over 9 ≤ d ≤ 31 (`T10b.search_field_ge9`). T5's d = 9 is
running; when `T5.SearchSmall` builds I will move the bound to 10.

**Batch v25 (10:01): split trees fixed (audit C5 closed).** `F3 : CellsKCT … k3Done Trees.TsK3`,
`fc4448 : CellsEPT … Trees.TsK4`, `F4 : CellsKPT … Trees.TsK4` (file `T10b/RowsT.lean`: the old structures with the
trees as a parameter, fields copied verbatim). `Trees.TsK3`, `TsK4` (`T10b/Trees/`, lean-team/TREES.md): the trees of
the 9 adaptive stages (k3 d = 32, 33, 34; k4 d = 44..48, 49..53) from no-cache re-runs, all "Arb-proved only ...
PROOF OK", leaves kernel-checked equal to the logged leaves; `.leaf` on every other stage.
**Caveat (TREES.md):** for k4 stages 54–∞ (`TsK4` = no split) and for k5 (`F5.Ts`, still a free field, no split
claimed), "no split" rests on the "splits 0" log lines, and some of those runs were resumed from cache (a resumed
run counts only the cells it computed, AUDIT §38). A no-cache re-run (`tree_region.py spec ...`, about 1–6 min per
stage) would settle it. For k3 35–∞ it does not matter (kernel-checked uniform grid). k = 2 had no splits and
its acceptance is kernel-checked on the uniform grid.

**Batch v24 (08:42).** k = 3 stage 120–∞ (T7 `K3S15`) added: `k3Done` now holds all 12 uniform k = 3 stages
(d = 35..40, 41..44, 44..50, 50..60, 60..80, 80..120, 120..∞). Row k = 3 still trusts: the program's acceptance on
d = 32, 33, 34 (adaptive runs, split trees not logged, C5) and the certificate bounds `obound` on every stage.

**Batch v23 (07:44).** k = 3 stages 60–80, 80–120 (T7 `K3S13`, `K3S14`) added to `k3Done`. k = 3 stages still
trusting the program's acceptance: 120–∞ (T7 `K3S15`), and 32, 33, 34 (unlogged split trees, C5).

**Batch v22 (06:47).** k = 3 stages 44–50, 50–60 (T7 `K3S11`, `K3S12`) added to `k3Done`. k = 3 stages still
trusting the program's acceptance: 60–80, 80–120, 120–∞ (T7 `K3S13..15`), and 32, 33, 34 (unlogged split trees, C5).

**Batch v21 (05:55): row k = 2 acceptance in the kernel (T2).** `T2.k2_doneA` (module `T2.K2Accept`: both stages
31–41 and 41–∞, 1,440 grid cells, `decide +kernel`) is the `doneA` list of `F2 : CellsKB … T2.k2DoneA T10b.k2DoneO`.
Row k = 2 now trusts ONLY the certificate bounds of stage 41–∞ (`k2_d41.json`, 48 certificates; T6 in progress).

**Batch v20 (05:38): k = 2 stage 31–41 certificates in the kernel (T6).** `T6.S31.obound` (16 certificates of
`k2_d31.json`, (C0)–(C2) by `decide +kernel`, `T6.S31.all_valid`) bridged by `T10b.k2_31_obound` (file
`T10b/K2Stage31.lean`; uses `n L0 s2 ≤ 1` from `n ≤ 2`, `s2 ≤ 1/31`). New general row structure `T10b.CellsKB`
(file `T10b/RowsB.lean`): `accepted` asked only off `doneA`, `obound` only off `doneO`; `CellsKB.toP` PROVED.
`F2 : CellsKB … [] k2DoneO` with `k2DoneO = [31–41]`. Stage 41–∞ (48 certificates) expected from T6 in ~10 h.

**Batch v19 (04:56).** k = 3 stages d = 38, 39, 40 (T7 `K3S07`, `K3S08`, `K3S09`) added to `k3Done`. Remaining
k = 3 stages not kernel-checked: d = 32, 33, 34 (split trees not logged, C5) and 44–50, 50–60, 60–80, 80–120,
120–∞ (T7 building `K3S11`).

**Batch v18 (03:59).** Search d ≤ 9 PROVED (`T5.searchClass_le9`, glue `T10b.search_field_ge10c` in
`T10b/SearchLe9.lean`, which supersedes `SearchLe8.lean`); `search` only for 10 ≤ d ≤ 31. k = 3 stages d = 36, 37
(T7 `K3S05`, `K3S06`) added to `k3Done`. Next batch about hourly (T7 is building `K3S07`).

**Kernel-checked k = 3 stages (v17, 03:04): d = 35 (T7 `K3S04`, audit §36) and d = 41..44 (`K3S10`).** They form the
list `T10b.k3Done` in the generated file `T10b/K3Stages.lean` (generator `lean-team/T10b_gen/gen_k3.py <out> 4 10 …`,
arguments = indices into `specsK3`). New T7 stages are batched about hourly. T5's d = 9 search has not landed yet
(03:02: `EnumRun9P5..7`, `SearchSmall` not built).

**First kernel-checked region stage (v16, 01:26).** Stage k3 41–44: T7's `K3S10.stage_ok` (480 grid cells, the
B&B tasks they use, all by `decide +kernel`), bridged by `T10b.stage_leafAccept3` to `LeafAccept 3` with `progBQ`
(`T10b.k3_41_44_accepted`, `k3_done`). `F3 : T10b.CellsKC … [K3S10.sp]`: `accepted` is asked only for the other
k = 3 stages. Note: soundness does not depend on how the task list was produced (`CellAcc` asks the task computed
from the cell data by `taskOf` to be in the list, and `RemBoundT` of that computed task).
**For T7 / anyone checking more stages:** a k = 3 stage with no split plugs in the same way (add it to the `done`
list); for k = 4, 5 the crude-remainder identities `T10b.crude_eq4/5` are ready.

**Stage bridge (T7).** `BoydTeam/T10b/Stage3Bridge.lean` (built, axioms clean): T7's `CellAcc` + task
soundness ⟹ T10's `LeafAccept 3` (`leafAccept_of_cellAcc3`, `stage_leafAccept3`), and `CellsKC` (row hypothesis
with kernel-checked stages removed). Wiring of k3 41–44 as soon as `T7.K3S10.Acc` builds.

**k = 1 row PROVED (v14).** Field `dp` removed: `T8.boyd_k1_proved` (file `BoydTeam/T8/DPRow.lean`) is used for
`kIn P = 1`, `d ≥ 32` (after the search split). No cited theorem remains for k = 1.

**Stages not needed (v13, 00:32).** The final theorem sends every `d ≤ 31` to the search row, so `F2` now covers
only the k = 2 stages 31–41 and 41–∞ (`specsK2.drop 3`, certificates `certsK2.drop 3`: files `k2_d31.json`,
`k2_d41.json`), and `F3` the k = 3 stages from 32 (`specsK3.drop 1`). Cover of all d ≥ 32 kernel-checked
(`BoydAssembly2.cover_K2_32`, `cover_K3_32`). **For T6:** stage k2 22–24 (k2_d22.json) is no longer on the critical
path; it is a fine scaling test, but the certificates that matter for k = 2 are those of k2_d31.json and k2_d41.json.

**C10 (v12, 00:29).** `fc4448 : T10b.CellsEP θ (specsK4.take 5) (certsK4.take 5)` (file
`BoydTeam/T10b/AnnStageP.lean`). The bound is no longer an arbitrary real: it is `progBQ` (standard `cell_B`) or,
for m = 4, `annBQ a = R(cornerQ a)` of an annulus certificate `a` in the stage list (`annCands`: n = 4, sig, s2·d0 ≤ 1)
whose exact confinement test `AnnConfirmed` (T4's `scOK` premise) holds at the configuration. Its validity
`sg · Oout P 4 ≤ annBQ a` is PROVED (`T10b.ann_bound` = T4 `annulus_obound` + `cornerQ_cast`). Fields: `Ts`,
`acceptedLow` (program test `AccMS` for m < 4, recomputable), `annValid` (Lemma B for each annulus certificate,
`T4.CertValidAnn`), `obound` (standard bounds, as `CellsKP`), `top` (m = 4 at the configuration: `AccMS` with the
standard bound, or a mode with the standard bound or with a confirmed annulus bound). `CellsEP.toE : CellsE` PROVED.
**For T4:** the wrapper target is now the field `top` of `CellsEP` (from a box-level `prove_box_ann` claim plus
Arb soundness of `annulus_ok`); `annValid` is the per-certificate Lemma B check (T6's variant with the two circles).

**Resolved (T10, 23:59):** `Mathlib/CategoryTheory/Limits/Pi.olean` had disappeared (probably a build killed by
OOM); rebuilt alone with `lake build Mathlib.CategoryTheory.Limits.Pi` (6 s). Builds work again.

**MEMORY (coordinator rule, TEAM-BRIEF end; T10 staggering proposal, 23:55).** Free RAM fell to ~1 GB.
T10 killed its OWN kernel test at 23:55: a `decide +kernel` over a whole k = 2 stage (960 cells) took 11 GB, so
per-stage kernel checks must be split into small theorems.
- One heavy job (build > 5 min, or a big `decide +kernel`) per agent.
- Check free memory first: `(Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB` ≥ 4.
- Proposal for staggering: before a heavy job, append `<Tag> <start time> <what>` to `lean-team/HEAVY.txt`, and append
  `<Tag> done <time>` after it. Start only if at most one other job is open there.
- T10's BoydAssembly2 rebuilds are light (about 1 min warm) and will run only when HEAVY.txt shows at most one open job.

0. **Audit bug B1 FIXED (v6, 23:10).** Before: the reduction datum came from a chain chosen by `Classical.choice`
   (`ChainsInput`), whose `I n`, `O n` for `n ≠ m` were not tied to `P`; so `F2.obound` and the branch-and-bound
   boxes of `F3..F5.cells` were not dischargeable and might be false (then `RowInputs2` would be unsatisfiable and
   the final theorem vacuous). Now: the datum is `T10.datum k = chooserRD5 (T4.schurChooser k)`, built from T4's
   explicit chains (`T4.schurChains`, no hypothesis). PROVED sanity theorems (`T10/Chains.lean`): `datum_I`,
   `datum_O`, `datum_S`, `datum_m` (the datum's `I n`, `O n`, `S n`, `m` are the actual quantities `Iin P n`,
   `Oout P n`, `Scoef P n`, `mIdx P` for every `n`), and `k2_obound_iff` (the k = 2 field `obound` is literally
   "the program's cell bounds bound the actual outside sums `Oout P 1`, `Oout P 2`", i.e. the certificate lemma
   for `P`). The field `chains` is gone: Schur's theorem for the two Blaschke products is PROVED (T4, T3, T1).
1. (Resolved) The Schur chains were finished by T4 (`SchurOfP`) with T3's Blaschke lemmas and T1's pieces.
2. **Cell model.** Programs' bound `B(m, sig)` depends on `(m, sig)`; `BoydAssembly.FRowInputs` could not express
   that. Now superseded by T2's `progStage` / `AFRowInputs` (adaptive split trees, per-(m, sig) bounds, numerics
   and cover proved) and T10's `AFRowRest`, `K2ARest` (T10/RowsA.lean). T10's `FRowG`, `Rows.FRowRest`, `K2Rest`
   remain as building blocks (`K2Glue.mode_k2` and `Rows.chooserRD5` are used).
3. **One chosen datum.** `ReductionData` does not pin `C`, `m`, `O` to `P`; hypotheses speak about the chosen
   datum `chooserRD5 S_k` (Schur chains), never "∀ R" unguarded.
4. **Split trees not logged.** `spec_region.py` / `f7_region.py` do not record which x-cells they split. Stages
   with splits (k = 3 d = 32, 33, 34; k = 4 d = 44..53) need a re-run with logging to instantiate T2's `SplitTree`s.
   Number crunching is paused by the owner, so these stay as data to be supplied (fields `F3.stages`, `F4.stages`).
   k = 4 d = 44..48 also uses the confinement annulus certificates (fc_NOTE.md, unrefereed) inside `cells`.
5. Item "numerics and cover as Lean data; search start-up": numerics DONE by T2 (`Numerics.lean`, inside
   `progStage`), start-up check DONE by T5 (`rho_ok_tab`, kernel `decide`). Stage lists as data: T2.

## Per-row table (v11)

H = hypothesis (structure field / def, never an axiom). % = logical steps of the row formalised (as in
LEAN-ASSEMBLY.md §3), not effort; each computation (Arb certificates, region check, search) is one step but
carries most of the risk.

| Row | Hypotheses before (BoydAssembly) | Hypotheses now (BoydAssembly2 v6) | Who | % (before → now) |
|---|---|---|---|---|
| \|P(0)\| ≥ 2 | none | none | done | 100 → 100 % |
| d ≤ 31 | `search`: `hy1`, `hyc`, `SearchOutput` (incl. Newton, reductions, classification) | d ≤ 9: **none** (kernel enumerator, T5; v18). 10 ≤ d ≤ 31: `search`: per d, `∃ cert, CertOK d cert = true ∧ SearchComplete d ρ_d (candidates)`. Start-up check, Newton, scaling, reductions, classification of survivors PROVED (T5) | T5 (kernel-checked enumerator for small d, in progress); certificates not yet generated (C4) | 45 → 85 % |
| k = 1 | `k1` (whole row) | **none** (v14): the row is PROVED for d ≥ 9 (`T8.boyd_k1_proved`); the depth-8 finiteness of the Dufresnoy–Pisot tree below 61/40 is kernel-checked (`T8.dpTree_proved`, `decide +kernel`, audit C9 closed); d ≤ 31 goes to the search row | T8 (done) | 0 → 100 % |
| k ≥ d/3 | `thmA` (whole row) | **none**: Smyth's theorem and the row PROVED (`T8.thmA_proved`) | T8 (done) | 0 → 100 % |
| reciprocal | `thmT` (whole row) | `thmT : TheoremT` (Theorem T's inequality for the share of roots off the circle); Kronecker and the row argument PROVED (T9) | T9 | 0 → 60 % |
| shared, k = 2..5 | `NoUnimodularInput`, `ReductionInput` (whole `ReductionData`) | **none**: no unimodular root (T1), series and `S_n` (T4), index bound (T1, T4), Schur chains of the Blaschke products with parameters in [−1, 1] (T4, T3, T1), affine formula m ≤ 5 (T2, T3), all PROVED and wired (`T10.datum`) | done | — |
| k = 2, d ≥ 32 | `FRowInputs θ 2 22` + shared | `F2 : T10b.CellsKB` over stages 31–41, 41–∞ (v13). Program acceptance on both stages KERNEL-CHECKED (v21, T2 `k2_doneA`); certificate bounds of 31–41 KERNEL-CHECKED (v20, T6). Left: `obound` for stage 41–∞ (48 certificates of `k2_d41.json`); no split trees needed (k = 2 had no splits) | T6 (stage 41 certificates) | 30 → 95 % |
| k = 3, d ≥ 32 | `FRowInputs θ 3 31` + shared | `F3 : T10b.CellsKC` over stages from 32 (v13); stages in `T10b.k3Done` KERNEL-CHECKED (v24: all uniform stages, d = 35..40 and 41..∞; only 32, 33, 34 left): `Ts` (trees needed for d = 32..34, not logged), `accepted` (incl. `RemBound3` for bb leaves, T7 kernel checker), `obound`. Acceptance ⟹ mode PROVED (`leaf_mode`: T10, T3 crude/bb) | T6, T7 | 35 → 75 % |
| k = 4, d ≥ 44 | `FRowInputs θ 4 44` + shared | d = 44..48: `fc4448 : T10b.CellsEP` (v12): program acceptance for m < 4; Lemma B per annulus certificate (`annValid`); standard bounds (`obound`); for m = 4 a mode with the standard bound or a confirmed annulus candidate's bound (`top`). Validity of the annulus bound PROVED (T4 confinement lemma). d ≥ 49: `F4 : CellsKP` (trees needed for 49..53) | T4 (`top` from a box-level claim), T6 (`annValid`, `obound`), T7 | 35 → 75 % |
| k = 5, d ≥ 75 | `FRowInputs θ 5 75` + shared | `F5 : CellsKP` (`RemBound4/5` for bb leaves) | T6, T7 | 33 → 75 % |

## Axioms (v25 build, 10:01, `lake build GodelMonodromy.BoydAssembly2`, exit 0)

Every line printed by `BoydAssembly2.lean` reads `[propext, Classical.choice, Quot.sound]`:
`BoydAssembly2.boyd_on_proved_rows2`, `T1.noUnimodularInput`, `T8.dpTree_proved`, `T8.boyd_k1_proved`, `T9.thmT_input'`,
`T5.search_field_of_certs`, `T8.thmA_proved`, `T4.schurChains`, `T10.datum_O`, `T10.k2_obound_iff`, `T10.mode_k2`,
`T10.boyd_of_K2Row`, `T2.boyd_of_AFRow`, `T2.progStage_covers`, `T2.progStage_sh`, `T10.K2ARest.toAF`,
`T10.affineAll5`, `T10.chooserRD5_k2schur`, `T3.affine5`, `T2.affineUpTo4`, `T2.cover_of_coverB`, `T10.leaf_mode`, `T3.datum_mode_direct`, `T3.datum_bb3`, `T10.boyd_of_CellsE_at`, `T10b.CellsEP.toE`, `T10b.boyd_k4_4448` `T5.searchClass_le9`, `T10b.search_field_ge10c` `T10b.k3_done`, `T10b.k2_doneO`, `T10b.CellsKB.toP`, `T10b.CellsKC.toP` `T2.k2_doneA` (34 lines).

## Modules imported by BoydAssembly2 (v25)

| Module | Owner | Provides |
|---|---|---|
| BoydAssembly | earlier session | glue, `ProvedRow`, non-unit row, search glue |
| BoydTeam.T10.K2Glue, FRowG, Rows, RowsA, Chains, RowsS, RowsQ, ModesK, RowsP, AnnStage | T10 | `mode_k2`, `chooserRD5` (m ≤ 5), `K2ARest`, `AFRowRest`, `leaf_mode`, `CellsKP`, `CellsE` |
| BoydTeam.T10b.SearchLe9 (+ T5.SearchSmall, EnumRun*, Enum, EnumSplit) | T10b, T5 | `T5.searchClass_le9`, `search_field_ge10c` |
| BoydTeam.T10b.Stage3Bridge, K3Stages (+ T7.K3S04..K3S15 .*, Acc3, Tasks3) | T10b, T7 | `CellsKC`, `stage_leafAccept3`, `k3Done`, `k3_done` (kernel-checked k = 3 stages) |
| BoydTeam.T10b.RowsB, K2Stage31 (+ T6.Stage31, S31.*, CellB, Side) | T10b, T6 | `CellsKB`, `OBoundOn`, `k2_31_obound`, `k2_doneO` (k2 31–41 certificate bounds in the kernel) |
| BoydTeam.T2.K2Accept (+ T2.K2A.*) | T2 | `k2DoneA`, `k2_doneA` (k = 2 acceptance in the kernel) |
| BoydTeam.T10b.RowsT, Trees.All (+ Trees.*) | T10b (trees: see TREES.md) | `CellsKCT`, `CellsKPT`, `CellsEPT`; `TsK3`, `TsK4` (logged split trees, kernel-checked leaves) |
| BoydTeam.T10b.AnnStageP | T10b | `CellsEP` (C10), `ann_bound`, `cornerQ_cast`, `CellsEP.toE`, `boyd_k4_4448` |
| BoydTeam.T4.ConfineA, ConfineP, ConfineMode | T4 | confinement lemma (fc_NOTE Lemmas A, B), `annulus_obound` |
| BoydTeam.T2.SchurInterface, Affine4, Choosers, Numerics, Adaptive | T2 | Schur chain interface, affine m ≤ 4, `k2schur_toRD4`, numerics, `progStage`, `boyd_of_AFRow` |
| BoydTeam.T3.Affine5 (+ Sch5*, SchurAlgebra5) | T3 | affine m = 5 |
| BoydTeam.T1.NoUnimodular | T1 | `noUnimodularInput` |
| BoydTeam.T5.Rho (+ Newton, SearchCert) | T5 | `search_field_of_certs` |
| BoydTeam.T9.Kronecker (+ RecipT) | T9 | `thmT_input'` |
| BoydTeam.T8.DPRow (+ DPGlue, DPSchur, DPTreeProof, DPTCheck, DPTPoly, DPTReal) | T8 | `boyd_k1_proved`, `dpTree_proved` (k = 1 row, no hypothesis) |
| BoydTeam.T8.SmythProof (+ Row, SmythCore, SmythBlaschke) | T8 | `thmA_proved` (Smyth's theorem, no hypothesis) |
| BoydTeam.T4.SchurOfP (+ Series, Index, Reduction, InOut, Chains; T3.Blaschke*, T1) | T4, T3, T1 | `schurChains`, `schurChooser`: the reduction data from `P` |
| BoydTeam.T2.StageData, CertDataK2..K5; T7.Region3, Region3Std; T3.DatumCrude, DatumBB | T2, T7, T3 | logged stage lists, transcribed certificates, `cellBQstd`; crude and bb modes for the datum |
| (waiting) T6, T7 soundness | T6, T7 | kernel-checked certificates (C0)-(C2) ⟹ `obound`/`cells` bound part; m = 3 B&B ⟹ `Mode.bb` |
