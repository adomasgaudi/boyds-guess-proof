import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Real.Pi.Bounds

namespace BoydClean

open Real

noncomputable section

def TheoremTInequality (s c : ℝ) : Prop :=
  (s < 1 → π ≤ 3 * s * c ∨ exp (-(5 / 8) * s * (2 - s) * c ^ 2) ≤ cos ((π - 3 * s * c) / 4)) ∧
  (s = 1 → π ≤ 3 * c ∨ exp (-(5 / 4) * c ^ 2) ≤ cos ((π - 3 * c) / 2))

theorem cos_le_poly {x : ℝ} (hx : |x| ≤ 1) : cos x ≤ 1 - x ^ 2 / 2 + x ^ 4 * (5 / 96) := by
  have h := Real.cos_bound hx
  have h4 : |x| ^ 4 = x ^ 4 := by rw [pow_abs]; exact abs_of_nonneg (by positivity)
  rw [h4] at h
  linarith [le_abs_self (cos x - (1 - x ^ 2 / 2))]

theorem exp_neg_ge {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 1) :
    1 - y + y ^ 2 / 2 - y ^ 3 / 6 - y ^ 4 * (5 / 96) ≤ exp (-y) := by
  have hy : |(-y)| ≤ 1 := by rw [abs_neg, abs_of_nonneg h0]; exact h1
  have h := Real.exp_bound hy (n := 4) (by norm_num)
  have h4 : |(-y)| ^ 4 = y ^ 4 := by rw [abs_neg, abs_of_nonneg h0]
  rw [h4] at h
  simp [Finset.sum_range_succ, Nat.factorial] at h
  have := neg_abs_le (exp (-y) - (1 + -y + y ^ 2 / 2 + -y ^ 3 / 6))
  norm_num at h
  nlinarith [abs_le.mp h]

theorem theoremTInequality_fails_of_lt_one {s c : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) (hc0 : 0 ≤ c)
    (hc : c ≤ 0.423) :
    3 * s * c < π ∧ cos ((π - 3 * s * c) / 4) < exp (-(5 / 8) * s * (2 - s) * c ^ 2) := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  have hsc : s * c ≤ 0.423 := by nlinarith
  have hsc0 : 0 ≤ s * c := mul_nonneg hs0 hc0
  refine ⟨by nlinarith, ?_⟩
  set x0 : ℝ := (3.141592 - 3 * 0.423) / 4 with hx0
  have hcos : cos ((π - 3 * s * c) / 4) ≤ cos x0 := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by norm_num [hx0]) (by linarith)
        (by rw [hx0]; nlinarith)
  have hcx0 : cos x0 ≤ 0.8930 := by
    have h := cos_le_poly (x := x0) (by rw [hx0, abs_of_nonneg (by norm_num)]; norm_num)
    rw [hx0] at h ⊢; norm_num at h ⊢; linarith
  set y0 : ℝ := 5 / 8 * 0.423 ^ 2 with hy0
  have hexp : exp (-y0) ≤ exp (-(5 / 8) * s * (2 - s) * c ^ 2) := by
    apply Real.exp_le_exp.mpr
    have h1 : s * (2 - s) ≤ 1 := by nlinarith
    have h2 : c ^ 2 ≤ 0.423 ^ 2 := by gcongr
    have h3 : 0 ≤ s * (2 - s) := by nlinarith
    rw [hy0]; nlinarith [mul_le_mul h1 h2 (sq_nonneg c) (by norm_num)]
  have hey0 : 0.8941 ≤ exp (-y0) := by
    have h := exp_neg_ge (y := y0) (by rw [hy0]; norm_num) (by rw [hy0]; norm_num)
    rw [hy0] at h ⊢; norm_num at h ⊢; linarith
  linarith

theorem theoremTInequality_fails_of_eq_one {c : ℝ} (hc0 : 0 ≤ c) (hc : c ≤ 0.423) :
    3 * c < π ∧ cos ((π - 3 * c) / 2) < exp (-(5 / 4) * c ^ 2) := by
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  refine ⟨by nlinarith, ?_⟩
  set x0 : ℝ := (3.141592 - 3 * 0.423) / 2 with hx0
  have hcos : cos ((π - 3 * c) / 2) ≤ cos x0 := by
    apply Real.cos_le_cos_of_nonneg_of_le_pi (by norm_num [hx0]) (by linarith)
        (by rw [hx0]; nlinarith)
  have hcx0 : cos x0 ≤ 0.61 := by
    have h := cos_le_poly (x := x0) (by rw [hx0, abs_of_nonneg (by norm_num)]; norm_num)
    rw [hx0] at h ⊢; norm_num at h ⊢; linarith
  have hexp : 0.77 ≤ exp (-(5 / 4) * c ^ 2) := by
    have h := Real.add_one_le_exp (-(5 / 4) * c ^ 2)
    have h2 : c ^ 2 ≤ 0.423 ^ 2 := by gcongr
    nlinarith
  linarith

theorem not_theoremTInequality {s c : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) (hc0 : 0 ≤ c)
    (hc : c ≤ 0.423) : ¬ TheoremTInequality s c := by
  rintro ⟨hlt1, hone⟩
  rcases lt_or_eq_of_le hs1 with h | h
  · obtain ⟨hA, hB⟩ := theoremTInequality_fails_of_lt_one hs0 hs1 hc0 hc
    rcases hlt1 h with h' | h' <;> linarith
  · subst h
    obtain ⟨hA, hB⟩ := theoremTInequality_fails_of_eq_one hc0 hc
    rcases hone rfl with h' | h' <;> linarith

end

end BoydClean
