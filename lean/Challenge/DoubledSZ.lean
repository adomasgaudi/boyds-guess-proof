import Mathlib

/-!
# Challenge (statements only): the doubled Schinzel–Zassenhaus constant

Frozen statements. Every proof here is `sorry` on purpose. They were written by a freezing
session that is not the prover (see `FREEZE-DOUBLED.md` and `RUNLOG.md`), from the
mathematics in `explore/NEXT-TARGET.md` (move 1) and `explore/PREPRINTS-CHECK.md` §2.
Do not edit during a proving session: `scripts/check_frozen.sh` compares hashes.

Notation: for an algebraic integer `α` let `P = minpoly ℤ α` (monic, irreducible over ℤ) and
`n = P.natDegree`, the degree of `α`. `NumberField.house α` is the largest absolute value of a
conjugate of `α` (the maximum of `‖σ α‖` over the complex embeddings `σ` of `K`).

Sources (all unrefereed or our own, see `explore/PREPRINTS-CHECK.md`):
* `he_product_ineq`: He Qijun, Zenodo 24225091 (Nov 2026), Theorem 1.1, in the special case
  that the proof of Corollary 4.3 needs (distinct points, no `zⱼ z̄ₖ = 1`).
* `house_ge_of_not_reciprocal`: same preprint, Corollary 4.3.
* `house_ge_of_not_unit`: classical (`|Norm α| ≥ 2`, so `houseⁿ ≥ 2`).
* `house_ge_doubled`: the three legs together, with the reciprocal unit leg from shou
  (Zenodo 24143384) or our Theorem R (`explore/SN-ATTEMPT.md`); not yet split into its own
  statement here.
-/

namespace GodelMonodromy.SchinzelZassenhaus

open Polynomial

/-- **He's product inequality** (special case). For `n ≥ 1` distinct complex numbers
`z₀, …, z_{n-1}` with `zⱼ · conj zₖ ≠ 1` for every ordered pair (diagonal included),
`∏_{j,k} |1 − zⱼ · conj zₖ| ≤ ∏_j |1 − |zⱼ|^(2n)|`. -/
theorem he_product_ineq (n : ℕ) (hn : 1 ≤ n) (z : Fin n → ℂ) (hz : Function.Injective z)
    (hz1 : ∀ j k, z j * (starRingEnd ℂ) (z k) ≠ 1) :
    ∏ j, ∏ k, ‖1 - z j * (starRingEnd ℂ) (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)| := by
  sorry

/-- **Non-reciprocal leg** (He, Corollary 4.3). A nonzero algebraic integer `α` whose minimal
polynomial `P` over ℤ is neither its own reverse nor minus its reverse has
`house α ≥ 2^(1/(2n))`, where `n` is the degree of `α`. -/
theorem house_ge_of_not_reciprocal {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_recip : (minpoly ℤ α).reverse ≠ minpoly ℤ α)
    (α_not_antirecip : (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  sorry

/-- **Non-unit leg.** A nonzero algebraic integer `α` that is not a unit (the constant
coefficient of its minimal polynomial over ℤ, which is `± Norm α`, is not `±1`) has
`house α ≥ 2^(1/(2n))`. (The true bound is `2^(1/n)`; only the doubled constant is frozen.) -/
theorem house_ge_of_not_unit {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_unit : ¬ IsUnit ((minpoly ℤ α).coeff 0)) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  sorry

/-- **The doubled Schinzel–Zassenhaus bound.** Every nonzero algebraic integer `α` that is not
a root of unity has `house α ≥ 2^(1/(2n))`, where `n` is the degree of `α`: twice Dimitrov's
constant `(log 2)/4` in `n · log house α`.

Shape copied from lean-eval's `dimitrov` statement, with two changes: the exponent `1/4`
becomes `1/2`, and lean-eval's denominator (the number of distinct arguments of the
conjugates) is replaced by the degree `n = (minpoly ℤ α).natDegree`. Why the degree: it is what
the preprints and our Theorem R prove; the arguments count can be smaller than `n` (for a
totally real `α` with all conjugates of one sign it is `1`), so the lean-eval form would be a
stronger claim than any of the three legs supplies. -/
theorem house_ge_doubled {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_rootOfUnity : ¬ IsOfFinOrder α) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  sorry

end GodelMonodromy.SchinzelZassenhaus
