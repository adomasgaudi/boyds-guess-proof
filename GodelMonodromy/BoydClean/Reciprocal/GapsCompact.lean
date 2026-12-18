import GodelMonodromy.BoydClean.Reciprocal.GapsLocus

namespace BoydClean.Reciprocal
open Polynomial Set Metric
open scoped Topology
noncomputable section

theorem pairCut_closed (a b u : ℂ) : IsClosed (pairCut a b u) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  have hn : z ≠ b := fun he => hz (.inl he)
  have he : u * (z - a) / (z - b) ∈ Complex.slitPlane :=
    Classical.byContradiction fun h => hz (.inr h)
  have hc : ContinuousAt (fun w : ℂ => u * (w - a) / (w - b)) z := by
    fun_prop (disch := exact sub_ne_zero.mpr hn)
  have hu := hc.preimage_mem_nhds (Complex.isOpen_slitPlane.mem_nhds he)
  filter_upwards [hu, isOpen_compl_singleton.mem_nhds (show z ∈ ({b} : Set ℂ)ᶜ from hn)] with w hw hne
  exact fun h => h.elim hne (fun hf => hf hw)

namespace ArcPair

variable {P : ℤ[X]} {z : ℂ}

theorem locus_closed (ps : List ArcPair) : IsClosed (locus ps) := by
  induction ps with
  | nil => simp [locus]
  | cons p ps ih =>
    rw [locus_cons]
    exact (pairCut_closed _ _ _).union ih

theorem inner_norm (hP : Admissible P) (hz : z ∈ locus (inner (sortedTips P))) : ‖z‖ = 1 :=
  ((inner_mem _ (sortedTips_ordered P) (sorted_good hP)).mp hz).1.1

theorem outer_norm (hP : Admissible P) (hz : z ∈ locus (outer (sortedTips P))) : ‖z‖ = 1 := by
  have hs : Ordered (sortedTips P) := sortedTips_ordered P
  have hg := sorted_good hP
  cases h : sortedTips P with
  | nil => simp [h, outer, locus] at hz
  | cons x xs =>
    rw [h] at hz hs hg
    rcases (outer_mem hs hg).mp hz with he | ⟨hv, _⟩
    · rw [he, norm_one]
    · exact hv.1

theorem inner_compact (hP : Admissible P) : IsCompact (locus (inner (sortedTips P))) := by
  apply (isCompact_sphere (0 : ℂ) 1).of_isClosed_subset (locus_closed _)
  intro w hw
  rw [mem_sphere, dist_zero_right]
  exact inner_norm hP hw

theorem outer_compact (hP : Admissible P) : IsCompact (locus (outer (sortedTips P))) := by
  apply (isCompact_sphere (0 : ℂ) 1).of_isClosed_subset (locus_closed _)
  intro w hw
  rw [mem_sphere, dist_zero_right]
  exact outer_norm hP hw

theorem inner_zero (hP : Admissible P) : 0 ∉ locus (inner (sortedTips P)) :=
  by intro h; simpa using inner_norm hP h

theorem outer_zero (hP : Admissible P) : 0 ∉ locus (outer (sortedTips P)) :=
  by intro h; simpa using outer_norm hP h

end ArcPair
end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.ArcPair.inner_compact
#print axioms BoydClean.Reciprocal.ArcPair.outer_compact
#print axioms BoydClean.Reciprocal.ArcPair.inner_zero
#print axioms BoydClean.Reciprocal.ArcPair.outer_zero