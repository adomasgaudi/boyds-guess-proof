import Mathlib.Analysis.Complex.OpenMapping
import Mathlib.Analysis.Complex.CauchyIntegral

namespace BoydClean.Reciprocal
open Filter Metric Set Function
open scoped Topology
noncomputable section

/-- Continuity of the inverse on the target of an injective holomorphic map. -/
theorem inverse_continuous {U V : Set ℂ} (ho : IsOpen U) {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U V) :
    ContinuousOn (invFunOn f U) V := by
  intro y hy
  obtain ⟨x, hx, rfl⟩ := hb.surjOn hy
  have ha := hf.analyticAt (ho.mem_nhds hx)
  have he : 𝓝 (f x) ≤ Filter.map f (𝓝 x) := by
    rcases ha.eventually_constant_or_nhds_le_map_nhds with h | h
    · have hne : ∀ᶠ z in 𝓝[≠] x, z ≠ x := self_mem_nhdsWithin
      have huu : ∀ᶠ z in 𝓝 x, z ∈ U := ho.mem_nhds hx
      obtain ⟨z, hz, hzU, hz'⟩ := (hne.and ((huu.and h).filter_mono nhdsWithin_le_nhds)).exists
      exact False.elim (hz (hb.injOn hzU hx hz'))
    · exact h
  apply ContinuousAt.continuousWithinAt
  unfold ContinuousAt
  rw [hb.injOn.leftInvOn_invFunOn hx]
  apply Tendsto.mono_left _ he
  rw [tendsto_map'_iff]
  exact tendsto_id.congr' (eventually_of_mem (ho.mem_nhds hx)
    (fun z hz => (hb.injOn.leftInvOn_invFunOn hz).symm))

/-- The inverse image of a smaller closed disk is compact. This gives
the radial limit at all boundary points, even at a slit approached from
both sides. -/
theorem disk_map_boundary {U : Set ℂ} (ho : IsOpen U) {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1)) {x : ℂ}
    (hx : x ∈ frontier U) : Tendsto (fun z => ‖f z‖) (𝓝[U] x) (𝓝 1) := by
  apply tendsto_order.mpr
  constructor
  · intro r hr
    let K := invFunOn f U '' closedBall 0 r
    have hs : closedBall (0 : ℂ) r ⊆ ball 0 1 := closedBall_subset_ball hr
    have hc : IsCompact K :=
      (isCompact_closedBall _ _).image_of_continuousOn ((inverse_continuous ho hf hb).mono hs)
    have hxK : x ∉ K := by
      rintro ⟨y, hy, rfl⟩
      exact hx.2 (subset_interior_iff_isOpen.mpr ho (invFunOn_mem (hb.surjOn (hs hy))))
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (hc.isClosed.isOpen_compl.mem_nhds hxK)] with z hz hzK
    by_contra! h
    exact hzK ⟨f z, mem_closedBall_zero_iff.mpr h, hb.injOn.leftInvOn_invFunOn hz⟩
  · intro r hr
    filter_upwards [self_mem_nhdsWithin] with z hz
    exact (mem_ball_zero_iff.mp (hb.mapsTo hz)).trans hr

#check disk_map_boundary
#print axioms disk_map_boundary
end
end BoydClean.Reciprocal
