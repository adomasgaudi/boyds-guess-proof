import GodelMonodromy.BoydClean.Reciprocal.RobinsonMoments
import GodelMonodromy.BoydClean.Reciprocal.GapsCompact

namespace BoydClean.Reciprocal
open Polynomial Metric Set
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]}

private theorem lower_of_pairs (hP : Admissible P) (hr : Reciprocal P)
    (hne : P.comp (-X) ≠ P) {E : Set ℂ} (hc : IsCompact E) (hz : 0 ∉ E)
    (pairs : CirclePairs P E) {r : ℝ}
    (hcap : CapacityLE ((fun z : ℂ => z + z⁻¹) '' (radialCuts P ∪ E)) r) : 1 ≤ r := by
  by_contra! h
  obtain ⟨p, hp, hn, hsmall⟩ := hcap 1 h
  obtain ⟨Q, R, hQ, hR, mq, mr, dq, dr, rq, rr, tq, tr, g, hg, hg2⟩ :=
    exists_integral_graeffe hP hr
  let c : CirclePairs P (radialCuts P ∪ E) :=
    ⟨pairs.n, pairs.a, pairs.b, pairs.u, pairs.phase,
      fun i _ hx => Or.inr (pairs.cuts i hx), pairs.endpoints⟩
  have ht : ∀ w ∈ needleTips P, pairCut w (conj w)⁻¹ 1 ⊆ radialCuts P ∪ E := by
    intro w hw
    rw [pairCut_radial (norm_needleTip hw)]
    exact fun _ h => Or.inl (mem_iUnion₂.mpr ⟨w, hw, h⟩)
  obtain ⟨pairing⟩ := pair_actual_tips mq mr tq tr (tips_split hP hr) c ht
  obtain ⟨F, hF, hsq⟩ := pairing.branch
  have rev : (Q * R).reverse = Q * R := by rw [reverse_mul_of_domain, rq, rr]
  have deg : (Q * R).natDegree = 2 * P.natDegree := by
    rw [natDegree_mul mq.ne_zero mr.ne_zero, dq, dr, two_mul]
  have h0 : (0 : ℂ) ∉ radialCuts P ∪ E := fun h => h.elim (radialCuts_zero P) hz
  obtain ⟨L, a, e, C, ρ, K, ha, he, ht', hC, hρ, hlt, hK, hz', hb, hL⟩ :=
    exists_contour_data rev deg hg2 hg ((radialCuts_compact P).union hc) h0 hF hsq hn
      (fun z hz => by simpa only [one_pow] using hsmall _ ⟨z, hz, rfl⟩)
  exact not_dimitrovSqrtRational hP hne ⟨Q, R, hQ, hR,
    square_of_contour_data hg2 hp hn ha he ht' hC hρ hlt hK hz' hb hL⟩

private theorem radial_meets_disk (hP : Admissible P) (hr : Reciprocal P) :
    (radialCuts P ∩ ball 0 1).Nonempty := by
  have ht : 0 < (needleTips P).card := by
    have h := mul_pos (offCircleShare_pos hP) (show (0 : ℝ) < P.natDegree by
      exact_mod_cast hP.natDegree_pos)
    rw [share_mul_degree hP hr] at h
    rw [needleTips, card_tips]
    exact_mod_cast h
  obtain ⟨w, hw⟩ := Multiset.card_pos_iff_exists_mem.mp ht
  have hn := norm_needleTip hw
  have hw' : w ∈ radialCuts P := mem_iUnion₂.mpr ⟨w, hw, 1, ⟨by
    exact inv_le_one_of_one_le₀ (one_le_pow₀ hn.le), le_rfl⟩, by simp⟩
  exact ⟨w⁻¹, radialCuts_inv hw', by simpa [mem_ball] using inv_lt_one_of_one_lt₀ hn⟩

theorem inner_compact (hP : Admissible P) : IsCompact
    (radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P))) :=
  (radialCuts_compact P).union (ArcPair.inner_compact hP)

theorem inner_zero (hP : Admissible P) : (0 : ℂ) ∉
    (radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P))) :=
  fun h => h.elim (radialCuts_zero P) (ArcPair.inner_zero hP)

theorem inner_inv (hP : Admissible P) {z : ℂ}
    (hz : z ∈ (radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P)))) :
    z⁻¹ ∈ (radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P))) := by
  rcases hz with h | h
  · exact Or.inl (radialCuts_inv h)
  · rw [Complex.inv_eq_conj (ArcPair.inner_norm hP h)]
    exact Or.inr (ArcPair.inner_symmetric hP h)

theorem inner_inter_ball (hP : Admissible P) :
    (radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P))) ∩ ball 0 1 =
      radialCuts P ∩ ball 0 1 := by
  ext z
  refine ⟨fun h => ⟨?_, h.2⟩, fun h => ⟨Or.inl h.1, h.2⟩⟩
  exact h.1.resolve_right fun he => (show ‖z‖ < 1 by simpa [mem_ball] using h.2).ne
    (ArcPair.inner_norm hP he)

theorem inner_nonempty (hP : Admissible P) (hr : Reciprocal P) :
    ((radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P))) ∩ ball 0 1).Nonempty := by
  rw [inner_inter_ball hP]
  exact radial_meets_disk hP hr

theorem inner_lower (hP : Admissible P) (hr : Reciprocal P)
    (hne : P.comp (-X) ≠ P) {r : ℝ}
    (hcap : CapacityLE ((fun z : ℂ => z + z⁻¹) ''
      (radialCuts P ∪ ArcPair.locus (ArcPair.inner (sortedTips P)))) r) : 1 ≤ r :=
  lower_of_pairs hP hr hne (ArcPair.inner_compact hP) (ArcPair.inner_zero hP)
    (ArcPair.innerPairs hP) hcap

theorem outer_compact (hP : Admissible P) : IsCompact
    (radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P))) :=
  (radialCuts_compact P).union (ArcPair.outer_compact hP)

theorem outer_zero (hP : Admissible P) : (0 : ℂ) ∉
    (radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P))) :=
  fun h => h.elim (radialCuts_zero P) (ArcPair.outer_zero hP)

theorem outer_inv (hP : Admissible P) {z : ℂ}
    (hz : z ∈ (radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P)))) :
    z⁻¹ ∈ (radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P))) := by
  rcases hz with h | h
  · exact Or.inl (radialCuts_inv h)
  · rw [Complex.inv_eq_conj (ArcPair.outer_norm hP h)]
    exact Or.inr (ArcPair.outer_symmetric hP h)

theorem outer_inter_ball (hP : Admissible P) :
    (radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P))) ∩ ball 0 1 =
      radialCuts P ∩ ball 0 1 := by
  ext z
  refine ⟨fun h => ⟨?_, h.2⟩, fun h => ⟨Or.inl h.1, h.2⟩⟩
  exact h.1.resolve_right fun he => (show ‖z‖ < 1 by simpa [mem_ball] using h.2).ne
    (ArcPair.outer_norm hP he)

theorem outer_nonempty (hP : Admissible P) (hr : Reciprocal P) :
    ((radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P))) ∩ ball 0 1).Nonempty := by
  rw [outer_inter_ball hP]
  exact radial_meets_disk hP hr

theorem outer_lower (hP : Admissible P) (hr : Reciprocal P)
    (hne : P.comp (-X) ≠ P) {r : ℝ}
    (hcap : CapacityLE ((fun z : ℂ => z + z⁻¹) ''
      (radialCuts P ∪ ArcPair.locus (ArcPair.outer (sortedTips P)))) r) : 1 ≤ r :=
  lower_of_pairs hP hr hne (ArcPair.outer_compact hP) (ArcPair.outer_zero hP)
    (ArcPair.outerPairs hP) hcap

#print axioms inner_lower
#print axioms outer_lower
#print axioms inner_nonempty
#print axioms outer_nonempty
end
end BoydClean.Reciprocal
