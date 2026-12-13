import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

namespace BoydClean

noncomputable section

theorem exists_plastic : ∃ θ : ℝ, θ ^ 3 = θ + 1 := by
  have hc : ContinuousOn (fun t : ℝ => t ^ 3 - t - 1) (Set.Icc 1 2) := by fun_prop
  obtain ⟨θ, -, hθ⟩ := intermediate_value_Icc (by norm_num : (1 : ℝ) ≤ 2) hc
    (show (0 : ℝ) ∈ Set.Icc ((fun t : ℝ => t ^ 3 - t - 1) 1)
        ((fun t : ℝ => t ^ 3 - t - 1) 2) by norm_num)
  exact ⟨θ, by simp only at hθ; linarith⟩

def plastic : ℝ := exists_plastic.choose

theorem plastic_cube : plastic ^ 3 = plastic + 1 := exists_plastic.choose_spec

theorem one_lt_of_cube_eq {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : 1 < θ := by
  by_contra h
  push Not at h
  rcases le_or_gt 0 θ with h0 | h0
  · nlinarith [mul_nonneg h0 (sub_nonneg.mpr h), mul_nonneg h0 h0]
  · nlinarith [mul_pos_of_neg_of_neg h0 h0, sq_nonneg (θ + 1)]

theorem plastic_gt_one : 1 < plastic := one_lt_of_cube_eq plastic_cube

theorem eq_plastic {θ : ℝ} (hθ : θ ^ 3 = θ + 1) : θ = plastic := by
  have h1 := one_lt_of_cube_eq hθ
  have h2 := plastic_gt_one
  have e : (θ - plastic) * (θ ^ 2 + θ * plastic + plastic ^ 2 - 1) = 0 := by
    linear_combination hθ - plastic_cube
  rcases mul_eq_zero.mp e with h | h
  · linarith
  · nlinarith

theorem rpow_three_halves_sq {t : ℝ} (h0 : 0 ≤ t) : (t ^ ((3 : ℝ) / 2)) ^ 2 = t ^ 3 := by
  rw [← Real.rpow_mul_natCast h0, ← Real.rpow_natCast t 3]
  norm_num

theorem plastic_pos : 0 < plastic := lt_trans one_pos plastic_gt_one

theorem plastic_lt : plastic < 1.3248 := by
  have h1 := plastic_gt_one
  nlinarith [plastic_cube, sq_nonneg (plastic - 1.3248)]

theorem plastic_le_of_cubic {M : ℝ} (hM0 : 0 ≤ M) (h : M + 1 ≤ M ^ 3) : plastic ≤ M := by
  have hθ1 := plastic_gt_one
  by_contra hlt
  push Not at hlt
  have hM1 : 1 ≤ M := by
    by_contra h1
    have h1' : 0 ≤ 1 - M := by linarith [not_le.mp h1]
    nlinarith [mul_nonneg hM0 h1', mul_nonneg (mul_nonneg hM0 hM0) h1']
  nlinarith [plastic_cube,
    mul_pos (sub_pos.mpr hlt) (show 0 < plastic ^ 2 + plastic * M + M ^ 2 - 1 by nlinarith)]

theorem plastic_lt_three : plastic < 3 := by linarith [plastic_lt]

theorem plastic_rpow_three_halves_lt : plastic ^ ((3 : ℝ) / 2) < 61 / 40 := by
  have h1 := plastic_gt_one
  have h2 := plastic_lt
  have hsq := rpow_three_halves_sq plastic_pos.le
  have hnn : 0 ≤ plastic ^ ((3 : ℝ) / 2) := Real.rpow_nonneg plastic_pos.le _
  nlinarith [plastic_cube]

theorem plastic_rpow_three_halves_lt_two : plastic ^ ((3 : ℝ) / 2) < 2 := by
  linarith [plastic_rpow_three_halves_lt]

theorem log_plastic_lt : Real.log plastic < 0.282 := by
  have h2 := plastic_lt
  rw [Real.log_lt_iff_lt_exp plastic_pos]
  have h := Real.sum_le_exp_of_nonneg (x := 0.282) (by norm_num) 4
  simp [Finset.sum_range_succ, Nat.factorial] at h
  norm_num at h
  linarith

end

end BoydClean
