-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/RootOfUnity.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# From a root of unity among the conjugates to `α` itself

The squaring lemma produces `x^k = 1` for a **root of the minimal polynomial**, not for `α`. The
step back is the usual one: the minimal polynomial of `α` over `ℚ` is irreducible and has `x` as a
root, so it *is* the minimal polynomial of `x`; `x^k = 1` makes it divide `X^k − 1`; and `α`, being
a root of it, satisfies `α^k = 1`.
-/

open Polynomial

namespace LeanEval.RootOfUnity

variable {K : Type*} [Field K] [NumberField K]

/-- The complex image of the integer minimal polynomial is the complex image of the rational one. -/
theorem map_minpoly_eq {α : K} (hα : IsIntegral ℤ α) :
    (minpoly ℤ α).map (Int.castRingHom ℂ)
      = (minpoly ℚ α).map (algebraMap ℚ ℂ) := by
  have hmin : minpoly ℚ α = (minpoly ℤ α).map (algebraMap ℤ ℚ) :=
    minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hα
  rw [hmin, Polynomial.map_map]
  congr 1

/-- A root of the minimal polynomial is nonzero when `α` is. -/
theorem root_ne_zero {α : K} (hα : IsIntegral ℤ α) (hα0 : α ≠ 0) {x : ℂ}
    (hx : ((minpoly ℤ α).map (Int.castRingHom ℂ)).eval x = 0) : x ≠ 0 := by
  intro hzero
  subst hzero
  have hint : IsIntegral ℚ α := hα.tower_top
  rw [map_minpoly_eq hα] at hx
  have hcoeff : (minpoly ℚ α).coeff 0 = 0 := by
    have h0 : ((minpoly ℚ α).map (algebraMap ℚ ℂ)).eval 0
        = algebraMap ℚ ℂ ((minpoly ℚ α).coeff 0) := by
      rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_map]
    rw [h0] at hx
    exact (map_eq_zero_iff _ (algebraMap ℚ ℂ).injective).mp hx
  obtain ⟨q, hq⟩ : Polynomial.X ∣ minpoly ℚ α := Polynomial.X_dvd_iff.mpr hcoeff
  have hmne : minpoly ℚ α ≠ 0 := minpoly.ne_zero hint
  have hqne : q ≠ 0 := by
    intro h
    rw [h, mul_zero] at hq
    exact hmne hq
  have haeval : (Polynomial.aeval α) q = 0 := by
    have hz := minpoly.aeval ℚ α
    rw [hq, map_mul] at hz
    simp only [Polynomial.aeval_X] at hz
    rcases mul_eq_zero.mp hz with h | h
    · exact absurd h hα0
    · exact h
  have hdeg := minpoly.degree_le_of_ne_zero ℚ α hqne haeval
  have hdegN : (minpoly ℚ α).natDegree ≤ q.natDegree :=
    Polynomial.natDegree_le_natDegree hdeg
  have hsplit : (minpoly ℚ α).natDegree = q.natDegree + 1 := by
    rw [hq, Polynomial.natDegree_mul Polynomial.X_ne_zero hqne, Polynomial.natDegree_X]
    omega
  omega

/-- **From `x^k = 1` for a conjugate to `IsOfFinOrder α`.** -/
theorem isOfFinOrder_of_root_pow_eq_one {α : K} (hα : IsIntegral ℤ α) {x : ℂ}
    (hx : ((minpoly ℤ α).map (Int.castRingHom ℂ)).eval x = 0) {k : ℕ} (hk : 0 < k)
    (hxk : x ^ k = 1) : IsOfFinOrder α := by
  have hint : IsIntegral ℚ α := hα.tower_top
  have hirr : Irreducible (minpoly ℚ α) := minpoly.irreducible hint
  have hmon : (minpoly ℚ α).Monic := minpoly.monic hint
  have haeval : (Polynomial.aeval x) (minpoly ℚ α) = 0 := by
    rw [Polynomial.aeval_def, ← Polynomial.eval_map, ← map_minpoly_eq hα]
    exact hx
  -- the minimal polynomial of `α` is the minimal polynomial of `x`
  have hxmin : minpoly ℚ x = minpoly ℚ α :=
    (minpoly.eq_of_irreducible_of_monic hirr haeval hmon).symm
  -- and it divides `X^k − 1`
  have hdvd : minpoly ℚ α ∣ (Polynomial.X ^ k - 1 : ℚ[X]) := by
    rw [← hxmin]
    refine minpoly.dvd ℚ x ?_
    simp [hxk]
  obtain ⟨S, hS⟩ := hdvd
  have hpow : α ^ k = 1 := by
    have := minpoly.aeval ℚ α
    have hzero : (Polynomial.aeval α) (Polynomial.X ^ k - 1 : ℚ[X]) = 0 := by
      rw [hS, map_mul, this, zero_mul]
    have h2 : α ^ k - 1 = 0 := by simpa using hzero
    exact sub_eq_zero.mp h2
  exact isOfFinOrder_iff_pow_eq_one.mpr ⟨k, hk, hpow⟩

end LeanEval.RootOfUnity
