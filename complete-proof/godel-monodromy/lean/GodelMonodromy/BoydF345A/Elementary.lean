/-
Lean agent A (AI-written, 12 Dec 2026, unrefereed).  Elementary real-analysis facts used by the region check of
BOYD-F345.md (pipe.py / fverify.py) that fork L2's Chain.lean took as hypotheses:
  * `tanh_le_self`   : tanh y ≤ y for y ≥ 0            (Chain.lean `htanh`; pipe.py m = 2, sig = -1 remainder)
  * `sinh_le_up`     : sinh x ≤ x + x³/3! + x⁵/5! + x⁷/7! + 2 x⁹/9!  for 0 ≤ x ≤ 1     (fverify.sinh_up / pipe.sinh_up)
  * `sinh_div_le_up` : sinh y / y ≤ 1 + y²/3! + y⁴/5! + 2 y⁶/7!  for 0 < y ≤ 1          (fverify.shc_up / pipe.shc_up)
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.Exponential

namespace BoydF345A.Elementary

open Real Set Finset

/-- y cosh y - sinh y is monotone on [0, ∞) (its derivative is y sinh y ≥ 0). -/
theorem aux_mono : MonotoneOn (fun y : ℝ => y * cosh y - sinh y) (Ici 0) := by
  apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici 0) (f' := fun y => y * sinh y)
  · exact ((continuous_id.mul continuous_cosh).sub continuous_sinh).continuousOn
  · intro x _
    have h := ((hasDerivAt_id' x).mul (hasDerivAt_cosh x)).sub (hasDerivAt_sinh x)
    have h2 : HasDerivAt (fun y : ℝ => y * cosh y - sinh y) (x * sinh x) x :=
      h.congr_deriv (by ring)
    exact h2.hasDerivWithinAt
  · intro x hx
    rw [interior_Ici] at hx
    have : 0 ≤ sinh x := sinh_nonneg_iff.mpr (le_of_lt hx)
    exact mul_nonneg (le_of_lt hx) this

/-- **tanh y ≤ y for y ≥ 0.** -/
theorem tanh_le_self {y : ℝ} (hy : 0 ≤ y) : tanh y ≤ y := by
  have h := aux_mono (mem_Ici.mpr le_rfl) (mem_Ici.mpr hy) hy
  simp only [zero_mul, cosh_zero, sinh_zero, sub_zero] at h
  rw [tanh_eq_sinh_div_cosh, div_le_iff₀ (cosh_pos y)]
  linarith

/-- odd part of the exponential partial sums -/
theorem sinh_sub_le {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (n : ℕ) (hn : 0 < n) :
    sinh x - ((∑ m ∈ range n, x ^ m / m.factorial) - (∑ m ∈ range n, (-x) ^ m / m.factorial)) / 2
      ≤ x ^ n * (n.succ / (n.factorial * n)) := by
  have ha : |x| ≤ 1 := by rw [abs_of_nonneg h0]; exact h1
  have hb : |-x| ≤ 1 := by rw [abs_neg]; exact ha
  have e1 := exp_bound ha hn
  have e2 := exp_bound hb hn
  rw [abs_neg] at e2
  rw [abs_of_nonneg h0] at e1 e2
  have u1 := (abs_le.mp e1).2
  have u2 := (abs_le.mp e2).1
  rw [sinh_eq]
  linarith

/-- **Taylor upper bound for sinh used in the region check.** -/
theorem sinh_le_up {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    sinh x ≤ x + x ^ 3 / 6 + x ^ 5 / 120 + x ^ 7 / 5040 + 2 * x ^ 9 / 362880 := by
  have h := sinh_sub_le h0 h1 10 (by norm_num)
  simp only [sum_range_succ, sum_range_zero, Nat.factorial, Nat.succ_eq_add_one] at h
  norm_num at h
  have hx10 : x ^ 10 ≤ x ^ 9 := by
    have := pow_le_pow_of_le_one h0 h1 (show 9 ≤ 10 by norm_num); exact this
  have hx9 : 0 ≤ x ^ 9 := pow_nonneg h0 9
  nlinarith

/-- **Taylor upper bound for sinh(y)/y used in the trivial bound.** -/
theorem sinh_div_le_up {y : ℝ} (h0 : 0 < y) (h1 : y ≤ 1) :
    sinh y / y ≤ 1 + y ^ 2 / 6 + y ^ 4 / 120 + 2 * y ^ 6 / 5040 := by
  have h := sinh_sub_le (le_of_lt h0) h1 8 (by norm_num)
  simp only [sum_range_succ, sum_range_zero, Nat.factorial, Nat.succ_eq_add_one] at h
  norm_num at h
  have hy8 : y ^ 8 ≤ y ^ 7 := pow_le_pow_of_le_one (le_of_lt h0) h1 (show 7 ≤ 8 by norm_num)
  have hy7 : 0 ≤ y ^ 7 := pow_nonneg (le_of_lt h0) 7
  rw [div_le_iff₀ h0]
  nlinarith

end BoydF345A.Elementary

#print axioms BoydF345A.Elementary.tanh_le_self
#print axioms BoydF345A.Elementary.sinh_le_up
#print axioms BoydF345A.Elementary.sinh_div_le_up
