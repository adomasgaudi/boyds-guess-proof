Status: DONE (Lean assembly session, 12 Dec 2026, AI-only, unrefereed). `lean/GodelMonodromy/BoydAssembly.lean` (600 lines, new) builds with `lake build GodelMonodromy.BoydAssembly` (exit 0, no `sorry`, no warnings from the new file). Every theorem in it and every imported Boyd theorem it relies on uses only [propext, Classical.choice, Quot.sound]. Boyd's guess is NOT proved in Lean. One row, |P(0)| ≥ 2, is fully proved in Lean. Every other row is proved in Lean as "named hypotheses ⟹ house^d ≥ θ^{3/2}", and the hypotheses are listed below.

Nothing existing was edited. The new module only imports the existing Boyd modules: BoydF345Chain.Chain, BoydF345.{Logic, SchurAlgebra3, SchurAlgebra4}, BoydF345A.{Elementary, S0Index, StripMax, CertOutside, CertInside, SchurAlgebra3, Sch5K5, Sch5Step4}, BoydEngine.{Engine, MeanValue, Toeplitz}. It is not imported into `GodelMonodromy.lean`, is not frozen and is not in `comparator.json`. Build it from `lean/`, one module at a time if the dependencies are not cached (about 6 min cold at 2 threads; 40 s for the assembly itself).

## 1. Inventory (read, then built)

| Module | Proved (no sorry) | Hypotheses it takes (arguments or structure fields, never axioms) |
|---|---|---|
| BoydF345Chain/Chain | corner_bound, round_up_gt, fold_min_attained, cover_index, cell_of_point, cellB_sound, cell_contradiction, m2_minus_rem, group_sound, theta_lt, L0_gt, logG_lt, chain | CertBound, trivial bound, Config.hS0 / hSm / hxL, Mode (the code's acceptance), hshv |
| BoydF345/Logic | first_nonzero, abs_first_nonzero_ge (Lemma 1), final_check, log_coeff_diff, lemma_S0 (ratio form), cap_rule, S_K_of_exp, interval_step, m2_closed_forms | none beyond the statements |
| BoydF345/SchurAlgebra3, 4 | schur_I_formula for m ≤ 3 and m ≤ 4 (C_n from schur_poly.py) | none |
| BoydF345/SchurAlgebra5 | NOT built (timed out for L1). Not imported | — |
| BoydF345A/Elementary | tanh_le_self, sinh_le_up, sinh_div_le_up | none |
| BoydF345A/S0Index | lemma_S0 (from Schur parameters), index_lemma (algebraic part) | Schur parameters in [-1,1]; root count of Q on the circle |
| BoydF345A/StripMax, CertOutside, CertInside | strip_bound (Phragmén–Lindelöf), outside_max, inside_max, cert_sum: steps (i)-(iii) of the certificate lemma in strip form | F entire, N·W = log‖F‖, boundary bounds (Arb), Σ W ≥ 0 (resultants) |
| BoydF345A/SchurAlgebra3, Sch5K5, Sch5Step4 | schur_I_formula (m ≤ 3, new proof), cert_5 (C_5 data ⇔ J_5), jstep_4 | none |
| BoydF345A/Sch5StepA5, Sch5Step1-3, Sch5Coeff, Sch5I1-5, SchurAlgebra5 | NOT built (LEAN-A.md). Not imported | — |
| BoydEngine/Engine | run_sound, prove_sound, engine_sound, bisect_cover, adaptive_sound, grid_cover | ContractSound, EncSound (Arb enclosure) |
| BoydEngine/MeanValue | mean_value_up | none |
| BoydEngine/Toeplitz | toeplitz_psd, tf_cauchy, leaf_test, rho_ok, search_prune (and helpers) | none |
| SchinzelZassenhaus/He (context, not imported) | He's bound house^{2d} ≥ 2 for non-reciprocal P. Weaker than Boyd: 2^{1/2} < θ^{3/2} | none |

No module under lean/GodelMonodromy/Boyd* contains `sorry` or `axiom`; the two `grep sorry` hits are in comments. No Lean file exists for Theorem A, Theorem T, k = 1 or the k = 2 checker (`fverify.py`).

## 2. What the assembly adds (all proved)

- **Definitions.** `BoydIneq θ P` (∃ root β, θ^{3/2} ≤ |β|^d, i.e. house^d ≥ θ^{3/2}). `Admissible` (monic, irreducible, P(0) ≠ 0, not cyclotomic). `Reciprocal`. `kIn` (roots with |β| < 1). `xOut` (log M = Σ_{|β|>1} log|β|). θ is a parameter with θ³ = θ + 1; `theta_gt_one`, `theta_lt_three` and `theta32_lt_two` are proved, so θ is the real root.
- **Root facts.** deg ≥ 1, card roots = d, |P(0)| = ∏|β|, a maximal root exists, |P(0)| ≤ house^d, house ≥ 1 for units, x ≤ (d − k) log house, x > 0 when no root lies on the circle, k ≤ d.
- **`boyd_of_not_unit`.** The whole non-unit row, with no hypothesis.
- **`boyd_of_search`.** ¬Boyd ⟹ |β|^{2d} ≤ θ³ for every root ⟹ (via `search_prune`, `rho_ok`) the power sums pass every pruning inequality ⟹ contradiction with `SearchOutput`.
- **`boyd_of_stage` / `boyd_of_FRow`.** From ¬Boyd, Lean builds the `Config` of Chain.lean from P itself:
  - house^d < θ^{3/2} ⟹ L = d log house < L0, by `theta_lt`, `L0_gt`, `logG_lt`.
  - 0 < x ≤ L(1 − k/d) (proved here).
  - m ≤ sig·S_m, by `abs_first_nonzero_ge`.
  - |S_m| ≤ 4 m sinh x, by `S0Index.lemma_S0`.

  `BoydF345Chain.chain` then gives False.
- **`boyd_on_proved_rows`.** Case split over all claimed rows: reciprocal, non-unit, d ≤ 31, k ≥ d/3, k = 1, k = 2, k = 3, k = 4 with d ≥ 44, k = 5 with d ≥ 75.

## 3. Per-row table

Steps marked [L] are proved in Lean and used by the row theorem. [L*] is proved in Lean but not yet wired into the hypothesis it would shrink. [H] is a named hypothesis.

| Row | Lean theorem | Proved in Lean | Hypotheses remaining | Formalised (by steps) |
|---|---|---|---|---|
| |P(0)| ≥ 2 | boyd_of_not_unit | everything: house^d ≥ |P(0)| ≥ 2 > θ^{3/2} | none | **100 %** (3/3) |
| every P, d ≤ 31 | boyd_of_search | reduction to the disc |β|^{2d} ≤ θ³ [L]; start-up check ⟹ |ρβ| ≤ 1 [L]; pruning soundness (Toeplitz PSD + Cauchy–Schwarz) [L] | start-up check numbers `hy1`, `hyc` [H]; `SearchOutput`: enumeration completeness (Newton's identities, reductions a₁ ≥ 0, a_d = ±1, integer scaling, tree traversal) and survivor classification [H] | **~45 %** (3 of 6 steps; all the computation is outside) |
| k = 3, d ≥ 31 | boyd_of_FRow (F3) | ¬Boyd ⟹ L < L0 [L]; 0 < x ≤ L(1 − k/d) [L]; Lemma 1 [L]; Lemma S0 [L]; cells, corners, cover, modes, chain [L]; θ < p2 logic [L]. Not wired: Schur formula m ≤ 3 [L*], index lemma algebra [L*], maximum principle steps (i)-(iii) [L*], B&B engine soundness [L*], Taylor bounds [L*] | `NoUnimodularRoot`; `ReductionData` (series identity εP/P*, Schur parameters in [-1,1], shared γ's, affine formula, m ≤ min(k, d − k)); `StageNumerics` (exp(2L0) > p2³, p2³ − p2 − 1 > 0, per-cell sinh bounds); `FRowInputs.cover` (stage list); `CellsValid` (certificate lemma incl. resultants, Arb (C0)-(C2), trivial bound, accepted mode / prove_box result) | **~35 %** wired (6 of 17 steps); ~50 % counting [L*] |
| k = 4, d ≥ 44 | boyd_of_FRow (F4) | as k = 3; Schur formula m ≤ 4 [L*] | as k = 3. For d = 44, 45 `CellsValid` also rests on the unrefereed confinement lemma (fc_NOTE.md) | **~35 %** wired; ~50 % with [L*] |
| k = 5, d ≥ 75 | boyd_of_FRow (F5) | as k = 3; for m = 5 only cert_5 and jstep_4 [L*] (the recursion γ0⁵ I₅ = J₅ is NOT in Lean) | as k = 3 | **~33 %** wired; ~45 % with [L*] |
| k = 2, d ≥ 22 | boyd_of_FRow (F2) | same glue as k = 3 | as k = 3. In addition, the k = 2 checker is `f_code/fverify.py`, a different program; that its accepted cells match `Mode` has not been reviewed against Lean | **~30 %** |
| k = 1 | via `RowInputs.k1` | glue only | Dufresnoy–Pisot (cited) + BOYD-REDUCTION Thm 2 [H] | **0 %** |
| k ≥ d/3 | via `RowInputs.thmA` | glue only | Theorem A: Smyth 1971 / Dixon–Dubickas (cited) [H] | **0 %** |
| reciprocal | via `RowInputs.thmT` | glue only | Theorem T (BOYD-RECIP3, cites Haliste 1989 and R4) [H] | **0 %** |

For k = 2, 3, 4, 5 the rows at d ≤ 31 go through the search row, as `boyd_on_proved_rows` does.

The percentages count logical steps of each row's proof, not effort. The steps not formalised include all of the computation (search, Arb certificates, branch and bound), which carries most of the risk.

## 4. Hypotheses: what would discharge each, and how hard

| Hypothesis | What would discharge it | Difficulty |
|---|---|---|
| `NoUnimodularRoot` | |β| = 1 ⟹ β̄ = 1/β is a root ⟹ P ∣ P* ⟹ P* = ±P. The pattern is already in He.lean (`hZ`) | easy, ~50 lines |
| `ReductionData`: series a, S | εP/P* ∈ 1 + zℤ[[z]] (P* has unit leading coefficient) and z f'/f = Σ S_n z^n with S_n power sums. Mathlib has PowerSeries and Newton's identities | medium, ~200 lines |
| `ReductionData`: m ≤ min(k, d − k) | `index_lemma` is proved. Missing: Q = εP − P* has ≥ |d − 2k| zeros on the circle (argument principle / IVT on arg P(e^{it})) | hard (no argument principle on the circle in Mathlib), ~400 lines |
| `ReductionData`: Schur parameters in [-1,1], shared γ's | Schur's theorem for bounded analytic functions (Schur algorithm, Schwarz–Pick per step); sharing from εP/P* = 1 + O(z^m) | hard, ~500 lines; Schwarz–Pick is in Mathlib |
| `ReductionData`: affine formula I_m = C + Sl γ_m | `schur_I_formula` is proved for m ≤ 4 (wire it in: easy). m = 5 needs the recursion γ0⁵ I₅ = J₅, which timed out above 9.5 min | easy for m ≤ 4; m = 5 needs splitting by powers of γ5 on an unloaded machine |
| `StageNumerics` | exact rational checks (p2³ − p2 − 1 > 0) could be `norm_num`; exp(2 L0) > p2³ needs an exp lower bound (`Real.add_one_le_exp` / Taylor); per-cell sinh bounds via `sinh_le_up` + `round_up_gt` on each cell's data | medium. Mechanical but needs the cert numbers imported into Lean, which the "no numerics" rule of this session excluded |
| `FRowInputs.cover` | finite list of stage ranges + a tail stage with slo = 0; decidable once the list is in Lean | easy given the data |
| `CellsValid` (a): sig O_m ≤ B | `cellB_sound` [L] + certificate lemma: `outside_max`, `inside_max`, `cert_sum` [L*] + passage from the code's (C1) (elementary) + |Res(P, Φ_q)| ≥ 1 (Mathlib resultant, as He.lean) + Arb values (C0)-(C2) at every certificate point | hard. The analytic part is ~300 lines of glue. The Arb values need a verified interval library or reflected computation |
| `CellsValid` (b): accepted mode | `engine_sound` [L*] given `EncSound` (Arb enclosures + `mean_value_up` [L*]) and `ContractSound`; m = 2 remainder by `m2_minus_rem` + `tanh_le_self` + `m2_closed_forms` [L*] | very hard as Lean computation (millions of boxes); realistic only as a checked certificate format |
| `SearchOutput` | Newton's identities (Mathlib), a verified enumerator (or certificate of exhaustion), classification of survivors | very hard computationally (d = 31 tree); the logic is small |
| start-up `hy1`, `hyc` | BigInt inequalities per d; `norm_num` / `decide` | easy given ρ |
| Theorem A, k = 1, Theorem T | formalise Smyth / Dixon–Dubickas, Dufresnoy–Pisot, Haliste's theorem + R4 | each a research-size formalisation |

## 5. Axiom output (from the build log of `lake build GodelMonodromy.BoydAssembly`)

```
'BoydAssembly.boyd_of_not_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'BoydAssembly.boyd_of_search' depends on axioms: [propext, Classical.choice, Quot.sound]
'BoydAssembly.boyd_of_stage' depends on axioms: [propext, Classical.choice, Quot.sound]
'BoydAssembly.boyd_of_FRow' depends on axioms: [propext, Classical.choice, Quot.sound]
'BoydAssembly.boyd_on_proved_rows' depends on axioms: [propext, Classical.choice, Quot.sound]
'BoydF345Chain.chain' / 'cellB_sound' / 'group_sound' / 'm2_minus_rem' : [propext, Classical.choice, Quot.sound]
'BoydF345.Logic.abs_first_nonzero_ge' / 'cap_rule' / 'm2_closed_forms' : [propext, Classical.choice, Quot.sound]
'BoydF345.SchurAlgebra3.schur_I_formula', 'BoydF345.SchurAlgebra4.schur_I_formula',
'BoydF345A.SchurAlgebra3.schur_I_formula', 'BoydF345A.SchurAlgebra5.cert_5', 'BoydF345A.SchurAlgebra5.jstep_4' : [propext, Classical.choice, Quot.sound]
'BoydF345A.Elementary.tanh_le_self' / 'sinh_le_up' / 'sinh_div_le_up' : [propext, Classical.choice, Quot.sound]
'BoydF345A.S0Index.lemma_S0' / 'index_lemma' : [propext, Classical.choice, Quot.sound]
'BoydF345A.StripMax.strip_bound', 'CertOutside.outside_max', 'CertInside.inside_max', 'CertInside.cert_sum' : [propext, Classical.choice, Quot.sound]
'BoydEngine.engine_sound' / 'adaptive_sound' / 'MeanValue.mean_value_up' / 'Toeplitz.search_prune' : [propext, Classical.choice, Quot.sound]
```

The first build attempt printed `sorryAx` because of three elaboration errors (`le_or_lt` was renamed `le_or_gt`, and a `simpa` misfired). Those were fixed in the new file only, and the log above is from the clean rebuild.

## 6. Notes and mismatches

- The hypotheses are stated in the exact shapes that Chain.lean, S0Index.lean and Toeplitz.lean consume. So a future proof of any field plugs in without changing the row theorems.
- `ReductionData` takes x = xOut P = log M(P). The Schur functions must therefore be the ones with γ0 = e^{−x} for this x, which is the paper's convention (BOYD-F345 (2.1)).
- `CellsValid` is required only under ¬Boyd. This matches how the code is used: it proves that no configuration violating Boyd exists.
- Diagram: `f345_code/explain/LEAN-ASSEMBLY.svg`.
