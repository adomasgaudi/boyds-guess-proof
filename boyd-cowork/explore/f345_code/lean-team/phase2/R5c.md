Status: ROUND 3 PARTIAL, HANDOVER 13 Dec 2026 (rewriter R5c, AI-only). Done: ProgramRowInputs moved to CrossCheck/; T6's kernel-checked k2 31–41 certificates removed from the trusted field. Not started (handover below): clean k3_done statement, clean T8 tree soundness. Builds; axioms [propext, Classical.choice, Quot.sound].

# R5c: clean grid geometry and clean confinement

## Build
`cd lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.MainTheorem GodelMonodromy.BoydClean.CrossCheck.R5 GodelMonodromy.BoydClean.CrossCheck.R4 GodelMonodromy.BoydClean.CrossCheck.R2 GodelMonodromy.BoydClean.CrossCheck.R3 GodelMonodromy.BoydClean.CrossCheck.R3Cells GodelMonodromy.BoydClean.CrossCheck.R3Confine GodelMonodromy.BoydClean.Appendix.LayerBox GodelMonodromy.BoydClean.Explore.CountedConfinement GodelMonodromy.BoydClean.Schur`: all build, no errors (Schur.lean now also imports Schur/LayerFraction).

Environment check: I ran a scratch file that imports only MainTheorem and walks every constant `mainTheorem` uses, through types and values.
- It finds no module or constant whose name contains `BoydAssembly2` or `CrossCheck`.
- Absent: `T2.progStage_covers`, `progStage_sh`, `cover_of_coverB`, `StageSpec.wf_props`, `SplitTree.leaves_cover`, `x2Q_mem`, `BoydF345A.Elementary.sinh_le_up` and `BoydF345Chain.cell_of_point`.
- Present: `T2.progMem` (a definition, used as data).
- The constants of `TrustedInputs.mk` (the trusted fields) no longer include `T4.scOK` or `T4.PQ`.
- `T4.scOK`, `PQ` and `confine_inside` are still reached, but only through the working k = 4, d = 44..48 route (`CellsEP.toE`, via `annConfirmed_of_confined`). That was expected.
- `#print axioms BoydClean.mainTheorem` = [propext, Classical.choice, Quot.sound]. The new theorems print the same axioms: `exists_leaf_containing`, `sinh_le_cellSinhBound`, `exists_stage_of_coverB`, `annulusTest_iff_rootsInAnnulus`, `scOK_iff_passesSchurCohnTest`, `PQ_fst_eq_layerNumerator` and `confinedNumerator_iff_counted`.

## 1. Grid geometry (G2 R6-D 3, handover item 1)
New file Appendix/StageGrid.lean (239 lines). It has clean statements with clean proofs. I skipped the wrapper stage because the proofs were short enough to write directly. The file uses T2's definitions as data but none of T2's lemmas.

| clean lemma | replaces | statement |
|---|---|---|
| `gridBounds_of_wellFormed` | `StageSpec.wf_props` | wfB ⇒ 0 < ns, 0 < nx, 0 ≤ slo ≤ shi, k·shi ≤ 1 |
| `inverseDegree_mem_of_contains` | `StageSpec.contains_bounds` | d in the stage ⇒ slo ≤ 1/d ≤ shi |
| `exists_stage_of_coverB` | `cover_of_coverB` | coverB ⇒ every d ≥ dmin is in some stage |
| `exists_unitGridIndex`, `exists_gridIndex` | `cover_index`, the s-part of `cell_of_point` | a ≤ t ≤ b ⇒ t lies in some grid interval i < n |
| `exists_splitLeaf_containing`, `splitLeaf_within` | `SplitTree.leaves_cover`, `leaves_sub` | the leaves of a split tree cover [a, b] and lie inside it |
| `exists_leaf_containing` | `progStage_covers` | every (s, x) with slo ≤ s ≤ shi and 0 < x ≤ L0(1 − k s) lies in a leaf (`progMem`) |
| `leaf_x2_mem_unitInterval` | `x2Q_mem` | on every leaf, 0 ≤ x2 ≤ 1 |
| `sinh_le_sinhTaylorUpper` | `Elementary.sinh_le_up` | sinh x ≤ x + x³/6 + … + 2x⁹/9! on [0, 1] (`Real.exp_bound`, n = 10) |
| `lt_programRound` | `Rup_gt` / `round_up_gt` | v < R(v) |
| `sinh_le_cellSinhBound` | `progStage_sh` | sinh x2 ≤ `cellSinhBound c` on every leaf |

Callers changed: Appendix/CertRowRoute (`cellCertificate_of_stage`, `StageGroup.cellCertificate`), Appendix/AnnulusRoute (`cellCertificate_of_cellsE`) and Appendix/ProgramCellBound (`cellS2_le_shi`, `cellWidth_le_one`). ProgramCellBound now imports StageGrid.

## 2. ConfinedToAnnulus in clean form (G2 R6-D 5, handover item 2)
I chose the preferred form: the trusted field says where the roots lie, and the Schur–Cohn test is only the proof method.

```lean
def ConfinedToAnnulus (γ : ℕ → ℝ) (ρo ρi : ℝ) : Prop :=
  ∀ s : ℝ, (s = 1 ∨ s = -1) →
    (layerNumerator γ s 4).natDegree = 4 ∧ RootsInAnnulus (layerNumerator γ s 4) ρi ρo
```

New and changed files:
- **Schur/LayerFraction.lean** (new, 48 lines): `layerFraction γ s n` is the inverse Schur algorithm on polynomials. It starts at the tail s, and each layer γ maps (p, q) to (γ q + z p, q + γ z p). The file also has `layerNumerator`, `natDegree_layerFraction_le`, `natDegree_layerNumerator_le` and `layerFraction_congr`. Peeling off the first layer shifts γ, so no start index j is needed.
- **Schur/Confinement.lean** (now 146 lines). New:
  - `RootsInAnnulus`;
  - `passesSchurCohnTest_iff_rootsInDisc` (the converse was already `abs_schurCohnParam_seq_lt`);
  - `natDegree_dilate_eq`, `rootsInDisc_dilate_iff`, `reflect_dilate_eq_reverse`, `aeval_reflect_dilate`, `coeff_reflect_dilate_top`;
  - `reflect_dilate_rootsInDisc_iff`: deg(zⁿu(ρ/z)) = n with roots in the disc ⇔ every root of u has |z| > ρ;
  - `rootsInAnnulus_iff_dilates`.
- **Appendix/ConfinementTest.lean** (new, 152 lines), the bridge to T4:
  - moved from CrossCheck/R3Confine: `schurCohnParam_C_mul`, `schurCohnStep_C_mul`, `schurCohnSeq_C_mul`, `scStep_C_mul`, `scStep_eq_C_mul_schurCohnStep`, `passesSchurCohnTest_of_scOK`;
  - new: `scOK_C_mul_iff` (replaces the one-way `scOK_of_C_mul`), **`scOK_of_rootsInDisc`** (the missing converse), **`scOK_iff_rootsInDisc`**, **`scOK_iff_passesSchurCohnTest`** (for deg P ≤ k and k ≥ 1: `scOK k P ↔ P.natDegree = k ∧ PassesSchurCohnTest P`, the target of the handover), **`annulusTest_iff_rootsInAnnulus`**, `PQ_eq_layerFraction` and `PQ_fst_eq_layerNumerator`.
- **CrossCheck/R3Confine.lean**: now imports ConfinementTest and keeps only `roots_in_annulus_of_scOK`. Nothing else imported it.
- **Appendix/TrustedInputs.lean**: the new definition above, plus imports of Schur/Confinement and Schur/LayerFraction.
- **Appendix/ProgramRowInputs.lean**:
  - `PQ_congr` is removed;
  - new **`confinedToAnnulus_iff_scOK`** (for 0 < ρo, 0 < ρi, the clean field is equivalent to the old scOK/PQ field);
  - `annConfirmed_of_confined` now takes `0 < ρo` and `0 < ρi`. `toCellsEP.top` gets them from the annulus certificate's `AnnulusValid` (`innerAnnulus_pos`, `inner_lt_outer`), found through `annCands ⊆ certsOf`.
- **Explore/CountedConfinement.lean** (new, exploratory, ~50 lines):
  - `mem_complexRoots_iff`;
  - `rootsInAnnulus_iff_countInAnnulus` (u ≠ 0: all roots are in the annulus iff the annulus holds deg u roots);
  - `confined_iff_counted` and `confinedNumerator_iff_counted`.

  So the trusted confinement is the case (r, s) = (4, 0) of SplitConfinement's two-annulus count. That suggests a check, which I have not run: whether two-annulus confinement would accept top boxes that one annulus rejects.

## explain md
- Assembly.md: step 2 of the certificate rows now describes StageGrid. The "working tree still contributes" list now names definitions only for the grid. There is a new section, "The confinement test, in plain words". The `annulusTopAccepted` row is reworded. `ConfinedToAnnulus` is off the "working terms" list. "Next" now names the missing clean piece for the k4 44–48 route: the polynomial form of T4's `PQ_chain`.
- Schur.md: new section "LayerFraction".
- Certificate.md: one new paragraph on the converse and the annulus form.

## Open after round 1 (item 1 done in round 2)
1. **Retire `CellsEP.toE` (k = 4, d = 44..48).** Clean `PQ_chain`: at P's own inside layers with tail s = the skew sign, `layerNumerator` is a nonzero multiple of `insidePoly P`. One candidate route is the clean `blaschke` (Schur/Blaschke) and `schurSeq_blaschke`, or Transfer's determinant identity. Then `ConfinedToAnnulus` at P's layers gives the inside roots in [ρi, ρo], and `Certificate/AnnulusCert.cert_lemma_annulus` gives the outside bound. Together with `verdict_of_box`-style logic for `AnnulusTopBox`, this removes T3/T4/T10 from the main route.
2. An optional theorem: in power series, `layerNumerator / layerDenominator` equals Transfer's `(transfer γ n).act (C s)`. It would make "p/q is the Schur function with these layers" a proved statement rather than an explanation.
3. Lines over 100 characters remain in other agents' files: CrossCheck/R1, R1Affine; Explore/Inertia, MassGap, Window.

## Log
- start: read the briefs, R5b handover, G2 round 6.
- StageGrid written; it built with one fix (an implicit argument to `exists_unitGridIndex`). Callers switched; MainTheorem built (1m43s, 16 GB free).
- Confinement additions and LayerFraction built on the first try. ConfinementTest built. TrustedInputs and ProgramRowInputs switched. Full build passed; environment and axioms checked.
- Explore/CountedConfinement: the first version timed out (a `▸` on `layerNumerator`); restated for a general u.
- Builds logged in HEAVY.txt, all light (12–17 GB free).

## Round 2 (coordinator): clean PQ_chain, clean k = 4 annulus route
Build: the same targets all build (`Build completed successfully`), including CrossCheck/R5. `clean_inputs_give_working` is again sorry-free. BoydAssembly2 changed at 05:27 (F2 is now a `T10b.CellsKB` with `k2DoneO`), which broke R5. I fixed R5's `F2` by wrapping `toCellsKP`.

New and changed:
- **Schur/LayerFraction**: `layerFraction_schurCohnLayers` (the clean `PQ_chain`). For u with all roots in the disc and of degree n, and σ = ±1, the layers γ_j = σ·(Schur–Cohn parameter j of u) with tail σ give (p, q) = (c·u, σc·u*) with c ≠ 0. The proof is by induction through `schurCohnStep`, using `mul_one_sub_sq_schurCohnParam`, `X_mul_schurCohnStep` and `reverse_schurCohnStep`.
- **Certificate/InsideConfinement** (new): `layerIn_eq_schurCohnLayer`, `layerNumerator_layerIn` and `insideRoots_mem_annulus`. If every tail s = ±1 confines the numerator at P's inside layers, then P's inside roots lie in the annulus.
- **Rows/CertRow/Box**: `verdict_of_layerVerdict` is split out of `verdict_of_box`. **Rows/CertRow/Accept**: `verdict_of_indexAccepted` is split out of `verdict_of_cellAccepted`.
- **Appendix/TrustedInputs**: `annulusBound a k c := Rup (cornerBound a k c)` replaces T10b's `annBQ` in `AnnulusTopBox`.
- **Appendix/StageCover**: `groupK4Annulus_contains` and `groupK4Annulus_minDegree_pos` (both `decide`).
- **Appendix/ProgramCellBound**:
  - `rawBudget`, `cornerBound_cast`, `foldl_min_eq_or_mem`, `sinhRatio_le_upper`;
  - **`outsideTrace_le_tableBound`**, the clean replacement of `outsideTrace_le_programBound`, which is no longer on the main route.
  - `CertRowRoute.StageGroup.outsideTrace_le_cellBound` now uses it and no longer uses `cellBound_eq_progBQ`.
- **Appendix/AnnulusRoute** (rewritten, clean): `outsideTrace_le_annulusBound` and **`TrustedInputs.annulusCellCertificate`**. The old working content (`sigOf_datum_eq`, `cellVerdict_of_mode`, `cellCertificate_of_cellsE`) is deleted.
- **MainTheorem**: the k = 4, d ≤ 48 branch is `H.annulusCellCertificate`, and the file no longer imports ProgramRowInputs. **CrossCheck/R5** imports ProgramRowInputs, where `annBQ_eq_annulusBound` bridges `toCellsEP`.

Constant walk (scratch file, all constants reachable from `mainTheorem` through types and proof terms; theorems whose module is outside BoydClean):
- Gone: everything from T4, T3's datum chain and T10's modes; `CellsEP.toE`, `L_lt_of_not_boyd`; the T2 grid lemmas; T6 `cellBQ_choice`; T7 `cellBQstd_eq`; T10b `cornerQ_cast`; `BoydF345A.Elementary`; `BoydF345Chain` lemmas.
- Remaining: definitions only (data, program formulas and their generated equation lemmas), plus the kernel-checked modules: `T5.searchClass_le9`, T8's Dufresnoy–Pisot tree, and `T10b.k3_done`.
- `T10b.k3_done` comes with its bridge `leavesAccepted_k3` (centre-table lemmas `T2.affine1..4`, `T3.affine5`, `cenLocal*`, `cenAll5_eq`; `crudeRemainder_eq_qrem` via `T3.eplus_succ`; `cellBound_eq_progBQ`; T7's interval soundness).
- With `leavesAccepted_k3`, `searchClass_le9` and `rhoTab_eq_working` as leaves, only T8's theorems remain.
- No `BoydAssembly2` or `CrossCheck` constant or module. `#print axioms BoydClean.mainTheorem` = [propext, Classical.choice, Quot.sound].

Still open:
1. The k3 bridge. A clean statement of what `k3_done` checks would let `leafAccept_iff_cellAccepted` and the centre table leave the main route. That is either a re-run of T7's check on `CellAccepted` directly, or a clean proof of the centre identities (Schur/LayeredTrace has the general affine law; `In1..In5_eq_trace` still use T2/T3's).
2. T8's tree soundness (`DPTReal`/`DPTPoly`/`DPTreeProof`) is a working proof attached to a kernel check; a clean port would follow Rows/OneInsideRoot.
3. Appendix/ProgramRowInputs is now CrossCheck-only support; it could move under CrossCheck/.

## Round 3 (coordinator items 1–3 and T6)
Done:
- **Item 3:** `Appendix/ProgramRowInputs.lean` is now `CrossCheck/ProgramRowInputs.lean` (module `BoydClean.CrossCheck.ProgramRowInputs`). Only CrossCheck/R5 imports it; Assembly.md paths are updated. A stale olean of the old module may remain in .lake. It is harmless.
- **T6 converter:**
  - New `Appendix/KernelCertificates.lean`. It holds `ofT4`, `exp_mul_min_le_left/right` and `certValid_ofT4`, all moved out of CrossCheck/R3, which now imports this file.
  - It adds `programL0_eq_T6` (`T6.Raw.L0R = programL0`) and **`standardCertificateHolds_k2_31_41`**: every certificate of `T2.CertData.k2_31_41` satisfies `StandardCertificateHolds`, from `T6.S31.all_valid`. The realising certificate is `ofT4 (toCD c R1_31 (kapOf c.n))`; its coefficients match by `qR_eq`.
  - It adds `TrustedInputs.allStandardCertificates`, which recovers the old statement for all groups.
  - In TrustedInputs, `kernelCheckedCertificates := [k2_31_41]`, and `standardCertificates` now quantifies only over `l ∉ kernelCheckedCertificates`.
  - All users (MainTheorem, AnnulusRoute, CrossCheck/R5, CrossCheck/ProgramRowInputs) call `allStandardCertificates`.
  - So the 16 certificates of stage k2 31–41 are no longer trusted. T6's stage 41–∞ (`T6.Stage41`) is not built yet (no olean). When it is, add `k2_41_inf` to `kernelCheckedCertificates` and one case to `allStandardCertificates`, with the same proof using `T6.S41.all_valid`, `R1_41` and that stage's `kapOf`.
- **Build:** all targets build. Other agents were building at the same time, and one run failed on a missing olean during their rebuild. A re-run passed. No `BoydAssembly2` or `CrossCheck` constant reaches `mainTheorem`. Axioms are as before.

## HANDOVER 3 (open, not started)
1. **Clean statement of what `k3_done` checks.**
   - Now: `TrustedInputs.leavesAccepted_k3` (Appendix/CertRowRoute) uses `T10b.k3_done : … LeafAccept 3 … (progBQ …)`. It converts through `StageGroup.cellBound_eq_progBQ` and `leafAccept_iff_cellAccepted`. The second needs the centre table: `In1..In5_eq_trace` in Appendix/LayerBox and CentreTable, proved with `T2.affine1..4`, `cenLocal1..4`, `T3.affine5`, `cenLocal5`, `cenAll5_eq`; and `crudeRemainder_eq_qrem` via `T3.eplus_succ`.
   - Two routes:
     - (a) Prove the centre identities cleanly. For n ≤ 5, T3's explicit centre polynomial `In_n` equals `layeredTrace x γ n` at γ_n = 0 plus the affine term. `Schur/LayeredTrace.layeredTrace_eq` already gives the affine law, so what remains is that its centre equals the explicit polynomial. This is the log-coefficient of the inverse Schur function up to order 5, a finite power-series computation; T3's `fin1..fin5` do it by `ring`/`decide` in their own vocabulary. Also prove `eplus` = `crudeRemainder` cleanly.
     - (b) Re-run T7's kernel check directly on a decidable clean predicate (a rational version of `CellAccepted`), with a clean soundness proof. This replaces T7.Rem3/Itv/Slope/Acc3, a large job.
   - (a) is smaller and also removes T2/T3 from LayerBox's iffs.
2. **Clean port of T8's tree soundness.** Appendix/DufresnoyPisotTree (28 lines) uses `T8.DPTreeProof`. The kernel check `T8.DPTCheck` is `decide` over a tree of rational intervals. Its soundness is `DPTReal`/`DPTPoly`/`DPTreeProof`/`DPSchur` (about 560 lines): real Schur parameters of the one-inside-root Blaschke function, `schurPar`, `mob`, `sstep_rel`.
   - Plan: restate the tree's meaning with the clean Schur algorithm (Schur/Algorithm `schurParam`, `mobius`), as used by Rows/OneInsideRoot. Prove soundness of each tree node against `schurParam` instead of T8's `schurPar`. Keep `DPTCheck` as the kernel-checked data.
   - `WorkingIdentities` already relates some of T8's objects to clean ones (it imports `T8.DPSchur`); start there.
3. Lines over 100 characters in other agents' files (CrossCheck/R1, R1Affine; Explore/Inertia, MassGap, Window) are unchanged.
