Status: DONE ~02:55 (rewriter R3b, AI-only). The G1 round-6 fixes are applied to the certificate chapter. Certificate/, CrossCheck/R3, R3Cells, R3Confine, R1, R1Affine, R4, Explore/GroundState, Explore/Inertia and the Schur umbrella all build. No sorry, no new axiom, no comments, no line over 100 characters.

# R3b: G1 round 6 on the certificate chapter (takes over from R1/R3.md)

## Build
`LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.Certificate GodelMonodromy.BoydClean.CrossCheck.R3 GodelMonodromy.BoydClean.CrossCheck.R3Cells GodelMonodromy.BoydClean.CrossCheck.R3Confine GodelMonodromy.BoydClean.Explore.GroundState GodelMonodromy.BoydClean.Explore.Inertia GodelMonodromy.BoydClean.Schur GodelMonodromy.BoydClean.CrossCheck.R1 GodelMonodromy.BoydClean.CrossCheck.R1Affine GodelMonodromy.BoydClean.CrossCheck.R4`

I ran `#print axioms` on 17 theorems: cert_lemma, cert_lemma_of_inside_budget, cert_lemma_annulus, cert_lemma_confined, outsideTrace_le_cell_bound, outer/inner_annulus_bound, CertShape.of_cyclotomicProduct, the R3 cross-checks (cert_lemma_from_clean, certValid_toT4, cert_lemma_ann_from_clean, k2_cell_bound_from_clean, passesSchurCohnTest_of_scOK, roots_in_annulus_of_scOK), chargeEnergy_quantised, log_two_le_chargeEnergy_of_not_isGroundState and sum_log_norm_eval_eq_log_abs_resultant. Every one gives `[propext, Classical.choice, Quot.sound]`. The rfl cross-checks `outside_max_same` and `inside_max_same` (clean statement = T4 statement) still hold.

## Fixes (numbers follow GRADES "G1 round 6", R6-D)
1. **The budgets are split.**
   - `OuterValid` = CertShape + OuterRadii + `onUnitCircle_outer` + `onOuterCircle`.
   - `InnerValid` = CertShape + InnerRadii + `onUnitCircle_inner` + `onInnerCircle`.
   - `CertValid extends OuterValid, InnerValid` and adds only `sign_eq`.
   - The `min`, the duplicated `onOuterCircle` and the hand-written `CertValid.toOuterValid` are gone.
   - `outsideRoot_bound` takes `OuterValid`, and `insideRoot_bound` now takes `InnerValid`.
   - T4's single min test is converted in the cross-check, its natural place: `certValid_ofT4` and `certValid_toT4` use three small lemmas, `exp_mul_min_le_left`, `exp_mul_min_le_right` and `le_exp_mul_min`.
2. **Budget numbers stored once.** `CertData extends BudgetCoeffs`, so `C.outerLevel` is unchanged and `C.toBudgetCoeffs` replaces `CertData.coeffs`, which is deleted. `ofT4` is now a named-field constructor.
3. **New file Certificate/CertBound.lean.**
   - It holds `BudgetCoeffs`, `certBound` and `le_certBound_of_dual`: the bound as pure algebra, before any certificate exists.
   - CertData and Corner import it.
4. **AnnulusMax.**
   - The outer function gets the inner treatment: `norm_outerWeighted`, `outerWeighted_differentiable` and `norm_outerWeighted_periodic`. `outer_annulus_bound` is now two edge checks and the strip lemma (about 15 lines, down from about 75).
   - Parameters use CertData's vocabulary (`denom sign level slope`, `ℓ logRadius`).
   - Helpers: `mul_exp_sub_le_one_iff` (every edge check has this shape) and `exp_eq_ofReal_mul_exp`.
   - `inner_band_bound` is the general form. `inner_annulus_bound` is derived from it (ρo = 1, ρi = e^{−ℓ}) in about 8 lines.
5. **CertSums split.**
   - CertSums keeps only the sums: `outsideTrace_eq_sum_re`, `sum_neg_log_norm_insideRoots`, `sum_split_by_circle`, `sum_certStatistic` and `sum_certBudget`.
   - `outsideTrace_eq_sum_re` replaces the generic `re_multiset_sum`, via `map_multiset_sum Complex.reAddGroupHom`. CellBound uses it too.
   - New file Certificate/SmallHouse.lean ("what d·log house < L0 gives"): `log_house_facts`, `neg_log_norm_le_logMahler` and `InnerRadii.innerRadius_le_norm`.
   - `le_certBound_of_dual` moves to CertBound (fix 3).
6. **RootBounds:** `certStatistic` and `certBudget` are now at the top of the file.
7. **GroundState / ResultantLog.**
   - ResultantLog now states `resultant_eq_prod_eval_roots`, `resultant_ne_zero_of_eval_ne_zero` and `sum_log_norm_eval_eq_log_abs_resultant`. `sum_log_norm_eval_nonneg` is a two-line corollary with the same statement as before.
   - GroundState reuses these and no longer re-derives them.
   - The quantisation is **proved**: `chargeEnergy_quantised : E = 0 ∨ log 2 ≤ E`.
   - New: `IsGroundState F S` (a definition, not a claim) and `log_two_le_chargeEnergy_of_not_isGroundState` (the gap).
   - The open question about the best LP certificate is only in the md, labelled "not in the code".
8. **CyclotomicCert:** `CertShape.of_cyclotomicProduct`.
9. **Confinement:** `norm_mem_Ioo_of_passesSchurCohnTest` now states `‖z‖ ∈ Set.Ioo (1/σ) ρOut`. In AnnulusCert, `insideRoots_confined` gives `‖β‖ ∈ Set.Ioo ρi ρo` and `cert_lemma_annulus` takes `‖β‖ ∈ Set.Icc ρi ρo`. Both are definitionally equal to the old conjunctions, so the T4 cross-check passes unchanged.
10. **Small fixes:** the unused binder in `cert_lemma` is now `_`, and a `ring` in `re_sinh_term` that only `ring_nf` closed is now `ring_nf`.

Not done (optional in R6-D): the `cert_lemma_of_inside_budget` rename, bundling `CellEvidence`'s parameters, and moving `aeval_insidePoly_eq_zero` (that file is R2's).

## md
- `explain/Certificate.md` (revision 3) covers:
  - the outer/inner halves;
  - the 16 conditions, where the old single min test became two unit-circle conditions;
  - new sections for CertBound, CertSums and SmallHouse;
  - the AnnulusMax vocabulary, the derivation of `inner_annulus_bound` and the edge-check lemma;
  - ResultantLog's equality;
  - the CertShape link in CyclotomicCert;
  - the `Ioo` name;
  - GroundState: quantisation and gap proved, open question marked as not in the code.
- `explain/Arith.md`: the ResultantLog sentence now names the equality theorems.

## Edits outside my folders
- `Arith/ResultantLog.lean` is R3's file according to Arith.md. I only added theorems; the old theorem keeps its statement.
- `CrossCheck/R3Confine.lean` only has the rename.
- I logged the build in HEAVY.txt. Free memory was 8–12 GB throughout.
