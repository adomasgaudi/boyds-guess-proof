/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  Verified enclosures of rational functions over a box:
the plain interval extension together with the first-order SLOPE (centred) form.

* `Ex`: expressions built from variables `var i`, integer constants, `+`, `-`, `*`, `/`.
  `e.eval v` is its real value at the point `v : ℕ → ℝ`.
* A box is a list of intervals; coordinates beyond the list are pinned to 0 (`InBox`).
* `ev B e` computes, by recursion on `e`, three things (or `none` if a denominator may vanish):
  `enc` an interval containing e(v) for every v in B; `cen` an interval containing e(c) at the centre c of B;
  `sl` slope intervals s_i such that e(v) = e(c) + Σ (v_i − c_i) σ_i with σ_i ∈ s_i.
  The slope rules are pure algebra:  (fg)(v) − (fg)(c) = f(v)(g(v) − g(c)) + g(c)(f(v) − f(c)),  and
  (f/g)(v) − q = [(f(v) − f(c)) − q (g(v) − g(c))] / g(v)  with q = f(c)/g(c).
  No derivatives and no calculus are used, so the soundness proof is a plain induction.
* `ub B e = some u`  ⟹  e(v) ≤ u for every v in B (`ub_sound`).  u is the smaller of the plain upper bound and
  the centred-form upper bound  e(c) + Σ s_i · [lo_i − c_i, hi_i − c_i].
This plays the role of Arb + forward-mode AD (`unified/engine.py` `Jet`, `mean_value_up`) in the Python code,
but it is checked by the Lean kernel.
-/
import GodelMonodromy.BoydTeam.T7.Itv
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

namespace BoydTeam.T7

open Finset

/-- Expressions (rational functions with rational coefficients). -/
inductive Ex where
  | var (i : ℕ)
  | const (k : ℤ)
  | add (a b : Ex)
  | neg (a : Ex)
  | mul (a b : Ex)
  | div (a b : Ex)
  /-- the k-th let-bound value (de Bruijn index, 0 = innermost) -/
  | bv (k : ℕ)
  /-- `lett a b`: evaluate `a` once and bind it as `bv 0` in `b` -/
  | lett (a b : Ex)
deriving Repr

namespace Ex

/-- Real value at the point `v`, with let-environment `ρ`. -/
noncomputable def eval (v : ℕ → ℝ) : List ℝ → Ex → ℝ
  | _, var i => v i
  | _, const k => (k : ℝ)
  | ρ, add a b => a.eval v ρ + b.eval v ρ
  | ρ, neg a => -(a.eval v ρ)
  | ρ, mul a b => a.eval v ρ * b.eval v ρ
  | ρ, div a b => a.eval v ρ / b.eval v ρ
  | ρ, bv k => ρ.getD k 0
  | ρ, lett a b => b.eval v (a.eval v ρ :: ρ)

def sub (a b : Ex) : Ex := add a (neg b)

variable (v : ℕ → ℝ) (ρ : List ℝ)
@[simp] theorem eval_var (i : ℕ) : (var i).eval v ρ = v i := rfl
@[simp] theorem eval_const (k : ℤ) : (const k).eval v ρ = (k : ℝ) := rfl
@[simp] theorem eval_add (a b : Ex) : (add a b).eval v ρ = a.eval v ρ + b.eval v ρ := rfl
@[simp] theorem eval_neg (a : Ex) : (neg a).eval v ρ = -(a.eval v ρ) := rfl
@[simp] theorem eval_mul (a b : Ex) : (mul a b).eval v ρ = a.eval v ρ * b.eval v ρ := rfl
@[simp] theorem eval_div (a b : Ex) : (div a b).eval v ρ = a.eval v ρ / b.eval v ρ := rfl
@[simp] theorem eval_bv (k : ℕ) : (bv k).eval v ρ = ρ.getD k 0 := rfl
@[simp] theorem eval_lett (a b : Ex) : (lett a b).eval v ρ = b.eval v (a.eval v ρ :: ρ) := rfl
@[simp] theorem eval_sub (a b : Ex) : (sub a b).eval v ρ = a.eval v ρ - b.eval v ρ := by
  simp [sub, sub_eq_add_neg]

end Ex

/-- A box: one interval per coordinate (coordinates beyond the list are 0). -/
abbrev Box := List Itv

def Box.get (B : Box) (i : ℕ) : Itv := B.getD i Itv.zero

/-- `v` lies in the box `B` (and `v i = 0` beyond its length). -/
def InBox (B : Box) (v : ℕ → ℝ) : Prop := ∀ i, (B.get i).mem (v i)

/-- The centre of the box. -/
noncomputable def ctr (B : Box) (i : ℕ) : ℝ := val (B.get i).mid

/-! ## Slope lists -/

def unitL : ℕ → List Itv
  | 0 => [Itv.ofInt 1]
  | n + 1 => Itv.zero :: unitL n

def addL : List Itv → List Itv → List Itv
  | [], l => l
  | a :: as, [] => a :: as
  | a :: as, b :: bs => a.add b :: addL as bs

def smulL (I : Itv) (l : List Itv) : List Itv := l.map (fun J => I.mul J)

def negL (l : List Itv) : List Itv := l.map Itv.neg

/-- σ_i ∈ l_i for every i (σ_i = 0 beyond the length of l). -/
def MemL (l : List Itv) (σ : ℕ → ℝ) : Prop := ∀ i, (l.getD i Itv.zero).mem (σ i)

theorem memL_unit (n : ℕ) : MemL (unitL n) (fun j => if j = n then 1 else 0) := by
  induction n with
  | zero =>
    intro i; rcases i with _ | i
    · simpa [unitL] using Itv.mem_ofInt 1
    · simp [unitL, Itv.mem_zero]
  | succ n ih =>
    intro i; rcases i with _ | i
    · simp [unitL, Itv.mem_zero]
    · have := ih i; simpa [unitL] using this

theorem memL_nil {σ : ℕ → ℝ} (h : ∀ i, σ i = 0) : MemL [] σ := by
  intro i; simp [Itv.mem_zero, h i]

theorem memL_add : ∀ (l1 l2 : List Itv) (σ1 σ2 : ℕ → ℝ), MemL l1 σ1 → MemL l2 σ2 →
    MemL (addL l1 l2) (fun i => σ1 i + σ2 i)
  | [], l, σ1, σ2, h1, h2 => by
    intro i
    have : σ1 i = 0 := Itv.mem_zero.mp (by simpa using h1 i)
    simpa [addL, this] using h2 i
  | a :: as, [], σ1, σ2, h1, h2 => by
    intro i
    have : σ2 i = 0 := Itv.mem_zero.mp (by simpa using h2 i)
    simpa [addL, this] using h1 i
  | a :: as, b :: bs, σ1, σ2, h1, h2 => by
    intro i; rcases i with _ | i
    · simpa [addL] using Itv.mem_add (by simpa using h1 0) (by simpa using h2 0)
    · have := memL_add as bs (fun j => σ1 (j + 1)) (fun j => σ2 (j + 1))
        (fun j => by simpa using h1 (j + 1)) (fun j => by simpa using h2 (j + 1)) i
      simpa [addL] using this

theorem memL_smul (I : Itv) (x : ℝ) (hx : I.mem x) :
    ∀ (l : List Itv) (σ : ℕ → ℝ), MemL l σ → MemL (smulL I l) (fun i => x * σ i)
  | [], σ, h => by
    intro i
    have : σ i = 0 := Itv.mem_zero.mp (by simpa using h i)
    simp [smulL, this, Itv.mem_zero]
  | a :: as, σ, h => by
    intro i; rcases i with _ | i
    · simpa [smulL] using Itv.mem_mul hx (by simpa using h 0)
    · have := memL_smul I x hx as (fun j => σ (j + 1)) (fun j => by simpa using h (j + 1)) i
      simpa [smulL] using this

theorem memL_neg : ∀ (l : List Itv) (σ : ℕ → ℝ), MemL l σ → MemL (negL l) (fun i => -σ i)
  | [], σ, h => by
    intro i
    have : σ i = 0 := Itv.mem_zero.mp (by simpa using h i)
    simp [negL, this, Itv.mem_zero]
  | a :: as, σ, h => by
    intro i; rcases i with _ | i
    · simpa [negL] using Itv.mem_neg (by simpa using h 0)
    · have := memL_neg as (fun j => σ (j + 1)) (fun j => by simpa using h (j + 1)) i
      simpa [negL] using this

/-! ## The evaluator -/

/-- Enclosure over the box, enclosure of the value at the centre, slope intervals. -/
structure Res where
  enc : Itv
  cen : Itv
  sl : List Itv

def ev (B : Box) : List Res → Ex → Option Res
  | _, .var i => some ⟨B.get i, Itv.pt (B.get i).mid, unitL i⟩
  | _, .const k => some ⟨Itv.ofInt k, Itv.ofInt k, []⟩
  | E, .add a b =>
    match ev B E a, ev B E b with
    | some ra, some rb => some ⟨ra.enc.add rb.enc, ra.cen.add rb.cen, addL ra.sl rb.sl⟩
    | _, _ => none
  | E, .neg a =>
    match ev B E a with
    | some ra => some ⟨ra.enc.neg, ra.cen.neg, negL ra.sl⟩
    | none => none
  | E, .mul a b =>
    match ev B E a, ev B E b with
    | some ra, some rb =>
      some ⟨ra.enc.mul rb.enc, ra.cen.mul rb.cen, addL (smulL ra.enc rb.sl) (smulL rb.cen ra.sl)⟩
    | _, _ => none
  | E, .div a b =>
    match ev B E a, ev B E b with
    | some ra, some rb =>
      if rb.enc.nz && rb.cen.nz then
        let q := ra.cen.mul rb.cen.inv
        some ⟨ra.enc.mul rb.enc.inv, q, smulL rb.enc.inv (addL ra.sl (negL (smulL q rb.sl)))⟩
      else none
    | _, _ => none
  | E, .bv k => E[k]?
  | E, .lett a b =>
    match ev B E a with
    | some ra => ev B (ra :: E) b
    | none => none

/-- `r` is a valid result for a quantity with value `x` at v and `y` at the centre:
enclosures, and the slope decomposition  x = y + Σ_{i<N} (v_i − c_i) σ_i. -/
def RepOK (B : Box) (v : ℕ → ℝ) (N : ℕ) (r : Res) (x y : ℝ) : Prop :=
  r.enc.mem x ∧ r.cen.mem y ∧
    ∃ σ : ℕ → ℝ, MemL r.sl σ ∧ x = y + ∑ i ∈ range N, (v i - ctr B i) * σ i

/-- Every entry of the let-environment is valid. -/
def EnvOK (B : Box) (v : ℕ → ℝ) (N : ℕ) : List Res → List ℝ → List ℝ → Prop
  | [], [], [] => True
  | r :: E, x :: xs, y :: ys => RepOK B v N r x y ∧ EnvOK B v N E xs ys
  | _, _, _ => False

theorem envOK_get {B : Box} {v : ℕ → ℝ} {N : ℕ} : ∀ (E : List Res) (xs ys : List ℝ) (k : ℕ) (r : Res),
    EnvOK B v N E xs ys → E[k]? = some r → RepOK B v N r (xs.getD k 0) (ys.getD k 0)
  | [], _, _, k, r, _, h => by simp at h
  | r0 :: E, x :: xs, y :: ys, 0, r, h, hk => by
    simp only [List.getElem?_cons_zero, Option.some.injEq] at hk; subst hk; exact h.1
  | r0 :: E, x :: xs, y :: ys, k + 1, r, h, hk => by
    simp only [List.getElem?_cons_succ] at hk
    simpa using envOK_get E xs ys k r h.2 hk
  | _ :: _, [], _, _, _, h, _ => by simp [EnvOK] at h
  | _ :: _, _ :: _, [], _, _, h, _ => by simp [EnvOK] at h

theorem ctr_of_out {B : Box} {v : ℕ → ℝ} (hv : InBox B v) {i : ℕ} (hi : B.length ≤ i) :
    v i = 0 ∧ ctr B i = 0 := by
  have hg : B.get i = Itv.zero := by simp [Box.get, List.getD, List.getElem?_eq_none hi]
  have := hv i; rw [hg] at this
  refine ⟨Itv.mem_zero.mp this, ?_⟩
  simp [ctr, hg, Itv.mid, Itv.zero, val]

/-- **Soundness of the evaluator.** -/
theorem ev_sound (B : Box) (v : ℕ → ℝ) (hv : InBox B v) (N : ℕ) (hN : B.length ≤ N) :
    ∀ (e : Ex) (E : List Res) (ρv ρc : List ℝ) (r : Res), EnvOK B v N E ρv ρc → ev B E e = some r →
      RepOK B v N r (e.eval v ρv) (e.eval (ctr B) ρc) := by
  intro e
  induction e with
  | var i =>
    intro E ρv ρc r hE hr; simp only [ev, Option.some.injEq] at hr; subst hr
    refine ⟨hv i, Itv.mem_pt _, fun j => if j = i then 1 else 0, memL_unit i, ?_⟩
    simp only [Ex.eval_var, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_range]
    split_ifs with h
    · simp [ctr]
    · have := ctr_of_out hv (i := i) (by omega); rw [this.1, this.2]; simp
  | const k =>
    intro E ρv ρc r hE hr; simp only [ev, Option.some.injEq] at hr; subst hr
    exact ⟨Itv.mem_ofInt k, Itv.mem_ofInt k, fun _ => 0, memL_nil (fun _ => rfl), by simp⟩
  | add a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rcases hb : ev B E b with _ | rb <;> rw [ha, hb] at hr <;>
      simp only [reduceCtorEq, Option.some.injEq] at hr
    subst hr
    obtain ⟨a1, a2, σa, ma, ea⟩ := iha E ρv ρc ra hE ha
    obtain ⟨b1, b2, σb, mb, eb⟩ := ihb E ρv ρc rb hE hb
    refine ⟨Itv.mem_add a1 b1, Itv.mem_add a2 b2, _, memL_add _ _ _ _ ma mb, ?_⟩
    simp only [Ex.eval_add, mul_add, Finset.sum_add_distrib]; rw [ea, eb]; ring
  | neg a iha =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rw [ha] at hr <;> simp only [reduceCtorEq, Option.some.injEq] at hr
    subst hr
    obtain ⟨a1, a2, σa, ma, ea⟩ := iha E ρv ρc ra hE ha
    refine ⟨Itv.mem_neg a1, Itv.mem_neg a2, _, memL_neg _ _ ma, ?_⟩
    simp only [Ex.eval_neg, mul_neg, Finset.sum_neg_distrib]; rw [ea]; ring
  | mul a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rcases hb : ev B E b with _ | rb <;> rw [ha, hb] at hr <;>
      simp only [reduceCtorEq, Option.some.injEq] at hr
    subst hr
    obtain ⟨a1, a2, σa, ma, ea⟩ := iha E ρv ρc ra hE ha
    obtain ⟨b1, b2, σb, mb, eb⟩ := ihb E ρv ρc rb hE hb
    refine ⟨Itv.mem_mul a1 b1, Itv.mem_mul a2 b2, _,
      memL_add _ _ _ _ (memL_smul _ _ a1 _ _ mb) (memL_smul _ _ b2 _ _ ma), ?_⟩
    have hs : ∑ i ∈ range N, (v i - ctr B i) * (a.eval v ρv * σb i + b.eval (ctr B) ρc * σa i)
        = a.eval v ρv * ∑ i ∈ range N, (v i - ctr B i) * σb i
          + b.eval (ctr B) ρc * ∑ i ∈ range N, (v i - ctr B i) * σa i := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun i _ => by ring)
    simp only [Ex.eval_mul]; rw [hs]
    have e1 : ∑ i ∈ range N, (v i - ctr B i) * σb i = b.eval v ρv - b.eval (ctr B) ρc := by rw [eb]; ring
    have e2 : ∑ i ∈ range N, (v i - ctr B i) * σa i = a.eval v ρv - a.eval (ctr B) ρc := by rw [ea]; ring
    rw [e1, e2]; ring
  | div a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rcases hb : ev B E b with _ | rb <;> rw [ha, hb] at hr <;>
      simp only [reduceCtorEq] at hr
    split_ifs at hr with hnz
    simp only [Option.some.injEq] at hr
    subst hr
    simp only [Bool.and_eq_true] at hnz
    obtain ⟨a1, a2, σa, ma, ea⟩ := iha E ρv ρc ra hE ha
    obtain ⟨b1, b2, σb, mb, eb⟩ := ihb E ρv ρc rb hE hb
    have hbv : b.eval v ρv ≠ 0 := Itv.nz_ne hnz.1 b1
    have hbc : b.eval (ctr B) ρc ≠ 0 := Itv.nz_ne hnz.2 b2
    have hinv := Itv.mem_inv hnz.1 b1
    have hq : (ra.cen.mul rb.cen.inv).mem (a.eval (ctr B) ρc / b.eval (ctr B) ρc) := by
      rw [div_eq_mul_one_div]; exact Itv.mem_mul a2 (Itv.mem_inv hnz.2 b2)
    refine ⟨?_, hq, _, memL_smul _ _ hinv _ _ (memL_add _ _ _ _ ma (memL_neg _ _ (memL_smul _ _ hq _ _ mb))), ?_⟩
    · simp only [Ex.eval_div]; rw [div_eq_mul_one_div]; exact Itv.mem_mul a1 hinv
    · set q := a.eval (ctr B) ρc / b.eval (ctr B) ρc
      have hs : ∑ i ∈ range N, (v i - ctr B i) * (1 / b.eval v ρv * (σa i + -(q * σb i)))
          = 1 / b.eval v ρv * (∑ i ∈ range N, (v i - ctr B i) * σa i
              - q * ∑ i ∈ range N, (v i - ctr B i) * σb i) := by
        simp only [Finset.mul_sum, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl (fun i _ => by ring)
      simp only [Ex.eval_div]; rw [hs]
      have e1 : ∑ i ∈ range N, (v i - ctr B i) * σb i = b.eval v ρv - b.eval (ctr B) ρc := by rw [eb]; ring
      have e2 : ∑ i ∈ range N, (v i - ctr B i) * σa i = a.eval v ρv - a.eval (ctr B) ρc := by rw [ea]; ring
      rw [e1, e2]
      have hqd : a.eval (ctr B) ρc = q * b.eval (ctr B) ρc := by simp only [q]; field_simp
      rw [hqd]
      field_simp
      ring

  | bv k =>
    intro E ρv ρc r hE hr
    exact envOK_get E ρv ρc k r hE hr
  | lett a b iha ihb =>
    intro E ρv ρc r hE hr
    simp only [ev] at hr
    rcases ha : ev B E a with _ | ra <;> rw [ha] at hr <;> simp only [reduceCtorEq] at hr
    exact ihb (ra :: E) _ _ r ⟨iha E ρv ρc ra hE ha, hE⟩ hr

/-! ## Upper bounds -/

/-- Σ_{i<n} s_i · (B_i − c_i)  as an interval. -/
def sumN (sl : List Itv) (B : Box) : ℕ → Itv
  | 0 => Itv.zero
  | n + 1 => (sumN sl B n).add ((sl.getD n Itv.zero).mul ((B.get n).dev (B.get n).mid))

theorem mem_sumN (sl : List Itv) (B : Box) (v σ : ℕ → ℝ) (hv : InBox B v) (hσ : MemL sl σ) :
    ∀ n, (sumN sl B n).mem (∑ i ∈ range n, (v i - ctr B i) * σ i) := by
  intro n
  induction n with
  | zero => simp [sumN, Itv.mem_zero]
  | succ n ih =>
    rw [Finset.sum_range_succ]
    refine Itv.mem_add ih ?_
    rw [mul_comm]; exact Itv.mem_mul (hσ n) (Itv.mem_dev _ (hv n))

/-- Upper bound of `e` over `B`: min of the plain bound and the centred (slope) bound. -/
def ub (B : Box) (e : Ex) : Option ℤ :=
  match ev B [] e with
  | some r => some (zmin r.enc.hi (r.cen.add (sumN r.sl B B.length)).hi)
  | none => none

/-- **ub_sound.**  `ub B e = some u` ⟹ e(v) ≤ u for every v in B. -/
theorem ub_sound {B : Box} {e : Ex} {u : ℤ} (h : ub B e = some u) {v : ℕ → ℝ} (hv : InBox B v) :
    e.eval v [] ≤ val u := by
  unfold ub at h
  rcases hr : ev B [] e with _ | r <;> rw [hr] at h <;> simp only [reduceCtorEq, Option.some.injEq] at h
  subst h
  obtain ⟨h1, h2, σ, hσ, he⟩ := ev_sound B v hv B.length le_rfl e [] [] [] r trivial hr
  have hc := Itv.mem_add h2 (mem_sumN r.sl B v σ hv hσ B.length)
  rw [← he] at hc
  rw [zmin_eq]; rcases le_total r.enc.hi (r.cen.add (sumN r.sl B B.length)).hi with hh | hh
  · rw [min_eq_left hh]; exact h1.2
  · rw [min_eq_right hh]; exact hc.2

end BoydTeam.T7
