import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace BoydClean

open Finset

noncomputable section

theorem cubic_le_one_of_quadratic_bound {c y : ℝ} (hc : 0 < c) (hc1 : c < 1)
    (hy0 : c ^ 2 + c - 1 ≤ y) (hy00 : 0 ≤ c ^ 2 + c - 1)
    (hE : (1 - c ^ 2) * y - 2 * (1 - c ^ 2) ^ 2 + y ^ 2 * (1 + c) + (c - y) ^ 2 * (1 - c) ≤ 0) :
    c ^ 3 + c ^ 2 ≤ 1 := by
  set y0 := c ^ 2 + c - 1
  have hid : (1 - c ^ 2) * y - 2 * (1 - c ^ 2) ^ 2 + y ^ 2 * (1 + c) + (c - y) ^ 2 * (1 - c) =
      (1 + c) * (c ^ 3 + c ^ 2 - 1) + (y - y0) * ((1 - c) ^ 2 + 2 * (y + y0)) := by
    simp only [y0]; ring
  have hpos : 0 ≤ (y - y0) * ((1 - c) ^ 2 + 2 * (y + y0)) := by
    apply mul_nonneg (by linarith); nlinarith [sq_nonneg (1 - c)]
  have : (1 + c) * (c ^ 3 + c ^ 2 - 1) ≤ 0 := by linarith
  have h1c : 0 < 1 + c := by linarith
  nlinarith

theorem cubic_le_one_of_four_point_family {c x : ℝ} (hc : 0 ≤ c)
    (H : ∀ γ β : ℝ, 5 / 4 * c ^ 2 + (x + c * γ) ^ 2 + ((c - x + c * γ) / 2 + c * β) ^ 2 ≤
      2 + γ ^ 2 + β ^ 2) :
    c ^ 3 + c ^ 2 ≤ 1 := by
  -- With γ = β = 5/2, the two squared terms have weighted sum 11c
  -- before squaring. Their orthogonal combination gives the lower bound.
  have hc2 : c ^ 2 ≤ 290 / 509 := by
    nlinarith only [H (5 / 2) (5 / 2), sq_nonneg ((5 / 2 : ℝ) * x + 3 / 4 * c)]
  have hc' : c ≤ 37 / 49 := by
    by_contra! h
    nlinarith only [hc2, mul_pos (sub_pos.mpr h) (show 0 < c + 37 / 49 by linarith)]
  calc
    c ^ 3 + c ^ 2 = c ^ 2 * (c + 1) := by ring
    _ ≤ (290 / 509) * (37 / 49 + 1) :=
      mul_le_mul hc2 (by linarith) (by linarith) (by norm_num)
    _ ≤ 1 := by norm_num

end

end BoydClean
