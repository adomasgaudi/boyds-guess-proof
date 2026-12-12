# FREEZE-DOUBLED: frozen statements for the doubled Schinzel–Zassenhaus constant

> 2026-12-08, 20:20 Vilnius time. Freezing session "Task 1" of `explore/NEXT-TARGET.md` (freezer, not prover).
> **File frozen:** `lean/Challenge/DoubledSZ.lean` (sha256 `66dbe629…6830f`), imported from `lean/Challenge.lean` (`5cb7b2ad…0db7`). Recorded in `FROZEN.sha256` (7 files) and `RUNLOG.md`.
> **Read for this file:** `AGENT-ONBOARDING.md`, `lean/README.md`, `lean/GUIDE.md`, `explore/NEXT-TARGET.md` (all), `explore/PREPRINTS-CHECK.md` §2, `lean/scripts/freeze.sh` and `check_frozen.sh`, and lean-eval's `dimitrov` statement (read from `raw.githubusercontent.com/mlgraham/lean-eval-dimitrov-submission/HEAD/dimitrov/Challenge.lean` to stdout; nothing saved). From `GodelMonodromy/SchinzelZassenhaus/He.lean` only the theorem statements were extracted, by script, **after** the freeze; the extraction regex also printed a few stray proof lines, which were not used.
> **Labels:** [Lean] checked by `lake build` / `lake env lean` · [Computed] Node script `silly.js` in my scratchpad (not kept) · [Hand] argued by hand here.

## 1. The four frozen statements (namespace `GodelMonodromy.SchinzelZassenhaus`)

| Name | Says | Source |
|---|---|---|
| `he_product_ineq` | n ≥ 1, `z : Fin n → ℂ` injective, `z j * conj (z k) ≠ 1` for all j, k ⇒ `∏_{j,k} ‖1 − z j·conj(z k)‖ ≤ ∏_j |1 − ‖z j‖^(2n)|` | He, Zenodo 24225091, Thm 1.1 (special case used by Cor 4.3) |
| `house_ge_of_not_reciprocal` | α ≠ 0 integral, `(minpoly ℤ α).reverse ≠ ± minpoly ℤ α` ⇒ `2^(1/(2n)) ≤ house α`, n = `(minpoly ℤ α).natDegree` | He, Cor 4.3 |
| `house_ge_of_not_unit` | α ≠ 0 integral, `¬ IsUnit ((minpoly ℤ α).coeff 0)` ⇒ same bound | classical (|Norm| ≥ 2); the true bound is 2^(1/n) |
| `house_ge_doubled` | α ≠ 0 integral, `¬ IsOfFinOrder α` ⇒ same bound | the three legs together |

Design notes [Hand]:
- **Non-reciprocal hypothesis also covers non-units.** If |P(0)| ≠ 1 then `P.reverse` has leading coefficient P(0) ≠ ±1, so `P.reverse ≠ ±P` holds automatically. That is right: He's Cor 4.3 needs only Res(P, P*) ≠ 0, and for irreducible monic P, P* = c·P forces c = P(0) and P(0)² = 1. So `house_ge_of_not_reciprocal` alone implies `house_ge_of_not_unit` (with the step "not a unit ⇒ not ±reciprocal", three lines). The non-unit leg is still frozen separately because it has an easy direct proof (houseⁿ ≥ |Norm| ≥ 2).
- **Remaining gap to `house_ge_doubled`:** reciprocal units that are not roots of unity (shou's Cor 7.2, or our Theorem R). No statement for that leg is frozen here; it needs `explore/SN-ATTEMPT.md`'s Theorem R wording and belongs to Task 3.
- **`he_product_ineq` is the special case**, not He's full Thm 1.1 (no hypotheses). The hypotheses hold for the conjugates of any non-reciprocal α (distinct, and zⱼz̄ₖ ≠ 1 since Res ≠ 0), so the special case is all the corollary needs (NEXT-TARGET §2 row 5).
- No new definitions; only Mathlib's `minpoly`, `Polynomial.reverse`, `NumberField.house`, `IsOfFinOrder`. So no `Defs/` file was needed.

## 2. Check table (pass/fail loop)

| # | Check | Result |
|---|---|---|
| 1 | `lake build Challenge.DoubledSZ` with `sorry` | **PASS** [Lean]: 4 `sorry` warnings, 0 errors (84 s for the file) |
| 1b | `lake build Challenge` (whole lib, after adding the import to `Challenge.lean`) | **PASS** [Lean]: "Build completed successfully (18262 jobs)" |
| 2a | α = 1 excluded by every statement | **PASS** [Lean, scratch file]: `IsOfFinOrder (1:ℚ)`; `IsUnit (minpoly ℤ 1).coeff 0`; `(minpoly ℤ 1).reverse = −minpoly ℤ 1`. Its house 1 < 2^(1/2), so excluding it is necessary. |
| 2b | Root of unity excluded | **PASS** [Lean] for α = −1 (finite order; constant coeff unit; minpoly X + 1 is its own reverse [Computed]). [Computed] Φ₅, Φ₁₂: reciprocal, unit, house 1 < 2^(1/8) = 1.0905: excluded by all three hypothesis sets. |
| 2c | Plastic number, x³ − x − 1 | **PASS** [Computed]: not ±reciprocal, unit, so in scope of `not_reciprocal` and `doubled`, out of scope of `not_unit`. house = 1.32472 ≥ 2^(1/6) = 1.12246. He: LHS 1.000 ≤ RHS 1.430. |
| 2d | x³ + x² − 1 (house⁶ = 2.3247 > 2) | **PASS** [Computed]: in scope of `not_reciprocal` and `doubled`; house = 1.15096 ≥ 1.12246; He: LHS = |Res| = 1 ≤ 1.430. No contradiction. |
| 2e | Reciprocal case excluded from `house_ge_of_not_reciprocal` | **PASS**: x² − 3x + 1 is its own reverse [Lean, as a ℤ[X] polynomial; that it is the minimal polynomial of φ² is by hand]. Lehmer's degree-10 polynomial is its own reverse [Computed]. For both, He's LHS = 0 (Res(P, P*) = 0) [Computed], so the corollary's argument gives nothing, as expected. Both satisfy the bound anyway (2.618 ≥ 1.189; 1.17628 ≥ 1.03526), consistent with `house_ge_doubled`. |
| 2f | Statements not vacuous | **PASS**: α = 2 ∈ ℚ satisfies the `not_unit` hypotheses [Lean: coeff 0 = −2 not a unit, degree 1, house 2 = 2, and 2^(1/2) ≤ 2]; x³ − 2: not unit, house 2^(1/3) ≥ 2^(1/6), He with equality 27 = 27 [Computed]. Plastic satisfies the `not_reciprocal` hypotheses. For `he_product_ineq`: n = 1 gives equality; 200,000 random tuples (n ≤ 7, moduli < 1.6) max log(LHS/RHS) = 6.2·10⁻¹³, i.e. never above rounding [Computed]. |
| 2g | Exponent elaborates as a real division | **PASS** [Lean]: `(1 : ℝ) / (2 * natDegree)` with the cast; the α = 2 check evaluates it as 2^(1/2). |
| 3 | Diff against lean-eval `dimitrov` | **DONE**, §3 |
| 4 | `scripts/freeze.sh` then `scripts/check_frozen.sh` | **PASS**: "froze 7 files", "FROZEN: OK (7 files unchanged)"; `check_frozen.sh` was also OK (6 files) before any change |
| 5 | `RUNLOG.md` freeze row, `FINDINGS.md` row | **PASS** (F332) |
| 6 | `comparator.json` lists the new names | **NOT DONE, out of my write scope.** The four names must be added by whoever binds the comparator, then `freeze.sh` rerun (that changes one hash) and logged. |

## 3. `house_ge_doubled` against lean-eval's `dimitrov`

| # | lean-eval `dimitrov` | `house_ge_doubled` | Reason |
|---|---|---|---|
| 1 | name `dimitrov`, root namespace | `GodelMonodromy.SchinzelZassenhaus.house_ge_doubled` | project naming |
| 2 | imports `Mathlib.NumberTheory.NumberField.House`, `Lake.Toml`, `Lake.Util.Message`, `Lean` | `import Mathlib` | project convention; the Lake imports are lean-eval harness plumbing |
| 3 | exponent `1 / (4 * d)` | `1 / (2 * n)` | the doubled constant |
| 4 | d = `(Finset.univ.image fun σ : K →+* ℂ ↦ (σ α).arg).card`, the number of **distinct arguments** of the conjugates | n = `(minpoly ℤ α).natDegree`, the **degree** | The preprints and our Theorem R prove the degree form. d ≤ n (σ α takes only n values) and can be much smaller (d = 1 for a totally positive α), so lean-eval's form is a strictly stronger claim; at exponent 1/2 none of our three legs supplies it. Consequence: our statement does **not** imply lean-eval's `dimitrov` (2^(1/(2n)) vs 2^(1/(4d)) compare only when d ≥ n/2). |
| 5 | `(… : ℝ)` ascription on the whole quotient | `(1 : ℝ) / …` | same real division, same value; style only |
| 6 | `{K : Type*} [Field K] [NumberField K] (α : K) (α_int …) (α_ne_zero …) (α_not_rootOfUnity : ¬ IsOfFinOrder α)` | identical binders and names | kept on purpose |
| 7 | `NumberField.house α` on the right | identical | – |

## 4. Differences from `GodelMonodromy/SchinzelZassenhaus/He.lean` (statements only, read after the freeze)

He.lean (namespace `GodelMonodromy.He`) states, among helper lemmas, `he_inequality_of_injective_of_ne_one`, `he_inequality_of_injective`, `he_inequality` (no hypotheses) and `he_inequality_finset`. It has **no** `house_*` statement yet.

| # | Frozen here | He.lean | Matters for comparator? |
|---|---|---|---|
| 1 | name `he_product_ineq` | closest: `he_inequality_of_injective_of_ne_one` | **yes**: comparator matches by name. Fix: a one-line wrapper `he_product_ineq` in the solution, or rename |
| 2 | namespace `GodelMonodromy.SchinzelZassenhaus` | `GodelMonodromy.He` | **yes**, same fix |
| 3 | `(n : ℕ)` explicit, plus `(hn : 1 ≤ n)` | `{n : ℕ}` implicit, no `hn` | **yes**: different binder kind and an extra hypothesis. The frozen form follows from He.lean's by `fun n _ z h1 h2 => he_inequality_of_injective_of_ne_one z h1 h2` |
| 4 | conjugation written `(starRingEnd ℂ) (z k)` | `conj (z k)` (`ComplexConjugate` notation) | no: `conj` is notation for `starRingEnd _`, same term |
| 5 | hypothesis names `hz` (injective), `hz1` (≠ 1) | `hinj`, `hz` | no for the type (binder names); a wrapper avoids the question |
| 6 | conclusion `∏ j, ∏ k, ‖1 - z j * conj (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)|` | identical in `he_inequality*` | – |
| 7 | (not frozen) | `he_inequality` with no hypotheses, `he_inequality_finset` | He.lean proves more than frozen; the general form implies `he_product_ineq` |
| 8 | `house_ge_of_not_reciprocal`, `house_ge_of_not_unit`, `house_ge_doubled` | absent | the prover must add them with exactly the frozen types |

## 5. Not done

- `comparator.json` and `statements-meta.json` were not edited (outside my write scope), so `lake comparator` does not yet check these four names.
- No human has read the frozen file against the preprint (GUIDE §3 step 5).
- The reciprocal-unit leg has no frozen statement.
