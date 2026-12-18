import Vendor.MlgrahamDimitrov.HoloRoot

namespace BoydClean.Reciprocal
open Set Metric
open scoped ComplexConjugate Topology
noncomputable section

private def diskShift (a z : ℂ) : ℂ := (z - a) / (1 - conj a * z)

private theorem shift_ne {a z : ℂ} (ha : a ∈ ball (0 : ℂ) 1) (hz : z ∈ ball (0 : ℂ) 1) :
    1 - conj a * z ≠ 0 := by
  simp only [mem_ball, dist_zero_right] at ha hz
  have ht : ‖conj a * z‖ < 1 := by
    rw [norm_mul, RCLike.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg z) ha.le).trans_lt hz
  exact sub_ne_zero.mpr (fun he => by rw [← he, norm_one] at ht; exact lt_irrefl _ ht)

private theorem shift_maps {a : ℂ} (ha : a ∈ ball (0 : ℂ) 1) :
    MapsTo (diskShift a) (ball 0 1) (ball 0 1) := by
  intro z hz
  have hn := shift_ne ha hz
  simp only [mem_ball, dist_zero_right] at ha hz ⊢
  rw [diskShift, norm_div, div_lt_one (norm_pos_iff.mpr hn)]
  have he : ‖1 - conj a * z‖^2 - ‖z-a‖^2 = (1-‖a‖^2)*(1-‖z‖^2) := by
    simp only [Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
      Complex.one_re, Complex.one_im, Complex.mul_re, Complex.mul_im,
      Complex.conj_re, Complex.conj_im]
    ring
  have hp := mul_pos (show 0 < 1-‖a‖^2 by nlinarith [norm_nonneg a])
    (show 0 < 1-‖z‖^2 by nlinarith [norm_nonneg z])
  nlinarith [norm_nonneg (1 - conj a * z)]

private theorem shift_inj {a : ℂ} (ha : a ∈ ball (0 : ℂ) 1) :
    InjOn (diskShift a) (ball 0 1) := by
  intro z hz w hw h
  rw [diskShift, diskShift, div_eq_div_iff (shift_ne ha hz) (shift_ne ha hw)] at h
  apply mul_right_cancel₀ (shift_ne ha ha)
  linear_combination h

private theorem shift_deriv {a z : ℂ} (ha : a ∈ ball (0 : ℂ) 1) (hz : z ∈ ball (0 : ℂ) 1) :
    HasDerivAt (diskShift a) ((1 - conj a * a) / (1 - conj a * z)^2) z := by
  have h := ((hasDerivAt_id' z).sub_const a).div
    (((hasDerivAt_id' z).const_mul (conj a)).const_sub 1) (shift_ne ha hz)
  exact h.congr_deriv (by congr 1; ring)

private theorem shift_diff {a : ℂ} (ha : a ∈ ball (0 : ℂ) 1) :
    DifferentiableOn ℂ (diskShift a) (ball 0 1) :=
  fun _ hz => (shift_deriv ha hz).differentiableAt.differentiableWithinAt

private theorem shift_scale {a : ℂ} (ha : a ∈ ball (0 : ℂ) 1) :
    ‖1 - conj a * a‖ = 1 - ‖a‖^2 := by
  rw [mul_comm, Complex.mul_conj', ← Complex.ofReal_pow, ← Complex.ofReal_one,
    ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
  rw [mem_ball, dist_zero_right] at ha
  exact abs_of_nonneg (by nlinarith [norm_nonneg a])

private theorem improve_scale {r A B C : ℝ} (hr : 0 < r) (hr' : r < 1) (ha : 0 < A)
    (h1 : 2*r*B = (1-(r^2)^2)*A) (h2 : C*(1-r^2) = B) : A < C := by
  have h : 0 < 1-r^2 := by nlinarith
  have he : 2*r*C = (1+r^2)*A := by
    apply mul_right_cancel₀ h.ne'
    linear_combination h1 + 2*r*h2
  have hh := mul_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr hr'.ne)) ha
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ 2*r by positivity)
  linarith

theorem improve_embedding {U : Set ℂ} (ho : IsOpen U) (hc : IsSimplyConnected U) (hz : 0 ∈ U)
    {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f U) (hi : InjOn f U)
    (hm : MapsTo f U (ball 0 1)) (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0)
    (hs : ¬ SurjOn f U (ball 0 1)) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ InjOn g U ∧ MapsTo g U (ball 0 1) ∧
      g 0 = 0 ∧ ‖deriv f 0‖ < ‖deriv g 0‖ := by
  obtain ⟨a, ha, hmiss⟩ := Set.not_subset.mp hs
  have hn (z : ℂ) (h : z ∈ U) : (diskShift a ∘ f) z ≠ 0 :=
    div_ne_zero (sub_ne_zero.mpr (fun he => hmiss ⟨z, h, he⟩)) (shift_ne ha (hm h))
  obtain ⟨s, hsd, hsq⟩ := LeanEval.HoloRoot.exists_holo_sqrt ho hc
    ((shift_diff ha).comp hf hm) hn
  have hsi : InjOn s U := by
    intro z hz w hw he
    apply (shift_inj ha).comp hi hm hz hw
    rw [← hsq z hz, ← hsq w hw, he]
  have hsm : MapsTo s U (ball 0 1) := by
    intro z hz
    have hh := shift_maps ha (hm hz)
    change (diskShift a ∘ f) z ∈ ball (0 : ℂ) 1 at hh
    rw [← hsq z hz, mem_ball, dist_zero_right, norm_pow] at hh
    rw [mem_ball, dist_zero_right]
    nlinarith
  have hb := hsm hz
  refine ⟨diskShift (s 0) ∘ s, (shift_diff hb).comp hsd hsm,
    (shift_inj hb).comp hsi hsm, (shift_maps hb).comp hsm, by simp [diskShift], ?_⟩
  have hdz := (hsd.differentiableAt (ho.mem_nhds hz)).hasDerivAt
  have hd0 := (hf.differentiableAt (ho.mem_nhds hz)).hasDerivAt
  have hg := (shift_deriv hb hb).comp 0 hdz
  have hp := (shift_deriv ha (hm hz)).comp 0 hd0
  have he : (fun z => s z ^ 2) =ᶠ[𝓝 0] diskShift a ∘ f :=
    Filter.eventually_of_mem (ho.mem_nhds hz) (fun z h => hsq z h)
  have he' := (hdz.pow 2).unique (hp.congr_of_eventuallyEq he)
  have ha' : ‖s 0‖^2 = ‖a‖ := by
    rw [← norm_pow, hsq 0 hz]
    simp [diskShift, h0]
  have hr : 0 < ‖s 0‖ := by
    apply norm_pos_iff.mpr
    intro h
    exact hn 0 hz (by rw [← hsq 0 hz, h]; norm_num)
  apply improve_scale (B := ‖deriv s 0‖) hr (by simpa using hb) (norm_pos_iff.mpr hd)
  · have hh := congrArg norm he'
    rw [h0] at hh
    simpa [norm_mul, shift_scale ha, ha'] using hh
  · rw [hg.deriv, norm_mul, norm_div, norm_pow, shift_scale hb]
    have hn' := norm_pos_iff.mpr (shift_ne hb hb)
    rw [shift_scale hb] at hn'
    field_simp

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.improve_embedding