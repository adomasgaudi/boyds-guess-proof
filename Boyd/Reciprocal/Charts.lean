import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent
import Boyd.Reciprocal.Arcs
import Boyd.Reciprocal.Landing

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

def angle (w : ℂ) : ℝ := Int.fract (Complex.arg w / (2 * π))

theorem angle_mem (w : ℂ) : angle w ∈ Ico (0 : ℝ) 1 :=
  ⟨Int.fract_nonneg _, Int.fract_lt_one _⟩

theorem rayPoint_eq {s t : ℝ} : rayPoint s = rayPoint t ↔ ∃ k : ℤ, s = t + k := by
  rw [rayPoint, rayPoint, Complex.exp_eq_exp_iff_exists_int]
  apply exists_congr
  intro k
  constructor
  · intro h
    apply mul_left_cancel₀ (show (2 * π : ℝ) ≠ 0 by positivity)
    apply Complex.ofReal_injective
    apply mul_right_cancel₀ Complex.I_ne_zero
    rw [h]
    push_cast
    ring
  · intro h
    rw [h]
    push_cast
    ring

theorem rayPoint_fract (t : ℝ) : rayPoint (Int.fract t) = rayPoint t :=
  rayPoint_eq.mpr ⟨-⌊t⌋, by rw [Int.cast_neg, ← sub_eq_add_neg]; rfl⟩

theorem rayPoint_inv (t : ℝ) : rayPoint (-t) = (rayPoint t)⁻¹ := by
  simp [rayPoint, Complex.exp_neg]

theorem rayPoint_reflect (t : ℝ) : rayPoint (1-t) = conj (rayPoint t) := by
  rw [sub_eq_neg_add, rayPoint_shift, rayPoint_neg]

theorem rayPoint_inj {s t : ℝ} (hs : s ∈ Ico (0 : ℝ) 1) (ht : t ∈ Ico (0 : ℝ) 1)
    (he : rayPoint s = rayPoint t) : s = t := by
  obtain ⟨k, hk⟩ := rayPoint_eq.mp he
  have h1 : (-1 : ℤ) < k := by exact_mod_cast (show (-1 : ℝ) < k by linarith [hs.1, ht.2])
  have h2 : k < 1 := by exact_mod_cast (show (k : ℝ) < 1 by linarith [hs.2, ht.1])
  rw [show k = 0 by omega, Int.cast_zero, add_zero] at hk
  exact hk

theorem ray_angle (w : ℂ) : OnRay w (angle w) := by
  change w = (‖w‖ : ℂ) * rayPoint (Int.fract _)
  rw [rayPoint_fract, rayPoint, mul_div_cancel₀ _ (show (2 * π : ℝ) ≠ 0 by positivity),
    Complex.norm_mul_exp_arg_mul_I]

theorem angle_of_ray {w : ℂ} {t : ℝ} (hw : w ≠ 0) (ht : t ∈ Ico (0 : ℝ) 1)
    (h : OnRay w t) : angle w = t := by
  apply rayPoint_inj (angle_mem _) ht
  apply mul_left_cancel₀ (show (‖w‖ : ℂ) ≠ 0 by exact_mod_cast norm_ne_zero_iff.mpr hw)
  exact (ray_angle w).symm.trans h

theorem rayPoint_angle {w : ℂ} (hw : ‖w‖ = 1) : rayPoint (angle w) = w := by
  have h : w = (‖w‖ : ℂ) * rayPoint (angle w) := ray_angle w
  simpa only [hw, Complex.ofReal_one, one_mul] using h.symm

theorem angle_reflect {w : ℂ} (hw : w ≠ 0) (ha : 0 < angle w) :
    angle (conj w) = 1 - angle w := by
  apply angle_of_ray (by simpa using hw)
    ⟨sub_nonneg.mpr (angle_mem w).2.le, by linarith⟩
  change conj w = (‖conj w‖ : ℂ) * rayPoint (1 - angle w)
  rw [rayPoint_reflect, Complex.norm_conj]
  simpa using congrArg (starRingEnd ℂ) (show w = (‖w‖ : ℂ) * rayPoint (angle w) from ray_angle w)

theorem angle_pos {w : ℂ} (hw : ArcPair.Valid w) : 0 < angle w := by
  refine lt_of_le_of_ne (angle_mem w).1 (fun h => hw.2 ?_)
  rw [← rayPoint_angle hw.1, ← h]
  simp [rayPoint]

variable {P : ℤ[X]} (A : AngularLabels P)

theorem right_reflect (t : ℝ) : A.right (1-t) = 1 - A.left t := by
  rw [show 1-t = -t+1 by ring, A.shiftR]
  have h := A.reflect (-t)
  rw [neg_neg] at h
  linarith

theorem left_reflect (t : ℝ) : A.left (1-t) = 1 - A.right t := by
  rw [show 1-t = -t+1 by ring, A.shiftL, A.reflect]; ring

theorem bounds (t : ℝ) (ht : t ∈ Ico (0 : ℝ) 1) :
    A.left 0 ≤ A.left t ∧ 0 ≤ A.right t ∧ A.right t ≤ A.left 0 + 1 := by
  have hz := A.reflect 0
  rw [neg_zero] at hz
  have hu := A.mono (show t < 0 + 1 by simpa using ht.2)
  rw [A.shiftL] at hu
  rcases ht.1.eq_or_lt with h | h
  · subst t; exact ⟨le_rfl, by linarith [A.ordered 0], hu⟩
  exact ⟨(A.ordered 0).trans (A.mono h),
    by linarith [A.ordered 0, A.mono h, A.ordered t], hu⟩

theorem translate (f : ℝ → ℝ) (hs : ∀ t, f (t+1) = f t + 1) (t : ℝ) (n : ℤ) :
    f (t+n) = f t + n := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    push_cast at ih ⊢
    rw [← add_assoc, hs, ih, add_assoc]
  | pred n ih =>
    push_cast
    have h := hs (t + ((-↑n : ℝ) - 1))
    rw [show t + ((-↑n : ℝ) - 1) + 1 = t + -↑n by ring] at h
    push_cast at ih
    linarith

end
end BoydClean.Reciprocal.AngularLabels

namespace BoydClean.Reciprocal
open Polynomial Set
noncomputable section

namespace GapEvent
variable (r : ℂ → GapEvent)

def precedes (w v : ℂ) : Prop :=
  (r w).left ≤ (r v).left ∧ (r w).right ≤ (r v).right

def crosses (u : ℝ) (w : ℂ) := ‖w‖ = 1 ∧ (r w).right < u

instance (u : ℝ) (w : ℂ) : Decidable (crosses r u w) := by unfold crosses; infer_instance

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
  ∃ u ∈ Icc (0 : ℝ) 1, z = rayPoint u ∧ A.Vacant u ∧ A.Vacant (u-1) ∧ A.count u % 2 = c.toNat

theorem missing_inv (hP : Admissible P) {z : ℂ} {c : Bool} (h : A.Missing c z) :
    A.Missing c z⁻¹ := by
  obtain ⟨u, hu, rfl, hv, hv', he⟩ := h
  obtain ⟨ha, hb⟩ := A.vac_reflect hu.1 hv hv'
  exact ⟨1-u, ⟨sub_nonneg.mpr hu.2, by linarith [hu.1]⟩, by
    rw [← rayPoint_inv]; exact rayPoint_eq.mpr ⟨-1, by push_cast; ring⟩,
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
    (∃ u, z = rayPoint u ∧ GapEvent.Free b.start b.events c u) ↔ A.Missing c z := by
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
    refine ⟨u+1, ⟨by linarith, by linarith⟩, rayPoint_eq.mpr ⟨-1, by push_cast; ring⟩,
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
    refine ⟨u-1, rayPoint_eq.mpr ⟨1, by push_cast; ring⟩,
      (hf c _).mpr ⟨by linarith, ?_, hv', ?_⟩⟩
    · rcases (show u-1 ≤ b.start + 1 by linarith [hu.2]).eq_or_lt with hh | hh
      · exact (hv' w hw (by rw [hh, ← he]; exact ⟨A.ordered _, le_rfl⟩)).elim
      exact hh
    · rw [A.count_low (sub_nonpos.mpr hu.2), Nat.zero_mod]
      exact (A.count_high ha).symm.trans hc

end
end BoydClean.Reciprocal.AngularLabels

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

theorem cayley_turn (t : ℝ) : cayley (rayPoint t) = cos (π*t) / sin (π*t) := by
  rw [← Real.cot_eq_cos_div_sin, cayley, ← Complex.ofReal_re (Real.cot _),
    Complex.ofReal_cot, Complex.cot_eq_exp_ratio]
  rw [show 2 * Complex.I * ((π*t : ℝ) : ℂ) = ((2 * π * t : ℝ) : ℂ) * Complex.I by
    push_cast; ring]
  change ((rayPoint t + 1) / (rayPoint t - 1) * Complex.I).re =
    ((rayPoint t + 1) / (Complex.I * (1 - rayPoint t))).re
  rw [← neg_sub (rayPoint t) 1, mul_neg, div_neg, div_mul_eq_div_div_swap,
    div_eq_mul_inv _ Complex.I, show Complex.I⁻¹ = -Complex.I by
      exact inv_eq_of_mul_eq_one_right (by simp), mul_neg, neg_neg]

theorem angle_order {w z : ℂ} (hw : ArcPair.Valid w) (hz : ArcPair.Valid z) :
    angle w < angle z ↔ cayley z < cayley w := by
  have aux {a b : ℂ} (ha : ArcPair.Valid a) (hb : ArcPair.Valid b)
      (h : angle a < angle b) : cayley b < cayley a := by
    have hp (v : ℂ) (hv : ArcPair.Valid v) : 0 < π * angle v ∧ π * angle v < π :=
      ⟨mul_pos pi_pos (angle_pos hv), mul_lt_of_lt_one_right pi_pos (angle_mem _).2⟩
    have he (v : ℂ) (hv : ArcPair.Valid v) : cayley v = cos (π*angle v) / sin (π*angle v) := by
      rw [← cayley_turn, rayPoint_angle hv.1]
    rw [he _ ha, he _ hb, div_lt_div_iff₀ (sin_pos_of_pos_of_lt_pi (hp _ hb).1 (hp _ hb).2)
      (sin_pos_of_pos_of_lt_pi (hp _ ha).1 (hp _ ha).2)]
    have hs := sin_pos_of_pos_of_lt_pi (sub_pos.mpr (mul_lt_mul_of_pos_left h pi_pos))
      (show π * angle b - π * angle a < π by linarith [(hp _ hb).2, (hp _ ha).1])
    rw [Real.sin_sub] at hs
    linarith
  refine ⟨aux hw hz, fun h => ?_⟩
  rcases lt_trichotomy (angle w) (angle z) with ht | ht | ht
  · exact ht
  · have hh := congrArg rayPoint ht
    rw [rayPoint_angle hw.1, rayPoint_angle hz.1] at hh
    exact (h.ne (congrArg cayley hh.symm)).elim
  · exact (h.not_ge (aux hz hw ht).le).elim

def above (xs : List ℂ) (t : ℝ) := ((xs : Multiset ℂ).filter (fun w => t < cayley w)).card

theorem above_zero {x : ℂ} {xs : List ℂ} {t : ℝ} (hs : ArcPair.Ordered (x :: xs))
    (h : cayley x ≤ t) : above (x :: xs) t = 0 := by
  unfold above
  rw [Multiset.filter_eq_nil.mpr, Multiset.card_zero]
  intro v hv
  rcases List.mem_cons.mp (Multiset.mem_coe.mp hv) with rfl | hv
  · exact not_lt.mpr h
  · exact not_lt.mpr (((List.pairwise_cons.mp hs).1 _ hv).trans h)

theorem above_succ {x : ℂ} {xs : List ℂ} {t : ℝ} (hx : t < cayley x) :
    above (x :: xs) t = above xs t + 1 := by
  rw [above, ← Multiset.cons_coe, Multiset.filter_cons_of_pos (p := fun w => t < cayley w) _ hx, Multiset.card_cons]
  rfl

theorem alt_lt {xs : List ℂ} {t : ℝ} (hn : ∀ w ∈ xs, t ≠ cayley w)
    (ha : ArcPair.alternating xs t) : ∃ w ∈ xs, t < cayley w := by
  induction xs using ArcPair.inner.induct with
  | case1 => exact (show False from ha).elim
  | case2 x => exact ⟨x, by simp, lt_of_le_of_ne ha (hn _ (by simp))⟩
  | case3 x y xs ih =>
    rcases ha with ⟨_, hx⟩ | he
    · exact ⟨x, by simp, lt_of_le_of_ne hx (hn _ (by simp))⟩
    obtain ⟨v, hv, hl⟩ := ih (fun w hw => hn w (by simp [hw])) he
    exact ⟨v, by simp [hv], hl⟩

theorem above_odd {xs : List ℂ} {t : ℝ} (hs : ArcPair.Ordered xs)
    (hn : ∀ w ∈ xs, t ≠ cayley w) (ha : ArcPair.alternating xs t) :
    above xs t % 2 = 1 := by
  induction xs using ArcPair.inner.induct with
  | case1 => exact (show False from ha).elim
  | case2 x =>
    rw [above_succ (lt_of_le_of_ne (show t ≤ cayley x from ha) (hn _ (by simp)))]
    simp [above]
  | case3 x y xs ih =>
    have hy : ArcPair.Ordered (y :: xs) := (List.pairwise_cons.mp hs).2
    have hx : t < cayley x := by
      obtain ⟨v, hv, ht⟩ := alt_lt hn ha
      rcases List.mem_cons.mp hv with rfl | hv
      · exact ht
      · exact ht.trans_le ((List.pairwise_cons.mp hs).1 _ hv)
    rw [above_succ hx]
    rcases le_or_gt (cayley y) t with h | h
    · rw [above_zero hy h]
    rw [above_succ h]
    rw [ArcPair.alternating] at ha
    have hh := ih (List.pairwise_cons.mp hy).2 (fun w hw => hn w (by simp [hw]))
      (ha.resolve_left (fun hn => h.not_ge hn.1))
    omega

variable {P : ℤ[X]} {z : ℂ}

def sourceCount (P : ℤ[X]) (t : ℝ) :=
  ((circleTips P).filter (fun w => angle w < t)).card

theorem above_source (hP : Admissible P) (hz : ArcPair.Valid z)
    (hn : z ∉ circleTips P) :
    (∀ v ∈ sortedTips P, |cayley z| ≠ cayley v) ∧
    sourceCount P (angle z) % 2 = above (sortedTips P) |cayley z| % 2 := by
  let xs := sortedTips P
  have hg : ArcPair.Good xs := ArcPair.sorted_good hP
  have he : circleTips P = (xs : Multiset ℂ) + (xs : Multiset ℂ).map (starRingEnd ℂ) := by
    rw [Multiset.map_coe]; exact sortedTips_split hP
  have hneq (w : ℂ) (hw : w ∈ circleTips P) : cayley z ≠ cayley w := by
    intro h
    have hv := circle_valid hP hw
    have ht : angle z = angle w := le_antisymm
      (not_lt.mp (fun h' => h.not_lt ((angle_order hv hz).mp h')))
      (not_lt.mp (fun h' => h.not_gt ((angle_order hz hv).mp h')))
    have h' := congrArg rayPoint ht
    rw [rayPoint_angle hz.1, rayPoint_angle hv.1] at h'
    exact hn (h' ▸ hw)
  have hc : ∀ v ∈ xs, |cayley z| ≠ cayley v := by
    intro v hv hh
    rcases le_total 0 (cayley z) with h | h
    · exact hneq v (by rw [he]; exact Multiset.mem_add.mpr (.inl (Multiset.mem_coe.mpr hv)))
        (by rwa [abs_of_nonneg h] at hh)
    · apply hneq (conj v) (by rw [he]; exact Multiset.mem_add.mpr (.inr (Multiset.mem_map.mpr ⟨v, Multiset.mem_coe.mpr hv, rfl⟩)))
      rw [abs_of_nonpos h] at hh
      rw [cayley_conj]; linarith
  refine ⟨hc, ?_⟩
  have he' : sourceCount P (angle z) =
      ((circleTips P).filter (fun w => cayley z < cayley w)).card := by
    unfold sourceCount
    congr 1
    exact Multiset.filter_congr (fun w hw => angle_order (circle_valid hP hw) hz)
  rw [he', he, Multiset.filter_add, Multiset.filter_map, Multiset.card_add, Multiset.card_map]
  change (_ + _) % 2 = above xs _ % 2
  rcases le_total 0 (cayley z) with h | h
  · rw [abs_of_nonneg h]
    have hn' : (xs : Multiset ℂ).filter ((fun w => cayley z < cayley w) ∘ (starRingEnd ℂ)) = 0 := by
      apply Multiset.filter_eq_nil.mpr
      intro v hv
      simp only [Function.comp_apply, cayley_conj]
      linarith [(hg v (Multiset.mem_coe.mp hv)).2]
    rw [hn', Multiset.card_zero, add_zero]
    rfl
  · have hm : (xs : Multiset ℂ).filter (fun w => cayley z < cayley w) = xs := by
      exact Multiset.filter_eq_self.mpr fun v hv => h.trans_lt (hg v (Multiset.mem_coe.mp hv)).2
    let p := fun w => |cayley z| < cayley w
    have hh : (xs : Multiset ℂ).filter ((fun w => cayley z < cayley w) ∘ (starRingEnd ℂ)) =
        (xs : Multiset ℂ).filter (fun w => ¬ p w) := by
      apply Multiset.filter_congr
      intro v hv
      have hh := hc v (Multiset.mem_coe.mp hv)
      simp only [Function.comp_apply, cayley_conj, p, abs_of_nonpos h] at hh ⊢
      grind
    rw [hm, hh]
    have hsum := congrArg Multiset.card (Multiset.filter_add_not p (xs : Multiset ℂ))
    rw [Multiset.card_add] at hsum
    change _ = ((xs : Multiset ℂ).filter p).card % 2
    omega

end
end BoydClean.Reciprocal.AngularLabels

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} (A : AngularLabels P)

theorem missing_label (hP : Admissible P) {s v : ℝ} (hs : s ∈ Ico (0 : ℝ) 1)
    (hv : v ∈ Icc (A.left s) (A.right s)) {c : Bool} (h : A.Missing c (rayPoint v)) :
    (∀ w ∈ allTips P, angle w ≠ s) ∧ sourceCount P s % 2 = c.toNat := by
  obtain ⟨u, hu, he, hu1, hu2, hc⟩ := h
  obtain ⟨k, hk⟩ := rayPoint_eq.mp he
  have ha := A.bounds s hs
  have hb := A.bounds 0 ⟨le_rfl, one_pos⟩
  have hl : -1 < v := by linarith [hv.1, ha.1, hb.2.2, A.zero_symm]
  have hr : v ≤ 1 := by linarith [hv.2, ha.2.2, hb.2.1, A.zero_symm]
  have hk1 : (-2 : ℤ) < k := by exact_mod_cast (show (-2 : ℝ) < k by linarith [hu.2])
  have hk2 : k < 2 := by exact_mod_cast (show (k : ℝ) < 2 by linarith [hu.1])
  have hd : v = u ∨ v = u - 1 ∨ (u = 0 ∧ v = 1) := by
    rcases (show k = 0 ∨ k = -1 ∨ k = 1 by omega) with rfl | rfl | rfl
    · left; simpa using hk
    · right; left; simpa [sub_eq_add_neg] using hk
    · push_cast at hk
      right; right; constructor <;> linarith [hu.1]
  have hnv : A.Vacant v := by
    rcases hd with h | h | ⟨h, h'⟩
    · exact h.symm ▸ hu1
    · rw [h]; exact hu2
    · rw [show v = 1 - u by linarith]
      exact (A.vac_reflect hu.1 hu1 hu2).1
  have hn : ∀ w ∈ allTips P, angle w ≠ s := fun w hw he => hnv w hw (by rw [he]; exact hv)
  have heq : A.left s = A.right s := by
    apply A.noJump
    intro w hw h
    exact hn w (Multiset.mem_add.mpr (.inr hw))
      (angle_of_ray (norm_pos_iff.mp (one_pos.trans (norm_needleTip hw))) hs h)
  have hz : 0 ≤ v := by linarith [ha.2.1, hv.1]
  have hcv : A.count v % 2 = c.toNat := by
    rcases hd with h | h | ⟨h, h'⟩
    · rwa [h]
    · rw [show v = 1-u by linarith [hu.2], A.count_reflect hP hu1, hc]
    · rw [show v = 1-u by linarith, A.count_reflect hP hu1, hc]
  refine ⟨hn, ?_⟩
  have hcount : sourceCount P s = A.count v := by
    unfold sourceCount count
    congr 1
    apply Multiset.filter_congr
    intro w hw
    have hh : w ∈ allTips P := Multiset.mem_add.mpr (.inl hw)
    constructor
    · intro h
      exact lt_of_le_of_ne ((A.mono h).trans hv.1)
        (fun he => hnv w hh (by rw [← he]; exact ⟨A.ordered _, le_rfl⟩))
    · intro h
      exact lt_of_not_ge (fun he => h.not_ge
        ((hv.2.trans (A.mono (lt_of_le_of_ne he (Ne.symm (hn w hh))))).trans (A.ordered _)))
  rwa [hcount]

theorem missing_ray (hP : Admissible P) {w : ℂ} (hw : w ≠ 0) {t v : ℝ}
    (ht : OnRay w t) (hv : v ∈ Icc (A.left t) (A.right t)) {c : Bool}
    (h : A.Missing c (rayPoint v)) :
    (∀ z ∈ allTips P, angle z ≠ angle w) ∧ sourceCount P (angle w) % 2 = c.toNat := by
  have he : rayPoint t = rayPoint (angle w) := by
    apply mul_left_cancel₀ (show (‖w‖ : ℂ) ≠ 0 by exact_mod_cast norm_ne_zero_iff.mpr hw)
    exact ht.symm.trans (ray_angle w)
  obtain ⟨k, hk⟩ := rayPoint_eq.mp he
  rw [hk, translate _ A.shiftL, translate _ A.shiftR] at hv
  apply A.missing_label hP (angle_mem w) (v := v-k)
  · exact ⟨by linarith [hv.1], by linarith [hv.2]⟩
  rw [show rayPoint (v-k) = rayPoint v from rayPoint_eq.mpr ⟨-k, by push_cast; ring⟩]
  exact h

end
end BoydClean.Reciprocal.AngularLabels

namespace BoydClean.Reciprocal
open Polynomial Real
noncomputable section

namespace Placed
variable {x y u : ℝ} {gs : List ℝ}

theorem hole_chart (p : Placed x (x + 1) (prune gs)) (hne : 1 ≤ gs.length)
    (hn : ∀ t ∈ gs, 0 ≤ t) (a : ℝ) :
    (∃ i : Fin (prune gs).length, (p.chart hne hn).start i.castSucc < a ∧
      a < (p.chart hne hn).start i.castSucc + (prune gs).get i) ↔ p.Hole a := by
  simp only [chart, Fin.snoc_castSucc, Hole]

end Placed

namespace GapChart

variable {gs : List ℝ} (g : GapChart gs)

private theorem prune_nonneg (hn : ∀ t ∈ gs, 0 ≤ t) : ∀ x ∈ prune gs, 0 ≤ x := by
  unfold prune
  dsimp only
  split
  · simp
  · exact fun x hx => hn x (List.mem_filter.mp hx).1

private theorem start_mono : Monotone g.start :=
  Fin.monotone_iff_le_succ.mpr fun i =>
    (le_add_of_nonneg_right (prune_nonneg g.nonneg _ (List.get_mem _ i))).trans (g.sep i)

private theorem lift_turn {z : ℂ} (hz : ‖z‖ = 1) (a : ℝ) :
    ∃ u : ℝ, a < u ∧ u ≤ a + 1 ∧ z = Complex.exp (((2 * π * u : ℝ) : ℂ) * Complex.I) := by
  have hp := mul_pos two_pos pi_pos
  obtain ⟨k, hk, _⟩ := existsUnique_sub_zsmul_mem_Ioc hp z.arg (2 * π * a)
  rw [zsmul_eq_mul] at hk
  let v := z.arg - k * (2 * π)
  refine ⟨v / (2 * π), (lt_div_iff₀ hp).mpr (by rw [mul_comm]; exact hk.1),
    (div_le_iff₀ hp).mpr (by rw [mul_comm, mul_add, mul_one]; exact hk.2), ?_⟩
  rw [mul_div_cancel₀ _ hp.ne']
  have he : z = Complex.exp (z.arg * Complex.I) := by
    simpa [hz] using (Complex.norm_mul_exp_arg_mul_I z).symm
  calc
    _ = _ := he
    _ = _ := by
      apply Complex.exp_eq_exp_iff_exists_int.mpr
      exact ⟨k, by unfold v; push_cast; ring⟩

private theorem covers {u : ℝ} (hu : g.start 0 < u) (hv : u ≤ g.start 0 + 1) :
    ∃ i : Fin g.J, g.start i.castSucc < u ∧ u ≤ g.start i.succ := by
  rw [← g.span] at hv
  suffices hh : ∀ j, u ≤ g.start j → ∃ i : Fin g.J, g.start i.castSucc < u ∧ u ≤ g.start i.succ
    from hh _ hv
  intro j
  induction j using Fin.induction with
  | zero => exact fun h => (hu.not_ge h).elim
  | succ i ih =>
    intro h
    rcases lt_or_ge (g.start i.castSucc) u with he | he
    · exact ⟨i, he, h⟩
    · exact ih he

theorem notMem_iff {z : ℂ} (hz : ‖z‖ = 1) :
    z ∉ g.image ↔ ∃ u : ℝ, z = rayPoint u ∧
      ∃ i : Fin (prune gs).length, g.start i.castSucc < u ∧ u < g.start i.castSucc + (prune gs).get i := by
  have hp := mul_pos two_pos pi_pos
  constructor
  · intro hn
    obtain ⟨u, hu, hv, he⟩ := lift_turn hz (g.start 0)
    obtain ⟨i, hi, hi'⟩ := g.covers hu hv
    refine ⟨u, he, i, hi, ?_⟩
    by_contra! h
    apply hn
    apply Set.mem_iUnion.mpr
    refine ⟨i, 2 * π * u, ⟨mul_le_mul_of_nonneg_left h hp.le, ?_⟩, he⟩
    rw [g.arc_end]
    exact mul_le_mul_of_nonneg_left hi' hp.le
  · rintro ⟨u, rfl, i, hl, hr⟩ hmem
    obtain ⟨j, v, ⟨hv, hv'⟩, he⟩ := Set.mem_iUnion.mp hmem
    rw [g.arc_end] at hv'
    have hm := g.start_mono
    have hu0 := (hm (Fin.zero_le i.castSucc)).trans_lt hl
    have hu1 := (hr.trans_le (g.sep i)).trans_le (hm (Fin.le_last i.succ))
    rw [g.span] at hu1
    have hv1 := hv'.trans (mul_le_mul_of_nonneg_left (hm (Fin.le_last j.succ)) hp.le)
    rw [g.span] at hv1
    have hw := prune_nonneg g.nonneg _ (List.get_mem _ j)
    unfold t at hv
    have hv0 := (mul_le_mul_of_nonneg_left
      ((hm (Fin.zero_le j.castSucc)).trans (le_add_of_nonneg_right hw)) hp.le).trans hv
    have heq : Circle.exp (2 * π * u) = Circle.exp v := Subtype.ext he
    have h0 := mul_lt_mul_of_pos_left hu0 hp
    have h1 := mul_lt_mul_of_pos_left hu1 hp
    have eq : 2 * π * u = v := by
      rcases le_total (2 * π * u) v with h | h
      · exact Circle.exp_injOn_Icc (a := 2 * π * u) (b := v) (by linarith)
          ⟨le_rfl, h⟩ ⟨h, le_rfl⟩ heq
      · exact Circle.exp_injOn_Icc (a := v) (b := 2 * π * u) (by linarith)
          ⟨h, le_rfl⟩ ⟨le_rfl, h⟩ heq
    rw [← eq] at hv hv'
    have hv2 := (mul_le_mul_iff_right₀ hp).mp hv
    have hv3 := (mul_le_mul_iff_right₀ hp).mp hv'
    rcases lt_trichotomy j i with h | h | h
    · exact hl.not_ge (hv3.trans (hm (show j.succ ≤ i.castSucc from h)))
    · subst j
      exact hr.not_ge hv2
    · exact hr.not_ge (((g.sep i).trans (hm (show i.succ ≤ j.castSucc from h))).trans
        ((le_add_of_nonneg_right hw).trans hv2))

end GapChart

namespace BoundaryPartition

variable {P : ℤ[X]} (b : BoundaryPartition P)

theorem notMem_firstChart {z : ℂ} (hz : ‖z‖ = 1) :
    z ∉ b.firstChart.image ↔ ∃ u : ℝ, z = rayPoint u ∧
      GapEvent.Free b.start b.events false u := by
  rw [GapChart.notMem_iff _ hz]
  apply exists_congr
  intro u
  apply and_congr_right
  intro _
  let p := (GapEvent.positions b.ordered).1
  exact (p.retain.hole_chart b.first_pos b.ordered.gaps_nonneg.1 u).trans
    ((p.hole_retain u).trans (GapEvent.hole_positions b.ordered u).1)

theorem notMem_secondChart (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P < 1)
    {z : ℂ} (hz : ‖z‖ = 1) :
    z ∉ (b.secondChart hP hr hs).image ↔ ∃ u : ℝ,
      z = rayPoint u ∧ GapEvent.Free b.start b.events true u := by
  rw [GapChart.notMem_iff _ hz]
  apply exists_congr
  intro u
  apply and_congr_right
  intro _
  let p := (GapEvent.positions b.ordered).2
  exact (p.retain.hole_chart (b.second_pos hP hr hs) b.ordered.gaps_nonneg.2 u).trans
    ((p.hole_retain u).trans (GapEvent.hole_positions b.ordered u).2)

end BoundaryPartition
end
end BoydClean.Reciprocal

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
  change (t : ℂ) * w = (‖(t : ℂ) * w‖ : ℂ) * rayPoint (angle w)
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
      rayPoint u ∈ g.image := by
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
  obtain ⟨ha, he⟩ := A.missing_ray hP hnz ht hu ((hmiss _ (rayPoint_norm _)).mp hn)
  rcases hz with hr | hs
  · obtain ⟨w, hw, h⟩ := radial_angle hr
    exact ha w (Multiset.mem_add.mpr (.inr hw)) h
  · exact hp z hs (fun h => ha z (Multiset.mem_add.mpr (.inl h)) rfl) he

theorem charts (hP : Admissible P) (hr : Reciprocal P) (hm : A.SlitBound) :
    ∃ b : BoundaryPartition P,
      GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum ∧
      ((∀ z ∈ b.firstChart.image, z⁻¹ ∈ b.firstChart.image) ∧
        ∀ t, ∀ z ∈ cutSet P false, OnRay z t →
          ∀ u ∈ Icc (A.left t) (A.right t), rayPoint u ∈ b.firstChart.image) ∧
      (∀ hs : offCircleShare P < 1,
        (∀ z ∈ (b.secondChart hP hr hs).image, z⁻¹ ∈ (b.secondChart hP hr hs).image) ∧
        ∀ t, ∀ z ∈ cutSet P true, OnRay z t →
          ∀ u ∈ Icc (A.left t) (A.right t), rayPoint u ∈ (b.secondChart hP hr hs).image) := by
  obtain ⟨b, hb, he, hy, hf⟩ := A.layout hP hr hm
  have h0 {c : Bool} : (0 : ℂ) ∉ ArcPair.locus (ArcPair.side c (sortedTips P)) :=
    fun h => by simpa using ArcPair.side_norm hP h
  refine ⟨b, hb, A.chart_spec hP b.firstChart false _ h0
    (fun z hz hn => by rw [inner_parity hP hz hn]; decide)
    fun z hz => (b.notMem_firstChart hz).trans (A.missing_iff he hy hf false z), fun hs => ?_⟩
  exact A.chart_spec hP _ true _ h0 (fun z hz hn => by rw [outer_parity hP hz hn]; decide)
    fun z hz => (b.notMem_secondChart hP hr hs hz).trans (A.missing_iff he hy hf true z)

end
end BoydClean.Reciprocal.AngularLabels
