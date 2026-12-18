import GodelMonodromy.BoydClean.Reciprocal.GapsCayley
import GodelMonodromy.BoydClean.Reciprocal.NeedlePairs
import GodelMonodromy.BoydClean.Reciprocal.Basic
import Mathlib.Data.List.Sort

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} {a b z : ℂ}

theorem cayley_nonzero (hP : Admissible P) (hz : z ∈ circleTips P) : cayley z ≠ 0 := by
  have hn : z ≠ 1 := by simpa using circleTip_pow_ne_one hP hz (k := 1) one_pos
  intro he
  have h := cayley_val (norm_circleTip hz) hn
  rw [he, Complex.ofReal_zero] at h
  have he' := (div_eq_zero_iff.mp ((mul_eq_zero.mp h.symm).resolve_right
    Complex.I_ne_zero)).resolve_right (sub_ne_zero.mpr hn)
  have hz' : z = -1 := eq_neg_of_add_eq_zero_left he'
  exact circleTip_im_ne_zero hP hz (by rw [hz']; simp)

def upperTips (P : ℤ[X]) := (circleTips P).filter (fun z => 0 < cayley z)

theorem upperTips_split (hP : Admissible P) :
    circleTips P = upperTips P + (upperTips P).map (starRingEnd ℂ) := by
  have h : (upperTips P).map (starRingEnd ℂ) =
      (circleTips P).filter (fun z => ¬0 < cayley z) := by
    conv_rhs => rw [← circleTips_conj, Multiset.filter_map]
    apply congrArg
    apply Multiset.filter_congr
    intro w hw
    simp only [Function.comp_apply, cayley_conj]
    have := cayley_nonzero hP hw
    grind
  rw [h, upperTips, Multiset.filter_add_not]

/-- Order one half of the tips from the pole towards the antipode.
The opposite half is its conjugate in reverse order. -/
def sortedTips (P : ℤ[X]) : List ℂ :=
  (upperTips P).toList.mergeSort (fun a b => decide (cayley b ≤ cayley a))

theorem sortedTips_eq (P : ℤ[X]) : (sortedTips P : Multiset ℂ) = upperTips P := by
  rw [sortedTips, Multiset.coe_eq_coe.mpr (List.mergeSort_perm _ _), Multiset.coe_toList]

theorem sortedTips_ordered (P : ℤ[X]) :
    (sortedTips P).Pairwise (fun a b => cayley b ≤ cayley a) := by
  simpa only [sortedTips, decide_eq_true_eq] using List.pairwise_mergeSort
    (le := fun a b => decide (cayley b ≤ cayley a))
    (fun a b c => by simp only [decide_eq_true_eq]; exact fun h k => k.trans h)
    (fun a b => by simp only [Bool.or_eq_true, decide_eq_true_eq]; exact le_total _ _) (upperTips P).toList

theorem sortedTips_split (hP : Admissible P) :
    circleTips P = (sortedTips P : Multiset ℂ) + ((sortedTips P).map (starRingEnd ℂ) : Multiset ℂ) := by
  rw [← Multiset.map_coe, sortedTips_eq, upperTips_split hP]

structure ArcPair where
  left : ℂ
  right : ℂ
  wrap : Bool

namespace ArcPair

def phase (p : ArcPair) := if p.wrap then -arcPhase p.left p.right else arcPhase p.left p.right

def cut (p : ArcPair) := pairCut p.left p.right p.phase

def endpoints (ps : List ArcPair) : Multiset ℂ :=
  (ps.map left : Multiset ℂ) + (ps.map right : Multiset ℂ)

theorem endpoints_cons (p : ArcPair) (ps : List ArcPair) :
    endpoints (p :: ps) = {p.left} + {p.right} + endpoints ps := by
  simp only [endpoints, List.map_cons, ← Multiset.cons_coe, ← Multiset.singleton_add]
  ac_rfl

/-- Pair successive switches on each half; if one remains, join the two
innermost switches across the antipode. -/
def inner : List ℂ → List ArcPair
  | [] => []
  | [x] => [⟨conj x, x, false⟩]
  | x :: y :: xs => ⟨y, x, false⟩ :: ⟨conj x, conj y, false⟩ :: inner xs

/-- Shift the pairing by one switch, joining the extreme pair through 1. -/
def outer : List ℂ → List ArcPair
  | [] => []
  | x :: xs => ⟨conj x, x, true⟩ :: inner xs

theorem endpoints_inner (xs : List ℂ) :
    endpoints (inner xs) = (xs : Multiset ℂ) + (xs.map (starRingEnd ℂ) : Multiset ℂ) := by
  induction xs using inner.induct with
  | case1 => simp [inner, endpoints]
  | case2 x => simp [inner, endpoints, add_comm]
  | case3 x y xs ih =>
    rw [inner, endpoints_cons, endpoints_cons, ih]
    simp only [List.map_cons, ← Multiset.cons_coe, ← Multiset.singleton_add]
    ac_rfl

theorem endpoints_outer (xs : List ℂ) :
    endpoints (outer xs) = (xs : Multiset ℂ) + (xs.map (starRingEnd ℂ) : Multiset ℂ) := by
  cases xs with
  | nil => simp [outer, endpoints]
  | cons x xs =>
    rw [outer, endpoints_cons, endpoints_inner]
    simp only [List.map_cons, ← Multiset.cons_coe, ← Multiset.singleton_add]
    ac_rfl

def locus (ps : List ArcPair) : Set ℂ := ⋃ p ∈ ps, p.cut

def asCirclePairs (hP : Admissible P) (ps : List ArcPair) (he : circleTips P = endpoints ps) :
    CirclePairs P (locus ps) where
  n := ps.length
  a i := (ps.get i).left
  b i := (ps.get i).right
  u i := (ps.get i).phase
  phase i := by
    have hn : ∀ w ∈ endpoints ps, w ≠ 1 := by
      rw [← he]
      intro w hw
      simpa using circleTip_pow_ne_one hP hw (k := 1) one_pos
    have hl := hn (ps.get i).left (Multiset.mem_add.mpr
      (.inl (Multiset.mem_coe.mpr (List.mem_map.mpr ⟨_, List.get_mem ps i, rfl⟩))))
    have hr := hn (ps.get i).right (Multiset.mem_add.mpr
      (.inr (Multiset.mem_coe.mpr (List.mem_map.mpr ⟨_, List.get_mem ps i, rfl⟩))))
    have h : arcPhase (ps.get i).left (ps.get i).right ≠ 0 :=
      div_ne_zero (sub_ne_zero.mpr hr.symm) (sub_ne_zero.mpr hl.symm)
    unfold phase
    split
    · exact neg_ne_zero.mpr h
    · exact h
  cuts i := fun _ hz => Set.mem_iUnion₂.mpr ⟨ps.get i, List.get_mem ps i, hz⟩
  endpoints := by
    rw [List.ofFn_comp' ps.get left, List.ofFn_comp' ps.get right, List.ofFn_get]
    exact he

def innerPairs (hP : Admissible P) : CirclePairs P (locus (inner (sortedTips P))) :=
  asCirclePairs hP _ ((sortedTips_split hP).trans (endpoints_inner _).symm)

def outerPairs (hP : Admissible P) : CirclePairs P (locus (outer (sortedTips P))) :=
  asCirclePairs hP _ ((sortedTips_split hP).trans (endpoints_outer _).symm)

end ArcPair
end
end BoydClean.Reciprocal

#print axioms BoydClean.Reciprocal.sortedTips_ordered
#print axioms BoydClean.Reciprocal.ArcPair.innerPairs
#print axioms BoydClean.Reciprocal.ArcPair.outerPairs