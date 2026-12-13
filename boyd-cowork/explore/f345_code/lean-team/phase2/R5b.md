Status: ROUND 3 05:10: stage cuts named by degree DONE; grid-geometry port and scOK/PQ iff NOT STARTED, handover at the end (rewriter R5b, AI-only, context nearly used up). Axioms [propext, Classical.choice, Quot.sound]; no sorry, no comments.

# R5b: clean box claim, box verdict, clean acceptance

## Build
`cd lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.MainTheorem GodelMonodromy.BoydClean.CrossCheck.R5 GodelMonodromy.BoydClean.CrossCheck.R4 GodelMonodromy.BoydClean.CrossCheck.R2 GodelMonodromy.BoydClean.Appendix.LayerBox`: all build. `lake env lean GodelMonodromy/BoydClean/CrossCheck/R5.lean` prints 5 axiom lines, all `[propext, Classical.choice, Quot.sound]`.

Environment check (a scratch file importing only MainTheorem):
- no module and no constant whose name contains `BoydAssembly2` or `CrossCheck`;
- in the constants `mainTheorem` uses, transitively: `T10.leaf_mode` and `T10.CellsKP` are absent; `verdict_of_box`, `verdict_of_cellAccepted` and `CellAccepted` are present.
- `LeafAccept`/`AccMS`/`RemBound4`/`In4` are still reached, through `T10b.k3_done` (converted by the iff) and the k = 4, d = 44..48 route (`CellsEP.toE`, which also brings `datum_bb3/4` and `mode_k2`).

## New files (lean/GodelMonodromy/BoydClean/)
| file | lines | content |
|---|---|---|
| Schur/LayeredTrace.lean | 69 | `layeredTrace` (moved from Appendix/CentreTable), `capProduct`, `layeredTrace_eq`, **`layeredTrace_congr`**, `layeredTrace_schurParam` (log-coefficient of any Schur function = layered trace of its own parameters), `radiusBound_le_capProduct` |
| Rows/CertRow/Box.lean | 46 | **`LayerBoxBound`**, `insideTrace_eq_layeredTrace`, **`verdict_of_box`** |
| Rows/CertRow/Accept.lean | 73 | `maxBound`, **`IndexAccepted`**, **`CellAccepted`** (clean `AccMS`/`LeafAccept`), `skewSign_eq_one_or`, `abs_outsideTrace_le_maxBound`, **`verdict_of_cellAccepted`** |
| Appendix/LayerBox.lean | 155 | `In1..In5_eq_trace` (centre polynomials = layered trace of any γ agreeing on 1..n), `capProduct_three/four/five`, `remBound3_iff_centres` (`Iff.rfl`), **`layerBoxBound_iff_remBound3/4/5`** |
| Appendix/ProgramVocabulary.lean | ~120 | `maxBound_realBound`, **`accMS_iff_indexAccepted`** (m <= 5), **`leafAccept_iff_cellAccepted`** (k <= 5), **`leafAcceptLow_iff_cellAccepted`** |

## Changed files
- Appendix/CentreTable: imports Schur/LayeredTrace; `layeredTrace`, `layeredTrace_eq` moved out.
- Appendix/TrustedInputs: imports Rows/CertRow/Accept; new `realBound` (rational table read as reals). Fields in clean vocabulary:
  - `leavesAccepted`: `CellAccepted G.k (cellSinhBound c) c.x1 c.x2 (realBound (G.cellBound sp c))`;
  - `annulusLeavesAccepted`: `CellAccepted 3 …`;
  - `annulusTopAccepted`: `IndexAccepted 4 … ∨ AnnulusTopBox …`;
  - `AnnulusTopBox` and `topIndexBound` take γ : ℕ → ℝ and use `layeredTrace`/`capProduct`; the confinement test is taken at `Function.update γ 0 (exp (-x))`; `firstLayers` is gone.
  Each field is equivalent to the old one by the iffs above.
- Appendix/ProgramVerdict:
  - `cellsKP_toE`, the old `cellCertificate_of_group` and the old `TrustedInputs.cellCertificate` are removed;
  - new `StageGroup.LeavesAccepted`, `StageGroup.cellCertificate_of_stage` (stage -> leaf -> `outsideTrace_le_cellBound` -> `verdict_of_cellAccepted`), `StageGroup.cellCertificate`, `TrustedInputs.leavesAccepted_standard`, `TrustedInputs.leavesAccepted_k3` (k3Done stages through `leafAccept_iff_cellAccepted`), `TrustedInputs.cellCertificate`;
  - `cellCertificate_of_cellsE` and `cellVerdict_of_mode` remain only for k = 4, d = 44..48.
- Appendix/ProgramRowInputs: `toCellsKP`/`toCellsKC` moved to CrossCheck/R5. `mode_of_topIndexBound`, `annConfirmed_of_confined` and `toCellsEP` are adapted to the clean `AnnulusTopBox` and use the iffs.
- Appendix/WorkingIdentities: `expMajorant_eq_eplus`, `crudeRemainder_eq_qrem` moved here (imports T3.Crude). CrossCheck/R4 restates them under the old names.
- CrossCheck/R5:
  - `verdict_of_leafAccept` (working `LeafAccept` -> clean verdict; the step-3 name, kept as a cross-check because the main route now starts from the clean field);
  - `toCellsKP` (now a plain def taking G), `toCellsKC`.
  - Fix: BoydAssembly2 v18 (T10b, 04:00) changed `RowInputs2.search` to 10 <= d. `search d h10 h31 := H.workingSearch d (by omega) h31`.

## Step notes
1. **SchurAlgebra3 centre caveat:** checked. `BoydF345.SchurAlgebra3.C1..C3` (5 arguments) are textually the same polynomials as `BoydF345A.SchurAlgebra5.C1..C3` (7 arguments), and neither uses its trailing arguments. So `RemBound3` is definitionally the statement with T3's `In1..In3` (`remBound3_iff_centres := Iff.rfl`). No bridge through `C_irrel` was needed.
   The cap matches: `capProduct x γ m = 4 sinh x ∏_{Ico 1 (m-1)}` gives one, two and three factors for m = 3, 4, 5. The iffs are stated for general lo, hi : ℕ → ℚ, with `(lo 1) (hi 1) …` on the program side.
2. `verdict_of_box` works for every m >= 1. The cap case uses `abs_skewTrace_firstIndex_le_sharedRadius` and `radiusBound_le_capProduct`: since the factors lie in [0, 1], the product over Ico 1 m is at most the product over Ico 1 (m-1).
3. Rather than case-splitting `AccMS` directly, I restated it in clean vocabulary (`IndexAccepted`, `CellAccepted`) and proved the verdict once on the clean side (`verdict_of_cellAccepted`). The program's predicates come in only through the iffs. This also does most of step 4: the trusted fields themselves are now written in the clean vocabulary (G2 round 5, fix 1).
4. G2 fix 3 status:
   - done: `LeafAccept`, `LeafAcceptLow`, `AccMS`, `RemBound3/4/5`, `In1..In5`, the `AnnulusTopBox` traces and cap;
   - not done: `progBQ`/`cellBQstd` as a clean definition (it stays the rational table `G.cellBound`), and `scOK`/`PQ` (an iff with the clean Schur–Cohn test; R3Confine has one direction).

## Not touched / for the next agent
- `MainTheorem.searchClass` still uses `T10b.searchClass_le8`. T5's `searchClass_le9` now exists, so `searchOutput` could start at d = 10. That changes the trusted surface, so it is the integrator's choice.
- Other agents' files have lines over 100 characters: CrossCheck/R1, R1Affine; Explore/Inertia, MassGap, Window.
- explain/Schur.md does not yet mention Schur/LayeredTrace (`layeredTrace` as the Schur function with prescribed layers). Assembly.md does.
- Remaining working proofs on the main route: the grid cover (T2), `T10b.L_lt_of_not_boyd` (inside `outsideTrace_le_cellBound`), and k4 44–48 (`CellsEP.toE`).

## Log
- 03:47 start; read the briefs, R5.md, GRADES G2 round 5.
- 03:50–03:58 Schur/LayeredTrace, Rows/CertRow/Box (step 2 before step 1: the clean verdict needs no working code).
- 03:58–04:02 Rows/CertRow/Accept; Appendix/LayerBox (step 1 iffs).
- 04:02–04:08 ProgramVocabulary, ProgramVerdict new route; MainTheorem builds; environment check.
- 04:08–04:15 trusted fields in clean vocabulary, `toCellsKP`/`KC` moved to CrossCheck, Assembly.md. Builds logged in HEAVY.txt (light, 11–12 GB free).

## Round 2 (04:20–04:55): coordinator items and G2 round 6 fixes
Done:
- **Search d ≤ 9 in the kernel:** `MainTheorem.searchClass` uses `T5.searchClass_le9`; the `searchOutput` field is now 10 ≤ d ≤ 31; `workingSearch` and CrossCheck/R5 `search := H.workingSearch` match BoydAssembly2 v18 exactly.
- **Clean cell-bound table** (new Appendix/CellBoundTable.lean): `certificateBound`, `cornerBound`, `sinhRatioUpper`, `trivialBound`, `certificateApplies`, `tableBound`, and `tableBound_eq_cellBQstd`. `StageGroup.cellBound` is now *defined* as `tableBound (certsOf …) G.k c`; `StageGroup.cellBound_eq_progBQ` (ProgramVocabulary) is the equivalence with `T10.progBQ`, used where the working structures need it (annulus route, CrossCheck, k3_done).
- **Clean outside bound** (G2 R6-D 1): `StageGroup.outsideTrace_le_cellBound` (Appendix/CertRowRoute) is in clean vocabulary (`NonReciprocalUnit`, `logMahler`, `outsideTrace`, `realBound`) and uses `degree_mul_log_house_lt` + `exists_root_norm_eq_house`. The working version is renamed `outsideTrace_le_cellBound_working` (ProgramRowInputs) and only the annulus route and CrossCheck use it. So `L_lt_of_not_boyd` and `admissible_iff_working` are off the standard route (they remain reachable through the k = 4, d = 44..48 route).
- **Split** (R6-D 2): Appendix/ProgramVerdict.lean is deleted. Appendix/CertRowRoute.lean (clean route: `regionL0_eq_program`, clean outside bound, `LeavesAccepted`, `cellCertificate_of_stage`, `StageGroup.cellCertificate`, `leavesAccepted_standard/_k3`); Appendix/AnnulusRoute.lean (working k4 44–48: `sigOf_datum_eq`, `cellVerdict_of_mode`, `cellCertificate_of_cellsE`). The dispatcher `TrustedInputs.cellCertificate` moved to MainTheorem.lean.
- **LayerVerdict** (R6-D 4): `LayerVerdict m sig x γ T` (Box.lean) is the conclusion of `LayerBoxBound`; `topIndexBound` is deleted and `AnnulusTopBox` uses `LayerVerdict 4` literally (`mode_of_topIndexBound` renamed `mode_of_layerVerdict`).
- **m = 2 by sign** (R6-D 6): `IndexAccepted`'s m = 2 case is `m = 2 ∧ if sig = 1 then … else …`; `verdict_of_cellAccepted` no longer discharges impossible signs. `accMS_iff_indexAccepted` now takes `hsg : sg = 1 ∨ sg = -1`.
- **Rename** (R6-D 7): `capProduct` → `quantumCapBound` (and `radiusBound_le_quantumCapBound`, `quantumCapBound_three/four/five`).
- explain/Schur.md: new section "LayeredTrace". explain/Assembly.md: kernel-checked pieces and replaceable lemma listed, full list of working terms in the fields, the "one claim quantified" sentence fixed, `LayerVerdict` wording, search d ≤ 9, the new files.

## HANDOVER (04:55): open items for the next agent
1. **Grid geometry port** (R6-D 3): `BoydTeam.T2.progStage_covers`, `progStage_sh`, `cover_of_coverB`, `StageSpec.wf_props` are still called from Appendix/CertRowRoute (`cellCertificate_of_stage`, `StageGroup.cellCertificate`) and AnnulusRoute. Plan: in Appendix/StageCover state clean versions over `progMem` (or a clean `IsLeaf`): (a) every (s, x) with slo ≤ s ≤ shi, 0 < x ≤ L0(1 − k s) lies in some leaf; (b) sinh x2 ≤ cellSinhBound c on every leaf; (c) coverB gives a stage containing 1/d. They are lemmas about rationals (T2/Adaptive.lean lines 172–230, T2/StageData.lean 110ff show the proofs).
2. **ConfinedToAnnulus clean form** (R6-D 5, coordinator 3): define the confinement as `natDegree = 4 ∧ PassesSchurCohnTest` (Schur/Confinement) of the dilated numerator, with a clean copy of `T4.PQ` (the numerator of the inverse Schur algorithm with layers g, tail s). Needed: the converse of R3Confine `passesSchurCohnTest_of_scOK`, i.e. `PassesSchurCohnTest P ∧ P.natDegree = k → scOK k P`. Note scOK k P forces coeff k ≠ 0, so the degree condition is part of the iff. Explore/RoucheJensen, AnnulusCount (inertia, counted confinement) may give the rootsInDisc side. Not started.
3. Stage cuts by d0 (`stagesFromDegree 32`) instead of list counts (R6-D 7, second half). Not started.
4. Remaining working terms in the trusted fields are listed in Assembly.md ("Next").

## Round 3 (05:00–05:10)
- **Stage cuts named by degree** (coordinator item 3): Appendix/TrustedInputs now has `stageEndsBy sp d` (d1 = some e with e ≤ d) and `stagesEndingBy specs d` (length of the leading run of such stages). The group cuts are `searchStagesK2 = stagesEndingBy specsK2 31`, `searchStagesK3 = stagesEndingBy specsK3 31` and `annulusStagesK4 = stagesEndingBy specsK4 48`. Appendix/StageCover proves them = 3, 1, 5 by `decide`. Note: a cut by d0 (`d0 < 32`) is wrong for k = 2, because the stage 31–41 starts at 31 and must be kept. The cut is by the upper degree d1. Assembly.md is updated.

## HANDOVER 2 (05:10): R5b stops here (context)
The tree builds: `LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.MainTheorem GodelMonodromy.BoydClean.CrossCheck.R5 GodelMonodromy.BoydClean.CrossCheck.R4 GodelMonodromy.BoydClean.CrossCheck.R2 GodelMonodromy.BoydClean.Appendix.LayerBox`.
Open, in order of cost:
1. **Grid geometry port** (coordinator item 1, G2 R6-D 3). Callers: Appendix/CertRowRoute `StageGroup.cellCertificate_of_stage` (uses `StageSpec.wf_props`, `BoydTeam.T2.progStage_covers`, `progStage_sh`) and `StageGroup.cellCertificate` (`cover_of_coverB`); AnnulusRoute `cellCertificate_of_cellsE` (same). Plan: in Appendix/StageCover (or a new Appendix/Grid.lean) state, over `progMem`:
   - `exists_leaf`: slo ≤ s ≤ shi, 0 < x ≤ L0q·(1 − k·s) ⟹ ∃ c, progMem … c ∧ s1 ≤ s ≤ s2 ∧ x1 ≤ x ≤ x2 (T2 `cell_of_point` + `SplitTree.leaves` cover, T2/Adaptive.lean lines ~100–205; the file is 270 lines);
   - `sinh_le_cellSinhBound`: progMem … c ⟹ sinh x2 ≤ cellSinhBound c (T2 `x2Q_mem`, `Rup_gt`, the sinh upper series);
   - `exists_stage_of_coverB` (T2/StageData.lean line 110ff).
   First restate with clean names and delegating proofs (cheap, makes the route read cleanly), then replace the proofs.
2. **scOK/PQ iff, clean ConfinedToAnnulus** (coordinator item 2, G2 R6-D 5). Target statement: for P : ℝ[X], `BoydTeam.T4.scOK k P ↔ P.natDegree = k ∧ PassesSchurCohnTest P` (Schur/Confinement). → is CrossCheck/R3Confine `passesSchurCohnTest_of_scOK` plus the degree; scOK k P gives P.coeff 0² < P.coeff k², so coeff k ≠ 0 and natDegree = k when natDegree ≤ k (scale/PQ have natDegree ≤ 4: T4 `scale_natDegree_le`; PQ degree bound in T4/ConfineA). ← needs the step correspondence `scStep (k+1) P` vs `schurCohnSeq P 1` (the forward proof in R3Confine lines 56–96 shows it; invert it). Then define a clean numerator `layerNumerator g s n` (copy of `T4.PQ`'s first component, the inverse Schur algorithm on polynomials) and `ConfinedToAnnulus g ρo ρi := ∀ s = ±1, natDegree … = 4 ∧ PassesSchurCohnTest (dilate ρo …) ∧ (same for the reversed inner dilate)`, and move the iff to WorkingIdentities. Explore/SplitConfinement (`CountingRadius`, `insideRoots_split_of_chains`) and Explore/AnnulusCount count roots in annuli; they could give a statement as "P's numerator has all 4 roots in the annulus ρi < |z| < 1/ρo", which reads better than the test itself. Consider stating the field that way, with the Schur–Cohn test as the proof method.
3. Remaining working terms in the trusted fields: see Assembly.md "Next".
