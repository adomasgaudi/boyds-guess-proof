import GodelMonodromy.BoydClean.Schur.Contraction
import GodelMonodromy.BoydClean.Schur.LogDerivCoeff

namespace BoydClean.LargeDegree
open PowerSeries Finset

/-- Testing on 1 ± g₀ Xʲ retains the energy of the intermediate coefficients. -/
theorem head_cost {g : ℝ⟦X⟧} (hg : IsSchur g) {j : ℕ} (hj : 1 ≤ j) :
    |coeff j g| + (∑ i ∈ range j, (coeff i g)^2) / 2 ≤ 1 - (coeff 0 g)^2 / 2 := by
  have H (t : ℝ) : (∑ i ∈ range j, (coeff i g)^2) + (coeff j g + t * coeff 0 g)^2 ≤
      1 + t^2 := by
    let p : ℝ⟦X⟧ := 1 + C t * X ^ j
    have hp (i : ℕ) : coeff i p = (if i = 0 then 1 else 0) + (if i = j then t else 0) := by
      rw [show p = 1 + C t * X ^ j from rfl, map_add, coeff_one, coeff_C_mul_X_pow]
    have hgp (i : ℕ) : coeff i (g * p) =
        coeff i g + t * (if j ≤ i then coeff (i - j) g else 0) := by
      dsimp [p]
      rw [mul_add, mul_one, map_add, show g * (C t * X ^ j) = C t * (g * X ^ j) by ring,
        coeff_C_mul, coeff_mul_X_pow']
    have h := hg (j+1) p
    have e : ∑ i ∈ range j, (coeff i (g*p))^2 = ∑ i ∈ range j, (coeff i g)^2 := by
      apply sum_congr rfl
      intro i hi
      simp [hgp, not_le.mpr (mem_range.mp hi)]
    have f : ∑ i ∈ range j, (coeff i p)^2 = 1 := by
      rw [sum_eq_single_of_mem 0 (mem_range.mpr hj)]
      · simp [hp, show 0 ≠ j by omega]
      · intro i hi hi0
        simp [hp, hi0, (mem_range.mp hi).ne]
    rw [sum_range_succ, sum_range_succ, e, f, hp, hgp] at h
    simpa [show j ≠ 0 by omega] using h
  rcases le_total 0 (coeff j g) with h | h
  · rw [abs_of_nonneg h]
    nlinarith only [H (coeff 0 g), sq_nonneg (coeff j g + coeff 0 g * coeff 0 g - 1)]
  rw [abs_of_nonpos h]
  nlinarith only [H (-coeff 0 g), sq_nonneg (coeff j g - coeff 0 g * coeff 0 g + 1)]


/-- The arithmetic contribution is supported on the last index. -/
theorem jet_bound {g : ℝ⟦X⟧} (hg : IsSchur g) {j : ℕ} (hj : 1 ≤ j)
    (hc : coeff 0 g = 40/61) (u : ℕ → ℝ) (a : ℝ)
    (hlog : ∀ i ∈ range j, logDerivCoeff g (i+1) =
      (if i+1 = j then a else 0) - u (i+1)) :
    j * |a| * (40/61) ≤ (j : ℝ)^2 * (1 - (40/61)^2) +
      (5/2) * (∑ i ∈ range j, u (i+1)^2) + (j : ℝ)^2 / 10 * (40/61)^2 := by
  have H := head_cost hg hj
  rw [hc] at H
  have L : (40/61 : ℝ)^2 ≤ ∑ i ∈ range j, (coeff i g)^2 := by
    simpa [hc] using single_le_sum (f := fun i => (coeff i g)^2)
      (fun i _ => sq_nonneg _) (mem_range.mpr (show 0 < j from hj))
  have he : (j : ℝ) * coeff j g = a * (40/61) -
      ∑ i ∈ range j, u (i+1) * coeff (j-1-i) g := by
    obtain _|n := j
    · omega
    have hc' : constantCoeff g ≠ 0 := by
      rw [← coeff_zero_eq_constantCoeff_apply, hc]
      norm_num
    rw [Nat.cast_succ, coeff_succ_eq_sum_logDerivCoeff hc' n]
    simp only [Nat.succ_sub_one]
    rw [sum_congr rfl (fun i hi => congrArg (fun x => x * coeff (n-i) g) (hlog i hi))]
    simp only [sub_mul, sum_sub_distrib, ite_mul, zero_mul, Nat.add_right_cancel_iff,
      sum_ite_eq', mem_range, Nat.lt_succ_self, ↓reduceIte, Nat.sub_self, hc]
  have hb : |a| * (40/61) ≤ j * |coeff j g| +
      ∑ i ∈ range j, |u (i+1) * coeff (j-1-i) g| := by
    have ht := abs_add_le ((j : ℝ) * coeff j g)
      (∑ i ∈ range j, u (i+1) * coeff (j-1-i) g)
    rw [show (j : ℝ) * coeff j g + _ = a * (40/61) from eq_sub_iff_add_eq.mp he,
      abs_mul, abs_mul, Nat.abs_cast, abs_of_pos (by norm_num : (0:ℝ) < 40/61)] at ht
    exact ht.trans (add_le_add le_rfl (abs_sum_le_sum_abs _ _))
  have hy : (j : ℝ) * (∑ i ∈ range j, |u (i+1) * coeff (j-1-i) g|) ≤
      (5/2) * (∑ i ∈ range j, u (i+1)^2) +
      (j : ℝ)^2 / 10 * (∑ i ∈ range j, (coeff i g)^2) := by
    rw [← sum_range_reflect (fun i => (coeff i g)^2) j, mul_sum, mul_sum, mul_sum, ← sum_add_distrib]
    apply sum_le_sum
    intro i _
    rw [abs_mul]
    have hy := sq_nonneg (5 * |u (i+1)| - (j : ℝ) * |coeff (j-1-i) g|)
    rw [sub_sq, mul_pow, mul_pow, sq_abs, sq_abs] at hy
    linarith only [hy]
  have h := mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg j : 0 ≤ (j : ℝ))
  linarith only [h, hy, mul_le_mul_of_nonneg_left H (sq_nonneg (j : ℝ)),
    mul_le_mul_of_nonneg_left L (sq_nonneg (j : ℝ))]

end BoydClean.LargeDegree
