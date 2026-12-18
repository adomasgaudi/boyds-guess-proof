import GodelMonodromy.BoydClean.Reciprocal.RobinsonSlit
import GodelMonodromy.BoydClean.Reciprocal.MixedTransfer
import GodelMonodromy.BoydClean.Reciprocal.ActualCut
import GodelMonodromy.BoydClean.Reciprocal.HalisteQuotient
import GodelMonodromy.BoydClean.Reciprocal.GapsSymmetry
import GodelMonodromy.BoydClean.Reciprocal.NeedleSystems
import GodelMonodromy.BoydClean.Reciprocal.NeedleRadialOrder
import GodelMonodromy.BoydClean.Reciprocal.AlternativePrimitive

namespace BoydClean.Reciprocal
open Polynomial Metric Real
noncomputable section

variable {P : ℤ[X]} {f : ℂ → ℂ}

def innerSet (P : ℤ[X]) := radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P))
def outerSet (P : ℤ[X]) := radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P))

/-- Both traces are for the same normalized map and boundary parametrization. -/
structure BoundaryData {P : ℤ[X]} (f : ℂ → ℂ) (hP : Admissible P) (hr : Reciprocal P) where
  b : BoundaryPartition P
  mass : GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum
  inner_inv : ∀ z ∈ b.firstChart.image, z⁻¹ ∈ b.firstChart.image
  inner : LandsOn P f (innerSet P) b.firstChart.image
  outer_inv : ∀ hs : offCircleShare P < 1, ∀ z ∈ (b.secondChart hP hr hs).image,
    z⁻¹ ∈ (b.secondChart hP hr hs).image
  outer : ∀ hs : offCircleShare P < 1,
    LandsOn P f (outerSet P) (b.secondChart hP hr hs).image

private theorem chart_lower (m : PolarMap (slitDomain P) f)
    {gs : List ℝ} (g : GapChart gs) (hg : 0 ≤ gs.sum)
    {E : Set ℂ} (hcs : IsCompact E) (hz : 0 ∉ E) (hi : ∀ z ∈ E, z⁻¹ ∈ E)
    (he : (E ∩ ball 0 1).Nonempty) (hn : radialCuts P ⊆ E)
    (hb : E ∩ ball 0 1 = radialCuts P ∩ ball 0 1)
    (hlo : ∀ {r : ℝ}, CapacityLE (jouk '' E) r → 1 ≤ r)
    (hgi : ∀ z ∈ g.image, z⁻¹ ∈ g.image) (hl : LandsOn P f E g.image) :
    ∃ r : ℝ, 0 ≤ r ∧ 1 ≤ ((needleTips P).map singleCapacity).prod * r ^ 2 ∧
      r ^ g.J ≤ cos (π * gs.sum / 2) := by
  have hu : ball 0 1 \ E = slitDomain P := by
    ext z
    constructor
    · exact fun hz => ⟨hz.1, fun h => hz.2 (hn h)⟩
    · intro hz
      exact ⟨hz.1, fun h => hz.2 ((show z ∈ radialCuts P ∩ ball 0 1 by
        rw [← hb]; exact ⟨h, hz.1⟩).1)⟩
  have d : MixedDomain E := ⟨hcs, hz, hi, he, by
    rw [hu]; exact (m.radial.isPathConnected m.zero).isConnected.isPreconnected⟩
  obtain ⟨r, hr, hc, hcap⟩ :=
    haliste_capacity Endpoint.haliste g.pos g.t g.len g.len_nonneg g.disjoint hg g.total
  exact ⟨r, hr, hlo (mixed_transfer d hn hu m.diff m.bij m.fixed m.ne m.reflection hl
    (fun _ h => g.norm_eq_one h) hgi hr hcap), hc.le⟩

theorem BoundaryData.contradiction (h : ReducedCase P) (m : PolarMap (slitDomain P) f)
    (d : BoundaryData f h.admissible h.reciprocal) : False := by
  have hP := h.admissible
  have hr := h.reciprocal
  obtain ⟨u, hu, hlu, heu⟩ := chart_lower m d.b.firstChart d.b.measures_nonneg.1
    (inner_compact hP) (inner_zero hP) (fun _ => BoydClean.Reciprocal.inner_inv hP) (inner_nonempty hP hr)
    Set.subset_union_left (inner_inter_ball hP) (inner_lower hP hr h.not_even)
    d.inner_inv d.inner
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have hc := mul_nonneg hd.le (Real.log_nonneg (one_le_house hP))
  apply not_theoremTInequality (offCircleShare_pos hP).le (offCircleShare_le_one hP) hc h.small
  constructor
  · intro hs
    let a := d.b.secondChart hP hr hs
    obtain ⟨v, hv, hlv, hev⟩ := chart_lower m a d.b.measures_nonneg.2
      (outer_compact hP) (outer_zero hP) (fun _ => BoydClean.Reciprocal.outer_inv hP) (outer_nonempty hP hr)
      Set.subset_union_left (outer_inter_ball hP) (outer_lower hP hr h.not_even)
      (d.outer_inv hs) (d.outer hs)
    exact (d.b.toCutSystems hP hr d.b.firstChart.pos d.b.firstChart.count a.pos a.count
      hu hv d.mass (not_lt.mpr hlu) (not_lt.mpr hlv) heu hev).inequality hd id
  · intro hs
    exact (d.b.toCutSystem hP hr hs d.b.firstChart.pos d.b.firstChart.count hu d.mass
      (not_lt.mpr hlu) heu).inequality hd id

/-- Only boundary labels remain after applying the normalized slit map. -/
theorem reciprocal_of_boundary_data
    (labels : ∀ {P : ℤ[X]} (hP : Admissible P) (hr : Reciprocal P)
      {f : ℂ → ℂ}, PolarMap (slitDomain P) f → Nonempty (BoundaryData f hP hr)) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → BoydIneq plastic P := by
  intro P hP hr
  by_contra hb
  obtain ⟨Q, h, _⟩ := exists_reduced_counterexample hP hr hb
  obtain ⟨f, hf, hbij, h0, hd, hp, hc⟩ := exists_slit_map Q
  have m : PolarMap (slitDomain Q) f :=
    ⟨isOpen_slitDomain Q, zero_mem_slitDomain Q, fun _ hz => hz.1,
      slitDomain_star Q, fun _ hz => slitDomain_conj hz, hf, hbij, h0, hd, hp, hc⟩
  obtain ⟨d⟩ := labels h.admissible h.reciprocal m
  exact d.contradiction h m

end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.BoundaryData.contradiction

#print axioms BoydClean.Reciprocal.reciprocal_of_boundary_data
