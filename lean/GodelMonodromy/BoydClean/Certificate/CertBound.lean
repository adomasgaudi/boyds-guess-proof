import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace BoydClean

structure BudgetCoeffs where
  outerLevel : ℝ
  outerSlope : ℝ
  innerLevel : ℝ
  innerSlope : ℝ

noncomputable def certBound (c : BudgetCoeffs) (L0 k s x : ℝ) : ℝ :=
  c.outerSlope * x +
    L0 * max 0 (c.outerLevel * (1 - k * s) + s * (k * c.innerLevel + c.innerSlope * x))

theorem le_certBound_of_dual (c : BudgetCoeffs) {L0 d k x τ S : ℝ} (hL0 : 0 < L0) (hd : 0 < d)
    (hτ : 0 < τ) (hτL : τ < L0 / d)
    (h : 1 / τ * S ≤ (d - k) * c.outerLevel + c.outerSlope / τ * x +
      (k * c.innerLevel + c.innerSlope * x)) :
    S ≤ certBound c L0 k (1 / d) x := by
  set B := c.outerLevel * (d - k) + k * c.innerLevel + c.innerSlope * x
  have hmain : S ≤ c.outerSlope * x + τ * B := by
    have := mul_le_mul_of_nonneg_left h hτ.le
    have e : τ * ((d - k) * c.outerLevel + c.outerSlope / τ * x +
        (k * c.innerLevel + c.innerSlope * x)) = c.outerSlope * x + τ * B := by
      simp only [B]; field_simp; ring
    rw [← mul_assoc, mul_one_div_cancel hτ.ne', one_mul, e] at this
    exact this
  have hB : τ * B ≤ L0 * max 0 (c.outerLevel * (1 - k * (1 / d)) +
      1 / d * (k * c.innerLevel + c.innerSlope * x)) := by
    have e : c.outerLevel * (1 - k * (1 / d)) + 1 / d * (k * c.innerLevel + c.innerSlope * x) =
        B / d := by
      simp only [B]; field_simp; ring
    rw [e]
    rcases le_or_gt 0 B with hB0 | hB0
    · rw [max_eq_right (div_nonneg hB0 hd.le)]
      calc τ * B ≤ L0 / d * B := mul_le_mul_of_nonneg_right hτL.le hB0
        _ = L0 * (B / d) := by ring
    · have : τ * B ≤ 0 := by nlinarith
      have : 0 ≤ L0 * max 0 (B / d) := mul_nonneg hL0.le (le_max_left _ _)
      linarith
  simp only [certBound]
  linarith

end BoydClean
