import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Calculus.MeanValue

namespace BoydClean

open Real Set

noncomputable section

theorem monotoneOn_mul_cosh_sub_sinh : MonotoneOn (fun y : ℝ => y * cosh y - sinh y) (Ici 0) := by
  apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici 0) (f' := fun y => y * sinh y)
  · exact ((continuous_id.mul continuous_cosh).sub continuous_sinh).continuousOn
  · intro x _
    exact (((hasDerivAt_id' x).mul (hasDerivAt_cosh x)).sub (hasDerivAt_sinh x)).congr_deriv
      (by ring) |>.hasDerivWithinAt
  · intro x hx
    rw [interior_Ici] at hx
    exact mul_nonneg (le_of_lt hx) (sinh_nonneg_iff.mpr (le_of_lt hx))

theorem tanh_le_self {y : ℝ} (hy : 0 ≤ y) : tanh y ≤ y := by
  have h := monotoneOn_mul_cosh_sub_sinh (mem_Ici.mpr le_rfl) (mem_Ici.mpr hy) hy
  simp only [zero_mul, cosh_zero, sinh_zero, sub_zero] at h
  rw [tanh_eq_sinh_div_cosh, div_le_iff₀ (cosh_pos y)]
  linarith

theorem four_sinh_eq (x : ℝ) : 4 * sinh x = 2 * (1 - exp (-x) ^ 2) / exp (-x) := by
  rw [sinh_eq, exp_neg]
  field_simp
  ring

theorem cosh_sub_one_div_sinh {x : ℝ} (hx : 0 < x) : (cosh x - 1) / sinh x = tanh (x / 2) := by
  have hs : 0 < sinh (x / 2) := sinh_pos_iff.mpr (by linarith)
  have hc : 0 < cosh (x / 2) := cosh_pos _
  have e : x = 2 * (x / 2) := by ring
  rw [tanh_eq_sinh_div_cosh, e, cosh_two_mul, sinh_two_mul, ← e]
  have h1 := cosh_sq_sub_sinh_sq (x / 2)
  rw [div_eq_div_iff (by positivity) hc.ne']
  nlinarith

end

end BoydClean
