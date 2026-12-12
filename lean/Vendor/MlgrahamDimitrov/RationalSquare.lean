-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/RationalSquare.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# Rationality forces the square

Dimitrov's endgame: the series `g = √(P₂P₄)` is rational, and its square is a *polynomial*, so the
polynomial is a perfect square. In a UFD that is one divisibility step — `V² ∣ U²` gives `V ∣ U` —
and then the cancellation is immediate.

Combined with `SquaringLemma.eq_of_irreducible_of_mul_eq_sq` (`P·R = Q²` with `P` irreducible forces
`R = P`) this is what turns rationality into `P₄ = P₂`.
-/

open Polynomial PowerSeries

namespace LeanEval.RationalSquare

variable {F : Type*} [Field F]

/-- **A rational power series whose square is a polynomial has a polynomial square root.** -/
theorem eq_sq_of_rational {g : PowerSeries F} {C U V : Polynomial F} (hV : V ≠ 0)
    (hC : g ^ 2 = (C : PowerSeries F))
    (hUV : g * (V : PowerSeries F) = (U : PowerSeries F)) :
    ∃ W : Polynomial F, C = W ^ 2 := by
  have hsq : ((C * V ^ 2 : Polynomial F) : PowerSeries F)
      = ((U ^ 2 : Polynomial F) : PowerSeries F) := by
    push_cast
    calc (C : PowerSeries F) * (V : PowerSeries F) ^ 2
        = g ^ 2 * (V : PowerSeries F) ^ 2 := by rw [hC]
      _ = (g * (V : PowerSeries F)) ^ 2 := by ring
      _ = (U : PowerSeries F) ^ 2 := by rw [hUV]
  have hpoly : C * V ^ 2 = U ^ 2 := Polynomial.coe_inj.mp hsq
  have hdvd : V ^ 2 ∣ U ^ 2 := ⟨C, by linear_combination -hpoly⟩
  obtain ⟨W, hW⟩ := (UniqueFactorizationMonoid.pow_dvd_pow_iff_dvd two_ne_zero).mp hdvd
  refine ⟨W, ?_⟩
  have hcancel : C * V ^ 2 = W ^ 2 * V ^ 2 := by
    rw [hpoly, hW]
    ring
  exact mul_right_cancel₀ (pow_ne_zero 2 hV) hcancel

/-! ### Transporting the square across `reverse` -/

/-- `reverse` is an involution on polynomials with nonzero constant coefficient. -/
theorem reverse_reverse {R : Type*} [Semiring R] {f : R[X]} (h : f.coeff 0 ≠ 0) :
    f.reverse.reverse = f := by
  have hnat : f.reverse.natDegree = f.natDegree := by
    rw [Polynomial.reverse_natDegree,
      Polynomial.natTrailingDegree_eq_zero_of_constantCoeff_ne_zero h]
    simp
  have hstep : f.reverse.reverse = Polynomial.reflect f.natDegree f.reverse := by
    rw [Polynomial.reverse, hnat]
  rw [hstep, Polynomial.reverse]
  ext i
  simp

/-- If the reverse of `S` is a square, so is `S`. -/
theorem eq_sq_of_reverse_eq_sq {R : Type*} [CommRing R] [NoZeroDivisors R] {S W : R[X]}
    (hS : S.coeff 0 ≠ 0) (h : S.reverse = W ^ 2) : S = (W.reverse) ^ 2 := by
  have hrev : S.reverse.reverse = (W ^ 2).reverse := by rw [h]
  rw [reverse_reverse hS, sq, Polynomial.reverse_mul_of_domain, ← sq] at hrev
  exact hrev

end LeanEval.RationalSquare
