import GodelMonodromy.BoydClean.Reciprocal.GapsOrdered

namespace BoydClean.Reciprocal.ArcPair
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} {a b z : ℂ}

def Valid (z : ℂ) := ‖z‖ = 1 ∧ z ≠ 1

theorem Valid.conjugate (h : Valid z) : Valid (conj z) := by
  refine ⟨by simpa using h.1, ?_⟩
  intro he
  exact h.2 (by simpa using congrArg (starRingEnd ℂ) he)

theorem normal_mem (ha : Valid a) (hb : Valid b) (hab : cayley a ≤ cayley b) :
    z ∈ cut ⟨a, b, false⟩ ↔ Valid z ∧ cayley a ≤ cayley z ∧ cayley z ≤ cayley b := by
  change z ∈ pairCut a b (arcPhase a b) ↔ _
  have hn : arcPhase a b ≠ 0 :=
    div_ne_zero (sub_ne_zero.mpr hb.2.symm) (sub_ne_zero.mpr ha.2.symm)
  have hp := arcPhase_relation ha.1 hb.1 ha.2
  have hu : arcPhase a b ∈ Complex.slitPlane := by
    by_cases h : a = b
    · subst b
      rw [arcPhase, div_self (sub_ne_zero.mpr ha.2.symm)]
      simp [Complex.mem_slitPlane_iff]
    exact phase_mem_slitPlane h hn hp
  have h1 : (1 : ℂ) ∉ pairCut a b (arcPhase a b) := by
    rintro (he | h)
    · exact hb.2 he.symm
    rw [arcPhase, div_mul_cancel₀ _ (sub_ne_zero.mpr ha.2.symm),
      div_self (sub_ne_zero.mpr hb.2.symm)] at h
    exact h (by simp [Complex.mem_slitPlane_iff])
  constructor
  · intro h
    have hz : Valid z := ⟨pairCut_circle hb.1 hu hp h, fun e => h1 (e ▸ h)⟩
    exact ⟨hz, (mem_arc_iff hz.1 hz.2 ha.1 ha.2 hb.1 hb.2 hab).mp h⟩
  · rintro ⟨hz, h⟩
    exact (mem_arc_iff hz.1 hz.2 ha.1 ha.2 hb.1 hb.2 hab).mpr h

theorem wrap_mem (ha : Valid a) (hp : 0 < cayley a) :
    z ∈ cut ⟨conj a, a, true⟩ ↔ z = 1 ∨ Valid z ∧ cayley a ≤ |cayley z| := by
  change z ∈ pairCut (conj a) a (-arcPhase (conj a) a) ↔ _
  have hc := ha.conjugate
  have hn : arcPhase (conj a) a ≠ 0 :=
    div_ne_zero (sub_ne_zero.mpr ha.2.symm) (sub_ne_zero.mpr hc.2.symm)
  have he := arcPhase_relation hc.1 ha.1 hc.2
  have hne : conj a ≠ a := by
    intro h
    have := cayley_conj a
    rw [h] at this
    linarith
  have hu := phase_mem_slitPlane hne (neg_ne_zero.mpr hn)
    (by rw [map_neg, neg_mul, neg_mul, he])
  by_cases h1 : z = 1
  · subst z
    refine iff_of_true (.inr ?_) (.inl rfl)
    rw [neg_mul, neg_div, arcPhase, div_mul_cancel₀ _ (sub_ne_zero.mpr hc.2.symm),
      div_self (sub_ne_zero.mpr ha.2.symm)]
    simp [Complex.mem_slitPlane_iff]
  rw [or_iff_right h1]
  have hi (hz : ‖z‖ = 1) : z ∈ pairCut (conj a) a (-arcPhase (conj a) a) ↔ cayley a ≤ |cayley z| := by
    rw [mem_wrapping_arc_iff hz h1 hc.1 hc.2 ha.1 ha.2 (by rw [cayley_conj]; linarith),
      cayley_conj, abs_eq_max_neg, le_max_iff]
    grind
  constructor
  · intro h
    have hz : ‖z‖ = 1 := pairCut_circle ha.1 hu (by rw [map_neg, neg_mul, neg_mul, he]) h
    exact ⟨⟨hz, h1⟩, (hi hz).mp h⟩
  · rintro ⟨hz, h⟩
    exact (hi hz.1).mpr h

def alternating : List ℂ → ℝ → Prop
  | [], _ => False
  | [x], t => t ≤ cayley x
  | x :: y :: xs, t => (cayley y ≤ t ∧ t ≤ cayley x) ∨ alternating xs t

theorem locus_cons (p : ArcPair) (ps : List ArcPair) :
    locus (p :: ps) = p.cut ∪ locus ps := by
  ext w
  simp [locus]

def Ordered (xs : List ℂ) := xs.Pairwise (fun a b => cayley b ≤ cayley a)
def Good (xs : List ℂ) := ∀ w ∈ xs, Valid w ∧ 0 < cayley w

theorem sorted_good (hP : Admissible P) : Good (sortedTips P) := by
  intro w hw
  have hm : w ∈ upperTips P := by rw [← sortedTips_eq]; exact Multiset.mem_coe.mpr hw
  obtain ⟨h, hp⟩ := Multiset.mem_filter.mp hm
  exact ⟨⟨norm_circleTip h, by simpa using circleTip_pow_ne_one hP h (k := 1) one_pos⟩, hp⟩

theorem inner_mem (xs : List ℂ) (hs : Ordered xs) (hg : Good xs) :
    z ∈ locus (inner xs) ↔ Valid z ∧ alternating xs |cayley z| := by
  induction xs using inner.induct with
  | case1 => simp [locus, inner, alternating]
  | case2 x =>
    obtain ⟨ha, hp⟩ := hg x (by simp)
    rw [inner, locus_cons, Set.mem_union, normal_mem ha.conjugate ha (by rw [cayley_conj]; linarith),
      cayley_conj, alternating, abs_le]
    simp [locus]
  | case3 x y xs ih =>
    obtain ⟨ha, hp⟩ := hg x (by simp)
    obtain ⟨hb, hq⟩ := hg y (by simp)
    obtain ⟨hxy, ht⟩ := List.pairwise_cons.mp hs
    have he := hxy y (by simp)
    rw [inner, locus_cons, locus_cons, Set.mem_union, Set.mem_union,
      normal_mem hb ha he, normal_mem ha.conjugate hb.conjugate (by
        rw [cayley_conj, cayley_conj]; exact neg_le_neg he),
      ih (List.pairwise_cons.mp ht).2 (fun w hw => hg w (by simp [hw])),
      cayley_conj, cayley_conj, alternating, abs_le, abs_eq_max_neg, le_max_iff]
    grind

theorem outer_mem {x : ℂ} {xs : List ℂ} (hs : Ordered (x :: xs)) (hg : Good (x :: xs)) :
    z ∈ locus (outer (x :: xs)) ↔ z = 1 ∨
      Valid z ∧ (cayley x ≤ |cayley z| ∨ alternating xs |cayley z|) := by
  obtain ⟨ha, hp⟩ := hg x (by simp)
  rw [outer, locus_cons, Set.mem_union, wrap_mem ha hp,
    inner_mem xs (List.pairwise_cons.mp hs).2 (fun w hw => hg w (by simp [hw]))]
  tauto

theorem alternating_cover {x : ℂ} {t : ℝ} (xs : List ℂ) (hx : t ≤ cayley x) :
    alternating (x :: xs) t ∨ alternating xs t := by
  induction xs generalizing x with
  | nil => exact .inl hx
  | cons y ys ih =>
    rw [alternating]
    rcases le_total (cayley y) t with h | h
    · exact .inl (.inl ⟨h, hx⟩)
    rcases ih h with h | h
    · exact .inr h
    · exact .inl (.inr h)

theorem union_locus {x : ℂ} {xs : List ℂ} (hs : Ordered (x :: xs)) (hg : Good (x :: xs)) :
    locus (inner (x :: xs)) ∪ locus (outer (x :: xs)) = {w : ℂ | ‖w‖ = 1} := by
  ext w
  rw [Set.mem_union, inner_mem _ hs hg, outer_mem hs hg, Set.mem_ofPred_eq]
  constructor
  · rintro (⟨h, _⟩ | he | ⟨h, _⟩)
    · exact h.1
    · rw [he, norm_one]
    · exact h.1
  intro hw
  by_cases h : w = 1
  · exact .inr (.inl h)
  have hv : Valid w := ⟨hw, h⟩
  rcases le_total (cayley x) |cayley w| with ht | ht
  · exact .inr (.inr ⟨hv, .inl ht⟩)
  rcases alternating_cover xs ht with h' | h'
  · exact .inl ⟨hv, h'⟩
  · exact .inr (.inr ⟨hv, .inr h'⟩)

theorem inner_symmetric (hP : Admissible P)
    (hz : z ∈ locus (inner (sortedTips P))) : conj z ∈ locus (inner (sortedTips P)) := by
  rw [inner_mem _ (sortedTips_ordered P) (sorted_good hP)] at hz ⊢
  rw [cayley_conj, abs_neg]
  exact ⟨hz.1.conjugate, hz.2⟩

theorem outer_symmetric (hP : Admissible P)
    (hz : z ∈ locus (outer (sortedTips P))) : conj z ∈ locus (outer (sortedTips P)) := by
  have hs : Ordered (sortedTips P) := sortedTips_ordered P
  have hg := sorted_good hP
  cases h : sortedTips P with
  | nil => simp [h, outer, locus] at hz
  | cons x xs =>
    rw [h] at hz hs hg
    rw [outer_mem hs hg] at hz ⊢
    rw [cayley_conj, abs_neg]
    rcases hz with he | ⟨hv, ha⟩
    · exact .inl (by simp [he])
    · exact .inr ⟨hv.conjugate, ha⟩

theorem union_sorted (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P < 1) :
    locus (inner (sortedTips P)) ∪ locus (outer (sortedTips P)) = {w : ℂ | ‖w‖ = 1} := by
  have ho : Ordered (sortedTips P) := sortedTips_ordered P
  have hg := sorted_good hP
  cases h : sortedTips P with
  | nil =>
    have he := sortedTips_split hP
    rw [h] at he
    have hc : 2 * (circleRoots P).card = 0 := by
      rw [← card_tips, ← show circleTips P = tips (circleRoots P) from rfl, he]
      simp
    have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
    have ht := mul_lt_mul_of_pos_right hs hd
    rw [share_mul_degree hP hr, one_mul] at ht
    have ht' : 2 * (outsideRoots P).card < P.natDegree := by exact_mod_cast ht
    have := card_circle_add hP hr
    omega
  | cons x xs =>
    rw [h] at ho hg
    exact union_locus ho hg

end
end BoydClean.Reciprocal.ArcPair

#print axioms BoydClean.Reciprocal.ArcPair.union_sorted
#print axioms BoydClean.Reciprocal.ArcPair.inner_symmetric
#print axioms BoydClean.Reciprocal.ArcPair.outer_symmetric