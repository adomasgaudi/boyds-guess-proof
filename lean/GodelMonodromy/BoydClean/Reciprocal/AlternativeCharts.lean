import GodelMonodromy.BoydClean.Reciprocal.AlternativeParity
import GodelMonodromy.BoydClean.Reciprocal.ConformalComplement

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
noncomputable section

variable {P : ℤ[X]} {z : ℂ}

theorem inner_parity (hP : Admissible P) (hz : z ∈ ArcPair.locus (ArcPair.inner (sortedTips P)))
    (hn : z ∉ circleTips P) : sourceCount P (angle z) % 2 = 1 := by
  obtain ⟨hv, ha⟩ := (ArcPair.inner_mem _ (sortedTips_ordered P) (ArcPair.sorted_good hP)).mp hz
  obtain ⟨hc, he⟩ := above_source hP hv hn
  exact he.trans (above_odd (sortedTips_ordered P) hc ha)

theorem outer_parity (hP : Admissible P) (hz : z ∈ ArcPair.locus (ArcPair.outer (sortedTips P)))
    (hn : z ∉ circleTips P) : sourceCount P (angle z) % 2 = 0 := by
  by_cases hz1 : z = 1
  · have ha : angle z = 0 := by simp [hz1, angle]
    have he : (circleTips P).filter (fun w => angle w < 0) = 0 :=
      Multiset.filter_eq_nil.mpr fun w _ => not_lt.mpr (angle_mem w).1
    rw [sourceCount, ha, he, Multiset.card_zero, Nat.zero_mod]
  obtain ⟨hc, he⟩ := above_source hP ⟨ArcPair.outer_norm hP hz, hz1⟩ hn
  have hs : ArcPair.Ordered (sortedTips P) := sortedTips_ordered P
  have hg := ArcPair.sorted_good hP
  rw [he]
  cases h : sortedTips P with
  | nil => simp [above]
  | cons x xs =>
    rw [h] at hz hc hs hg
    rcases (ArcPair.outer_mem hs hg).mp hz with h' | ⟨_, hx | hx⟩
    · exact (hz1 h').elim
    · rw [above_zero hs hx, Nat.zero_mod]
    have hcn : ∀ w ∈ xs, |cayley z| ≠ cayley w := fun w hw => hc w (by simp [hw])
    have hh := above_odd (List.pairwise_cons.mp hs).2 hcn hx
    obtain ⟨v, hv, hl⟩ := alt_lt hcn hx
    rw [above_succ (hl.trans_le ((List.pairwise_cons.mp hs).1 _ hv))]
    omega

theorem radial_angle (hz : z ∈ radialCuts P) :
    ∃ w ∈ needleTips P, angle w = angle z := by
  obtain ⟨w, hw, t, ht, rfl⟩ := Set.mem_iUnion₂.mp hz
  have hp := one_pos.trans (norm_needleTip hw)
  have ht' : 0 < t := lt_of_lt_of_le (by positivity) ht.1
  refine ⟨w, hw, (angle_of_ray (mul_ne_zero (Complex.ofReal_ne_zero.mpr ht'.ne')
    (norm_pos_iff.mp hp)) (angle_mem _) ?_).symm⟩
  change (t : ℂ) * w = (‖(t : ℂ) * w‖ : ℂ) * turn (angle w)
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht', Complex.ofReal_mul,
    mul_assoc]
  exact congrArg ((t : ℂ) * ·) (ray_angle w)

variable (A : AngularLabels P)

theorem chart_spec (hP : Admissible P) {gs : List ℝ} (g : GapChart gs) (c : Bool)
    (E : Set ℂ) (h0 : 0 ∉ E)
    (hp : ∀ z ∈ E, z ∉ circleTips P → sourceCount P (angle z) % 2 ≠ c.toNat)
    (hmiss : ∀ z : ℂ, ‖z‖ = 1 → (z ∉ g.image ↔ A.Missing c z)) :
    (∀ z ∈ g.image, z⁻¹ ∈ g.image) ∧
    ∀ t, ∀ z ∈ radialCuts P ∪ E, OnRay z t → ∀ u ∈ Icc (A.left t) (A.right t),
      turn u ∈ g.image := by
  constructor
  · intro z hz
    by_contra hn
    have hu := g.norm_eq_one hz
    have hm := A.missing_inv hP ((hmiss z⁻¹ (by rw [norm_inv, hu, inv_one])).mp hn)
    rw [inv_inv] at hm
    exact (hmiss z hu).mpr hm hz
  intro t z hz ht u hu
  by_contra hn
  have hnz : z ≠ 0 := by
    rintro rfl
    exact hz.elim (radialCuts_zero P) h0
  obtain ⟨ha, he⟩ := A.missing_ray hP hnz ht hu ((hmiss _ (norm_turn _)).mp hn)
  rcases hz with hr | hs
  · obtain ⟨w, hw, h⟩ := radial_angle hr
    exact ha w (Multiset.mem_add.mpr (.inr hw)) h
  · exact hp z hs (fun h => ha z (Multiset.mem_add.mpr (.inl h)) rfl) he

/-- Both systems use the very same cyclic list, retaining coincident switches.
The selected image sets are stable under inversion, and contain every limiting
argument at all points of their respective cuts. -/
theorem charts (hP : Admissible P) (hr : Reciprocal P) (hm : A.SlitBound) :
    ∃ b : BoundaryPartition P,
      GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum ∧
      ((∀ z ∈ b.firstChart.image, z⁻¹ ∈ b.firstChart.image) ∧
        ∀ t, ∀ z ∈ radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P)), OnRay z t →
          ∀ u ∈ Icc (A.left t) (A.right t), turn u ∈ b.firstChart.image) ∧
      (∀ hs : offCircleShare P < 1,
        (∀ z ∈ (b.secondChart hP hr hs).image, z⁻¹ ∈ (b.secondChart hP hr hs).image) ∧
        ∀ t, ∀ z ∈ radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P)), OnRay z t →
          ∀ u ∈ Icc (A.left t) (A.right t), turn u ∈ (b.secondChart hP hr hs).image) := by
  obtain ⟨b, hb, he, hy, hf⟩ := A.layout hP hr hm
  refine ⟨b, hb, A.chart_spec hP b.firstChart false _ (ArcPair.inner_zero hP) ?_ ?_, ?_⟩
  · intro z hz hn
    rw [inner_parity hP hz hn]
    decide
  · intro z hz
    exact (b.notMem_firstChart hz).trans (A.missing_iff he hy hf false z)
  intro hs
  apply A.chart_spec hP _ true _ (ArcPair.outer_zero hP)
  · intro z hz hn
    rw [outer_parity hP hz hn]
    decide
  · intro z hz
    exact (b.notMem_secondChart hP hr hs hz).trans (A.missing_iff he hy hf true z)

end
end BoydClean.Reciprocal.AngularLabels
#check BoydClean.Reciprocal.AngularLabels.charts
#print axioms BoydClean.Reciprocal.AngularLabels.charts
