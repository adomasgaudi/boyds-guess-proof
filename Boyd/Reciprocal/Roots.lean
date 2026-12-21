import Mathlib.Analysis.Complex.SqrtDeriv
import Mathlib.Analysis.RCLike.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series
import Boyd.Reciprocal.CutSystems
import AnalyticTools.Rationality.EvenReduction
import Boyd.Reciprocal.Share
import AnalyticTools.SlitDisc.RadialCuts

open AnalyticTools

namespace BoydClean.Reciprocal

open Polynomial Real
open scoped ComplexConjugate

noncomputable section

variable {P : ℤ[X]}

def circleRoots (P : ℤ[X]) := (rts P).filter (fun z => ‖z‖ = 1)

def tips (s : Multiset ℂ) := s.map (· ^ 2) + s.map (· ^ 4)

def needleTips (P : ℤ[X]) := tips (outsideRoots P)
def circleTips (P : ℤ[X]) := tips (circleRoots P)

theorem inv_mem_rts (hP : Admissible P) (hr : Reciprocal P) {z : ℂ} (hz : z ∈ rts P) :
    z⁻¹ ∈ rts P := by
  have hn := root_ne_zero hP.coeff0 hz
  have he := (mem_rts_iff hP.monic).mp hz
  have h : aeval z P.reverse = 0 := by
    rcases hr with h | h <;> simp [h, he]
  rw [aeval_reverse_eq_pow_mul_aeval_inv P hn] at h
  exact (mem_rts_iff hP.monic).mpr ((mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hn))

theorem inv_rts (hP : Admissible P) (hr : Reciprocal P) :
    (rts P).map (·⁻¹) = rts P := by
  have hn : (rts P).Nodup := by
    rw [rts, aroots_def]
    apply nodup_roots
    have hq : (P.map (algebraMap ℤ ℚ)).Separable :=
      ((hP.monic.irreducible_iff_irreducible_map_fraction_map).mp hP.irred).separable
    have h := hq.map (f := algebraMap ℚ ℂ)
    rwa [map_map, show (algebraMap ℚ ℂ).comp (algebraMap ℤ ℚ) = algebraMap ℤ ℂ from
      RingHom.ext_int _ _] at h
  apply Multiset.eq_of_le_of_card_le _ (by simp)
  apply (Multiset.le_iff_subset (hn.map inv_injective)).mpr
  intro z hz
  obtain ⟨x, hx, rfl⟩ := Multiset.mem_map.mp hz
  exact inv_mem_rts hP hr hx

theorem inv_outside (hP : Admissible P) (hr : Reciprocal P) :
    (outsideRoots P).map (·⁻¹) = insideRoots P := by
  unfold insideRoots
  conv_rhs => rw [← inv_rts hP hr, Multiset.filter_map]
  apply congrArg
  apply Multiset.filter_congr
  intro z hz
  simp only [Function.comp_apply, norm_inv]
  exact (inv_lt_one₀ (norm_pos_iff.mpr (root_ne_zero hP.coeff0 hz))).symm

theorem off_eq (P : ℤ[X]) :
    (rts P).filter (fun z => ‖z‖ ≠ 1) = insideRoots P + outsideRoots P := by
  conv_lhs => rw [← Multiset.filter_add_not (fun z : ℂ => ‖z‖ < 1) ((rts P).filter (fun z => ‖z‖ ≠ 1))]
  rw [Multiset.filter_filter, Multiset.filter_filter]
  congr 1 <;> apply Multiset.filter_congr <;> intro z _ <;> grind

theorem card_off (hP : Admissible P) (hr : Reciprocal P) :
    ((rts P).filter (fun z => ‖z‖ ≠ 1)).card = 2 * (outsideRoots P).card := by
  rw [off_eq, ← inv_outside hP hr, Multiset.card_add, Multiset.card_map, two_mul]

theorem share_mul_degree (hP : Admissible P) (hr : Reciprocal P) :
    offCircleShare P * P.natDegree = 2 * ((outsideRoots P).card : ℝ) := by
  rw [offCircleShare, div_mul_cancel₀ _ (by exact_mod_cast hP.natDegree_pos.ne'), card_off hP hr]
  push_cast
  rfl

theorem card_tips (s : Multiset ℂ) : (tips s).card = 2 * s.card := by
  simp [tips, two_mul]

theorem card_circle_add (hP : Admissible P) (hr : Reciprocal P) :
    (circleRoots P).card + 2 * (outsideRoots P).card = P.natDegree := by
  rw [← card_off hP hr, circleRoots, ← Multiset.card_add, Multiset.filter_add_not,
    card_rts hP.monic]

theorem total_tip_count (hP : Admissible P) (hr : Reciprocal P) :
    (((circleTips P + needleTips P).card : ℕ) : ℝ) = (2 - offCircleShare P) * P.natDegree := by
  rw [Multiset.card_add, circleTips, needleTips, card_tips, card_tips, sub_mul, share_mul_degree hP hr]
  have hc := congrArg (Nat.cast : ℕ → ℝ) (card_circle_add hP hr)
  push_cast at *
  linarith

end

end BoydClean.Reciprocal

namespace BoydClean.Reciprocal
open Polynomial
noncomputable section

open Polynomial
open scoped ComplexConjugate

structure CirclePairs (P : ℤ[X]) (E : Set ℂ) where
  n : ℕ
  a : Fin n → ℂ
  b : Fin n → ℂ
  u : Fin n → ℂ
  phase : ∀ i, u i ≠ 0
  cuts : ∀ i, pairCut (a i) (b i) (u i) ⊆ E
  endpoints : circleTips P = (List.ofFn a : Multiset ℂ) + (List.ofFn b : Multiset ℂ)

theorem eval_rts {Q : ℤ[X]} (hm : Q.Monic) (z : ℂ) :
    aeval z Q = ((rts Q).map (fun a => z - a)).prod := by
  rw [aeval_def, ← eval_map, map_complex_eq_prod hm, eval_multiset_prod, Multiset.map_map]
  simp

private theorem prod_ofFn_sub {n : ℕ} (a : Fin n → ℂ) (z : ℂ) :
    ((List.ofFn a : Multiset ℂ).map (fun w => z - w)).prod = ∏ i, (z - a i) := by
  rw [Multiset.map_coe, Multiset.prod_coe, List.map_ofFn, List.prod_ofFn]
  rfl

theorem pair_actual_tips {P Q R : ℤ[X]} {E : Set ℂ}
    (mq : Q.Monic) (mr : R.Monic)
    (hq : rts Q = (rts P).map (· ^ 2)) (hr : rts R = (rts P).map (· ^ 4))
    (hs : tips (rts P) = circleTips P + needleTips P +
      (needleTips P).map (fun w => (conj w)⁻¹))
    (p : CirclePairs P E)
    (hN : ∀ w ∈ needleTips P, pairCut w (conj w)⁻¹ 1 ⊆ E) :
    Nonempty (Pairing (Q * R) E) := by
  let l := (needleTips P).toList
  let t : Fin l.length → ℂ := l.get
  have ht (i : Fin l.length) : t i ∈ needleTips P := by
    have h : t i ∈ l := List.get_mem _ _
    simpa [l] using h
  have he : needleTips P = (List.ofFn t : Multiset ℂ) := by
    unfold t
    rw [List.ofFn_get, Multiset.coe_toList]
  refine ⟨⟨p.n + l.length, Fin.append p.a t, Fin.append p.b (fun i => (conj (t i))⁻¹),
    Fin.append p.u (fun _ => 1), ?_, ?_, ?_⟩⟩
  · intro i
    refine Fin.addCases ?_ ?_ i
    · intro j
      simpa using p.phase j
    · intro j
      simp
  · intro i
    refine Fin.addCases ?_ ?_ i
    · intro j
      simpa using p.cuts j
    · intro j
      simpa using hN _ (ht j)
  · intro z
    have ev : aeval z (Q * R) = ((tips (rts P)).map (fun w => z - w)).prod := by
      rw [map_mul, eval_rts mq, eval_rts mr, hq, hr, tips, Multiset.map_add, Multiset.prod_add]
    rw [ev, hs, p.endpoints, he, Multiset.map_coe, List.map_ofFn]
    simp only [Multiset.map_add, Multiset.prod_add, prod_ofFn_sub,
      Fin.prod_univ_add, Fin.append_left, Fin.append_right, Finset.prod_mul_distrib,
      Function.comp_apply]
    ring

theorem descent
    (H : ∀ P : ℤ[X], Admissible P → Reciprocal P → P.comp (-X) ≠ P →
      (P.natDegree : ℝ) * Real.log (house P) ≤ 0.423 → False) :
    ∀ P : ℤ[X], Admissible P → Reciprocal P → 0.423 < (P.natDegree : ℝ) * Real.log (house P) := by
  suffices h : ∀ n : ℕ, ∀ P : ℤ[X], P.natDegree = n → Admissible P → Reciprocal P →
      ¬ (P.natDegree : ℝ) * Real.log (house P) ≤ 0.423 by
    exact fun P hP hr => lt_of_not_ge (h _ P rfl hP hr)
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro P hn hP hr hc
    by_cases he : P.comp (-X) = P
    · obtain ⟨R, hR⟩ := exists_expand_of_comp_neg_X_eq he
      rw [natDegree_mul_log_house_of_expand hP hR] at hc
      exact ih R.natDegree (hn ▸ natDegree_lt_of_expand hP hR) R rfl (hP.of_expand hR)
        (hr.of_expand hR) hc
    · exact H P hP hr he hc

structure ReducedCase (P : ℤ[X]) : Prop where
  admissible : Admissible P
  reciprocal : Reciprocal P
  not_even : P.comp (-X) ≠ P
  small : (P.natDegree : ℝ) * Real.log (house P) ≤ 0.423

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

namespace BoydClean.Reciprocal
open Polynomial
open scoped ComplexConjugate
noncomputable section

variable {P : ℤ[X]}

theorem tips_add (s t : Multiset ℂ) : tips (s + t) = tips s + tips t := by
  simp only [tips, Multiset.map_add]
  ac_rfl

theorem tips_conj (s : Multiset ℂ) :
    (tips s).map (starRingEnd ℂ) = tips (s.map (starRingEnd ℂ)) := by
  simp [tips, Multiset.map_map]

theorem needleTips_conj (P : ℤ[X]) :
    (needleTips P).map (starRingEnd ℂ) = needleTips P := by
  rw [needleTips, tips_conj, show (outsideRoots P).map (starRingEnd ℂ) = outsideRoots P from
    filter_norm_conj P (fun x => 1 < x)]

/-- The slit tips of `P`: squares and fourth powers of the roots outside the disc. -/
abbrev slitTips (P : ℤ[X]) : SlitTips := ⟨needleTips P, norm_needleTip, needleTips_conj P⟩

theorem circleTips_conj (P : ℤ[X]) :
    (circleTips P).map (starRingEnd ℂ) = circleTips P := by
  rw [circleTips, tips_conj, show (circleRoots P).map (starRingEnd ℂ) = circleRoots P from
    filter_norm_conj P (fun x => x = 1)]

theorem tips_split (hP : Admissible P) (hr : Reciprocal P) :
    tips (rts P) = circleTips P + needleTips P + (needleTips P).map (fun z => (conj z)⁻¹) := by
  have he : rts P = circleRoots P + (insideRoots P + outsideRoots P) := by
    rw [← off_eq, circleRoots, Multiset.filter_add_not]
  have hi : (needleTips P).map (fun z => (conj z)⁻¹) = tips (insideRoots P) := by
    change ((needleTips P).map ((fun z : ℂ => z⁻¹) ∘ (starRingEnd ℂ))) = _
    rw [← Multiset.map_map, needleTips_conj, ← inv_outside hP hr]
    simp [needleTips, tips, Multiset.map_map]
  rw [he, tips_add, tips_add, hi, circleTips, needleTips]
  ac_rfl

end

end BoydClean.Reciprocal

namespace BoydClean.Reciprocal

open Polynomial Real

noncomputable section

variable {P : ℤ[X]}

theorem power_capacity_bound (P : ℤ[X]) (k : ℕ) :
    (((outsideRoots P).map (· ^ k)).map singleCapacity).prod ≤
      exp ((outsideRoots P).card * ((k : ℝ) * log (house P) / 2) ^ 2) := by
  rw [Multiset.map_map, exp_nat_mul]
  let M := exp (((k : ℝ) * log (house P) / 2) ^ 2)
  calc _ ≤ ((outsideRoots P).map (fun _ => M)).prod := by
          apply Multiset.prod_map_le_prod_map₀
          · exact fun _ _ => sq_nonneg _
          intro z hz
          obtain ⟨h, h1⟩ := Multiset.mem_filter.mp hz
          refine (singleCapacity_le (z ^ k)).trans (exp_le_exp.mpr ?_)
          rw [norm_pow, log_pow]
          have hp := log_nonneg h1.le
          have hl := log_le_log (zero_lt_one.trans h1) (norm_le_house h)
          gcongr
    _ = _ := by simp [Multiset.map_const', M]

theorem power_measure_bound (P : ℤ[X]) (k : ℕ) :
    (((outsideRoots P).map (· ^ k)).map singleMeasure).sum ≤
      (outsideRoots P).card * ((k : ℝ) * log (house P) / π) := by
  have h := Multiset.sum_le_card_nsmul (((outsideRoots P).map (· ^ k)).map singleMeasure)
    ((k : ℝ) * log (house P) / π) (by
      intro y hy
      obtain ⟨w, hw, rfl⟩ := Multiset.mem_map.mp hy
      obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hw
      obtain ⟨hr, h1⟩ := Multiset.mem_filter.mp hz
      refine (singleMeasure_le (by rw [norm_pow]; exact one_le_pow₀ h1.le)).trans ?_
      rw [norm_pow, log_pow]
      have hl := log_le_log (zero_lt_one.trans h1) (norm_le_house hr)
      gcongr)
  simpa [nsmul_eq_mul] using h

theorem needleCapacity_bound (hP : Admissible P) (hr : Reciprocal P) :
    ((needleTips P).map singleCapacity).prod ≤
      exp (5 / 2 * offCircleShare P * (P.natDegree * log (house P)) ^ 2 / P.natDegree) := by
  rw [needleTips, tips, Multiset.map_add, Multiset.prod_add]
  refine (mul_le_mul (power_capacity_bound P 2) (power_capacity_bound P 4)
    (Multiset.prod_nonneg (by
      intro x hx
      obtain ⟨z, _, rfl⟩ := Multiset.mem_map.mp hx
      exact sq_nonneg _)) (exp_pos _).le).trans ?_
  rw [← exp_add]
  apply le_of_eq
  congr 1
  have hd : (P.natDegree : ℝ) ≠ 0 := by exact_mod_cast hP.natDegree_pos.ne'
  push_cast
  calc _ = 5 / 2 * (2 * ((outsideRoots P).card : ℝ)) * log (house P) ^ 2 := by ring
    _ = _ := by rw [← share_mul_degree hP hr]; field_simp <;> ring

theorem needleHarmonicMeasure_bound (hP : Admissible P) (hr : Reciprocal P) :
    ((needleTips P).map singleMeasure).sum ≤
      3 * offCircleShare P * (P.natDegree * log (house P)) / π := by
  rw [needleTips, tips, Multiset.map_add, Multiset.sum_add]
  refine (add_le_add (power_measure_bound P 2) (power_measure_bound P 4)).trans ?_
  push_cast
  apply le_of_eq
  rw [← mul_assoc (3 * _) _ _, mul_assoc 3, share_mul_degree hP hr]
  ring

end

end BoydClean.Reciprocal

namespace BoydClean.Reciprocal.BoundaryPartition
open Polynomial Real
noncomputable section

variable {P : ℤ[X]} {Q : Prop} (b : BoundaryPartition P)

def toCutSystems (hP : Admissible P) (hr : Reciprocal P) {J₁ J₂ : ℕ} {u v : ℝ}
    (hj₁ : 1 ≤ J₁) (hj₁' : J₁ ≤ b.first.length)
    (hj₂ : 1 ≤ J₂) (hj₂' : J₂ ≤ b.second.length)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hm : GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum)
    (hr₁ : ((needleTips P).map singleCapacity).prod * u ^ 2 < 1 → Q)
    (hr₂ : ((needleTips P).map singleCapacity).prod * v ^ 2 < 1 → Q)
    (hh₁ : u ^ J₁ ≤ cos (π * b.first.sum / 2))
    (hh₂ : v ^ J₂ ≤ cos (π * b.second.sum / 2)) :
    CutSystems (offCircleShare P) (P.natDegree * log (house P)) P.natDegree Q where
  capDiscNeedles := ((needleTips P).map singleCapacity).prod
  capImage₁ := u
  capImage₂ := v
  gapMeasure₁ := b.first.sum
  gapMeasure₂ := b.second.sum
  gapCount₁ := J₁
  gapCount₂ := J₂
  needleMeasure := GapEvent.slitMass b.events
  capImage₁_nonneg := hu
  capImage₂_nonneg := hv
  gapMeasure₁_nonneg := b.measures_nonneg.1
  gapMeasure₂_nonneg := b.measures_nonneg.2
  needleMeasure_nonneg := GapEvent.slitMass_nonneg _
  one_le_gapCount₁ := hj₁
  one_le_gapCount₂ := hj₂
  robinson₁ := hr₁
  robinson₂ := hr₂
  haliste₁ := hh₁
  haliste₂ := hh₂
  needleCapacity := needleCapacity_bound hP hr
  needleHarmonicMeasure := hm.trans (needleHarmonicMeasure_bound hP hr)
  measure_sum := b.measure_sum
  gap_count := by
    rw [← b.count hP hr]
    exact_mod_cast Nat.add_le_add hj₁' hj₂'

def toCutSystem (hP : Admissible P) (hr : Reciprocal P) (hs : offCircleShare P = 1)
    {J₁ : ℕ} {u : ℝ} (hj₁ : 1 ≤ J₁) (hj₁' : J₁ ≤ b.first.length) (hu : 0 ≤ u)
    (hm : GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum)
    (hr₁ : ((needleTips P).map singleCapacity).prod * u ^ 2 < 1 → Q)
    (hh₁ : u ^ J₁ ≤ cos (π * b.first.sum / 2)) :
    CutSystem (P.natDegree * log (house P)) P.natDegree Q where
  capDiscNeedles := ((needleTips P).map singleCapacity).prod
  capImage := u
  gapMeasure := b.first.sum
  gapCount := J₁
  needleMeasure := GapEvent.slitMass b.events
  capImage_nonneg := hu
  gapMeasure_nonneg := b.measures_nonneg.1
  needleMeasure_nonneg := GapEvent.slitMass_nonneg _
  one_le_gapCount := hj₁
  robinson := hr₁
  haliste := hh₁
  needleCapacity := by simpa only [hs, mul_one] using needleCapacity_bound hP hr
  needleHarmonicMeasure := by simpa only [hs, mul_one] using hm.trans (needleHarmonicMeasure_bound hP hr)
  measure_sum := by simpa [b.second_nil hP hr hs] using b.measure_sum
  gap_count := by
    rw [← b.single_count hP hr hs]
    exact_mod_cast hj₁'

end

end BoydClean.Reciprocal.BoundaryPartition

namespace BoydClean.Reciprocal
open Polynomial Real
noncomputable section

namespace BoundaryPartition

variable {P : ℤ[X]} (b : BoundaryPartition P)

theorem mass_le_of_event_le
    (h : ∀ e ∈ b.events, 1 < ‖e.tip‖ → e.right - e.left ≤ singleMeasure e.tip) :
    GapEvent.slitMass b.events ≤ ((needleTips P).map singleMeasure).sum := by
  have hi : ∀ e ∈ b.events, e.right - e.left ≤ singleMeasure e.tip := by
    intro e he
    have hm : e.tip ∈ circleTips P + needleTips P := by
      rw [← b.tips_eq]
      exact Multiset.mem_coe.mpr (List.mem_map.mpr ⟨e, he, rfl⟩)
    rcases Multiset.mem_add.mp hm with hc | hn
    · rw [e.point (norm_circleTip hc), sub_self]
      exact singleMeasure_nonneg (norm_circleTip hc).ge
    exact h e he (norm_needleTip hn)
  have he : ((circleTips P).map singleMeasure).sum = 0 := by
    apply Multiset.sum_eq_zero
    intro x hx
    obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.mp hx
    simp [singleMeasure, norm_circleTip hz]
  have hsum : ∀ es : List GapEvent, (∀ e ∈ es, e.right - e.left ≤ singleMeasure e.tip) →
      GapEvent.slitMass es ≤ ((es.map GapEvent.tip).map singleMeasure).sum := by
    intro es
    induction es with
    | nil => simp [GapEvent.slitMass]
    | cons e es ih =>
      intro hall
      simp only [GapEvent.slitMass, List.map_cons, List.sum_cons]
      exact add_le_add (hall e (by simp)) (ih (fun w hw => hall w (by simp [hw])))
  have h' := hsum b.events hi
  rw [← Multiset.sum_coe, ← Multiset.map_coe, b.tips_eq, Multiset.map_add, Multiset.sum_add,
    he, zero_add] at h'
  exact h'

end BoundaryPartition
end
end BoydClean.Reciprocal
