import GodelMonodromy.BoydClean.Reciprocal.Gaps
import GodelMonodromy.BoydClean.Reciprocal.Haliste
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Order.Fin.Basic

namespace BoydClean.Reciprocal
open Polynomial Real
noncomputable section

/-- Drop zero-width gaps when forming the closed arcs. If no gap survives,
one closed arc parametrizes the entire circle. -/
def prune (gs : List ℝ) : List ℝ :=
  let xs := gs.filter (· != 0)
  if xs = [] then [0] else xs

theorem prune_sum (gs : List ℝ) : (prune gs).sum = gs.sum := by
  have he : (gs.filter (· != 0)).sum = gs.sum := by
    induction gs with
    | nil => rfl
    | cons x xs ih =>
      by_cases h : x = 0 <;> simp [h, ih]
  unfold prune
  dsimp only
  split
  · rename_i h
    rw [h] at he
    simpa using he
  · exact he

theorem GapEvent.Ordered.gaps_nonneg {x y : ℝ} {es : List GapEvent} (h : GapEvent.Ordered x es y) :
    (∀ t ∈ (GapEvent.gaps x es).1, 0 ≤ t) ∧ (∀ t ∈ (GapEvent.gaps x es).2, 0 ≤ t) := by
  induction es generalizing x with
  | nil => simp [GapEvent.gaps]
  | cons e es ih =>
    obtain ⟨hl, hr⟩ := h
    obtain ⟨ha, hb⟩ := ih hr
    simp only [GapEvent.gaps]
    split <;> simp [sub_nonneg.mpr hl]
    · exact ⟨hb, ha⟩
    · exact ⟨ha, hb⟩

/-- Lift the starts of the retained gaps to one turn, in order. The last
entry repeats the first start one turn later. -/
structure GapChart (gs : List ℝ) where
  nonempty : 1 ≤ gs.length
  nonneg : ∀ t ∈ gs, 0 ≤ t
  start : Fin ((prune gs).length + 1) → ℝ
  span : start (Fin.last _) = start 0 + 1
  sep : ∀ i : Fin (prune gs).length, start i.castSucc + (prune gs).get i ≤ start i.succ

namespace GapChart

variable {gs : List ℝ} (g : GapChart gs)

abbrev J (_g : GapChart gs) := (prune gs).length

theorem pos : 1 ≤ g.J := by
  unfold J prune
  dsimp only
  split
  · simp
  · rename_i h
    exact List.length_pos_iff.mpr h

theorem count : g.J ≤ gs.length := by
  unfold J prune
  dsimp only
  split
  · exact g.nonempty
  · exact List.length_filter_le _ _

theorem width_pos (hn : 1 < g.J) (i : Fin g.J) : 0 < (prune gs).get i := by
  have hm := List.get_mem (prune gs) i
  have hw : ∀ x ∈ prune gs, 0 < x := by
    unfold J at hn
    unfold prune at hn ⊢
    dsimp only at hn ⊢
    split
    · rename_i he
      simp [he] at hn
    intro x hx
    obtain ⟨hx, hne⟩ := List.mem_filter.mp hx
    exact lt_of_le_of_ne (g.nonneg x hx) (Ne.symm (by simpa using hne))
  exact hw _ hm

def t (i : Fin g.J) : ℝ := 2 * π * (g.start i.castSucc + (prune gs).get i)
def len (i : Fin g.J) : ℝ := 2 * π * (g.start i.succ - g.start i.castSucc - (prune gs).get i)

theorem len_nonneg (i : Fin g.J) : 0 ≤ g.len i :=
  mul_nonneg (by positivity) (by have h := g.sep i; unfold J at *; linarith)

theorem total : ∑ i, g.len i = 2 * π * (1 - gs.sum) := by
  have he : (∑ i : Fin g.J, g.start i.succ) - (∑ i : Fin g.J, g.start i.castSucc) = 1 := by
    have h := (Fin.sum_univ_succ g.start).symm.trans (Fin.sum_univ_castSucc g.start)
    unfold J
    linarith [g.span]
  have hw : ∑ i : Fin g.J, (prune gs).get i = gs.sum := by
    rw [← List.sum_ofFn, List.ofFn_get, prune_sum]
  unfold len
  rw [← Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_sub_distrib, he, hw]

theorem arc_end (i : Fin g.J) : g.t i + g.len i = 2 * π * g.start i.succ := by
  unfold t len
  ring

private theorem disjoint_of_lt {i j : Fin g.J} (h : i < j) :
    Disjoint (arc (g.t i) (g.len i)) (arc (g.t j) (g.len j)) := by
  have hn : 1 < g.J := by omega
  have hm : Monotone g.start := Fin.monotone_iff_le_succ.mpr fun k =>
    (le_add_of_nonneg_right (g.width_pos hn k).le).trans (g.sep k)
  have hp := mul_pos two_pos pi_pos
  have ht (k : Fin g.J) : 2 * π * g.start k.castSucc < g.t k :=
    mul_lt_mul_of_pos_left (lt_add_of_pos_right _ (g.width_pos hn k)) hp
  apply Set.disjoint_left.mpr
  rintro z ⟨u, ⟨hu, hu'⟩, rfl⟩ ⟨v, ⟨hv, hv'⟩, he⟩
  rw [g.arc_end] at hu' hv'
  have huv : u < v := lt_of_le_of_lt (hu'.trans (mul_le_mul_of_nonneg_left
    (hm (show i.succ ≤ j.castSucc from h)) hp.le)) ((ht j).trans_le hv)
  have h0 := (mul_le_mul_of_nonneg_left (hm (Fin.zero_le i.castSucc)) hp.le).trans_lt
    ((ht i).trans_le hu)
  have h1 := hv'.trans (mul_le_mul_of_nonneg_left (hm (Fin.le_last j.succ)) hp.le)
  rw [g.span] at h1
  have heq : Circle.exp u = Circle.exp v := Subtype.ext he
  exact huv.ne (Circle.exp_injOn_Icc (a := u) (b := v) (by linarith)
    ⟨le_rfl, huv.le⟩ ⟨huv.le, le_rfl⟩ heq)

theorem disjoint : Pairwise (fun i j => Disjoint (arc (g.t i) (g.len i)) (arc (g.t j) (g.len j))) := by
  intro i j h
  rcases lt_or_gt_of_ne h with h | h
  · exact g.disjoint_of_lt h
  · exact (g.disjoint_of_lt h).symm

end GapChart
end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.GapChart.total
#print axioms BoydClean.Reciprocal.GapChart.disjoint
#print axioms BoydClean.Reciprocal.GapChart.count