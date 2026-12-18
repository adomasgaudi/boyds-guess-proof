import GodelMonodromy.BoydClean.LargeDegree.Scaled
import GodelMonodromy.BoydClean.LargeDegree.Bounds

namespace BoydClean.KFive
open Finset Real
open scoped Polynomial

theorem log_floor : 0.4 ≤ Real.log (61/40) := by
  rw [le_log_iff_exp_le (by norm_num : (0:ℝ) < 61/40)]
  have h := Real.exp_bound' (x := 0.4) (by norm_num) (by norm_num) (n := 4) (by decide)
  norm_num [sum_range_succ, Nat.factorial] at h
  linarith

private theorem factor_bound {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 2*0.4221 / 15) :
    (exp t - (exp t)⁻¹) * (exp t)^2 ≤ 2.25 * t := by
  have ht1 : |t| ≤ 1 := by rw [abs_of_nonneg ht]; linarith
  have h₁ := (abs_le.mp (Real.exp_bound ht1 (n := 3) (by decide))).2
  have h₂ := (abs_le.mp (Real.exp_bound (x := -t) (by rwa [abs_neg]) (n := 3) (by decide))).1
  norm_num [sum_range_succ, Nat.factorial, abs_of_nonneg ht] at h₁ h₂
  have h₃ : t^3 ≤ (0.057)^2 * t := by
    have := pow_le_pow_left₀ ht (by linarith : t ≤ 0.057) 2
    simpa [pow_succ] using mul_le_mul_of_nonneg_right this ht
  have h₄ : exp t - (exp t)⁻¹ ≤ 2.003 * t := by
    rw [← Real.exp_neg]
    linarith only [h₁, h₂, h₃, ht]
  have h₅ : (exp t)^2 ≤ 1.122 := by
    rw [← Real.exp_nat_mul]
    norm_num
    have h := Real.exp_bound' (x := 2*t) (by positivity) (by linarith) (n := 3) (by decide)
    norm_num [sum_range_succ, Nat.factorial] at h
    nlinarith only [h, ht', h₃, mul_le_mul_of_nonneg_right ht' ht]
  exact (mul_le_mul h₄ h₅ (sq_nonneg _) (by positivity)).trans (by linarith)

/-- Logarithmic coefficients of V(X/R)/V(RX), controlled through 2m. -/
theorem weighted_log {P : ℤ[X]} (hP : NonReciprocalUnit P) {R : ℝ} (hR : 1 < R)
    (h : ∀ a ∈ rts P, ‖a‖ < R) (hD : P.natDegree * log R ≤ 0.4221)
    {m : ℕ} (hm : 15*m ≤ P.natDegree) :
    ∑ i ∈ Icc 1 (2*m), (m : ℝ) / i *
      ((R^i - (R^i)⁻¹) * ((rts P).map (fun a => a ^ i)).sum.re / i)^2 ≤
        0.765 * ((m : ℝ) / P.natDegree) := by
  let d : ℝ := P.natDegree
  have hd : 0 < d := by unfold d; exact_mod_cast hP.admissible.natDegree_pos
  have hr := Real.log_pos hR
  have hr0 : 0 < R := by linarith
  have hd' : 15 * (m : ℝ) ≤ d := by unfold d; exact_mod_cast hm
  let s := fun i : ℕ => ((rts P).map (fun a => a ^ i)).sum.re
  let w := fun i : ℕ => (s i / (R^i)^2)^2 / (i : ℝ)
  let B := 2.25 * (0.4221 / d)
  have he : ∑ i ∈ Icc 1 (2*m), w i ≤ 2*d^2*log R := scaled_energy hP hR h _
  calc
    _ ≤ (m : ℝ) * B^2 * ∑ i ∈ Icc 1 (2*m), w i := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      have hi' : 0 < (i : ℝ) := by exact_mod_cast (show 0 < i from (mem_Icc.mp hi).1)
      have hi₂ : (i : ℝ) ≤ 2*m := by exact_mod_cast (mem_Icc.mp hi).2
      have hl : log R ≤ 0.4221/d := (le_div_iff₀ hd).mpr (by unfold d; linarith)
      have ht : (i : ℝ) * log R ≤ 2*0.4221/15 := by
        change d * log R ≤ _ at hD
        linarith only [hD, mul_le_mul_of_nonneg_right hi₂ hr.le,
          mul_le_mul_of_nonneg_right hd' hr.le]
      have f := factor_bound (by positivity) ht
      rw [← Real.log_pow, Real.exp_log (pow_pos hr0 i), Real.log_pow] at f
      have h₁ : 1 ≤ R^i := one_le_pow₀ hR.le
      have fp : 0 ≤ (R^i - (R^i)⁻¹) * (R^i)^2 :=
        mul_nonneg (sub_nonneg.mpr ((inv_le_one_of_one_le₀ h₁).trans h₁)) (sq_nonneg _)
      have ub : (R^i - (R^i)⁻¹) * (R^i)^2 ≤ B*i := by
        unfold B
        linarith only [f, mul_le_mul_of_nonneg_left hl hi'.le]
      have e : (R^i - (R^i)⁻¹) * s i / i =
          ((R^i - (R^i)⁻¹) * (R^i)^2 / i) * (s i / (R^i)^2) := by field_simp
      change (m : ℝ) / i * ((R^i - (R^i)⁻¹) * s i / i)^2 ≤ _
      rw [e, mul_pow]
      refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
        (pow_le_pow_left₀ (div_nonneg fp hi'.le) ((div_le_iff₀ hi').mpr ub) 2)
        (sq_nonneg (s i / (R^i)^2))) (by positivity : 0 ≤ (m : ℝ) / i)).trans_eq ?_
      unfold w
      ring
    _ ≤ (m : ℝ) * B^2 * (2*d^2*(0.4221/d)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact he.trans (mul_le_mul_of_nonneg_left
        ((le_div_iff₀ hd).mpr (by unfold d; linarith)) (by positivity))
    _ ≤ _ := by
      change _ ≤ 0.765 * ((m : ℝ) / d)
      unfold B
      field_simp
      linarith [Nat.cast_nonneg (α := ℝ) m]

end BoydClean.KFive

namespace BoydClean.KFive
open PowerSeries Finset
open scoped Polynomial

private theorem scale_log {A : ℝ⟦X⟧} (hA : constantCoeff A = 1) (R : ℝ) (i : ℕ) :
    logDerivCoeff (rescale R A) i = R^i * logDerivCoeff A i := by
  have der : eulerDeriv (rescale R A) = rescale R (eulerDeriv A) := by
    ext n
    rw [coeff_eulerDeriv, coeff_rescale, coeff_rescale, coeff_eulerDeriv]
    ring
  have h : constantCoeff (rescale R A) ≠ 0 := by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, coeff_zero_eq_constantCoeff_apply, hA]
    norm_num
  have inv : (rescale R A)⁻¹ = rescale R (A⁻¹) := by
    calc
      _ = (rescale R A)⁻¹ * rescale R (A * A⁻¹) := by
        rw [PowerSeries.mul_inv_cancel _ (by rw [hA]; norm_num), map_one, mul_one]
      _ = _ := by rw [map_mul, ← mul_assoc, PowerSeries.inv_mul_cancel _ h, one_mul]
  rw [logDerivCoeff, der, inv, ← map_mul, coeff_rescale, logDerivCoeff]

private theorem factor_series {g A : ℝ⟦X⟧} (h0 : coeff 0 g = 40/61)
    (hA : constantCoeff A = 1) (R : ℝ) :
    ∃ E : ℝ⟦X⟧, coeff 0 E = 1 ∧
      (∀ i, coeff i (g*E) = (40/61)*R^i*coeff i A) ∧
      (∀ i, R^i * logDerivCoeff A i = logDerivCoeff g i + logDerivCoeff E i) := by
  have hc : constantCoeff g = 40/61 := by rwa [← coeff_zero_eq_constantCoeff_apply]
  have hc' : constantCoeff g ≠ 0 := by rw [hc]; norm_num
  let E := g⁻¹ * (C (40/61) * rescale R A)
  have he : constantCoeff E = 1 := by
    unfold E
    rw [map_mul, map_mul, PowerSeries.constantCoeff_C, PowerSeries.constantCoeff_inv, hc,
      ← coeff_zero_eq_constantCoeff_apply, coeff_rescale, coeff_zero_eq_constantCoeff_apply, hA]
    norm_num
  have heq : g*E = C (40/61) * rescale R A := by
    unfold E
    rw [← mul_assoc, PowerSeries.mul_inv_cancel _ hc', one_mul]
  refine ⟨E, by rw [coeff_zero_eq_constantCoeff_apply, he], ?_, ?_⟩
  · intro i
    rw [heq, coeff_C_mul, coeff_rescale, mul_assoc]
  intro i
  have hr : constantCoeff (rescale R A) ≠ 0 := by
    rw [← coeff_zero_eq_constantCoeff_apply, coeff_rescale, coeff_zero_eq_constantCoeff_apply, hA]
    norm_num
  have hh := logDerivCoeff_mul hc' (show constantCoeff E ≠ 0 by rw [he]; norm_num) i
  rw [heq, logDerivCoeff_C_mul (by norm_num) hr, scale_log hA] at hh
  exact hh

private theorem real_coeff (A : ℤ⟦X⟧) (n : ℕ) :
    coeff n (PowerSeries.map (algebraMap ℤ ℝ) A) = ((coeff n A : ℤ) : ℝ) := by
  rw [coeff_map]
  simp

private theorem factor_log {g E A : ℝ⟦X⟧} {R : ℝ} {i : ℕ} {t : ℝ} (hi : 1 ≤ i)
    (h : R^i * logDerivCoeff A i = logDerivCoeff g i + logDerivCoeff E i)
    (hl : logDerivCoeff g i = R^i * logDerivCoeff A i - t) :
    logDerivCoeff E i = (i : ℝ) * (t / i) := by
  have hi' : (0 : ℝ) < i := by exact_mod_cast (show 0 < i from hi)
  rw [mul_comm, div_mul_cancel₀ _ hi'.ne']
  linarith only [h,hl]

private theorem ratio_zero {P : ℤ[X]} (hP : NonReciprocalUnit P) :
    constantCoeff (recipRatioReal P) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, recipRatioReal, real_coeff,
    coeff_zero_eq_constantCoeff_apply, constantCoeff_recipRatio hP.unit, Int.cast_one]

set_option maxHeartbeats 600000 in
/-- The factor E corrects the rescaled Schur quotient to an integral series
with a geometric weight. The logarithm of E has small weighted energy. -/
theorem correction {P : ℤ[X]} (hP : NonReciprocalUnit P) {R : ℝ} (hR : 1 < R)
    (h : ∀ a ∈ rts P, ‖a‖ < R) (hd : R^P.natDegree = 61/40)
    {m : ℕ} (hm : 15*m ≤ P.natDegree) :
    ∃ (g E : ℝ⟦X⟧) (a : ℕ → ℝ), IsSchur g ∧ coeff 0 E = 1 ∧
      (∀ i, coeff i (g*E) = (40/61)*R^i*((coeff i (recipRatio P) : ℤ) : ℝ)) ∧
      (∀ i : ℕ, 1 ≤ i → logDerivCoeff E i = i * a i) ∧
      ∑ i ∈ Icc 1 (2*m), (m : ℝ) / i * a i ^ 2 ≤ 0.765 * ((m : ℝ) / P.natDegree) := by
  have hd' : P.natDegree * Real.log R ≤ 0.4221 := by
    rw [← Real.log_pow, hd]; exact LargeDegree.log_cap
  obtain ⟨g,hg,h0,hl⟩ := LargeDegree.scaled hP hR h
  rw [hd, show ((61/40 : ℝ)⁻¹) = 40/61 by norm_num] at h0
  obtain ⟨E,he,hc,heq⟩ := factor_series h0 (ratio_zero hP) R
  let a (i : ℕ) : ℝ := (R^i - (R^i)⁻¹) * ((rts P).map (fun b => b ^ i)).sum.re / i
  have hc' (i : ℕ) : coeff i (g*E) = (40/61)*R^i*((coeff i (recipRatio P) : ℤ) : ℝ) := by
    rw [hc, recipRatioReal, real_coeff]
  have hl' (i : ℕ) (hi : 1 ≤ i) : logDerivCoeff E i = i * a i := by
    exact factor_log hi (heq i) (hl i hi)
  exact ⟨g,E,a,hg,he,hc',hl',weighted_log hP hR h hd' hm⟩

end BoydClean.KFive
