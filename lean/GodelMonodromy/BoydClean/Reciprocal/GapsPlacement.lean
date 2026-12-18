import GodelMonodromy.BoydClean.Reciprocal.GapsArcs
import GodelMonodromy.BoydClean.Reciprocal.ConformalFree

namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

/-- The gap starts are stored next to the retained widths, before closing up
the cyclic list. Each new gap is placed at the actual previous event's end. -/
structure Placed (x y : ℝ) (gs : List ℝ) where
  starts : Fin gs.length → ℝ
  lower : ∀ i, x ≤ starts i
  upper : ∀ i, starts i + gs.get i ≤ y
  sep : ∀ i j, i < j → starts i + gs.get i ≤ starts j

namespace Placed
variable {x y u : ℝ} {gs : List ℝ}

def nil (x y : ℝ) : Placed x y [] :=
  ⟨Fin.elim0, fun i => i.elim0, fun i => i.elim0, fun i => i.elim0⟩

def extend (p : Placed u y gs) (h : x ≤ u) : Placed x y gs :=
  ⟨p.starts, fun i => h.trans (p.lower i), p.upper, p.sep⟩

def cons (p : Placed u y gs) (h : x ≤ u) (hu : u ≤ y) {d : ℝ} (hd : x + d ≤ u) :
    Placed x y (d :: gs) where
  starts := Fin.cons x p.starts
  lower i := by
    cases i using Fin.cases with
    | zero => exact le_rfl
    | succ i => exact h.trans (p.lower i)
  upper i := by
    cases i using Fin.cases with
    | zero => exact hd.trans hu
    | succ i => exact p.upper i
  sep i j hij := by
    cases j using Fin.cases with
    | zero => exact False.elim (Nat.not_lt_zero i.val hij)
    | succ j =>
      cases i using Fin.cases with
      | zero => exact hd.trans (p.lower j)
      | succ i => exact p.sep i j (Fin.succ_lt_succ_iff.mp hij)

def Hole (p : Placed x y gs) (a : ℝ) : Prop :=
  ∃ i, p.starts i < a ∧ a < p.starts i + gs.get i

@[simp] theorem hole_extend (p : Placed u y gs) (h : x ≤ u) (a : ℝ) :
    (p.extend h).Hole a ↔ p.Hole a := Iff.rfl

@[simp] theorem hole_cons (p : Placed u y gs) (h : x ≤ u) (hu : u ≤ y) {d : ℝ}
    (hd : x + d ≤ u) (a : ℝ) : (p.cons h hu hd).Hole a ↔ (x < a ∧ a < x + d) ∨ p.Hole a := by
  constructor
  · rintro ⟨i, hi⟩
    cases i using Fin.cases with
    | zero => exact Or.inl hi
    | succ i => exact Or.inr ⟨i, hi⟩
  · rintro (ha | ⟨i, hi⟩)
    · exact ⟨0, ha⟩
    · exact ⟨i.succ, hi⟩

@[simp] theorem hole_nil (p : Placed x y []) (a : ℝ) : ¬p.Hole a := by
  rintro ⟨i, _⟩
  exact i.elim0

def prependWithHole (p : Placed u y (gs.filter (· != 0))) (h : x ≤ u) (hu : u ≤ y)
    {d : ℝ} (hd : x + d ≤ u) :
    {q : Placed x y ((d :: gs).filter (· != 0)) //
      ∀ a, q.Hole a ↔ (x < a ∧ a < x + d) ∨ p.Hole a} := by
  rw [List.filter_cons]
  by_cases he : (d != 0) = true
  · rw [if_pos he]
    exact ⟨p.cons h hu hd, fun _ => hole_cons _ _ _ _ _⟩
  · rw [if_neg he]
    have hz : d = 0 := by simpa using he
    refine ⟨p.extend h, fun a => ?_⟩
    rw [hole_extend, hz, add_zero, or_iff_right (fun ha => ha.1.not_ge ha.2.le)]

def prepend (p : Placed u y (gs.filter (· != 0))) (h : x ≤ u) (hu : u ≤ y)
    {d : ℝ} (hd : x + d ≤ u) : Placed x y ((d :: gs).filter (· != 0)) :=
  (p.prependWithHole h hu hd).1

@[simp] theorem hole_prepend (p : Placed u y (gs.filter (· != 0))) (h : x ≤ u) (hu : u ≤ y)
    {d : ℝ} (hd : x + d ≤ u) (a : ℝ) :
    (p.prepend h hu hd).Hole a ↔ (x < a ∧ a < x + d) ∨ p.Hole a :=
  (p.prependWithHole h hu hd).2 a

def retainWithHole (p : Placed x (x + 1) (gs.filter (· != 0))) :
    {q : Placed x (x + 1) (prune gs) // ∀ a, q.Hole a ↔ p.Hole a} := by
  unfold prune
  dsimp only
  by_cases h : gs.filter (· != 0) = []
  · rw [if_pos h]
    refine ⟨(nil x (x + 1)).cons le_rfl (by linarith) (by linarith), fun a => ?_⟩
    have hne : ¬p.Hole a := by
      rintro ⟨i, _⟩
      have := i.isLt
      simp [h] at this
    rw [hole_cons]
    simp [hne]
    <;> exact le_of_lt
  · rw [if_neg h]
    exact ⟨p, fun _ => Iff.rfl⟩

def retain (p : Placed x (x + 1) (gs.filter (· != 0))) : Placed x (x + 1) (prune gs) :=
  p.retainWithHole.1

@[simp] theorem hole_retain (p : Placed x (x + 1) (gs.filter (· != 0))) (a : ℝ) :
    p.retain.Hole a ↔ p.Hole a := p.retainWithHole.2 a

def chart (p : Placed x (x + 1) (prune gs)) (hne : 1 ≤ gs.length)
    (hn : ∀ t ∈ gs, 0 ≤ t) : GapChart gs := by
  have hp : 0 < (prune gs).length := by
    unfold prune
    dsimp only
    split
    · simp
    · rename_i h
      exact List.length_pos_iff.mpr h
  letI : NeZero (prune gs).length := ⟨hp.ne'⟩
  refine ⟨hne, hn, Fin.snoc p.starts (p.starts 0 + 1), ?_, ?_⟩
  · rw [Fin.snoc_last, Fin.snoc_apply_zero]
  intro i
  rw [Fin.snoc_castSucc]
  cases he : i.succ using Fin.lastCases with
  | last =>
    rw [Fin.snoc_last]
    exact (p.upper i).trans (add_le_add_left (p.lower 0) 1)
  | cast j =>
    rw [Fin.snoc_castSucc]
    exact p.sep i j (by
      have hv := congrArg Fin.val he
      simp only [Fin.val_succ, Fin.val_castSucc] at hv
      exact Nat.lt_of_succ_le hv.le)

end Placed

namespace GapEvent

def positionsWithHole {x y : ℝ} {es : List GapEvent} (h : Ordered x es y) :
    {p : Placed x y ((gaps x es).1.filter (· != 0)) × Placed x y ((gaps x es).2.filter (· != 0)) //
      ∀ a, (p.1.Hole a ↔ Free x es false a) ∧ (p.2.Hole a ↔ Free x es true a)} := by
  induction es generalizing x with
  | nil => exact ⟨⟨Placed.nil x y, Placed.nil x y⟩, by intro a; exact ⟨iff_false_intro (Placed.hole_nil _ _), iff_false_intro (Placed.hole_nil _ _)⟩⟩
  | cons e es ih =>
    have hl := h.1
    have hr := h.2
    have hu : e.right ≤ y := by
      have hh : ∀ {s : ℝ} {l : List GapEvent}, Ordered s l y → s ≤ y := by
        intro s l
        induction l generalizing s with
        | nil => intro he; exact le_of_eq he
        | cons a l ih' =>
          intro he
          exact (he.1.trans a.ordered).trans (ih' he.2)
      exact hh hr
    have hx := hl.trans e.ordered
    have hd : x + (e.left - x) ≤ e.right := by linarith [e.ordered]
    obtain ⟨⟨p, q⟩, hpq⟩ := ih hr
    rw [gaps]
    by_cases he : ‖e.tip‖ = 1
    · rw [if_pos he]
      refine ⟨⟨q.prepend hx hu hd, p.extend hx⟩, fun a => ?_⟩
      simp [Free, he, (hpq a).1, (hpq a).2]
    · rw [if_neg he]
      refine ⟨⟨p.prepend hx hu hd, q.extend hx⟩, fun a => ?_⟩
      simp [Free, he, (hpq a).1, (hpq a).2]

def positions {x y : ℝ} {es : List GapEvent} (h : Ordered x es y) :
    Placed x y ((gaps x es).1.filter (· != 0)) × Placed x y ((gaps x es).2.filter (· != 0)) :=
  (positionsWithHole h).1

theorem hole_positions {x y : ℝ} {es : List GapEvent} (h : Ordered x es y) (a : ℝ) :
    ((positions h).1.Hole a ↔ Free x es false a) ∧
    ((positions h).2.Hole a ↔ Free x es true a) := (positionsWithHole h).2 a

end GapEvent

namespace BoundaryPartition
variable {P : ℤ[X]} (b : BoundaryPartition P)

def firstChart : GapChart b.first :=
  (GapEvent.positions b.ordered).1.retain.chart b.first_pos b.ordered.gaps_nonneg.1

def secondChart (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P < 1) :
    GapChart b.second :=
  (GapEvent.positions b.ordered).2.retain.chart (b.second_pos hP hr hs) b.ordered.gaps_nonneg.2

end BoundaryPartition
end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.BoundaryPartition.firstChart
#print axioms BoydClean.Reciprocal.BoundaryPartition.secondChart
