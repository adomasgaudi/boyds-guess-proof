import GodelMonodromy.BoydClean.Certificate.CertData
import GodelMonodromy.BoydClean.Certificate.RadialMono
import GodelMonodromy.BoydClean.Certificate.SinhRatio
import GodelMonodromy.BoydClean.Certificate.AnnulusMax

namespace BoydClean

open Polynomial Complex

noncomputable section

def certStatistic (C : CertData) (β : ℂ) : ℝ :=
  if 1 < ‖β‖ then C.sign * (β ^ C.n - β⁻¹ ^ C.n).re else 0

def certBudget (C : CertData) (τ : ℝ) (β : ℂ) : ℝ :=
  if 1 < ‖β‖ then C.outerLevel + C.outerSlope / τ * Real.log ‖β‖
  else C.innerLevel + C.innerSlope * (-Real.log ‖β‖)

theorem outerEdge_bound_of_onOuterCircle {L0 : ℝ} {C : CertData} (hv : OuterValid L0 C)
    (hL0 : 0 < L0) {τ : ℝ} (hτ : 0 < τ)
    (hτd : τ ≤ L0 / C.minDegree) (θ : ℝ) :
    ‖C.Fc.eval (exp (τ + θ * I))‖ *
      Real.exp (C.denom * C.sign * (2 * Real.sinh (C.n * τ) * Real.cos (C.n * θ)) / τ)
      ≤ Real.exp (C.denom * (C.outerLevel + C.outerSlope)) := by
  have hn : (0 : ℝ) < C.n := by exact_mod_cast hv.n_pos
  have hN : (0 : ℝ) ≤ C.denom := Nat.cast_nonneg _

  have hrad : exp (τ + θ * I) = ((Real.exp τ : ℝ) : ℂ) * exp (θ * I) := by
    rw [Complex.exp_add, Complex.ofReal_exp]
  have hR : Real.exp τ ≤ C.outerRadius := le_trans (Real.exp_le_exp.mpr hτd) hv.outerRadius_ge
  have hmono := norm_eval_radial_mono hv.roots_on_circle θ (Real.one_le_exp hτ.le) hR

  set c := C.sign * Real.cos (C.n * θ)
  set s := Real.sinh (C.n * τ) / (C.n * τ)
  have hnτ : 0 < (C.n : ℝ) * τ := mul_pos hn hτ
  have hs1 : 1 ≤ s := one_le_sinh_div_self hnτ
  have hsk : s ≤ C.sinhRatio := by
    refine le_trans (sinh_div_self_le_sinh_div_self hnτ ?_) hv.sinhRatio_ge
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left hτd hn.le
  have hfac : C.sign * (2 * Real.sinh (C.n * τ) * Real.cos (C.n * θ)) / τ = 2 * C.n * (s * c) := by
    simp only [s, c]; field_simp
  have hsc : s * c ≤ C.sinhRatio * max 0 c - max 0 (-c) := by
    rcases le_or_gt 0 c with h | h
    · rw [max_eq_right h, max_eq_left (by linarith : -c ≤ 0)]
      have := mul_le_mul_of_nonneg_right hsk h; linarith
    · rw [max_eq_left h.le, max_eq_right (by linarith : 0 ≤ -c)]
      nlinarith
  have hexp : Real.exp (C.denom * C.sign * (2 * Real.sinh (C.n * τ) * Real.cos (C.n * θ)) / τ)
      ≤ Real.exp (C.denom * (2 * C.n * (C.sinhRatio * max 0 c - max 0 (-c)))) := by
    apply Real.exp_le_exp.mpr
    rw [mul_assoc, mul_div_assoc, hfac]
    apply mul_le_mul_of_nonneg_left _ hN
    exact mul_le_mul_of_nonneg_left hsc (by positivity)
  rw [hrad]
  calc _ ≤ ‖C.Fc.eval ((C.outerRadius : ℂ) * exp (θ * I))‖ *
        Real.exp (C.denom * (2 * C.n * (C.sinhRatio * max 0 c - max 0 (-c)))) :=
        mul_le_mul hmono hexp (Real.exp_pos _).le (norm_nonneg _)
    _ ≤ _ := hv.onOuterCircle θ

theorem outsideRoot_bound {L0 : ℝ} {C : CertData} (hv : OuterValid L0 C) (hL0 : 0 < L0) {τ : ℝ}
    (hτ : 0 < τ)
    (hτd : τ ≤ L0 / C.minDegree) {β : ℂ} (hβ1 : 1 < ‖β‖) (hβτ : ‖β‖ ≤ Real.exp τ) :
    C.sign * (β ^ C.n - β⁻¹ ^ C.n).re ≤
      τ * C.outerLevel + C.outerSlope * Real.log ‖β‖ - τ * (Real.log ‖C.Fc.eval β‖ / C.denom) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβ1; linarith
  set w := Complex.log β
  have hw : exp w = β := Complex.exp_log hβ0
  have hwre : w.re = Real.log ‖β‖ := Complex.log_re β
  have hw0 : 0 ≤ w.re := by rw [hwre]; exact Real.log_nonneg hβ1.le
  have hwτ : w.re ≤ τ := by
    rw [hwre]; calc Real.log ‖β‖ ≤ Real.log (Real.exp τ) := Real.log_le_log (by linarith) hβτ
      _ = τ := Real.log_exp τ
  have hmax := outer_annulus_bound (fun z => C.Fc.eval z) (Polynomial.differentiable _)
    C.n C.denom C.sign C.outerLevel C.outerSlope τ hτ hv.onUnitCircle_outer
    (outerEdge_bound_of_onOuterCircle hv hL0 hτ hτd) w hw0 hwτ
  have hpow : exp (C.n * w) - exp (-(C.n * w)) = β ^ C.n - β⁻¹ ^ C.n := by
    rw [Complex.exp_neg, Complex.exp_nat_mul, hw, inv_pow]
  rw [hw, hpow, hwre] at hmax
  have hF : 0 < ‖C.Fc.eval β‖ := norm_pos_iff.mpr (hv.toCertShape.eval_ne_zero (ne_of_gt hβ1))
  have hN : (0 : ℝ) < C.denom := by exact_mod_cast hv.denom_pos

  have hlog := Real.log_le_log (mul_pos hF (Real.exp_pos _)) hmax
  rw [Real.log_mul hF.ne' (Real.exp_pos _).ne', Real.log_exp, Real.log_exp] at hlog

  have key : C.denom * (C.sign * (β ^ C.n - β⁻¹ ^ C.n).re) ≤
      C.denom * (τ * C.outerLevel + C.outerSlope * Real.log ‖β‖ -
        τ * (Real.log ‖C.Fc.eval β‖ / C.denom)) := by
    have e1 : C.denom * C.sign * (β ^ C.n - β⁻¹ ^ C.n).re / τ * τ =
        C.denom * (C.sign * (β ^ C.n - β⁻¹ ^ C.n).re) := by
      field_simp
    have e2 : C.denom * (τ * C.outerLevel + C.outerSlope * Real.log ‖β‖ -
          τ * (Real.log ‖C.Fc.eval β‖ / C.denom)) =
        (C.denom * C.outerLevel + C.denom * C.outerSlope * Real.log ‖β‖ / τ -
          Real.log ‖C.Fc.eval β‖) * τ := by
      field_simp
    rw [← e1, e2]
    apply mul_le_mul_of_nonneg_right _ hτ.le
    linarith
  exact le_of_mul_le_mul_left key hN

theorem insideRoot_bound {L0 : ℝ} {C : CertData} (hv : InnerValid L0 C) (hL0 : 0 < L0) {β : ℂ}
    (hβ1 : ‖β‖ < 1) (hβr : C.innerRadius ≤ ‖β‖) :
    Real.log ‖C.Fc.eval β‖ / C.denom ≤ C.innerLevel + C.innerSlope * (-Real.log ‖β‖) := by
  have hβ0 : β ≠ 0 := by intro h; rw [h, norm_zero] at hβr; linarith [hv.innerRadius_pos]
  set w := Complex.log β
  have hw : exp w = β := Complex.exp_log hβ0
  have hwre : w.re = Real.log ‖β‖ := Complex.log_re β
  set ℓ := Real.log (1 / C.innerRadius)
  have hr21 : C.innerRadius < 1 :=
    lt_of_le_of_lt hv.innerRadius_le (Real.exp_lt_one_iff.mpr (by linarith))
  have hℓ : 0 < ℓ := Real.log_pos (by rw [one_div]; exact one_lt_inv_iff₀.mpr ⟨hv.innerRadius_pos,
    hr21⟩)
  have hℓe : Real.exp (-ℓ) = C.innerRadius := by
    simp only [ℓ, one_div, Real.log_inv, neg_neg, Real.exp_log hv.innerRadius_pos]
  have h2 : ∀ θ : ℝ, ‖C.Fc.eval (exp (-ℓ + θ * I))‖ ≤
      Real.exp (C.denom * (C.innerLevel + C.innerSlope * C.innerLogRadius)) := by
    intro θ
    have : exp ((-ℓ : ℝ) + θ * I) = ((C.innerRadius : ℝ) : ℂ) * exp (θ * I) := by
      rw [Complex.exp_add, ← Complex.ofReal_exp, hℓe]
    push_cast at this
    rw [this]; exact hv.onInnerCircle θ
  have hwl : -ℓ ≤ w.re := by
    rw [hwre]
    have : Real.log C.innerRadius ≤ Real.log ‖β‖ := Real.log_le_log hv.innerRadius_pos hβr
    simp only [ℓ, one_div, Real.log_inv, neg_neg]; exact this
  have hw0 : w.re ≤ 0 := by rw [hwre]; exact (Real.log_neg (norm_pos_iff.mpr hβ0) hβ1).le
  have hmax := inner_annulus_bound (fun z => C.Fc.eval z) (Polynomial.differentiable _)
    C.denom C.innerLevel C.innerSlope ℓ
    C.innerLogRadius hℓ hv.innerSlope_nonpos hv.innerLogRadius_ge hv.onUnitCircle_inner h2 w hwl hw0
  rw [hw, hwre] at hmax
  have hF : 0 < ‖C.Fc.eval β‖ := norm_pos_iff.mpr (hv.toCertShape.eval_ne_zero (ne_of_lt hβ1))
  have hN : (0 : ℝ) < C.denom := by exact_mod_cast hv.denom_pos
  have hlog := Real.log_le_log hF hmax
  rw [Real.log_exp] at hlog
  rw [div_le_iff₀ hN]; linarith

theorem OuterValid.potential_le_budget_of_outside {L0 : ℝ} {C : CertData} (hv : OuterValid L0 C)
    (hL0 : 0 < L0) {τ : ℝ} (hτ : 0 < τ) (hτd : τ ≤ L0 / C.minDegree) {β : ℂ} (hout : 1 < ‖β‖)
    (hβτ : ‖β‖ ≤ Real.exp τ) :
    C.potential β ≤ certBudget C τ β - (1 / τ) * certStatistic C β := by
  rw [certBudget, certStatistic, if_pos hout, if_pos hout]
  have hb := outsideRoot_bound hv hL0 hτ hτd hout hβτ
  have e : C.outerLevel + C.outerSlope / τ * Real.log ‖β‖ -
      1 / τ * (C.sign * (β ^ C.n - β⁻¹ ^ C.n).re) =
      (τ * C.outerLevel + C.outerSlope * Real.log ‖β‖ - C.sign * (β ^ C.n - β⁻¹ ^ C.n).re) / τ := by
    field_simp
  rw [CertData.potential, e, le_div_iff₀ hτ]
  linarith

theorem potential_le_budget_of_inside {C : CertData} {τ : ℝ} {β : ℂ} (hin : ‖β‖ < 1)
    (hpot : C.potential β ≤ C.innerLevel + C.innerSlope * (-Real.log ‖β‖)) :
    C.potential β ≤ certBudget C τ β - (1 / τ) * certStatistic C β := by
  rw [certBudget, certStatistic, if_neg (not_lt.mpr hin.le), if_neg (not_lt.mpr hin.le), mul_zero,
    sub_zero]
  exact hpot

theorem CertValid.potential_le_budget {L0 : ℝ} {C : CertData} (hv : CertValid L0 C)
    (hL0 : 0 < L0) {τ : ℝ} (hτ : 0 < τ) (hτd : τ ≤ L0 / C.minDegree) {β : ℂ} (hβ : ‖β‖ ≠ 1)
    (houter : 1 < ‖β‖ → ‖β‖ ≤ Real.exp τ) (hinner : ‖β‖ < 1 → C.innerRadius ≤ ‖β‖) :
    C.potential β ≤ certBudget C τ β - (1 / τ) * certStatistic C β := by
  by_cases hout : 1 < ‖β‖
  · exact hv.toOuterValid.potential_le_budget_of_outside hL0 hτ hτd hout (houter hout)
  · have hin : ‖β‖ < 1 := lt_of_le_of_ne (not_lt.mp hout) hβ
    exact potential_le_budget_of_inside hin
      (insideRoot_bound hv.toInnerValid hL0 hin (hinner hin))

end

end BoydClean
