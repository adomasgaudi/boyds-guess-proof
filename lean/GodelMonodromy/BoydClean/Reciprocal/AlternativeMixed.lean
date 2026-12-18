import Mathlib.Analysis.Complex.AbsMax

namespace BoydClean.Reciprocal
open Set Metric Filter
open scoped Topology

noncomputable section

/-- On a bounded set, domination near every point of the closure by one
interior value implies that a maximum is attained in the set. -/
private theorem attained_of_local_domination {U : Set ℂ} (hu : U ⊆ ball 0 1)
    (hz : 0 ∈ U) (v : ℂ → ℝ)
    (h : ∀ x ∈ closure U, ∃ y ∈ U, ∀ᶠ z in 𝓝[U] x, v z ≤ v y) :
    ∃ y ∈ U, ∀ z ∈ U, v z ≤ v y := by
  have hc : IsCompact (closure U) :=
    (isCompact_closedBall (0 : ℂ) 1).of_isClosed_subset isClosed_closure
      (closure_minimal (hu.trans ball_subset_closedBall) isClosed_closedBall)
  have he : ∃ y ∈ U, ∀ z ∈ closure U, z ∈ U → v z ≤ v y := by
    refine hc.induction_on (p := fun s => ∃ y ∈ U, ∀ z ∈ s, z ∈ U → v z ≤ v y)
      ⟨0, hz, by simp⟩ ?_ ?_ ?_
    · rintro s t hst ⟨y, hy, hv⟩
      exact ⟨y, hy, fun z hx => hv z (hst hx)⟩
    · rintro s t ⟨y, hy, hv⟩ ⟨w, hw, hwv⟩
      rcases le_total (v y) (v w) with hl | hl
      · refine ⟨w, hw, ?_⟩
        rintro z (hs | ht) h
        · exact (hv z hs h).trans hl
        · exact hwv z ht h
      · refine ⟨y, hy, ?_⟩
        rintro z (hs | ht) h
        · exact hv z hs h
        · exact (hwv z ht h).trans hl
    · intro x hx
      obtain ⟨y, hy, hv⟩ := h x hx
      exact ⟨{z | z ∈ U → v z ≤ v y},
        mem_nhdsWithin_of_mem_nhds (eventually_nhdsWithin_iff.mp hv), y, hy,
        fun _ h => h⟩
  obtain ⟨y, hy, hv⟩ := he
  exact ⟨y, hy, fun z h => hv z (subset_closure h) h⟩

private theorem reflected_domination {U : Set ℂ} {F G : ℂ → ℂ} {x : ℂ}
    (hx : x ∈ closure U) (hg : AnalyticAt ℂ G x)
    (he : ∀ᶠ z in 𝓝[U] x, G z = F z)
    (hr : ∀ᶠ z in 𝓝 x, ‖x‖ = 1 ∧
      (‖z‖ > 1 → z⁻¹ ∈ U ∧ ‖G z‖ = ‖F z⁻¹‖) ∧ (‖z‖ < 1 → z ∈ U)) :
    ∃ y ∈ U, ∀ᶠ z in 𝓝[U] x, ‖F z‖ ≤ ‖F y‖ := by
  by_cases hh : ∃ y ∈ U, ‖G x‖ < ‖F y‖
  · obtain ⟨y, hy, hlt⟩ := hh
    refine ⟨y, hy, ?_⟩
    filter_upwards [he, eventually_nhdsWithin_of_eventually_nhds
      (hg.continuousAt.norm.eventually (Iio_mem_nhds hlt))] with z heq hz
    rw [← heq]
    exact le_of_lt hz
  push Not at hh
  have haway : ∀ᶠ z in 𝓝 x, ‖z‖ ≠ 1 → ‖G z‖ ≤ ‖G x‖ := by
    filter_upwards [hr, eventually_nhdsWithin_iff.mp he] with z h heq hn
    rcases lt_or_gt_of_ne hn with hl | hl
    · rw [heq (h.2.2 hl)]
      exact hh z (h.2.2 hl)
    · rw [(h.2.1 hl).2]
      exact hh _ (h.2.1 hl).1
  have hmax : IsLocalMax (norm ∘ G) x := by
    change ∀ᶠ z in 𝓝 x, ‖G z‖ ≤ ‖G x‖
    filter_upwards [haway.eventually_nhds, hg.eventually_analyticAt] with z hn ha
    by_cases hz : ‖z‖ = 1
    · have hcl : z ∈ closure (ball (0 : ℂ) 1) := by
        rw [closure_ball _ one_ne_zero]
        simpa using hz.le
      haveI : NeBot (𝓝[ball (0 : ℂ) 1] z) := mem_closure_iff_nhdsWithin_neBot.mp hcl
      apply le_of_tendsto (ha.continuousAt.norm.continuousWithinAt
        (s := ball (0 : ℂ) 1))
      filter_upwards [self_mem_nhdsWithin, eventually_nhdsWithin_of_eventually_nhds hn]
        with w hw hn'
      exact hn' (show ‖w‖ < 1 by simpa using hw).ne
    · exact hn.self_of_nhds hz
  have heq := Complex.norm_eventually_eq_of_isLocalMax
    (hg.eventually_analyticAt.mono fun _ h => h.differentiableAt) hmax
  haveI : NeBot (𝓝[U] x) := mem_closure_iff_nhdsWithin_neBot.mp hx
  obtain ⟨y, hy, hy', hy''⟩ := ((show ∀ᶠ z in 𝓝[U] x, z ∈ U from self_mem_nhdsWithin).and
    (he.and (eventually_nhdsWithin_of_eventually_nhds heq))).exists
  refine ⟨y, hy, ?_⟩
  filter_upwards [self_mem_nhdsWithin] with z hz
  rw [← hy', hy'']
  exact hh _ hz

theorem mixed_max {U : Set ℂ} (ho : IsOpen U) (hu : U ⊆ Metric.ball 0 1)
    (hz : 0 ∈ U) {F : ℂ → ℂ} (hf : DifferentiableOn ℂ F U)
    (hc : ∃ V : Set ℂ, U ⊆ V ∧ IsOpen V ∧ IsPreconnected V ∧ DifferentiableOn ℂ F V)
    {B : ℝ} (hstrict : ∃ x ∈ frontier U, ∀ᶠ z in 𝓝[U] x, ‖F z‖ ≤ B)
    (h : ∀ x ∈ frontier U, (∀ᶠ z in 𝓝[U] x, ‖F z‖ ≤ B) ∨ ∃ G : ℂ → ℂ,
      AnalyticAt ℂ G x ∧ (∀ᶠ z in 𝓝[U] x, G z = F z) ∧
      (∀ᶠ z in 𝓝 x, ‖x‖ = 1 ∧ (‖z‖ > 1 → z⁻¹ ∈ U ∧ ‖G z‖ = ‖F z⁻¹‖) ∧
        (‖z‖ < 1 → z ∈ U))) : ‖F 0‖ ≤ B := by
  by_contra! hB
  have hloc : ∀ x ∈ closure U, ∃ y ∈ U, ∀ᶠ z in 𝓝[U] x, ‖F z‖ ≤ ‖F y‖ := by
    intro x hx
    by_cases hx' : x ∈ U
    · by_cases hm : ∃ y ∈ U, ‖F x‖ < ‖F y‖
      · obtain ⟨y, hy, hxy⟩ := hm
        exact ⟨y, hy, (hf.continuousOn x hx').norm.eventually
          (Iic_mem_nhds hxy)⟩
      push Not at hm
      exact ⟨x, hx', eventually_mem_nhdsWithin.mono (fun _ hz => hm _ hz)⟩
    rcases h x ⟨hx, fun a => hx' (interior_subset a)⟩ with hb | ⟨G, hg, he, hr⟩
    · exact ⟨0, hz, hb.mono fun _ h => h.trans hB.le⟩
    exact reflected_domination hx hg he hr
  obtain ⟨y, hy, hm⟩ := attained_of_local_domination hu hz (norm ∘ F) hloc
  have hmax : IsLocalMax (norm ∘ F) y :=
    eventually_of_mem (ho.mem_nhds hy) (fun z hz => hm z hz)
  have heq := Complex.eventually_eq_of_isLocalMax_norm
    (eventually_of_mem (ho.mem_nhds hy) fun z h => hf.differentiableAt (ho.mem_nhds h)) hmax
  obtain ⟨V, hUV, hv, hvc, hfv⟩ := hc
  have he : EqOn F (fun _ => F y) V :=
    (hfv.analyticOnNhd hv).eqOn_of_preconnected_of_eventuallyEq
      analyticOnNhd_const hvc (hUV hy) heq
  obtain ⟨x, hx, hb⟩ := hstrict
  haveI : NeBot (𝓝[U] x) := mem_closure_iff_nhdsWithin_neBot.mp hx.1
  obtain ⟨z, hzu, hzb⟩ := ((show ∀ᶠ z in 𝓝[U] x, z ∈ U from self_mem_nhdsWithin).and hb).exists
  have hzy : F z = F 0 := (he (hUV hzu)).trans (he (hUV hz)).symm
  exact hB.not_ge (hzy ▸ hzb)

end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.mixed_max