import Vendor.MlgrahamDimitrov.HoloInverse
import Mathlib.Analysis.Complex.CauchyIntegral

namespace BoydClean.Reciprocal
open Filter Metric Set Function
open scoped Topology
noncomputable section

/-- Continuity of the inverse on the open unit disk. -/
theorem inverse_continuous {U : Set ℂ} (ho : IsOpen U) {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f U) (hb : BijOn f U (ball 0 1)) :
    ContinuousOn (invFunOn f U) (ball 0 1) :=
  LeanEval.HoloInverse.continuousOn_invFunOn ho isOpen_ball hf hb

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

end
end BoydClean.Reciprocal
