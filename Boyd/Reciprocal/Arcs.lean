import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Order.CompletePartialOrder
import AnalyticTools.Capacity.Haliste
import AnalyticTools.Rationality.Robinson
import Boyd.Reciprocal.Roots
import AnalyticTools.SlitDisc.CircleArcs
import AnalyticTools.SlitDisc.GapChart
import Std.Tactic.BVDecide.Normalize.Bool

open AnalyticTools

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]} {a b u z : ℂ}

theorem circleTip_pow_ne_one (hP : Admissible P) (hz : z ∈ circleTips P)
    {k : ℕ} (hk : 0 < k) : z ^ k ≠ 1 := by
  rcases mem_tips.mp hz with ⟨w, hw, rfl⟩ | ⟨w, hw, rfl⟩ <;>
    rw [← pow_mul] <;> exact hP.root_pow_ne_one
      ((mem_rts_iff hP.monic).mp (Multiset.mem_filter.mp hw).1) (by positivity)

theorem circleTip_im_ne_zero (hP : Admissible P) (hz : z ∈ circleTips P) : z.im ≠ 0 := by
  intro he
  apply circleTip_pow_ne_one hP hz (k := 2) (by decide)
  have hc := norm_circleTip hz
  rw [sq]
  exact (congrArg (fun x => z * x) ((Complex.conj_eq_iff_im.mpr he).symm.trans
    (unit_conj hc))).trans (mul_inv_cancel₀ (unit_ne_zero hc))

open scoped ComplexConjugate

variable {a b z : ℂ}

open Polynomial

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

def inner : List ℂ → List ArcPair
  | [] => []
  | [x] => [⟨conj x, x, false⟩]
  | x :: y :: xs => ⟨y, x, false⟩ :: ⟨conj x, conj y, false⟩ :: inner xs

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

end
end BoydClean.Reciprocal.ArcPair

namespace BoydClean.Reciprocal
open Polynomial Set Metric
open scoped Topology
noncomputable section

namespace ArcPair

variable {P : ℤ[X]} {z : ℂ}

theorem locus_closed (ps : List ArcPair) : IsClosed (locus ps) := by
  induction ps with
  | nil => simp [locus]
  | cons p ps ih =>
    rw [locus_cons]
    exact (pairCut_closed _ _ _).union ih

theorem inner_norm (hP : Admissible P) (hz : z ∈ locus (inner (sortedTips P))) : ‖z‖ = 1 :=
  ((inner_mem _ (sortedTips_ordered P) (sorted_good hP)).mp hz).1.1

theorem outer_norm (hP : Admissible P) (hz : z ∈ locus (outer (sortedTips P))) : ‖z‖ = 1 := by
  have hs : Ordered (sortedTips P) := sortedTips_ordered P
  have hg := sorted_good hP
  cases h : sortedTips P with
  | nil => simp [h, outer, locus] at hz
  | cons x xs =>
    rw [h] at hz hs hg
    rcases (outer_mem hs hg).mp hz with he | ⟨hv, _⟩
    · rw [he, norm_one]
    · exact hv.1

end ArcPair

open Polynomial Real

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

namespace GapChart

variable {gs : List ℝ} (g : GapChart gs)

end GapChart
end
end BoydClean.Reciprocal

namespace BoydClean.Reciprocal

def GapEvent.Free : ℝ → List GapEvent → Bool → ℝ → Prop
  | _, [], _, _ => False
  | x, e :: es, b, u => (b = false ∧ x < u ∧ u < e.left) ∨
      Free e.right es (if ‖e.tip‖ = 1 then !b else b) u

end BoydClean.Reciprocal

namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

namespace Placed
variable {x y u : ℝ} {gs : List ℝ}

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

namespace BoydClean.Reciprocal.GapChart
open Real
noncomputable section

variable {gs : List ℝ} (g : GapChart gs)

end
end BoydClean.Reciprocal.GapChart

namespace BoydClean.Reciprocal
open Polynomial Metric Set
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]}

private theorem lower_of_pairs (hP : Admissible P) (hr : Reciprocal P)
    (hne : P.comp (-X) ≠ P) {E : Set ℂ} (hc : IsCompact (radialCuts (slitTips P) ∪ E))
    (h0 : (0 : ℂ) ∉ radialCuts (slitTips P) ∪ E) (pairs : CirclePairs P E) {r : ℝ}
    (hcap : CapacityLE ((fun z : ℂ => z + z⁻¹) '' (radialCuts (slitTips P) ∪ E)) r) : 1 ≤ r := by
  by_contra! h
  obtain ⟨p, hp, hn, hsmall⟩ := hcap 1 h
  obtain ⟨Q, R, hQ, hR, mq, mr, dq, dr, rq, rr, tq, tr, g, hg, hg2⟩ :=
    exists_integral_graeffe hP hr
  let c : CirclePairs P (radialCuts (slitTips P) ∪ E) :=
    ⟨pairs.n, pairs.a, pairs.b, pairs.u, pairs.phase,
      fun i _ hx => Or.inr (pairs.cuts i hx), pairs.endpoints⟩
  have ht : ∀ w ∈ needleTips P, pairCut w (conj w)⁻¹ 1 ⊆ radialCuts (slitTips P) ∪ E := by
    intro w hw
    rw [pairCut_radial (norm_needleTip hw)]
    exact fun _ h => Or.inl (mem_iUnion₂.mpr ⟨w, hw, h⟩)
  obtain ⟨pairing⟩ := pair_actual_tips mq mr tq tr (tips_split hP hr) c ht
  obtain ⟨F, hF, hsq⟩ := pairing.branch
  have rev : (Q * R).reverse = Q * R := by rw [reverse_mul_of_domain, rq, rr]
  have deg : (Q * R).natDegree = 2 * P.natDegree := by
    rw [natDegree_mul mq.ne_zero mr.ne_zero, dq, dr, two_mul]
  obtain ⟨L, a, e, C, ρ, K, ha, he, ht', hC, hρ, hlt, hK, hz', hb, hL⟩ :=
    exists_contour_data rev deg hg2 hg hc h0 hF hsq hn
      (fun z hz => by simpa only [one_pow] using hsmall _ ⟨z, hz, rfl⟩)
  exact not_dimitrovSqrtRational hP hne ⟨Q, R, hQ, hR,
    square_of_contour_data hg2 hp hn ha he ht' hC hρ hlt hK hz' hb hL⟩

private theorem radial_meets_disk (hP : Admissible P) (hr : Reciprocal P) :
    (radialCuts (slitTips P) ∩ ball 0 1).Nonempty := by
  have ht : 0 < (needleTips P).card := by
    have h := mul_pos (offCircleShare_pos hP) (show (0 : ℝ) < P.natDegree by
      exact_mod_cast hP.natDegree_pos)
    rw [share_mul_degree hP hr] at h
    rw [needleTips, card_tips]
    exact_mod_cast h
  obtain ⟨w, hw⟩ := Multiset.card_pos_iff_exists_mem.mp ht
  have hn := norm_needleTip hw
  have hw' : w ∈ radialCuts (slitTips P) := mem_iUnion₂.mpr ⟨w, hw, 1, ⟨by
    exact inv_le_one_of_one_le₀ (one_le_pow₀ hn.le), le_rfl⟩, by simp⟩
  exact ⟨w⁻¹, radialCuts_inv hw', by simpa [mem_ball] using inv_lt_one_of_one_lt₀ hn⟩

namespace ArcPair

def side (c : Bool) (xs : List ℂ) : List ArcPair := bif c then outer xs else inner xs

variable {c : Bool} {z : ℂ}

theorem side_norm (hP : Admissible P) (hz : z ∈ locus (side c (sortedTips P))) : ‖z‖ = 1 := by
  cases c
  exacts [inner_norm hP hz, outer_norm hP hz]

theorem side_symmetric (hP : Admissible P) (hz : z ∈ locus (side c (sortedTips P))) :
    conj z ∈ locus (side c (sortedTips P)) := by
  cases c
  exacts [inner_symmetric hP hz, outer_symmetric hP hz]

def sidePairs (hP : Admissible P) : ∀ c, CirclePairs P (locus (side c (sortedTips P)))
  | false => innerPairs hP
  | true => outerPairs hP

end ArcPair

def cutSet (P : ℤ[X]) (c : Bool) : Set ℂ :=
  radialCuts (slitTips P) ∪ ArcPair.locus (ArcPair.side c (sortedTips P))

variable {c : Bool}

theorem cutSet_zero (hP : Admissible P) : (0 : ℂ) ∉ cutSet P c :=
  fun h => h.elim (radialCuts_zero (slitTips P)) fun h => by simpa using ArcPair.side_norm hP h

theorem cutSet_compact (hP : Admissible P) : IsCompact (cutSet P c) :=
  (radialCuts_compact (slitTips P)).union <| (isCompact_sphere (0 : ℂ) 1).of_isClosed_subset
    (ArcPair.locus_closed _) fun _ h => by simpa using ArcPair.side_norm hP h

theorem cutSet_inv (hP : Admissible P) {z : ℂ} (hz : z ∈ cutSet P c) : z⁻¹ ∈ cutSet P c := by
  rcases hz with h | h
  · exact Or.inl (radialCuts_inv h)
  · rw [Complex.inv_eq_conj (ArcPair.side_norm hP h)]
    exact Or.inr (ArcPair.side_symmetric hP h)

theorem cutSet_inter_ball (hP : Admissible P) :
    cutSet P c ∩ ball 0 1 = radialCuts (slitTips P) ∩ ball 0 1 := by
  ext z
  refine ⟨fun h => ⟨?_, h.2⟩, fun h => ⟨Or.inl h.1, h.2⟩⟩
  exact h.1.resolve_right fun he => (show ‖z‖ < 1 by simpa [mem_ball] using h.2).ne
    (ArcPair.side_norm hP he)

theorem cutSet_nonempty (hP : Admissible P) (hr : Reciprocal P) :
    (cutSet P c ∩ ball 0 1).Nonempty := by
  rw [cutSet_inter_ball hP]
  exact radial_meets_disk hP hr

theorem cutSet_lower (hP : Admissible P) (hr : Reciprocal P) (hne : P.comp (-X) ≠ P) {r : ℝ}
    (hcap : CapacityLE ((fun z : ℂ => z + z⁻¹) '' cutSet P c) r) : 1 ≤ r :=
  lower_of_pairs hP hr hne (cutSet_compact hP) (cutSet_zero hP) (ArcPair.sidePairs hP c) hcap

end
end BoydClean.Reciprocal
