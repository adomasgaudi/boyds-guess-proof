import GodelMonodromy.BoydClean.ScaledEnergy

namespace BoydClean.LargeDegree
open Finset
open scoped Polynomial

theorem log_cap : Real.log (61 / 40) ≤ 0.4221 := by
  rw [Real.log_le_iff_le_exp (by norm_num : (0 : ℝ) < 61 / 40)]
  have h := Real.sum_le_exp_of_nonneg (x := 0.4221) (by norm_num) 6
  norm_num [Finset.sum_range_succ, Nat.factorial] at h
  linarith

private theorem factor_bound {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 0.4221 / 31) :
    (Real.exp t - (Real.exp t)⁻¹) * (Real.exp t)^2 ≤ 2.058 * t := by
  have ht1 : |t| ≤ 1 := by rw [abs_of_nonneg ht]; linarith
  have h₁ := (abs_le.mp (Real.exp_bound ht1 (n := 3) (by decide))).2
  have h₂ := (abs_le.mp (Real.exp_bound (x := -t) (by rwa [abs_neg]) (n := 3) (by decide))).1
  norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_nonneg ht] at h₁ h₂
  have h₃ : t^3 ≤ (0.014)^2 * t := by
    have := pow_le_pow_left₀ ht (by linarith : t ≤ 0.014) 2
    simpa [pow_succ] using mul_le_mul_of_nonneg_right this ht
  have h₄ : Real.exp t - (Real.exp t)⁻¹ ≤ 2.001 * t := by
    rw [← Real.exp_neg]
    linarith only [h₁, h₂, h₃, ht]
  have h₅ : (Real.exp t)^2 ≤ 1.028 := by
    rw [← Real.exp_nat_mul]
    norm_num
    apply (Real.exp_bound_div_one_sub_of_interval (by positivity : 0 ≤ 2*t) (by linarith)).trans
    rw [div_le_iff₀ (by linarith : 0 < 1 - 2*t)]
    linarith
  exact (mul_le_mul h₄ h₅ (sq_nonneg _) (by positivity)).trans (by linarith)

theorem weighted_error {P : ℤ[X]} (hP : NonReciprocalUnit P) {R : ℝ} (hR : 1 < R)
    (h : ∀ a ∈ rts P, ‖a‖ < R) (hD : P.natDegree * Real.log R ≤ 0.4221)
    (j : ℕ) (hj : (j : ℝ) * Real.log R ≤ 0.4221 / 31) :
    ∑ i ∈ range j, ((R ^ (i+1) - (R ^ (i+1))⁻¹) *
      ((rts P).map (fun a => a ^ (i+1))).sum.re)^2 ≤
      1.51 * ((j : ℝ) * Real.log R) * (j : ℝ)^2 := by
  have lr := Real.log_pos hR
  have r : 0 < R := by linarith
  let S := fun m : ℕ => ((rts P).map (fun a => a ^ m)).sum.re
  let A := fun m : ℕ => (S m / (R ^ m)^2)^2 / (m : ℝ)
  have he : ∑ i ∈ range j, A (i+1) ≤ 2 * (P.natDegree : ℝ)^2 * Real.log R := by
    have e : Icc 1 j = Ico 1 (j+1) := by ext; simp
    have hE := scaled_energy hP hR h j
    rw [e, sum_Ico_eq_sum_range] at hE
    simpa only [Nat.add_sub_cancel, Nat.add_comm 1, A, S] using hE
  let B := 2.058 * ((j : ℝ) * Real.log R)
  calc
    _ ≤ (B^2 * j) * ∑ i ∈ range j, A (i+1) := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      let m := i+1
      have hm : 0 < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
      have hmj : (m : ℝ) ≤ j := by exact_mod_cast (show m ≤ j from mem_range.mp hi)
      have tm := mul_le_mul_of_nonneg_right hmj lr.le
      have f := factor_bound (by positivity) (tm.trans hj)
      rw [← Real.log_pow, Real.exp_log (pow_pos r m), Real.log_pow] at f
      have fm : (R^m - (R^m)⁻¹) * (R^m)^2 ≤ B :=
        f.trans (mul_le_mul_of_nonneg_left tm (by norm_num))
      have r1 : 1 ≤ R^m := one_le_pow₀ hR.le
      have fp : 0 ≤ (R^m - (R^m)⁻¹) * (R^m)^2 :=
        mul_nonneg (sub_nonneg.mpr ((inv_le_one_of_one_le₀ r1).trans r1)) (sq_nonneg _)
      calc
        _ = ((R^m - (R^m)⁻¹) * (R^m)^2)^2 * m * A m := by
          change ((R^m - (R^m)⁻¹) * S m)^2 = _
          dsimp only [A]
          field_simp
        _ ≤ _ := mul_le_mul_of_nonneg_right
          (mul_le_mul (pow_le_pow_left₀ fp fm 2) hmj hm.le (sq_nonneg _))
          (by dsimp only [A]; positivity)
    _ ≤ (B^2 * j) * (2 * (P.natDegree : ℝ)^2 * Real.log R) :=
      mul_le_mul_of_nonneg_left he (by positivity)
    _ = (2 * 2.058^2 * (P.natDegree * Real.log R)^2) *
        ((j : ℝ) * Real.log R) * (j : ℝ)^2 := by unfold B; ring
    _ ≤ _ := by
      have hd2 := pow_le_pow_left₀ (by positivity) hD 2
      gcongr
      linarith

end BoydClean.LargeDegree
