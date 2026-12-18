import GodelMonodromy.BoydClean.Reciprocal.AlternativeLayout

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} (A : AngularLabels P)

theorem circle_valid (hP : Admissible P) {w : ℂ} (hw : w ∈ circleTips P) :
    ArcPair.Valid w :=
  ⟨norm_circleTip hw, by simpa using circleTip_pow_ne_one hP hw (k := 1) one_pos⟩

theorem zero_symm : A.left 0 = -A.right 0 := by simpa using A.reflect 0

theorem vac_reflect {u : ℝ} (hu : 0 ≤ u) (hv : A.Vacant u) (hv' : A.Vacant (u-1)) :
    A.Vacant (1-u) ∧ A.Vacant (1-u-1) := by
  constructor
  · intro w hw he
    rcases (angle_mem w).1.eq_or_lt with h | h
    · apply hv' _ hw
      rw [← h, mem_Icc] at he ⊢
      constructor <;> linarith [A.zero_symm]
    have hc : conj w ∈ allTips P := by
      have hh : (allTips P).map (starRingEnd ℂ) = allTips P := by
        rw [allTips, Multiset.map_add, circleTips_conj, needleTips_conj]
      rw [← hh]
      exact Multiset.mem_map.mpr ⟨w, hw, rfl⟩
    apply hv _ hc
    rw [angle_reflect (norm_pos_iff.mp (one_pos.trans_le (norm_tip hw))) h,
      A.left_reflect, A.right_reflect, mem_Icc]
    constructor <;> linarith [he.1, he.2]
  · intro w hw he
    apply hv w hw
    rcases (angle_mem w).1.eq_or_lt with h | h
    · rw [← h, mem_Icc] at he ⊢
      constructor <;> linarith [A.zero_symm]
    have h' := A.mono h
    have he' : 1-u-1 = u := by linarith [he.1, A.zero_symm, A.ordered 0]
    rwa [he'] at he

theorem count_reflect (hP : Admissible P) {u : ℝ} (hv : A.Vacant u) :
    A.count (1-u) % 2 = A.count u % 2 := by
  have he : A.count (1-u) + A.count u = (circleTips P).card := by
    let p := fun w => A.right (angle w) < u
    have he' : A.count (1-u) = ((circleTips P).filter (fun w => ¬p w)).card := by
      unfold count
      conv_lhs => rw [← circleTips_conj, Multiset.filter_map, Multiset.card_map]
      congr 1
      apply Multiset.filter_congr
      intro w hw
      have ha := angle_pos (circle_valid hP hw)
      have hn : w ≠ 0 := norm_ne_zero_iff.mp (by rw [norm_circleTip hw]; exact one_ne_zero)
      have h := hv w (Multiset.mem_add.mpr (.inl hw))
      rw [mem_Icc] at h
      rw [Function.comp_apply, angle_reflect hn ha, A.right_reflect]
      unfold p
      constructor
      · intro hh h'
        linarith [A.ordered (angle w)]
      · intro hh
        have h' : u < A.left (angle w) := not_le.mp (fun he => h ⟨he, not_lt.mp hh⟩)
        linarith
    rw [he', count, add_comm, ← Multiset.card_add, Multiset.filter_add_not]
  rw [circleTips, card_tips] at he
  omega

def Missing (c : Bool) (z : ℂ) : Prop :=
  ∃ u ∈ Icc (0 : ℝ) 1, z = turn u ∧ A.Vacant u ∧ A.Vacant (u-1) ∧ A.count u % 2 = c.toNat

theorem missing_inv (hP : Admissible P) {z : ℂ} {c : Bool} (h : A.Missing c z) :
    A.Missing c z⁻¹ := by
  obtain ⟨u, hu, rfl, hv, hv', he⟩ := h
  obtain ⟨ha, hb⟩ := A.vac_reflect hu.1 hv hv'
  exact ⟨1-u, ⟨sub_nonneg.mpr hu.2, by linarith [hu.1]⟩, by
    rw [← turn_neg]; exact turn_eq.mpr ⟨-1, by push_cast; ring⟩,
    ha, hb, (A.count_reflect hP hv).trans he⟩

theorem count_low {u : ℝ} (h : u ≤ 0) : A.count u = 0 := by
  have he : (circleTips P).filter (fun w => A.right (angle w) < u) = 0 :=
    Multiset.filter_eq_nil.mpr fun w _ => not_lt.mpr (h.trans (A.bounds _ (angle_mem w)).2.1)
  rw [count, he, Multiset.card_zero]

theorem count_high {u : ℝ} (h : ∀ w ∈ allTips P, A.right (angle w) < u) :
    A.count u % 2 = 0 := by
  have he : (circleTips P).filter (fun w => A.right (angle w) < u) = circleTips P :=
    Multiset.filter_eq_self.mpr fun w hw => h w (Multiset.mem_add.mpr (.inl hw))
  rw [count, he, circleTips, card_tips]
  omega

theorem missing_iff {b : BoundaryPartition P}
    (he : ∃ w ∈ allTips P, A.right (angle w) = b.start + 1)
    (hy : ∀ w ∈ allTips P, A.right (angle w) ≤ b.start + 1)
    (hf : ∀ c u, GapEvent.Free b.start b.events c u ↔ b.start < u ∧ u < b.start + 1 ∧
        A.Vacant u ∧ A.count u % 2 = c.toNat) (c : Bool) (z : ℂ) :
    (∃ u, z = turn u ∧ GapEvent.Free b.start b.events c u) ↔ A.Missing c z := by
  obtain ⟨w, hw, he⟩ := he
  have h := A.bounds _ (angle_mem w)
  have hlo : 0 ≤ b.start + 1 := he ▸ h.2.1
  have hhi : b.start + 1 ≤ 1 := by linarith [h.2.2, A.zero_symm, A.ordered 0]
  have hbelow (u : ℝ) (hu : u < b.start) : A.Vacant u := by
    intro v _ hv
    linarith [hv.1, (A.bounds _ (angle_mem v)).1, h.2.2]
  constructor
  · rintro ⟨u, rfl, hu⟩
    obtain ⟨hl, hr, hv, hc⟩ := (hf c u).mp hu
    rcases le_or_gt 0 u with hz | hz
    · exact ⟨u, ⟨hz, hr.le.trans hhi⟩, rfl, hv, hbelow _ (by linarith), hc⟩
    have ha : ∀ v ∈ allTips P, A.right (angle v) < u+1 :=
      fun v hv => (hy v hv).trans_lt (by linarith)
    refine ⟨u+1, ⟨by linarith, by linarith⟩, turn_eq.mpr ⟨-1, by push_cast; ring⟩,
      (fun v hv he => (ha v hv).not_ge he.2), by simpa using hv, ?_⟩
    rw [A.count_low hz.le, Nat.zero_mod] at hc
    exact (A.count_high ha).trans hc
  · rintro ⟨u, hu, rfl, hv, hv', hc⟩
    rcases lt_trichotomy u (b.start+1) with hl | hl | hl
    · refine ⟨u, rfl, (hf c u).mpr ⟨?_, hl, hv, hc⟩⟩
      rcases (show b.start ≤ u by linarith [hu.1]).eq_or_lt with hh | hh
      · exfalso
        have hz : u = 0 := by linarith [hu.1]
        apply (A.vac_reflect hu.1 hv hv').1 w hw
        rw [show 1-u = A.right (angle w) by linarith]
        exact ⟨A.ordered _, le_rfl⟩
      · exact hh
    · exact (hv w hw (by rw [hl, ← he]; exact ⟨A.ordered _, le_rfl⟩)).elim
    have ha : ∀ v ∈ allTips P, A.right (angle v) < u := fun v hv => (hy v hv).trans_lt hl
    refine ⟨u-1, turn_eq.mpr ⟨1, by push_cast; ring⟩,
      (hf c _).mpr ⟨by linarith, ?_, hv', ?_⟩⟩
    · rcases (show u-1 ≤ b.start + 1 by linarith [hu.2]).eq_or_lt with hh | hh
      · exact (hv' w hw (by rw [hh, ← he]; exact ⟨A.ordered _, le_rfl⟩)).elim
      exact hh
    · rw [A.count_low (sub_nonpos.mpr hu.2), Nat.zero_mod]
      exact (A.count_high ha).symm.trans hc

end
end BoydClean.Reciprocal.AngularLabels
#print axioms BoydClean.Reciprocal.AngularLabels.missing_iff

#print axioms BoydClean.Reciprocal.AngularLabels.missing_inv
