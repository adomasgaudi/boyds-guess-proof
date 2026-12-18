import GodelMonodromy.BoydClean.Reciprocal.AlternativeVacant
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent
import GodelMonodromy.BoydClean.Reciprocal.GapsIntersection

namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

theorem cayley_turn (t : ℝ) : cayley (turn t) = cos (π*t) / sin (π*t) := by
  rw [← Real.cot_eq_cos_div_sin, cayley, ← Complex.ofReal_re (Real.cot _),
    Complex.ofReal_cot, Complex.cot_eq_exp_ratio]
  rw [show 2 * Complex.I * ((π*t : ℝ) : ℂ) = ((2 * π * t : ℝ) : ℂ) * Complex.I by
    push_cast; ring]
  change ((turn t + 1) / (turn t - 1) * Complex.I).re =
    ((turn t + 1) / (Complex.I * (1 - turn t))).re
  rw [← neg_sub (turn t) 1, mul_neg, div_neg, div_mul_eq_div_div_swap,
    div_eq_mul_inv _ Complex.I, show Complex.I⁻¹ = -Complex.I by
      exact inv_eq_of_mul_eq_one_right (by simp), mul_neg, neg_neg]

theorem angle_order {w z : ℂ} (hw : ArcPair.Valid w) (hz : ArcPair.Valid z) :
    angle w < angle z ↔ cayley z < cayley w := by
  have aux {a b : ℂ} (ha : ArcPair.Valid a) (hb : ArcPair.Valid b)
      (h : angle a < angle b) : cayley b < cayley a := by
    have hp (v : ℂ) (hv : ArcPair.Valid v) : 0 < π * angle v ∧ π * angle v < π :=
      ⟨mul_pos pi_pos (angle_pos hv), mul_lt_of_lt_one_right pi_pos (angle_mem _).2⟩
    have he (v : ℂ) (hv : ArcPair.Valid v) : cayley v = cos (π*angle v) / sin (π*angle v) := by
      rw [← cayley_turn, turn_angle hv.1]
    rw [he _ ha, he _ hb, div_lt_div_iff₀ (sin_pos_of_pos_of_lt_pi (hp _ hb).1 (hp _ hb).2)
      (sin_pos_of_pos_of_lt_pi (hp _ ha).1 (hp _ ha).2)]
    have hs := sin_pos_of_pos_of_lt_pi (sub_pos.mpr (mul_lt_mul_of_pos_left h pi_pos))
      (show π * angle b - π * angle a < π by linarith [(hp _ hb).2, (hp _ ha).1])
    rw [Real.sin_sub] at hs
    linarith
  refine ⟨aux hw hz, fun h => ?_⟩
  rcases lt_trichotomy (angle w) (angle z) with ht | ht | ht
  · exact ht
  · have hh := congrArg turn ht
    rw [turn_angle hw.1, turn_angle hz.1] at hh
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
    have h' := congrArg turn ht
    rw [turn_angle hz.1, turn_angle hv.1] at h'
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
#print axioms BoydClean.Reciprocal.AngularLabels.above_source


namespace BoydClean.Reciprocal.AngularLabels
open Polynomial Set Real
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} (A : AngularLabels P)

theorem missing_label (hP : Admissible P) {s v : ℝ} (hs : s ∈ Ico (0 : ℝ) 1)
    (hv : v ∈ Icc (A.left s) (A.right s)) {c : Bool} (h : A.Missing c (turn v)) :
    (∀ w ∈ allTips P, angle w ≠ s) ∧ sourceCount P s % 2 = c.toNat := by
  obtain ⟨u, hu, he, hu1, hu2, hc⟩ := h
  obtain ⟨k, hk⟩ := turn_eq.mp he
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
    (h : A.Missing c (turn v)) :
    (∀ z ∈ allTips P, angle z ≠ angle w) ∧ sourceCount P (angle w) % 2 = c.toNat := by
  have he : turn t = turn (angle w) := by
    apply mul_left_cancel₀ (show (‖w‖ : ℂ) ≠ 0 by exact_mod_cast norm_ne_zero_iff.mpr hw)
    exact ht.symm.trans (ray_angle w)
  obtain ⟨k, hk⟩ := turn_eq.mp he
  rw [hk, translate _ A.shiftL, translate _ A.shiftR] at hv
  apply A.missing_label hP (angle_mem w) (v := v-k)
  · exact ⟨by linarith [hv.1], by linarith [hv.2]⟩
  rw [show turn (v-k) = turn v from turn_eq.mpr ⟨-k, by push_cast; ring⟩]
  exact h

end
end BoydClean.Reciprocal.AngularLabels
#print axioms BoydClean.Reciprocal.AngularLabels.missing_ray
