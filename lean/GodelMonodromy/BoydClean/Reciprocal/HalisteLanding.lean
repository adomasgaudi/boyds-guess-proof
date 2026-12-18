import GodelMonodromy.BoydClean.Reciprocal.HalisteTurns
import GodelMonodromy.BoydClean.Reciprocal.HalisteCluster
import GodelMonodromy.BoydClean.Reciprocal.NeedleLevel
import GodelMonodromy.BoydClean.Reciprocal.RobinsonLabels

namespace BoydClean.Reciprocal
open Polynomial Filter Metric Set Real Function PolarMap
open scoped Topology
noncomputable section

/-- If the entire interval of directions lands over the same ray, all
cluster points belong to the longest slit on that ray. This also handles
overlapping slits and repeated tips without counting their lengths twice. -/
theorem slit_turn_bound_of_level {P : ℤ[X]} {f : ℂ → ℂ} (m : PolarMap (slitDomain P) f)
    {s a b : ℝ} (hs : ¬ Regular P s) (hab : a ≤ b) (hlen : b-a ≤ 1)
    (h : ∀ t ∈ Ioo a b, Tendsto (fun r => level (slitDomain P) f r t) (𝓝[<] 1) (𝓝 s)) :
    ∃ w ∈ needleTips P, OnRay w s ∧ b-a ≤ singleMeasure w := by
  unfold Regular at hs
  push Not at hs
  obtain ⟨w, hw, hws, hmax⟩ := maximal_ray hs
  refine ⟨w, hw, hws, slit_turn_bound m.diff m.bij m.fixed m.ne hw hab hlen ?_⟩
  intro t ht V ho hv
  let z := fun r => point (slitDomain P) f r t
  have hr : ∀ᶠ r : ℝ in 𝓝[<] 1, r ∈ Ioo 0 1 :=
    ((lt_mem_nhds zero_lt_one).filter_mono nhdsWithin_le_nhds).and self_mem_nhdsWithin
  have hz : ∀ᶠ r in 𝓝[<] 1, z r ∈ slitDomain P := hr.mono fun r hr => m.point_mem hr t
  have hn : Tendsto (fun r => ‖f (z r)‖) (𝓝[<] 1) (𝓝 1) :=
    (tendsto_id.mono_left nhdsWithin_le_nhds).congr' (hr.mono fun r hr => (m.point_norm hr t).symm)
  refine slit_cluster_eventually m.diff m.bij hz hn ho ?_
  intro x hx l hl hne htx
  apply hv
  apply hmax x hx
  have ht' := (Complex.continuous_ofReal.continuousAt.tendsto.comp htx.norm).mul
    (rayPoint_cont.continuousAt.tendsto.comp ((h t ht).mono_left hl))
  exact tendsto_nhds_unique_of_eventuallyEq htx ht'
    ((hr.filter_mono hl).mono fun r hr => m.point_ray hr t)

#check slit_turn_bound_of_level
#print axioms slit_turn_bound_of_level
end
end BoydClean.Reciprocal
