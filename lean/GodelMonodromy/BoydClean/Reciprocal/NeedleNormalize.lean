import GodelMonodromy.BoydClean.Reciprocal.NeedleReflection
import GodelMonodromy.BoydClean.Reciprocal.HalisteMaximum
import GodelMonodromy.BoydClean.Reciprocal.HalisteLimit

namespace BoydClean.Reciprocal
open Set Metric Filter
open scoped ComplexConjugate Topology
noncomputable section

variable {U : Set ℂ} {f g : ℂ → ℂ}

/-- The quotient of two normalized maps has removable value one at zero.
Maximality there forces it to be constant. Only the denominator needs
to be onto. -/
theorem disk_map_unique (ho : IsOpen U) (hc : IsPreconnected U) (hz : 0 ∈ U)
    (hu : U ⊆ ball 0 1)
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0)
    (hg : DifferentiableOn ℂ g U) (hm : MapsTo g U (ball 0 1))
    (hg0 : g 0 = 0) (he : deriv g 0 = deriv f 0) : EqOn g f U := by
  let q := fun z => dslope g 0 z / dslope f 0 z
  have hn {z : ℂ} (h : z ∈ U) (hne : z ≠ 0) : f z ≠ 0 :=
    fun h' => hne (hb.injOn h hz (h'.trans h0.symm))
  have hq : DifferentiableOn ℂ q U := by
    refine ((Complex.differentiableOn_dslope (ho.mem_nhds hz)).mpr hg).div
      ((Complex.differentiableOn_dslope (ho.mem_nhds hz)).mpr hf) ?_
    intro z h
    by_cases hne : z = 0
    · simpa [hne] using hd
    rw [dslope_of_ne _ hne, slope_def_field, h0, sub_zero, sub_zero]
    exact div_ne_zero (hn h hne) hne
  have hq0 : q 0 = 1 := by simp [q, he, hd]
  have hqz (z : ℂ) (hne : z ≠ 0) : q z = g z / f z := by
    simp only [q, dslope_of_ne _ hne, slope_def_field, h0, hg0, sub_zero]
    exact div_div_div_cancel_right₀ hne _ _
  have hmax : IsMaxOn (norm ∘ q) U 0 := by
    intro z h
    change ‖q z‖ ≤ ‖q 0‖
    rw [hq0, norm_one]
    refine norm_le_of_boundary_eventually ho (isBounded_ball.subset hu) hq ?_ h
    intro x hx c hc'
    have hc0 := one_pos.trans hc'
    have hlim := disk_map_boundary ho hf hb hx
    have hh := hlim.eventually (Ioi_mem_nhds (inv_lt_one_of_one_lt₀ hc'))
    filter_upwards [hh, self_mem_nhdsWithin] with w hw hwU
    change c⁻¹ < ‖f w‖ at hw
    have hw0 : w ≠ 0 := by
      intro he'
      rw [he', h0, norm_zero] at hw
      exact (inv_pos.mpr hc0).not_gt hw
    rw [hqz w hw0, norm_div, div_lt_iff₀ (norm_pos_iff.mpr (hn hwU hw0))]
    have hgw := hm hwU
    rw [mem_ball, dist_zero_right] at hgw
    exact hgw.trans ((inv_lt_iff_one_lt_mul₀' hc0).mp hw)
  have heq := Complex.eqOn_of_isPreconnected_of_isMaxOn_norm hc ho hq hz hmax
  intro z h
  by_cases hne : z = 0
  · rw [hne, hg0, h0]
  have h' : q z = q 0 := heq h
  rw [hqz z hne, hq0] at h'
  exact (div_eq_one_iff_eq (hn h hne)).mp h'

theorem normalize_disk_map (ho : IsOpen U) (hc : IsPreconnected U) (hz : 0 ∈ U)
    (hu : U ⊆ ball 0 1) (hs : ∀ z ∈ U, conj z ∈ U)
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g U ∧ BijOn g U (ball 0 1) ∧ g 0 = 0 ∧
      deriv g 0 ≠ 0 ∧ deriv g 0 = (‖deriv g 0‖ : ℂ) ∧ ∀ z ∈ U, g (conj z) = conj (g z) := by
  obtain ⟨g, hg, hb', hg0, hn, hr⟩ := rotate_disk_map ho hz hf hb h0 hd
  refine ⟨g, hg, hb', hg0, hn, hr, ?_⟩
  obtain ⟨h₁, h₂, h₃, h₄⟩ := reflected_disk_map ho hz hs hg hb' hg0 hr
  have he := disk_map_unique ho hc hz hu hg hb' hg0 hn h₁ h₂ h₃ h₄
  intro z h
  simpa [reflected] using congrArg (starRingEnd ℂ) (he h)

end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.normalize_disk_map