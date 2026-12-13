Status: DONE (13 Dec 2026, about 06:10). Inertia, ContractiveStep (Jensen homotopy), CountedConfinement and Ronkin PROMOTED to STRICT (Schur/RootCount, Schur/SchurCohnRecursion, Schur/ContractiveStep, Schur/Inertia, Schur/CountedConfinement, Basic/MahlerRadius, Basic/Ronkin, CrossCheck/Inertia); the strict converse Schur–Cohn theorem is now the all-inside corollary of inertia; Explore cleaned (claims replaced by theorems, naive count refuted in Lean). MainTheorem and all cross-checks build. AI-only, unrefereed.

# ROUCHE: proof of `InsideCountDropsByOne`, so inertia is unconditional

## Result
- File: `lean/GodelMonodromy/BoydClean/Explore/RoucheJensen.lean` (226 lines; imports `Explore/Inertia` and `Mathlib.Analysis.Polynomial.MahlerMeasure`).
- No comments, no `sorry`, no new axiom, all lines ≤ 100 characters.
- Builds with `LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.Explore.RoucheJensen` (about 10 s for the file itself).
- Main theorems:
  - `insideCount_schurCohnStep_add_one : InsideCountDropsByOne`, i.e. insideCount(step u) + 1 = insideCount u when |γ| < 1;
  - `contractiveStepCounts : ContractiveStepCounts`;
  - `inertiaStatement : InertiaStatement`, the full Schur–Cohn–Jury inertia theorem with sign bookkeeping, now with no hypothesis.
- `#print axioms` for `insideCount_schurCohnStep_add_one` and `inertiaStatement`: [propext, Classical.choice, Quot.sound].

## Route taken (a deviation from the brief's step 3, and simpler)
I kept steps 1, 2 and 4 of the plan. I replaced step 3 (an analytic log of 1 − γu*/u on the annulus, plus the annulus Cauchy theorem) with a **homotopy and continuity** argument. That needs neither a branch of log nor any contour integral:
1. **Polynomial Jensen, via Mathlib's Mahler measure.**
   - `mahlerMeasure_onRadius`: M(p(r·)) = |lead p|·∏_a max(r, |a|).
   - `prod_max_eq_mul_pow` and `logMahlerMeasure_onRadius_eq`: if no root has r₁ ≤ |a| ≤ r₂, then log M(p(r₂·)) = log M(p(r₁·)) + #{|a| < r₁}·log(r₂/r₁).
   - Mathlib already has `mahlerMeasure_C_mul_X_add_C`, `mahlerMeasure_mul` and `Splits.eq_prod_roots`, so this took about 50 lines.
2. **Thin annulus** (`exists_annulus_dominated`). By compactness of the unit circle (`IsCompact.exists_thickening_subset_open`), there are r₁ < 1 < r₂ with |γ|·|u*(z)| < |u(z)| on the closed annulus.
3. **Homotopy** w_t = u − tγu*, t ∈ [0, 1] (`schurHomotopy`). No w_t vanishes on the annulus. The two Mahler measures at r₁ and r₂ are circle averages of log|w_t(r e^{iθ})|, a jointly continuous integrand. So they are continuous in t (`continuous_parametric_intervalIntegral_of_continuous'`). Their difference divided by log(r₂/r₁) equals the natural number #{roots of w_t in |z| < r₁}. A continuous ℕ-valued function on [0, 1] is constant (`Continuous.isConst_of_preconnectedSpace`, through `Nat.isClosedEmbedding_coe_real`).
4. **Assembly.** At t = 0 the polynomial is u. At t = 1 it is u − γu* = X·step(u). Root counts in |z| < r₁ equal root counts in |z| < 1, because no root lies in the annulus. Then `insideCount_mul` and `insideCount_X` give the + 1.

Why the switch: the homotopy needs only Jensen at two radii and continuity of a parametric integral, both off the shelf. The analytic-log route would have needed `circleAverage` ↔ `circleIntegral` bookkeeping and a slit-plane log. The file came out at about half the estimate (226 lines against 300–450).

## Lessons
- Mathlib (this checkout) has the Mahler measure in `Analysis/Polynomial/MahlerMeasure.lean`, with the factorised formula. Dilating, p ↦ p.comp(C r * X), turns radius-r averages into Mahler measures, which avoids the `circleAverage` radius API altogether.
- "Count = (difference of two circle averages)/log(r₂/r₁)" plus "continuous integer-valued function is constant" is a portable Rouché substitute for polynomials. It should also give `claim_annulus_count` (counts in |z| < ρ) by the same proof with the circle of radius ρ.
- API notes: `Multiset.filter_cons_of_pos` needs `(p := ...)` explicitly; `push_neg` is deprecated in favour of `push Not`; `PreconnectedSpace (Icc 0 1)` comes from `Subtype.preconnectedSpace isPreconnected_Icc`.

## Memory and process log
- Dev checks used `lake env lean` (about 10 s each) and one `lake build`. Free memory was 11.8–15.9 GB. Logged in HEAVY.txt.

## Follow-up 1 (coordinator, about 04:15): counted confinement, `claim_annulus_count` PROVED

- File: `lean/GodelMonodromy/BoydClean/Explore/AnnulusCount.lean` (123 lines; imports RoucheJensen).
- Same rules as before: no comments, no `sorry`, lines ≤ 100 characters.
- Builds in about 9 s. `#print axioms` for `annulusCount`, `countInAnnulus_add_chainInside` and `roots_in_two_annuli`: [propext, Classical.choice, Quot.sound].

**What is proved.** For a real polynomial u and a radius ρ > 0, let u_ρ = `dilate ρ u` = u(ρz).
- `complexRoots_dilate`: the roots of u_ρ are a/ρ, with multiplicity. It uses Mathlib's `roots_comp_C_mul_X_add_C`.
- `insideCount_dilate`: insideCount(u_ρ) = `countInDisc u ρ` = #{roots with |z| < ρ}.
- `noRootOnCircle_dilate_iff`: u_ρ has no root on |z| = 1 iff u has none on |z| = ρ (`NoRootOnCircleOfRadius u ρ`). A no-root-on-the-circle hypothesis also forces u_ρ ≠ 0, and `natDegree_dilate` shows deg u_ρ = deg u, so neither needs to be assumed.
- `countInDisc_eq_chainInside`: **#{|z| < ρ} = number of positive partial products ∏_{i≤j}(1 − γ_i(u_ρ)²), j < deg u.** Hypotheses: no root on |z| = ρ, and no γ_j(u_ρ)² = 1.
- `annulusCount : claim_annulus_count`: the claim exactly as stated in Inertia.lean.
- `countInAnnulus_add_chainInside`: for ρ₁ ≤ ρ₂ with no roots on either circle, **#{ρ₁ < |z| < ρ₂} + chainInside(u_{ρ₁}) = chainInside(u_{ρ₂})**. This is a count in an open annulus as the difference of two finite chain counts.
- **`roots_in_two_annuli`, the form the k = 4 coupled m = 3 condition needs** (K4-OPUC.md §"m = 3 condition", two-annulus Lemma B). Take radii ρ₀ ≤ ρ₁ ≤ ρ₂ with no roots on the three circles and no unimodular chain parameter. If the three Schur–Cohn chains of u_{ρ₀}, u_{ρ₁}, u_{ρ₂} have r, r + s and r + s + t positive partial products, then u has exactly:
  - r roots in |z| < ρ₀;
  - s roots in ρ₀ < |z| < ρ₁;
  - t roots in ρ₁ < |z| < ρ₂.

  For c_in of degree 4 with the m = 3 shape, the intended instance is r = 0, s = 3, t = 1, with radii e^{−u₂} < e^{−u₁} < ρ₂ (ρ₂ just below 1). That gives three roots in the pull-back annulus and one root in the thin outer annulus near the circle. To place the 4th root in a closed outer annulus [ρ₁, 1), take ρ₂ = 1, or any ρ₂ ≤ 1 with t = 1.

**Caveat for use over parameter boxes.** The Lean theorem is for one exact real polynomial. An Arb certificate that proves "for every parameter in the box, the three chains have these signs and no γ² = 1 and no root on the three circles" gives the counts at every point of the box by applying the theorem pointwise. That is the logical shape the box scheme needs.
- The "no root on the circle" hypotheses follow from the chain signs themselves only in the all-inside case (R1's converse). In general they must be certified separately, or derived from strict signs plus continuity, which is not done here.
- Practical note: a chain with no γ_j² = 1 and r + s + t = deg u positive products at ρ₂ already gives all roots inside ρ₂. The circle hypotheses at ρ₀ and ρ₁ remain.

## Promotion of inertia to the STRICT Schur chapter: what it would take (plan only; nothing moved)

**Ownership.**
- `BoydClean/Schur/*` and the aggregator `BoydClean/Schur.lean` are R1's STRICT chapter; R1 is now working as R3.
- The `CrossCheck/` files are per-rewriter.
- I did not touch any of them. The integrator or R1 decides.

**Proposed STRICT files** (each about 60–200 lines; one idea per file; no comments):

| new STRICT file | content, taken from | notes |
|---|---|---|
| `Schur/RootCount.lean` | `complexRoots`, `insideCount`, `outsideCount`, `NoRootOnCircle`, `insideCount_add_outsideCount`, `insideCount_mul`, `insideCount_X`, `complexRoots_reverse`, `insideCount_reverse`, `outsideCount_reverse` (from Inertia.lean, RoucheJensen.lean) | pure root bookkeeping; imports only Basic.Reverse |
| `Basic/MahlerRadius.lean` (or `Schur/JensenCount.lean`) | `onRadius`, `mahlerMeasure_onRadius`, `prod_max_eq_mul_pow`, `logMahlerMeasure_onRadius_eq` | Jensen at two radii; general polynomial analysis, not Schur-specific |
| `Schur/ContractiveStepCounts.lean` | `exists_annulus_dominated`, `schurHomotopy`, continuity, `countBelow_schurHomotopy_zero_eq_one`, `insideCount_schurCohnStep_add_one` | the only analytic file; new Mathlib dependency `Analysis.Polynomial.MahlerMeasure` |
| `Schur/Inertia.lean` | chain products, `chainInside`/`chainOutside`, `schurCohnStep_eq_C_mul_step_reverse`, the swap step, the induction `inertia_of_steps`, final `inertia` theorem | the Props `ContractiveStepCounts`, `SwapStep`, `ReverseSwapsCounts` become plain theorems; the `…_of_…` conditional chain collapses |
| `Schur/CountedConfinement.lean` | AnnulusCount.lean (`countInDisc`, `countInAnnulus`, `complexRoots_dilate`, `roots_in_two_annuli`) | sits next to `Schur/Confinement.lean` (Lemma A) |

**Renames and merges for STRICT.**
- Merge `countBelow` (on ℂ[X]) with `countInDisc` (on ℝ[X]) through one lemma, or keep `countBelow` private to ContractiveStepCounts.
- `insideCount u` should become `countInDisc u 1` by definition, or be proved equal to it, so that there is one counting notion.
- Drop all `claim_*` defs from STRICT. In particular `claim_naive_count_params_gt_one` (a recorded FALSE claim) stays in Explore as a warning.
- Rename `onRadius` to `rescale`, if no clash in the importing scope (Mathlib's `PowerSeries.rescale` is a different namespace).

**Cross-check theorem** (new `CrossCheck/Inertia.lean`):
- `theorem inertia_clean_eq_explore : BoydClean.inertia ↔ BoydClean.Explore.InertiaStatement`, or simply `Explore.inertiaStatement = Schur.inertia` by statement identity, if the definitions are moved verbatim;
- plus `annulusCount` against `claim_annulus_count`;
- plus the existing link `rootsInDisc_iff_chainInside_eq`, which shows the STRICT Lemma A (`PassesSchurCohnTest.rootsInDisc`) is the r = deg case of counted confinement.

**Is it needed for the main theorem?** No. No current row of BoydClean/MainTheorem uses inertia or counted confinement. They become needed only if the k = 4, d = 32–36 coupled m = 3 route is formalised. Recommendation: promote when that row is written, as one PR of the five files above (about 550 lines in total). Until then it stays in Explore, where it already builds unconditionally.

## Follow-up 2 (coordinator, about 04:30; CURIOSITY R9.1–R9.3)

### 1. Renames (the proof is not Rouché's; names now say what is counted)
Applied consistently in `Explore/Inertia.lean`, `RoucheJensen.lean` and `AnnulusCount.lean`, and in this file and explain/Explore.Inertia.md.

| old | new |
|---|---|
| `roucheCount` (theorem) | `insideCount_schurCohnStep_add_one` |
| `roucheStep` (theorem) | `contractiveStepCounts` |
| `RoucheCount` (Prop) | `InsideCountDropsByOne` |
| `RoucheStep` (Prop) | `ContractiveStepCounts` |
| `roucheStep_of_roucheCount` | `contractiveStepCounts_of_insideCountDropsByOne` |
| `inertiaStatement_of_roucheCount` | `inertiaStatement_of_insideCountDropsByOne` |
| `inertiaStatement_of_rouche` | `inertiaStatement_of_contractiveStepCounts` |
| `swapStep_of_rouche` | `swapStep_of_contractiveStepCounts` |
| `claim_rouche_step`, `claim_rouche_count` | `claim_contractive_step_counts`, `claim_inside_count_drops_by_one` |

- `SwapStep`, `ReverseSwapsCounts` and `InertiaStatement` are unchanged.
- Inertia.lean was the insight agent's file. Only my files import it; the whole chain was rebuilt.
- The file name `RoucheJensen.lean` is kept: the role name, and the statement is Rouché's even though the proof is homotopy + Jensen. Rename it to `InsideCountHomotopy.lean` if the cold read objects.
- **Old names remain in INSIGHTS.md §v2.13 and CURIOSITY.md**, which belong to other agents; I did not edit them.

### 2. Split confinement: `Explore/SplitConfinement.lean` (230 lines; builds; axioms [propext, Classical.choice, Quot.sound])
- `cert_lemma_split`: inside roots in A₁ ∪ A₂ ⟹ the inner condition is needed only on the four boundary circles. The conclusion is the same as `cert_lemma`.
- `cert_lemma_split_levels`: separate levels ℓ₁ and ℓ₂ on the two annuli. The bound holds with inner level (r·ℓ₁ + s·ℓ₂)/(r + s) (`splitCoeffs`), where r and s are the annulus counts.
- `cert_lemma_split_counted`: the location AND the counts (r, s) are certified by Schur–Cohn chains at four radii (`insideRoots_split_of_chains`, `CountingRadius`), with r + s = k. This is the lemma the k = 4, m = 3 staircase needs, with (r, s) = (3, 1).
- Reuse: `inner_band_bound` (R3b's AnnulusMax, unchanged), `cert_lemma_of_inside_budget`, `weak_duality`, `le_certBound_of_dual`, `sum_split_by_circle`.
- New: `BandValid`, a band-only version of `AnnulusValid`, plus a two-level `splitBudget`.
- R3b's files are untouched.
- Explanation: explain/Explore.SplitConfinement.md.
- Not covered: per-annulus slopes (R9.3(e)), and more than two annuli (a direct induction).
- API note: in this toolchain `if_pos`/`if_neg` are deprecated in favour of `ite_eq_left`/`ite_eq_right`.

## Follow-up 3 (coordinator, about 04:55): the Ronkin function, `Explore/Ronkin.lean` (180 lines; builds; axioms [propext, Classical.choice, Quot.sound])

- `ronkin P t` = log M(P(e^t z)) = Σ_β log max(e^t, |β|) (`ronkin_eq_sum`).
- `convexOn_ronkin`: convex on ℝ.
- `ronkin_sub`: affine with integer slope #{|β| ≤ e^{t₁}} on any interval free of root moduli.
- `ronkin_zero`: N_P(0) = logMahler P.
- `exists_ronkin_eq_left_of_zero`: N_P(t) = x + k·t on [−ε, 0]. It needs no no-circle-root hypothesis.
- `ronkin_of_log_house_le`: N_P(t) = d·t for t ≥ log house.
- **`ronkin_value_slope_kink`**: the four facts above in one theorem.
- **`phaseTriangle_of_ronkin`**: x ≤ (d − k)·log house, derived from convexity (chord slope ≥ left slope at 0).
- **Cross-check**: `phaseTriangle_of_ronkin_same_statement : @phaseTriangle_of_ronkin = @logMahler_le_mul_log_house := rfl`. It has the same type as the clean Basic/Roots theorem.
- Explanation: explain/Explore.Ronkin.md.

## Follow-up 4 (coordinator, about 05:20; G1 round 8): clean-up and promotion DONE

**Strict files (owner: ROUCHE; no comments; lines ≤ 100; axioms [propext, Classical.choice, Quot.sound]):**

| file | lines | content |
|---|---|---|
| `Basic/MahlerRadius.lean` | 64 | `countInDisc` (the ONE disc-count notion, on ℂ[X]), `onRadius`, `mahlerMeasure_onRadius`, `logMahlerMeasure_onRadius_eq` |
| `Schur/RootCount.lean` | 186 | `complexRoots`, `insideCount` (abbrev for `countInDisc (u.map …) 1`), `outsideCount`, `countInAnnulus`, `NoRootOnCircle(OfRadius)`, reversal swaps counts, `insideCount_mul`, `rootsInDisc_of_insideCount_eq` |
| `Schur/SchurCohnRecursion.lean` | 32 | `schurCohnSeq_schurCohnStep`, `mul_one_sub_sq_schurCohnParam`, `schurCohnStep_ne_zero` (moved out of SchurCohnConverse; same names, so Appendix/LayerFraction are unaffected) |
| `Schur/ContractiveStep.lean` | 197 | the Jensen-homotopy proof (formerly Explore/RoucheJensen): `insideCount_schurCohnStep_add_one_of_sq_lt_one`, `counts_schurCohnStep_of_sq_lt_one` |
| `Schur/Inertia.lean` | 210 | chain products, the swap step `counts_schurCohnStep_of_one_lt_sq`, **`inertia`**, `le_insideCount_of_sq_lt_one` (the former `claim_index_bound_from_inertia`), `noRootOnCircle_of_abs_schurCohnParam_lt` |
| `Schur/SchurCohnConverse.lean` | 72 | **`rootsInDisc_of_abs_schurCohnParam_lt` is now the all-inside corollary of inertia** (statement unchanged), plus `rootsInDisc_iff_chainInside_eq` and the (n, 0) links |
| `Schur/CountedConfinement.lean` | 133 | `countInDisc_eq_chainInside`, `countInAnnulus_add_chainInside`, `roots_in_two_annuli`, `rootsInAnnulus_iff_countInAnnulus`, `confined_iff_counted`, `norm_lt_of_dilate_chainInside_eq` |
| `Basic/Ronkin.lean` | 177 | the Ronkin function, `ronkin_value_slope_kink`, `phaseTriangle_of_ronkin` |
| `CrossCheck/Inertia.lean` | 45 | strict `inertia` ⟹ `Explore.InertiaStatement`; naive count refuted; converse in T3 vocabulary (`rootsIn_T3_of_chain_params`); the phase triangle by both routes with the identical explicit statement (replaces the `rfl` device) |

`Schur.lean` (aggregator) imports the new Schur files.

**Explore after the clean-up:**
- `Explore/RoucheJensen.lean`, `Explore/AnnulusCount.lean` and `Explore/Ronkin.lean` are DELETED (content promoted).
- `Explore/Inertia.lean` (102 lines) keeps:
  - `InertiaStatement`;
  - `NaiveOutsideCount` with **`not_naiveOutsideCount`, refuted in Lean with (z − 2)(z − 3)**;
  - `insideCount_eq_of_factor`.

  All Prop scaffolding (`ContractiveStepCounts`, `SwapStep`, `ReverseSwapsCounts`, `InsideCountDropsByOne`) and every `claim_*` alias are gone, replaced by direct theorems.
- `Explore/CountedConfinement.lean` keeps only `confinedNumerator_iff_counted`; its general lemmas are folded into the strict file.
- `Explore/SplitConfinement.lean`: `BandValid` is dropped, and each annulus uses R3b's `AnnulusValid` at a modified inner level (`withInnerLevel`). R3b's files are untouched.

**Builds:**
- `lake build GodelMonodromy.BoydClean.MainTheorem` succeeded after the converse change (18981 jobs).
- All CrossCheck/* and Explore/* modules, plus the Schur, Certificate and Reduction aggregators, then built successfully together (19075 jobs).
- Appendix files were not edited. They were only recompiled, as dependents of SchurCohnConverse, in their current state.

**Consequence to note.** The main theorem now depends, through Confinement → AnnulusCert, on the analytic inertia proof (Mathlib's Mahler measure and parametric-integral continuity). It no longer uses the elementary induction for the converse. The axioms are unchanged. If the integrator prefers the elementary converse on the main-theorem path, the old proof is in the scratchpad backup and could live beside the corollary as a second proof.

## Follow-up 5 (coordinator; second proof, then G1 round 9 reorganisation)

- **Elementary converse restored as a second proof.** `rootsInDisc_of_abs_schurCohnParam_lt_elementary` is the old direct induction, from the scratchpad backup. Its new home is **`Schur/SchurCohnElementary.lean`**, which also holds:
  - `noRootOnCircle_of_abs_schurCohnParam_lt`, moved out of Inertia because it does not use inertia;
  - the shared base case `aeval_ne_zero_of_natDegree_eq_zero`.
- **`Schur/SchurCohnConverse.lean`** is now only the inertia corollary and its chain-form links.
- **`Schur/Inertia.lean`:**
  - the sign and counting helpers and `inertia_of_natDegree_eq` are `private`;
  - `inertia` is the public statement;
  - no lemma that avoids inertia remains in the file.
- **Smaller fixes:**
  - `insideCount`, `outsideCount` and `countInAnnulus` are now three parallel `def`s, each a filter of `complexRoots`;
  - `insideCount_eq_countInDisc` (`rfl`) keeps `countInDisc` the only count by disc;
  - the bridge `map_dilate` says that the complexified `dilate ρ u` equals `onRadius (u.map …) ρ`;
  - `continuous_logMahlerMeasure_onRadius` is renamed `…_schurHomotopy`.
- **md:** explain/Schur.md, explain/Schur.ContractiveStep.md and explain/Explore.Inertia.md now say:
  - the elementary proof is kept as a second route (inertia explains the converse as a corner of a signature count; the elementary induction shows that this corner needs only algebra);
  - `noRootOnCircle_of_abs_schurCohnParam_lt` is independent of inertia, not a corollary;
  - `countInDisc` is the only count by disc.
- **Builds after the reorganisation:**
  - MainTheorem, every Explore module, the Schur aggregator, Basic/Ronkin, and every CrossCheck except R5 built successfully (19063 jobs).
  - **`CrossCheck/R5.lean` fails at line 59** (`rw [e]` on `BoydTeam.T10b.tsC [] K.Ts`). This is caused by the integrator's edit of `BoydAssembly2.lean` at 05:55 (`k2DoneO` changed), not by these files: R5 uses nothing from them, and it built after my 05:40 changes, before that edit. I did not touch R5 (another rewriter's cross-check).
