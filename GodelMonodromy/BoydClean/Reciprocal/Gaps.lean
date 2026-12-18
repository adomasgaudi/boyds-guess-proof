import GodelMonodromy.BoydClean.Reciprocal.Needle

/-!
Read the boundary of the exterior disc with slits in cyclic order, starting at an
event and returning to it. An event ends a free interval. A circle tip switches
systems. A radial slit splits just the free interval in the current system.
Coincident events can be retained as zero-width intervals.
-/
namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

/-- Coordinates are fractions of one full turn in the boundary parametrization.
`left` and `right` delimit the two sides together of the slit at `tip`.
They agree for a switch point. -/
structure GapEvent where
  tip : ℂ
  left : ℝ
  right : ℝ
  ordered : left ≤ right
  point : ‖tip‖ = 1 → left = right

namespace GapEvent

def Ordered : ℝ → List GapEvent → ℝ → Prop
  | x, [], y => x = y
  | x, e :: es, y => x ≤ e.left ∧ Ordered e.right es y

def gaps : ℝ → List GapEvent → List ℝ × List ℝ
  | _, [] => ([], [])
  | x, e :: es =>
    let g := gaps e.right es
    if ‖e.tip‖ = 1 then ((e.left - x) :: g.2, g.1)
    else ((e.left - x) :: g.1, g.2)

def slitMass (es : List GapEvent) := (es.map fun e => e.right - e.left).sum

theorem slitMass_nonneg (es : List GapEvent) : 0 ≤ slitMass es := by
  induction es with
  | nil => simp [slitMass]
  | cons e es ih =>
    rw [slitMass, List.map_cons, List.sum_cons]
    exact add_nonneg (sub_nonneg.mpr e.ordered) ih

theorem measure_sum {x y : ℝ} {es : List GapEvent} (h : Ordered x es y) :
    (gaps x es).1.sum + (gaps x es).2.sum + slitMass es = y - x := by
  induction es generalizing x with
  | nil => change x = y at h; simp [h, gaps, slitMass]
  | cons e es ih =>
    obtain ⟨_, ho⟩ := h
    have H := ih ho
    unfold slitMass at *
    simp only [gaps, List.map_cons, List.sum_cons]
    split <;> simp only [List.sum_cons] <;> linarith

theorem measures_nonneg {x y : ℝ} {es : List GapEvent} (h : Ordered x es y) :
    0 ≤ (gaps x es).1.sum ∧ 0 ≤ (gaps x es).2.sum := by
  induction es generalizing x with
  | nil => simp [gaps]
  | cons e es ih =>
    obtain ⟨he, ho⟩ := h
    obtain ⟨ha, hb⟩ := ih ho
    simp only [gaps]
    split <;> simp only [List.sum_cons] <;> constructor <;> linarith

theorem count_sum (es : List GapEvent) (x : ℝ) :
    (gaps x es).1.length + (gaps x es).2.length = es.length := by
  induction es generalizing x with
  | nil => simp [gaps]
  | cons e es ih =>
    specialize ih e.right
    simp only [gaps]
    split <;> simp only [List.length_cons] <;> omega

def switches (es : List GapEvent) : ℕ :=
  (((es.map tip : List ℂ) : Multiset ℂ).filter (fun z => ‖z‖ = 1)).card

theorem count_first (es : List GapEvent) (x : ℝ) (h : 0 < es.length) :
    1 ≤ (gaps x es).1.length := by
  cases es with
  | nil => simp at h
  | cons e es => simp only [gaps]; split <;> simp

theorem count_second (es : List GapEvent) (x : ℝ) (h : 2 ≤ switches es) :
    1 ≤ (gaps x es).2.length := by
  induction es generalizing x with
  | nil => simp [switches] at h
  | cons e es ih =>
    have hs : switches es ≤ es.length := by
      unfold switches
      simpa using Multiset.card_le_card
        (Multiset.filter_le (fun z : ℂ => ‖z‖ = 1) (es.map tip : Multiset ℂ))
    by_cases he : ‖e.tip‖ = 1
    · have h' : 2 ≤ switches es + 1 := by simpa [switches, he] using h
      simpa [gaps, he] using count_first es e.right (by omega)
    · have h' : 2 ≤ switches es := by simpa [switches, he] using h
      simpa [gaps, he] using ih e.right h'

theorem no_switches (es : List GapEvent) (x : ℝ) (h : switches es = 0) :
    (gaps x es).2 = [] := by
  induction es generalizing x with
  | nil => rfl
  | cons e es ih =>
    by_cases he : ‖e.tip‖ = 1
    · simp [switches, he] at h
    · have h' : switches es = 0 := by simpa [switches, he] using h
      simpa [gaps, he] using ih e.right h'

end GapEvent

variable {P : ℤ[X]}

theorem mem_tips {s : Multiset ℂ} {z : ℂ} :
    z ∈ tips s ↔ (∃ w ∈ s, w ^ 2 = z) ∨ (∃ w ∈ s, w ^ 4 = z) := by
  simp only [tips, Multiset.mem_add, Multiset.mem_map]

theorem norm_circleTip {z : ℂ} (hz : z ∈ circleTips P) : ‖z‖ = 1 := by
  rcases mem_tips.mp hz with ⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩ <;>
    rw [norm_pow, (Multiset.mem_filter.mp hw).2, one_pow]

theorem norm_needleTip {z : ℂ} (hz : z ∈ needleTips P) : 1 < ‖z‖ := by
  rcases mem_tips.mp hz with ⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩ <;>
    rw [norm_pow] <;> exact one_lt_pow₀ (Multiset.mem_filter.mp hw).2 (by decide)

structure BoundaryPartition (P : ℤ[X]) where
  start : ℝ
  events : List GapEvent
  ordered : GapEvent.Ordered start events (start + 1)
  tips_eq : (events.map GapEvent.tip : Multiset ℂ) = circleTips P + needleTips P

namespace BoundaryPartition

variable (b : BoundaryPartition P)

def first := (GapEvent.gaps b.start b.events).1
def second := (GapEvent.gaps b.start b.events).2

theorem measure_sum : b.first.sum + b.second.sum + GapEvent.slitMass b.events = 1 := by
  simpa [first, second] using GapEvent.measure_sum b.ordered

theorem measures_nonneg : 0 ≤ b.first.sum ∧ 0 ≤ b.second.sum :=
  GapEvent.measures_nonneg b.ordered

theorem count (hP : Admissible P) (hr : Reciprocal P) :
    ((b.first.length + b.second.length : ℕ) : ℝ) = (2 - offCircleShare P) * P.natDegree := by
  rw [first, second, GapEvent.count_sum, ← total_tip_count hP hr, ← b.tips_eq]
  simp

theorem switches : GapEvent.switches b.events = 2 * (circleRoots P).card := by
  have hc : (circleTips P).filter (fun z => ‖z‖ = 1) = circleTips P :=
    Multiset.filter_eq_self.mpr fun _ => norm_circleTip
  have hn : (needleTips P).filter (fun z => ‖z‖ = 1) = 0 := by
    apply Multiset.filter_eq_nil.mpr
    exact fun _ hz => (norm_needleTip hz).ne'
  rw [GapEvent.switches, b.tips_eq, Multiset.filter_add, hc, hn, add_zero, circleTips, card_tips]

theorem first_pos : 1 ≤ b.first.length := by
  apply GapEvent.count_first
  have ho := b.ordered
  cases h : b.events with
  | nil => rw [h] at ho; simp [GapEvent.Ordered] at ho
  | cons => simp

theorem second_pos (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P < 1) :
    1 ≤ b.second.length := by
  apply GapEvent.count_second
  rw [b.switches]
  have hd : (0 : ℝ) < P.natDegree := by exact_mod_cast hP.natDegree_pos
  have ht := mul_lt_mul_of_pos_right hs hd
  rw [share_mul_degree hP hr, one_mul] at ht
  have ht' : 2 * (outsideRoots P).card < P.natDegree := by exact_mod_cast ht
  have := card_circle_add hP hr
  omega

theorem second_nil (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P = 1) :
    b.second = [] := by
  apply GapEvent.no_switches
  rw [b.switches]
  have ht := share_mul_degree hP hr
  rw [hs, one_mul] at ht
  have ht' : P.natDegree = 2 * (outsideRoots P).card := by exact_mod_cast ht
  have := card_circle_add hP hr
  omega

theorem single_count (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P = 1) :
    (b.first.length : ℝ) = P.natDegree := by
  have h := b.count hP hr
  rw [b.second_nil hP hr hs, hs] at h
  norm_num at h
  exact_mod_cast h

end BoundaryPartition

end

end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.BoundaryPartition.measure_sum
#print axioms BoydClean.Reciprocal.BoundaryPartition.count
#print axioms BoydClean.Reciprocal.BoundaryPartition.second_pos
#print axioms BoydClean.Reciprocal.BoundaryPartition.single_count