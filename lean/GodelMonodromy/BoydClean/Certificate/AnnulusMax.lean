import GodelMonodromy.BoydClean.Certificate.StripMaxPrinciple
import Mathlib.Analysis.SpecialFunctions.Complex.Log

namespace BoydClean

open Complex

theorem mul_exp_sub_le_one_iff {a x y : ℝ} :
    a * Real.exp (x - y) ≤ 1 ↔ a * Real.exp x ≤ Real.exp y := by
  rw [Real.exp_sub, ← mul_div_assoc, div_le_one (Real.exp_pos y)]

theorem re_sinh_term (n : ℕ) (w : ℂ) :
    (exp (n * w) - exp (-(n * w))).re = 2 * Real.sinh (n * w.re) * Real.cos (n * w.im) := by
  rw [sub_re, exp_re, exp_re]
  simp only [mul_re, natCast_re, natCast_im, zero_mul, sub_zero, mul_im, neg_re, neg_im]
  rw [Real.cos_neg, Real.sinh_eq]
  ring_nf

theorem exp_eq_ofReal_mul_exp (w : ℂ) {ρ : ℝ} (hρ : 0 < ρ) (hw : w.re = Real.log ρ) :
    exp w = (ρ : ℂ) * exp (w.im * I) := by
  have : w = (Real.log ρ : ℂ) + (w.im : ℂ) * I := by apply Complex.ext <;> simp [hw]
  rw [this, exp_add, ← ofReal_exp, Real.exp_log hρ]
  simp

noncomputable def outerWeighted (F : ℂ → ℂ) (n denom : ℕ) (sign level slope τ : ℝ) (w : ℂ) : ℂ :=
  F (exp w) * exp ((denom * sign : ℂ) * (exp (n * w) - exp (-(n * w))) / τ - (denom * level : ℂ) -
    (denom * slope : ℂ) * w / τ)

theorem norm_outerWeighted (F : ℂ → ℂ) (n denom : ℕ) (sign level slope τ : ℝ) (w : ℂ) :
    ‖outerWeighted F n denom sign level slope τ w‖ = ‖F (exp w)‖ *
      Real.exp (denom * sign * (exp (n * w) - exp (-(n * w))).re / τ -
        (denom * level + denom * slope * w.re / τ)) := by
  simp only [outerWeighted, norm_mul, norm_exp]
  congr 2
  simp only [sub_re, div_re, mul_re, ofReal_re, ofReal_im, natCast_re, natCast_im]
  simp [normSq_ofReal]
  field_simp
  ring

theorem outerWeighted_differentiable {F : ℂ → ℂ} (hF : Differentiable ℂ F) (n denom : ℕ)
    (sign level slope τ : ℝ) : Differentiable ℂ (outerWeighted F n denom sign level slope τ) := by
  apply Differentiable.mul (hF.comp differentiable_exp)
  apply Differentiable.cexp
  fun_prop

theorem norm_outerWeighted_periodic (F : ℂ → ℂ) (n denom : ℕ) (sign level slope τ : ℝ) (w : ℂ) :
    ‖outerWeighted F n denom sign level slope τ (w + 2 * Real.pi * I)‖ =
      ‖outerWeighted F n denom sign level slope τ w‖ := by
  rw [norm_outerWeighted, norm_outerWeighted]
  have e : exp (w + 2 * Real.pi * I) = exp w := by rw [exp_add, exp_two_pi_mul_I, mul_one]
  have ep : exp (n * (w + 2 * Real.pi * I)) = exp (n * w) := by
    rw [mul_add, exp_add, exp_nat_mul_two_pi_mul_I, mul_one]
  have em : exp (-(n * (w + 2 * Real.pi * I))) = exp (-(n * w)) := by
    rw [mul_add, neg_add, exp_add, exp_neg (n * (2 * Real.pi * I)), exp_nat_mul_two_pi_mul_I,
      inv_one, mul_one]
  rw [e, ep, em]
  simp

noncomputable def innerWeighted (F : ℂ → ℂ) (denom : ℕ) (level slope : ℝ) (w : ℂ) : ℂ :=
  F (exp w) * exp (-(denom * level : ℂ) + (denom * slope : ℂ) * w)

theorem norm_innerWeighted (F : ℂ → ℂ) (denom : ℕ) (level slope : ℝ) (w : ℂ) :
    ‖innerWeighted F denom level slope w‖ =
      ‖F (exp w)‖ * Real.exp (0 - denom * (level + slope * (-w.re))) := by
  simp only [innerWeighted, norm_mul, norm_exp]
  congr 2
  simp
  ring

theorem innerWeighted_differentiable {F : ℂ → ℂ} (hF : Differentiable ℂ F) (denom : ℕ)
    (level slope : ℝ) : Differentiable ℂ (innerWeighted F denom level slope) := by
  apply Differentiable.mul (hF.comp differentiable_exp)
  apply Differentiable.cexp
  fun_prop

theorem norm_innerWeighted_periodic (F : ℂ → ℂ) (denom : ℕ) (level slope : ℝ) (w : ℂ) :
    ‖innerWeighted F denom level slope (w + 2 * Real.pi * I)‖ =
      ‖innerWeighted F denom level slope w‖ := by
  rw [norm_innerWeighted, norm_innerWeighted]
  have e : exp (w + 2 * Real.pi * I) = exp w := by rw [exp_add, exp_two_pi_mul_I, mul_one]
  rw [e]
  simp

theorem outer_annulus_bound (F : ℂ → ℂ) (hF : Differentiable ℂ F) (n denom : ℕ)
    (sign level slope τ : ℝ) (hτ : 0 < τ)
    (h0 : ∀ θ : ℝ, ‖F (exp (θ * I))‖ ≤ Real.exp (denom * level))
    (h1 : ∀ θ : ℝ,
      ‖F (exp (τ + θ * I))‖ *
          Real.exp (denom * sign * (2 * Real.sinh (n * τ) * Real.cos (n * θ)) / τ)
        ≤ Real.exp (denom * (level + slope)))
    (w : ℂ) (hw0 : 0 ≤ w.re) (hwτ : w.re ≤ τ) :
    ‖F (exp w)‖ * Real.exp (denom * sign * (exp (n * w) - exp (-(n * w))).re / τ)
      ≤ Real.exp (denom * level + denom * slope * w.re / τ) := by
  have edge0 : ∀ v : ℂ, v.re = 0 → ‖outerWeighted F n denom sign level slope τ v‖ ≤ 1 := by
    intro v hv
    rw [norm_outerWeighted, mul_exp_sub_le_one_iff, re_sinh_term, hv,
      exp_eq_ofReal_mul_exp v one_pos (by rw [hv, Real.log_one])]
    simpa using h0 v.im
  have edgeτ : ∀ v : ℂ, v.re = τ → ‖outerWeighted F n denom sign level slope τ v‖ ≤ 1 := by
    intro v hv
    have hv' : v = (τ : ℂ) + (v.im : ℂ) * I := by apply Complex.ext <;> simp [hv]
    rw [norm_outerWeighted, mul_exp_sub_le_one_iff, re_sinh_term, hv,
      show (denom : ℝ) * level + denom * slope * τ / τ = denom * (level + slope) by field_simp]
    rw [hv']
    simpa using h1 v.im
  have hb := norm_le_one_on_strip _ 0 τ hτ
    (outerWeighted_differentiable hF n denom sign level slope τ)
    (norm_outerWeighted_periodic F n denom sign level slope τ) edge0 edgeτ w hw0 hwτ
  rwa [norm_outerWeighted, mul_exp_sub_le_one_iff] at hb

theorem inner_band_bound (F : ℂ → ℂ) (hF : Differentiable ℂ F) (denom : ℕ) (level slope : ℝ)
    {ρi ρo : ℝ} (hρi : 0 < ρi) (hρ : ρi < ρo)
    (hi : ∀ θ : ℝ, ‖F ((ρi : ℂ) * exp (θ * I))‖ ≤
      Real.exp (denom * (level + slope * Real.log (1 / ρi))))
    (ho : ∀ θ : ℝ, ‖F ((ρo : ℂ) * exp (θ * I))‖ ≤
      Real.exp (denom * (level + slope * Real.log (1 / ρo))))
    (w : ℂ) (hwi : Real.log ρi ≤ w.re) (hwo : w.re ≤ Real.log ρo) :
    ‖F (exp w)‖ ≤ Real.exp (denom * (level + slope * (-w.re))) := by
  have edge : ∀ ρ : ℝ, 0 < ρ →
      (∀ θ : ℝ, ‖F ((ρ : ℂ) * exp (θ * I))‖ ≤
        Real.exp (denom * (level + slope * Real.log (1 / ρ)))) →
      ∀ v : ℂ, v.re = Real.log ρ → ‖innerWeighted F denom level slope v‖ ≤ 1 := by
    intro ρ hρpos hC v hv
    rw [norm_innerWeighted, mul_exp_sub_le_one_iff, Real.exp_zero, mul_one,
      exp_eq_ofReal_mul_exp v hρpos hv, hv, ← Real.log_inv, ← one_div]
    exact hC v.im
  have hb := norm_le_one_on_strip _ (Real.log ρi) (Real.log ρo) (Real.log_lt_log hρi hρ)
    (innerWeighted_differentiable hF denom level slope)
    (norm_innerWeighted_periodic F denom level slope) (edge ρi hρi hi)
    (edge ρo (lt_trans hρi hρ) ho) w hwi hwo
  rwa [norm_innerWeighted, mul_exp_sub_le_one_iff, Real.exp_zero, mul_one] at hb

theorem inner_annulus_bound (F : ℂ → ℂ) (hF : Differentiable ℂ F) (denom : ℕ)
    (level slope ℓ logRadius : ℝ) (hℓ : 0 < ℓ) (hslope : slope ≤ 0) (hlog : ℓ ≤ logRadius)
    (h0 : ∀ θ : ℝ, ‖F (exp (θ * I))‖ ≤ Real.exp (denom * level))
    (h2 : ∀ θ : ℝ, ‖F (exp (-ℓ + θ * I))‖ ≤ Real.exp (denom * (level + slope * logRadius)))
    (w : ℂ) (hw : -ℓ ≤ w.re) (hw' : w.re ≤ 0) :
    ‖F (exp w)‖ ≤ Real.exp (denom * (level + slope * (-w.re))) := by
  have hlogρ : Real.log (Real.exp (-ℓ)) = -ℓ := Real.log_exp _
  refine inner_band_bound F hF denom level slope (Real.exp_pos (-ℓ))
    (Real.exp_lt_one_iff.mpr (by linarith)) (fun θ => ?_) (fun θ => ?_) w
    (by rw [hlogρ]; exact hw) (by rw [Real.log_one]; exact hw')
  · rw [one_div, Real.log_inv, hlogρ, neg_neg, ofReal_exp, ← exp_add]
    refine le_trans (h2 θ) (Real.exp_le_exp.mpr ?_)
    exact mul_le_mul_of_nonneg_left (by nlinarith) (Nat.cast_nonneg _)
  · simpa using h0 θ

end BoydClean
