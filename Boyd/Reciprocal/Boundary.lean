import Boyd.Reciprocal.Arcs
import AnalyticTools.SlitDisc.Landing
import Boyd.Reciprocal.Numerics

open AnalyticTools

namespace BoydClean.Reciprocal
open Polynomial Metric Real
noncomputable section

variable {P : ℤ[X]} {f : ℂ → ℂ}

structure BoundaryData {P : ℤ[X]} (f : ℂ → ℂ) (hP : Admissible P) (hr : Reciprocal P) where
  b : BoundaryPartition P
  mass : GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum
  inner_inv : ∀ z ∈ b.firstChart.image, z⁻¹ ∈ b.firstChart.image
  inner : LandsOn (slitTips P) f (cutSet P false) b.firstChart.image
  outer_inv : ∀ hs : offCircleShare P < 1, ∀ z ∈ (b.secondChart hP hr hs).image,
    z⁻¹ ∈ (b.secondChart hP hr hs).image
  outer : ∀ hs : offCircleShare P < 1,
    LandsOn (slitTips P) f (cutSet P true) (b.secondChart hP hr hs).image

private theorem chart_lower (h : ReducedCase P) (m : PolarMap (slitDomain (slitTips P)) f) (c : Bool)
    {gs : List ℝ} (g : GapChart gs) (hg : 0 ≤ gs.sum)
    (hgi : ∀ z ∈ g.image, z⁻¹ ∈ g.image) (hl : LandsOn (slitTips P) f (cutSet P c) g.image) :
    ∃ r : ℝ, 0 ≤ r ∧ 1 ≤ ((needleTips P).map singleCapacity).prod * r ^ 2 ∧
      r ^ g.J ≤ cos (π * gs.sum / 2) := by
  have hP := h.admissible
  have hu : ball 0 1 \ cutSet P c = slitDomain (slitTips P) := by
    ext z
    refine ⟨fun hz => ⟨hz.1, fun h => hz.2 (.inl h)⟩, fun hz => ⟨hz.1, fun h => hz.2 ?_⟩⟩
    exact ((cutSet_inter_ball hP).subset ⟨h, hz.1⟩).1
  have d : MixedDomain (cutSet P c) := ⟨cutSet_compact hP, cutSet_zero hP,
    fun _ => cutSet_inv hP, cutSet_nonempty hP h.reciprocal, by
      rw [hu]; exact (m.radial.isPathConnected m.zero).isConnected.isPreconnected⟩
  obtain ⟨r, hr, hc, hcap⟩ :=
    haliste_capacity Endpoint.haliste g.pos g.t g.len g.len_nonneg g.disjoint hg g.total
  exact ⟨r, hr, cutSet_lower hP h.reciprocal h.not_even (mixed_transfer d Set.subset_union_left hu
    m.diff m.bij m.fixed m.ne m.reflection hl (fun _ h => g.norm_eq_one h) hgi hr hcap), hc.le⟩

theorem BoundaryData.contradiction (h : ReducedCase P) (m : PolarMap (slitDomain (slitTips P)) f)
    (d : BoundaryData f h.admissible h.reciprocal) : False := by
  have hP := h.admissible
  have hr := h.reciprocal
  obtain ⟨u, hu, hlu, heu⟩ :=
    chart_lower h m false d.b.firstChart d.b.measures_nonneg.1 d.inner_inv d.inner
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hc := mul_nonneg hd.le (Real.log_nonneg (one_le_house hP))
  apply not_theoremTInequality (offCircleShare_pos hP).le (offCircleShare_le_one hP) hc h.small
  constructor
  · intro hs
    let a := d.b.secondChart hP hr hs
    obtain ⟨v, hv, hlv, hev⟩ :=
      chart_lower h m true a d.b.measures_nonneg.2 (d.outer_inv hs) (d.outer hs)
    exact (d.b.toCutSystems hP hr d.b.firstChart.pos d.b.firstChart.count a.pos a.count
      hu hv d.mass (not_lt.mpr hlu) (not_lt.mpr hlv) heu hev).inequality hd id
  · intro hs
    exact (d.b.toCutSystem hP hr hs d.b.firstChart.pos d.b.firstChart.count hu d.mass
      (not_lt.mpr hlu) heu).inequality hd id

theorem reciprocal_of_boundary_data
    (labels : ∀ {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
      {f : ℂ → ℂ}, PolarMap (slitDomain (slitTips P)) f → Nonempty (BoundaryData f hP hr)) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → 0.423 < (P.natDegree : ℝ) * Real.log (house P) := by
  refine descent fun Q hQ hr he hs => ?_
  have h : ReducedCase Q := ⟨hQ, hr, he, hs⟩
  obtain ⟨f, hf, hbij, h0, hd, hp, hc⟩ := exists_slit_map (slitTips Q)
  have m : PolarMap (slitDomain (slitTips Q)) f :=
    ⟨isOpen_slitDomain (slitTips Q), zero_mem_slitDomain (slitTips Q), fun _ hz => hz.1,
      slitDomain_star (slitTips Q), fun _ hz => slitDomain_conj hz, hf, hbij, h0, hd, hp, hc⟩
  obtain ⟨d⟩ := labels hQ hr m
  exact d.contradiction h m

end
end BoydClean.Reciprocal
