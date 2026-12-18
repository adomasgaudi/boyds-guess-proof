import GodelMonodromy.BoydClean.Reciprocal.ConformalFree
import GodelMonodromy.BoydClean.Reciprocal.NeedleMeasure

namespace BoydClean.Reciprocal
open Polynomial Set
noncomputable section

namespace GapEvent
variable (r : ℂ → GapEvent)

def precedes (w v : ℂ) : Prop :=
  (r w).left ≤ (r v).left ∧ (r w).right ≤ (r v).right

def crosses (u : ℝ) (w : ℂ) := ‖w‖ = 1 ∧ (r w).right < u

instance (u : ℝ) (w : ℂ) : Decidable (crosses r u w) := by unfold crosses; infer_instance

/-- Sweep a sorted list. If several tips give the same slit,
only the part beyond the previous endpoint is counted. -/
theorem sweep {ws : List ℂ} {x y : ℝ}
    (ht : ∀ w ∈ ws, (r w).tip = w)
    (hm : ∀ w ∈ ws, (r w).right - (r w).left ≤ singleMeasure w)
    (ho : ws.Pairwise (precedes r))
    (hl : ∀ w ∈ ws, x ≤ (r w).right)
    (hu : ∀ w ∈ ws, (r w).right ≤ y)
    (he : x = y ∨ ∃ w ∈ ws, (r w).right = y) :
    ∃ es : List GapEvent, Ordered x es y ∧ es.map tip = ws ∧
      (∀ e ∈ es, e.right - e.left ≤ singleMeasure e.tip) ∧
      ∀ (b : Bool) (u : ℝ), Free x es b u ↔ x < u ∧ u < y ∧
        (∀ w ∈ ws, u ∉ Icc (r w).left (r w).right) ∧
        ((ws : Multiset ℂ).filter (crosses r u)).card % 2 = b.toNat := by
  induction ws generalizing x with
  | nil =>
    simp only [List.not_mem_nil, false_and, exists_false, or_false] at he
    subst y
    refine ⟨[], rfl, rfl, by simp, fun b u => ?_⟩
    rw [Free]
    exact iff_of_false id (fun h => h.1.not_ge h.2.1.le)
  | cons w ws ih =>
    obtain ⟨hs, ho⟩ := List.pairwise_cons.mp ho
    have hx := hl w (by simp)
    have hy := hu w (by simp)
    have he' : (r w).right = y ∨ ∃ v ∈ ws, (r v).right = y := by
      rcases he with he | ⟨v, hv, he⟩
      · exact .inl (le_antisymm hy (he ▸ hx))
      rcases List.mem_cons.mp hv with rfl | hv
      · exact .inl he
      · exact .inr ⟨v, hv, he⟩
    obtain ⟨es, heo, hem, heb, hef⟩ := ih (fun v hv => ht v (by simp [hv]))
      (fun v hv => hm v (by simp [hv])) ho (fun v hv => (hs v hv).2)
      (fun v hv => hu v (by simp [hv])) he'
    let e : GapEvent := ⟨w, max x (r w).left, (r w).right,
      max_le hx (r w).ordered, fun h => by
        rw [(r w).point (by rw [ht w (by simp)]; exact h), max_eq_right hx]⟩
    refine ⟨e :: es, ⟨le_max_left _ _, heo⟩, by simp [e, hem], ?_, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact (sub_le_sub_left (le_max_right x _) _).trans (hm w (by simp))
      · exact heb _ ha
    intro b u
    rw [Free]
    change (b = false ∧ x < u ∧ u < max x (r w).left) ∨
      Free (r w).right es (if ‖w‖ = 1 then !b else b) u ↔ _
    rw [hef, List.forall_mem_cons, ← Multiset.cons_coe]
    by_cases hr : (r w).right < u
    · have hnx : ¬u < max x (r w).left := not_lt.mpr ((max_le hx (r w).ordered).trans hr.le)
      have hno : u ∉ Icc (r w).left (r w).right := fun h => hr.not_ge h.2
      have hxu := hx.trans_lt hr
      simp only [hnx, and_false, false_or, hr, true_and, hno, hxu, not_false_eq_true]
      by_cases hw : ‖w‖ = 1
      · rw [Multiset.filter_cons_of_pos _ (show crosses r u w from ⟨hw, hr⟩),
          Multiset.card_cons, ite_eq_left hw]
        apply and_congr_right'
        apply and_congr_right'
        cases b <;> simp only [Bool.not_true, Bool.not_false, Bool.toNat_true,
          Bool.toNat_false] <;> omega
      · rw [Multiset.filter_cons_of_neg _ (show ¬crosses r u w from fun h => hw h.1), ite_eq_right hw]
    simp only [hr, false_and, or_false]
    have hzero : ((w ::ₘ (ws : Multiset ℂ)).filter (crosses r u)) = 0 := by
      apply Multiset.filter_eq_nil.mpr
      intro v hv h
      rcases Multiset.mem_cons.mp hv with rfl | hv
      · exact hr h.2
      · exact hr ((hs v (Multiset.mem_coe.mp hv)).2.trans_lt h.2)
    rw [hzero, Multiset.card_zero, Nat.zero_mod]
    have hb : 0 = b.toNat ↔ b = false := by cases b <;> simp
    rw [hb]
    constructor
    · rintro ⟨h, hx', hl'⟩
      have hu' := (lt_max_iff.mp hl').resolve_left (not_lt.mpr hx'.le)
      exact ⟨hx', (hu'.trans_le (r w).ordered).trans_le hy, ⟨fun h => hu'.not_ge h.1,
        fun v hv h => hu'.not_ge ((hs v hv).1.trans h.1)⟩, h⟩
    · rintro ⟨h, _, ⟨ha, _⟩, hb⟩
      exact ⟨hb, h, lt_max_iff.mpr (.inr (not_le.mp (fun h => ha ⟨h, le_of_not_gt hr⟩)))⟩

theorem sorted (s : Multiset ℂ) (hc : ∀ a b, precedes r a b ∨ precedes r b a) :
    ∃ ws : List ℂ, (ws : Multiset ℂ) = s ∧ ws.Pairwise (precedes r) := by
  classical
  let le := fun a b => decide (precedes r a b)
  refine ⟨s.toList.mergeSort le, ?_, ?_⟩
  · rw [Multiset.coe_eq_coe.mpr (List.mergeSort_perm _ _), Multiset.coe_toList]
  have ht : ∀ a b c, le a b → le b c → le a c := by
    simp only [le, decide_eq_true_eq]
    exact fun _ _ _ h k => ⟨h.1.trans k.1, h.2.trans k.2⟩
  have ht' : ∀ a b, (le a b || le b a) = true := by
    simpa only [le, Bool.or_eq_true, decide_eq_true_eq] using hc
  simpa only [le, decide_eq_true_eq] using List.pairwise_mergeSort ht ht' s.toList

end GapEvent
end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.GapEvent.sweep
