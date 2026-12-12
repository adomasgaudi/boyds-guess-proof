-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Config.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.PotCont

/-!
# Configurations, parametrised by gaps

A configuration of `n` points on the circle, together with one evaluation point in each arc, is
described by

* **gaps** `g k > 0` with `Σ g = 2π`, giving positions `x k = Σ_{l < k} g l`;
* **offsets** `0 < s k < g k`, giving tips `t k = x k + s k` in the arc between `x k` and the next
  position.

The ordering is then automatic, and the two facts the analysis needs — that distinct positions are
distinct points of the circle, and that a tip never sits on a position — both follow from the single
observation that all the numbers involved lie in `[0, 2π]`.
-/

open Real

namespace LeanEval.Config

variable {n : ℕ} {g : Fin n → ℝ}

/-- The position of the `k`-th point: the total of the gaps before it. -/
noncomputable def pos (g : Fin n → ℝ) (k : Fin n) : ℝ :=
  ∑ l ∈ Finset.univ.filter (fun l : Fin n => l < k), g l

lemma pos_nonneg (hg : ∀ k, 0 ≤ g k) (k : Fin n) : 0 ≤ pos g k :=
  Finset.sum_nonneg fun l _ => hg l

lemma pos_lt_pos (hg : ∀ k, 0 < g k) {j k : Fin n} (h : j < k) : pos g j < pos g k := by
  have hsub : Finset.univ.filter (fun l : Fin n => l < j)
      ⊂ Finset.univ.filter (fun l : Fin n => l < k) := by
    constructor
    · intro l hl
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢
      exact hl.trans h
    · intro hcon
      have : j ∈ Finset.univ.filter (fun l : Fin n => l < j) := by
        apply hcon
        simp [h]
      simp at this
  rw [pos, pos]
  exact Finset.sum_lt_sum_of_subset hsub.1 (by simp [h]) (by simp) (hg j)
    (fun l _ _ => (hg l).le)

/-- Every position, plus its own gap, is at most the full turn. -/
lemma pos_add_le (hg : ∀ k, 0 ≤ g k) (hsum : ∑ k, g k = 2 * π) (k : Fin n) :
    pos g k + g k ≤ 2 * π := by
  have hsub : Finset.univ.filter (fun l : Fin n => l < k) ⊆ Finset.univ.erase k := by
    intro l hl
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl
    exact Finset.mem_erase.2 ⟨ne_of_lt hl, Finset.mem_univ l⟩
  have h1 : pos g k ≤ ∑ l ∈ Finset.univ.erase k, g l := by
    rw [pos]
    exact Finset.sum_le_sum_of_subset_of_nonneg (f := g) hsub (fun l _ _ => hg l)
  have h2 : (∑ l ∈ Finset.univ.erase k, g l) + g k = 2 * π := by
    rw [← hsum, add_comm]
    exact Finset.add_sum_erase Finset.univ g (Finset.mem_univ k)
  linarith

/-- **A nonzero angle of size less than a full turn has nonzero half-angle sine.** -/
lemma sin_half_ne_zero {u : ℝ} (hu : u ≠ 0) (h1 : -(2 * π) < u) (h2 : u < 2 * π) :
    Real.sin (u / 2) ≠ 0 := by
  intro h
  have hlt : -π < u / 2 := by linarith
  have hgt : u / 2 < π := by linarith
  have := (Real.sin_eq_zero_iff_of_lt_of_lt hlt hgt).1 h
  exact hu (by linarith)

/-- The first position is the origin. -/
lemma pos_zero (h : 0 < n) : pos g ⟨0, h⟩ = 0 := by
  have : (Finset.univ.filter (fun l : Fin n => l < ⟨0, h⟩)) = ∅ := by
    ext l
    simp [Fin.lt_def]
  rw [pos, this, Finset.sum_empty]

/-- Consecutive positions differ by the gap. -/
lemma pos_succ {k : Fin n} (h : (k : ℕ) + 1 < n) :
    pos g ⟨(k : ℕ) + 1, h⟩ = pos g k + g k := by
  have hset : (Finset.univ.filter (fun l : Fin n => l < ⟨(k : ℕ) + 1, h⟩))
      = insert k (Finset.univ.filter (fun l : Fin n => l < k)) := by
    ext l
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Fin.lt_def]
    constructor
    · intro hl
      rcases Nat.lt_succ_iff_lt_or_eq.1 hl with h' | h'
      · exact Or.inr h'
      · exact Or.inl (Fin.ext h')
    · rintro (rfl | h')
      · omega
      · omega
  have hnot : k ∉ Finset.univ.filter (fun l : Fin n => l < k) := by simp
  rw [pos, hset, Finset.sum_insert hnot, pos, add_comm]

/-- The last arc closes the circle. -/
lemma pos_add_eq_two_pi (hsum : ∑ k, g k = 2 * π) {k : Fin n} (h : (k : ℕ) + 1 = n) :
    pos g k + g k = 2 * π := by
  have hset : insert k (Finset.univ.filter (fun l : Fin n => l < k)) = Finset.univ := by
    ext l
    simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_univ, true_and, iff_true,
      Fin.lt_def]
    have hl := l.isLt
    rcases eq_or_ne l k with rfl | hne
    · exact Or.inl rfl
    · refine Or.inr ?_
      have : (l : ℕ) ≠ (k : ℕ) := fun hc => hne (Fin.ext hc)
      omega
  have hnot : k ∉ Finset.univ.filter (fun l : Fin n => l < k) := by simp
  have := Finset.sum_insert (f := g) hnot
  rw [hset] at this
  rw [pos]
  linarith [hsum, this]

/-- A later position is past the whole of an earlier arc. -/
lemma pos_add_le_pos (hg : ∀ k, 0 ≤ g k) {k j : Fin n} (h : k < j) :
    pos g k + g k ≤ pos g j := by
  have hsub : insert k (Finset.univ.filter (fun l : Fin n => l < k))
      ⊆ Finset.univ.filter (fun l : Fin n => l < j) := by
    intro l hl
    rcases Finset.mem_insert.1 hl with rfl | hl'
    · simp [h]
    · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl' ⊢
      exact hl'.trans h
  have hnot : k ∉ Finset.univ.filter (fun l : Fin n => l < k) := by simp
  have h1 : ∑ l ∈ insert k (Finset.univ.filter (fun l : Fin n => l < k)), g l
      = g k + pos g k := by
    rw [Finset.sum_insert hnot, pos]
  have h2 : ∑ l ∈ insert k (Finset.univ.filter (fun l : Fin n => l < k)), g l ≤ pos g j := by
    rw [pos]
    exact Finset.sum_le_sum_of_subset_of_nonneg (f := g) hsub (fun l _ _ => hg l)
  rw [h1] at h2
  linarith

/-- Positions lie in `[0, 2π)`. -/
lemma pos_lt_two_pi (hg : ∀ k, 0 < g k) (hsum : ∑ k, g k = 2 * π) (k : Fin n) :
    pos g k < 2 * π := by
  have := pos_add_le (fun l => (hg l).le) hsum k
  linarith [hg k]

/-- The tip of the `k`-th arc. -/
noncomputable def tip (g s : Fin n → ℝ) (k : Fin n) : ℝ := pos g k + s k

variable {s : Fin n → ℝ}

lemma pos_lt_tip (hs : ∀ k, 0 < s k) (k : Fin n) : pos g k < tip g s k := by
  have := hs k; simp [tip]; linarith

lemma tip_lt_next (hs' : ∀ k, s k < g k) (k : Fin n) : tip g s k < pos g k + g k := by
  have := hs' k; simp [tip]; linarith

lemma tip_pos (hg : ∀ k, 0 < g k) (hs : ∀ k, 0 < s k) (k : Fin n) : 0 < tip g s k :=
  lt_of_le_of_lt (pos_nonneg (fun l => (hg l).le) k) (pos_lt_tip hs k)

lemma tip_lt_two_pi (hg : ∀ k, 0 < g k) (hsum : ∑ k, g k = 2 * π) (hs' : ∀ k, s k < g k)
    (k : Fin n) : tip g s k < 2 * π :=
  lt_of_lt_of_le (tip_lt_next hs' k) (pos_add_le (fun l => (hg l).le) hsum k)

/-- **A point strictly inside an arc is never a position**, as points of the circle. -/
theorem sin_inner_sub_pos_ne_zero (hg : ∀ k, 0 < g k) (hsum : ∑ k, g k = 2 * π)
    {k : Fin n} {u : ℝ} (hu0 : 0 < u) (hu : u < g k) (j : Fin n) :
    Real.sin ((pos g k + u - pos g j) / 2) ≠ 0 := by
  have hpk := pos_nonneg (fun l => (hg l).le) k
  have hpk2 := pos_add_le (fun l => (hg l).le) hsum k
  have hpj := pos_nonneg (fun l => (hg l).le) j
  have hpj2 := pos_lt_two_pi hg hsum j
  refine sin_half_ne_zero ?_ (by linarith) (by linarith)
  rcases lt_trichotomy j k with hjk | rfl | hjk
  · have : pos g j < pos g k := pos_lt_pos hg hjk
    linarith
  · linarith
  · have h1 : pos g k + g k ≤ pos g j := pos_add_le_pos (fun l => (hg l).le) hjk
    linarith

/-- **A tip is never a position**, as points of the circle. -/
theorem sin_tip_sub_pos_ne_zero (hg : ∀ k, 0 < g k) (hsum : ∑ k, g k = 2 * π)
    (hs : ∀ k, 0 < s k) (hs' : ∀ k, s k < g k) (k j : Fin n) :
    Real.sin ((tip g s k - pos g j) / 2) ≠ 0 :=
  sin_inner_sub_pos_ne_zero hg hsum (hs k) (hs' k) j

/-- **Distinct tips are distinct points of the circle.** -/
theorem sin_tip_sub_tip_ne_zero (hg : ∀ k, 0 < g k) (hsum : ∑ k, g k = 2 * π)
    (hs : ∀ k, 0 < s k) (hs' : ∀ k, s k < g k) {j k : Fin n} (h : j ≠ k) :
    Real.sin ((tip g s j - tip g s k) / 2) ≠ 0 := by
  have hj := tip_pos hg hs j
  have hk := tip_pos hg hs k
  have hj2 := tip_lt_two_pi hg hsum hs' j
  have hk2 := tip_lt_two_pi hg hsum hs' k
  refine sin_half_ne_zero ?_ (by linarith) (by linarith)
  rcases lt_or_gt_of_ne h with hlt | hlt
  · have h1 : pos g j + g j ≤ pos g k := pos_add_le_pos (fun l => (hg l).le) hlt
    have h2 := tip_lt_next (g := g) (s := s) hs' j
    have h3 := pos_lt_tip (g := g) (s := s) hs k
    linarith
  · have h1 : pos g k + g k ≤ pos g j := pos_add_le_pos (fun l => (hg l).le) hlt
    have h2 := tip_lt_next (g := g) (s := s) hs' k
    have h3 := pos_lt_tip (g := g) (s := s) hs j
    linarith

/-- **Distinct positions are distinct points of the circle.** -/
theorem sin_pos_sub_pos_ne_zero (hg : ∀ k, 0 < g k) (hsum : ∑ k, g k = 2 * π)
    {j k : Fin n} (h : j ≠ k) :
    Real.sin ((pos g j - pos g k) / 2) ≠ 0 := by
  have hj := pos_nonneg (fun l => (hg l).le) j
  have hk := pos_nonneg (fun l => (hg l).le) k
  have hj2 := pos_lt_two_pi hg hsum j
  have hk2 := pos_lt_two_pi hg hsum k
  refine sin_half_ne_zero ?_ (by linarith) (by linarith)
  rcases lt_or_gt_of_ne h with hlt | hlt
  · have := pos_lt_pos hg hlt; linarith
  · have := pos_lt_pos hg hlt; linarith

/-- **The arcs cover the circle**: every angle in `[0, 2π)` lies in one of them. -/
theorem exists_arc (hg : ∀ k, 0 < g k) (hsum : ∑ k, g k = 2 * π) (hz : 0 < n)
    {t : ℝ} (ht0 : 0 ≤ t) (ht : t < 2 * π) :
    ∃ k : Fin n, pos g k ≤ t ∧ t < pos g k + g k := by
  classical
  set S : Finset (Fin n) := Finset.univ.filter (fun k => pos g k ≤ t) with hS
  have hmem : (⟨0, hz⟩ : Fin n) ∈ S := by
    simp only [hS, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [pos_zero hz]
    exact ht0
  have hSne : S.Nonempty := ⟨⟨0, hz⟩, hmem⟩
  refine ⟨S.max' hSne, ?_, ?_⟩
  · have := S.max'_mem hSne
    simp only [hS, Finset.mem_filter] at this
    exact this.2
  · set k := S.max' hSne with hk
    rcases lt_or_ge ((k : ℕ) + 1) n with hnext | hnext
    · have hnotmem : (⟨(k : ℕ) + 1, hnext⟩ : Fin n) ∉ S := by
        intro hcon
        have := S.le_max' _ hcon
        simp [Fin.le_def, hk] at this
      simp only [hS, Finset.mem_filter, Finset.mem_univ, true_and, not_le] at hnotmem
      rw [← pos_succ hnext]
      exact hnotmem
    · have hlast : (k : ℕ) + 1 = n := le_antisymm k.isLt hnext
      rw [pos_add_eq_two_pi hsum hlast]
      exact ht

end LeanEval.Config
