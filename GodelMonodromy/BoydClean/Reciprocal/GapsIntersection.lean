import GodelMonodromy.BoydClean.Reciprocal.GapsCompact

namespace BoydClean.Reciprocal.ArcPair
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} {a b z : ℂ} {t : ℝ} {xs : List ℂ}

private theorem alternating_witness (h : alternating xs t) : ∃ w ∈ xs, t ≤ cayley w := by
  induction xs using inner.induct with
  | case1 => exact False.elim h
  | case2 x => exact ⟨x, by simp, h⟩
  | case3 x y xs ih =>
    rcases h with ⟨_, hx⟩ | he
    · exact ⟨x, by simp, hx⟩
    obtain ⟨w, hw, hw'⟩ := ih he
    exact ⟨w, by simp [hw], hw'⟩

private theorem alternating_le (hs : Ordered (a :: xs)) (h : alternating (a :: xs) t) :
    t ≤ cayley a := by
  obtain ⟨w, hw, ht⟩ := alternating_witness h
  rcases List.mem_cons.mp hw with rfl | hw
  · exact ht
  exact ht.trans ((List.pairwise_cons.mp hs).1 _ hw)

theorem alternating_common (hs : Ordered (a :: xs))
    (h : alternating (a :: xs) t) (h' : alternating xs t) :
    ∃ w ∈ xs, t = cayley w := by
  induction xs generalizing a with
  | nil => exact False.elim h'
  | cons y ys ih =>
    have ho : Ordered (y :: ys) := (List.pairwise_cons.mp hs).2
    rcases h with ⟨hy, _⟩ | he
    · exact ⟨y, by simp, le_antisymm (alternating_le ho h') hy⟩
    obtain ⟨w, hw, ht⟩ := ih ho h' he
    exact ⟨w, by simp [hw], ht⟩

private theorem cayley_inj (ha : Valid a) (hb : Valid b) (h : cayley a = cayley b) : a = b := by
  have he := congrArg Complex.ofReal h
  rw [cayley_val ha.1 ha.2, cayley_val hb.1 hb.2] at he
  have h' := (div_eq_div_iff (sub_ne_zero.mpr ha.2) (sub_ne_zero.mpr hb.2)).mp
    (mul_right_cancel₀ Complex.I_ne_zero he)
  linear_combination -h' / 2

theorem endpoints_subset (ps : List ArcPair) {w : ℂ} (hw : w ∈ endpoints ps) :
    w ∈ locus ps := by
  rcases Multiset.mem_add.mp hw with h | h
  · obtain ⟨p, hp, rfl⟩ := List.mem_map.mp (Multiset.mem_coe.mp h)
    exact Set.mem_iUnion₂.mpr ⟨p, hp, .inr (by simp [Complex.mem_slitPlane_iff])⟩
  · obtain ⟨p, hp, rfl⟩ := List.mem_map.mp (Multiset.mem_coe.mp h)
    exact Set.mem_iUnion₂.mpr ⟨p, hp, .inl rfl⟩

/-- No open arc can be counted in both systems. Repeated switches do not
affect this equality; multiplicities are retained in the two pairings. -/
theorem inter_sorted (hP : Admissible P) :
    locus (inner (sortedTips P)) ∩ locus (outer (sortedTips P)) = {w | w ∈ circleTips P} := by
  ext w
  constructor
  · rintro ⟨hi, ho⟩
    have hs : Ordered (sortedTips P) := sortedTips_ordered P
    have hg := sorted_good hP
    change w ∈ circleTips P
    rw [sortedTips_split hP]
    cases h : sortedTips P with
    | nil => simp [h, inner, locus] at hi
    | cons x xs =>
      rw [h] at hi ho hs hg
      obtain ⟨hw, ht⟩ := (inner_mem _ hs hg).mp hi
      have hh : ∃ y ∈ x :: xs, |cayley w| = cayley y := by
        rcases (outer_mem hs hg).mp ho with he | ⟨_, hx | hx⟩
        · exact False.elim (hw.2 he)
        · exact ⟨x, by simp, le_antisymm (alternating_le hs ht) hx⟩
        obtain ⟨y, hy, ht'⟩ := alternating_common hs ht hx
        exact ⟨y, by simp [hy], ht'⟩
      obtain ⟨y, hy, he⟩ := hh
      have hv := (hg y hy).1
      rcases le_total 0 (cayley w) with hp | hp
      · rw [abs_of_nonneg hp] at he
        rw [cayley_inj hw hv he]
        exact Multiset.mem_add.mpr (.inl (Multiset.mem_coe.mpr hy))
      · rw [abs_of_nonpos hp] at he
        have hc : w = conj y := cayley_inj hw hv.conjugate (by rw [cayley_conj, ← he, neg_neg])
        exact Multiset.mem_add.mpr (.inr (Multiset.mem_coe.mpr
          (List.mem_map.mpr ⟨y, hy, hc.symm⟩)))
  · intro hw
    change w ∈ circleTips P at hw
    rw [sortedTips_split hP] at hw
    exact ⟨endpoints_subset _ (by rw [endpoints_inner]; exact hw),
      endpoints_subset _ (by rw [endpoints_outer]; exact hw)⟩

end
end BoydClean.Reciprocal.ArcPair

#print axioms BoydClean.Reciprocal.ArcPair.inter_sorted