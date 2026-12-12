-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/AlphaSeries.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.SqrtIntegrality

/-!
# The integer power series of Dimitrov's argument

`ModFourCongruence` gives integer polynomials `P₂`, `P₄` with

  `P₂ ↦ ∏(X − αᵢ²)` , `P₄ ↦ ∏(X − αᵢ⁴)` , `P₄ ≡ P₂ (mod 4)` .

Reversing them gives power series with constant term `1`, and the congruence says their quotient is
`1 + 4W`. `SqrtIntegrality` extracts an honest square root in `ℤ⟦X⟧`:

  `g² · reverse P₂ = reverse P₄` ,  `g(0) = 1` .

`g` is the series whose Hankel determinants Dimitrov's argument bounds two ways — from below because
they are integers, from above because `g` continues analytically off the inverted hedgehog.

The only real work is dividing by `4` inside `ℤ⟦X⟧`, done coefficientwise on a series already known
to be `4`-divisible.
-/

open Polynomial PowerSeries

namespace LeanEval.AlphaSeries

/-- A power series all of whose coefficients are divisible by `4` is `4` times a series. -/
theorem exists_eq_four_mul {S : ℤ⟦X⟧} (h : ∀ n, (4 : ℤ) ∣ PowerSeries.coeff n S) :
    ∃ W : ℤ⟦X⟧, S = 4 * W := by
  refine ⟨PowerSeries.mk fun n => PowerSeries.coeff n S / 4, ?_⟩
  ext n
  rw [show ((4 : ℤ⟦X⟧)) = PowerSeries.C 4 by simp, PowerSeries.coeff_C_mul,
    PowerSeries.coeff_mk]
  exact (Int.mul_ediv_cancel' (h n)).symm

/-- **The square root of the product of the reversed polynomials.**

`P₄ ≡ P₂ (mod 4)` gives `reverse P₂ · reverse P₄ = (reverse P₂)² + 4V`, which is exactly the shape
`SqrtIntegrality` consumes. This is Dimitrov's `√(P₂P₄) ∈ ℤ[[1/X]]`. -/
theorem exists_sqrt_product {P₂ P₄ : ℤ[X]} (h2 : P₂.Monic) (h4 : P₄.Monic)
    (hdeg : P₂.natDegree = P₄.natDegree)
    (hcong : ∀ j, (4 : ℤ) ∣ P₄.coeff j - P₂.coeff j) :
    ∃ g : ℤ⟦X⟧, constantCoeff g = 1 ∧
      g ^ 2 = (P₂.reverse : ℤ⟦X⟧) * (P₄.reverse : ℤ⟦X⟧) := by
  set A : ℤ⟦X⟧ := (P₂.reverse : ℤ⟦X⟧) with hA
  set B : ℤ⟦X⟧ := (P₄.reverse : ℤ⟦X⟧) with hB
  have hcoeffA : ∀ n, PowerSeries.coeff n A = P₂.coeff (revAt P₂.natDegree n) := by
    intro n
    rw [hA, Polynomial.coeff_coe, Polynomial.coeff_reverse]
  have hcoeffB : ∀ n, PowerSeries.coeff n B = P₄.coeff (revAt P₂.natDegree n) := by
    intro n
    rw [hB, Polynomial.coeff_coe, Polynomial.coeff_reverse, hdeg]
  have hA0 : constantCoeff A = 1 := by
    have h := hcoeffA 0
    rw [PowerSeries.coeff_zero_eq_constantCoeff] at h
    rw [h, revAt_le (Nat.zero_le _), Nat.sub_zero]
    exact h2
  have hB0 : constantCoeff B = 1 := by
    have h := hcoeffB 0
    rw [PowerSeries.coeff_zero_eq_constantCoeff] at h
    rw [h, revAt_le (Nat.zero_le _), Nat.sub_zero, hdeg]
    exact h4
  -- the difference is divisible by four
  have hdiff : ∀ n, (4 : ℤ) ∣ PowerSeries.coeff n (B - A) := by
    intro n
    rw [map_sub, hcoeffA n, hcoeffB n]
    exact hcong _
  obtain ⟨D, hD⟩ := exists_eq_four_mul hdiff
  have hD0 : constantCoeff D = 0 := by
    have hc : constantCoeff (B - A) = 0 := by rw [map_sub, hA0, hB0, sub_self]
    rw [hD, map_mul] at hc
    have h4c : constantCoeff (4 : ℤ⟦X⟧) = 4 := rfl
    rw [h4c] at hc
    omega
  have hV0 : constantCoeff (A * D) = 0 := by rw [map_mul, hD0, mul_zero]
  obtain ⟨g, hg2, hg0⟩ := Submission.exists_sq_eq_of_sq_add_four_mul A (A * D) hA0 hV0
  refine ⟨g, hg0, ?_⟩
  rw [hg2]
  have hBA : B = A + 4 * D := by
    have : B - A = 4 * D := hD
    linear_combination this
  rw [hBA]
  ring

end LeanEval.AlphaSeries
