import GodelMonodromy.BoydClean.Reciprocal.AlternativeTurns
import GodelMonodromy.BoydClean.Reciprocal.AlternativeSweep

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} (A : AngularLabels P)

def allTips (P : ℤ[X]) := circleTips P + needleTips P

theorem norm_tip {w : ℂ} (hw : w ∈ allTips P) : 1 ≤ ‖w‖ := by
  rcases Multiset.mem_add.mp hw with h | h
  · exact (norm_circleTip h).ge
  · exact (norm_needleTip h).le

def raw (w : ℂ) : GapEvent where
  tip := w
  left := if 1 < ‖w‖ ∧ A.right (angle w) - A.left (angle w) ≤ singleMeasure w then
    A.left (angle w) else A.right (angle w)
  right := A.right (angle w)
  ordered := by split; exact A.ordered _; exact le_rfl
  point := by intro h; simp [h]

theorem raw_lower (w : ℂ) : A.left (angle w) ≤ (A.raw w).left := by
  unfold raw
  dsimp
  split
  · exact le_rfl
  · exact A.ordered _

theorem raw_mass {w : ℂ} (hw : w ∈ allTips P) :
    (A.raw w).right - (A.raw w).left ≤ singleMeasure w := by
  unfold raw
  dsimp
  split
  · rename_i h; exact h.2
  · rw [sub_self]; exact singleMeasure_nonneg (norm_tip hw)

theorem raw_comparable (w v : ℂ) :
    GapEvent.precedes A.raw w v ∨ GapEvent.precedes A.raw v w := by
  have aux {a b : ℂ} (h : angle a < angle b) : GapEvent.precedes A.raw a b := by
    have hh : (A.raw a).right ≤ (A.raw b).left := (A.mono h).trans (A.raw_lower b)
    exact ⟨(A.raw a).ordered.trans hh, hh.trans (A.raw b).ordered⟩
  rcases lt_trichotomy (angle w) (angle v) with h | h | h
  · exact .inl (aux h)
  · have he : (A.raw w).right = (A.raw v).right := congrArg A.right h
    rcases le_total (A.raw w).left (A.raw v).left with hl | hl
    · exact .inl ⟨hl, he.le⟩
    · exact .inr ⟨hl, he.ge⟩
  · exact .inr (aux h)

def Vacant (u : ℝ) : Prop :=
  ∀ w ∈ allTips P, u ∉ Icc (A.left (angle w)) (A.right (angle w))

def count (u : ℝ) : ℕ :=
  ((circleTips P).filter (fun w => A.right (angle w) < u)).card

theorem raw_count (u : ℝ) :
    ((allTips P).filter (GapEvent.crosses A.raw u)).card = A.count u := by
  have h : (needleTips P).filter (GapEvent.crosses A.raw u) = 0 :=
    Multiset.filter_eq_nil.mpr fun w hw he => (norm_needleTip hw).ne' he.1
  rw [allTips, Multiset.filter_add, h, add_zero, count]
  congr 1
  apply Multiset.filter_congr
  intro w hw
  exact and_iff_right (norm_circleTip hw)

def SlitBound : Prop := ∀ t, A.left t < A.right t →
  ∃ w ∈ needleTips P, OnRay w t ∧ A.right t - A.left t ≤ singleMeasure w

theorem raw_vacant (hm : A.SlitBound) (u : ℝ) :
    (∀ w ∈ allTips P, u ∉ Icc (A.raw w).left (A.raw w).right) ↔ A.Vacant u := by
  constructor
  · intro h w hw he
    rcases (A.ordered (angle w)).eq_or_lt with hh | hh
    · apply h w hw
      exact ⟨(A.raw w).ordered.trans (hh ▸ he.1 : A.right (angle w) ≤ u), he.2⟩
    obtain ⟨v, hv, hr, hb⟩ := hm _ hh
    have hp := norm_needleTip hv
    have ha := angle_of_ray (norm_pos_iff.mp (one_pos.trans hp)) (angle_mem _) hr
    apply h v (Multiset.mem_add.mpr (.inr hv))
    simpa only [raw, ha, ite_eq_left (And.intro hp hb)] using he
  · intro h w hw he
    exact h w hw ⟨(A.raw_lower w).trans he.1, he.2⟩

/-- Cut the cyclic list immediately after the final tip of the half-open turn. -/
theorem layout (hP : Admissible P) (hr : Reciprocal P) (hm : A.SlitBound) :
    ∃ b : BoundaryPartition P,
      GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum ∧
      (∃ w ∈ allTips P, A.right (angle w) = b.start + 1) ∧
      (∀ w ∈ allTips P, A.right (angle w) ≤ b.start + 1) ∧
      ∀ c u, GapEvent.Free b.start b.events c u ↔ b.start < u ∧ u < b.start + 1 ∧
        A.Vacant u ∧ A.count u % 2 = c.toNat := by
  classical
  have hn : (allTips P).toFinset.Nonempty := by
    have hc : 0 < (allTips P).card := by
      rw [allTips, Multiset.card_add, circleTips, needleTips, card_tips, card_tips]
      have := card_circle_add hP hr
      have := hP.natDegree_pos
      omega
    obtain ⟨w, hw⟩ := Multiset.card_pos_iff_exists_mem.mp hc
    exact ⟨w, Multiset.mem_toFinset.mpr hw⟩
  obtain ⟨w, hw, hmax⟩ := Finset.exists_max_image (allTips P).toFinset
    (fun z => A.right (angle z)) hn
  let y := A.right (angle w)
  have hy : ∀ z ∈ allTips P, A.right (angle z) ≤ y :=
    fun z hz => hmax z (Multiset.mem_toFinset.mpr hz)
  obtain ⟨ws, he, ho⟩ := GapEvent.sorted _ (allTips P) A.raw_comparable
  have hmem (z : ℂ) : z ∈ ws ↔ z ∈ allTips P := by rw [← he, Multiset.mem_coe]
  have hw' := Multiset.mem_toFinset.mp hw
  obtain ⟨es, heo, hem, heb, hef⟩ := GapEvent.sweep A.raw (x := y-1) (y := y)
    (fun _ _ => rfl) (fun v hv => A.raw_mass ((hmem v).mp hv)) ho
    (fun v _ => by
      change A.right (angle w) - 1 ≤ A.right (angle v)
      linarith [(A.bounds _ (angle_mem w)).2.2, (A.bounds _ (angle_mem v)).1, A.ordered (angle v)])
    (fun v hv => hy _ ((hmem v).mp hv)) (.inr ⟨w, (hmem w).mpr hw', rfl⟩)
  let b : BoundaryPartition P := ⟨y-1, es, by simpa using heo, by rw [hem, he]; rfl⟩
  refine ⟨b, b.mass_le_of_event_le (fun e he _ => heb e he), ⟨w, hw', ?_⟩, ?_, ?_⟩
  · simp [b, y]
  · simpa only [b, sub_add_cancel] using hy
  intro c u
  change GapEvent.Free (y-1) es c u ↔ y-1 < u ∧ u < y-1+1 ∧ _
  rw [hef, sub_add_cancel, he, A.raw_count, ← A.raw_vacant hm]
  simp only [← hmem]

end
end BoydClean.Reciprocal.AngularLabels

#print axioms BoydClean.Reciprocal.AngularLabels.layout
