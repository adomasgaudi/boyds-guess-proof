-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Endgame.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.RationalSquare
import Vendor.MlgrahamDimitrov.SquaringLemma

/-!
# The endgame: rationality forces `P₄ = P₂`, and `α` is a root of unity

Dimitrov's Lemma 2.3, assembled. If the series `√(P₂P₄)` is rational then `P₂P₄` is a perfect
square; with `P₂` irreducible and `P₄` monic of the same degree, `eq_of_irreducible_of_mul_eq_sq`
forces `P₄ = P₂`; and the squaring lemma then says every root is a root of unity.

The `reverse` bookkeeping is real but shallow: the series lives in `ℤ[[1/X]]`, so the polynomial
identity it produces is about the reversed polynomials, and `reverse` is an involution on
polynomials with nonzero constant coefficient.
-/

open Polynomial PowerSeries

namespace LeanEval.Endgame

variable {F : Type*} [Field F]

/-- **Rationality forces `P₄ = P₂`.** -/
theorem eq_of_rational {P₂ P₄ : F[X]} (h2 : P₂.Monic) (h4 : P₄.Monic) (hirr : Irreducible P₂)
    (hdeg : P₄.natDegree = P₂.natDegree) (h20 : P₂.coeff 0 ≠ 0) (h40 : P₄.coeff 0 ≠ 0)
    {g : PowerSeries F} (hg : g ^ 2 = ((P₂.reverse * P₄.reverse : F[X]) : PowerSeries F))
    {U V : F[X]} (hV : V ≠ 0) (hUV : g * (V : PowerSeries F) = (U : PowerSeries F)) :
    P₄ = P₂ := by
  obtain ⟨W, hW⟩ := LeanEval.RationalSquare.eq_sq_of_rational hV hg hUV
  have hrev : (P₂ * P₄).reverse = W ^ 2 := by
    rw [Polynomial.reverse_mul_of_domain]
    exact hW
  have hzero : (P₂ * P₄).coeff 0 ≠ 0 := by
    rw [Polynomial.mul_coeff_zero]
    exact mul_ne_zero h20 h40
  have hsq : P₂ * P₄ = (W.reverse) ^ 2 :=
    LeanEval.RationalSquare.eq_sq_of_reverse_eq_sq hzero hrev
  exact Submission.eq_of_irreducible_of_mul_eq_sq hirr h2 h4 hdeg hsq

/-- **The roots are roots of unity.** -/
theorem exists_pow_eq_one {σ : Type*} [Fintype σ] {x : σ → F} {P₂ P₄ : F[X]}
    (hP₂ : P₂ = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 2)))
    (hP₄ : P₄ = ∏ i, (Polynomial.X - Polynomial.C (x i ^ 4)))
    (heq : P₄ = P₂) (i : σ) (hi : x i ≠ 0) : ∃ k : ℕ, 0 < k ∧ x i ^ k = 1 := by
  refine Submission.isOfFinOrder_of_prod_X_sub_C_pow_four_eq_two x ?_ i hi
  rw [← hP₂, ← hP₄, heq]

end LeanEval.Endgame
