/-
T7 (Lean team, AI-written, 13 Dec 2026, unrefereed).  m = 4 branch and bound with the program's CLOSED-FORM
elimination of the last free parameter γ3 (schur_rig3.enclose): the box no longer has an I3 coordinate.

At a point v = (S, K, I1, I2) the objective is a quadratic in g = γ3:
  sig·I4 − 8 sinh x ≤ F(g) := A + B g + D g²,
  A = sig·A4 + 8S(1−γ1²)(1−γ2²) − 8S,  B = sig·B4,  D = sig·D4 − 8S(1−γ1²)(1−γ2²),
where C4 = A4 + B4 γ3 + D4 γ3² (`C4_split`), and g ranges over J = [gL, gH] ∩ [−1, 1],
gL = (lo3 − C3)/Sl3, gH = (hi3 − C3)/Sl3, Sl3 = 6S(1−γ1²)(1−γ2²)  (from lo3 ≤ I3 = C3 + Sl3 g ≤ hi3).
A leaf box passes if one of:
  * cap:      4S(1−γ1²)(1−γ2²) < 1 on the box;
  * vertex:   D < 0 on the box and A − B²/(4D) < T on the box (the global maximum of a concave parabola);
  * convex:   D ≥ 0 on the box and F(gL), F(gH), F(1), F(−1) < T on the box (a convex function on J is at most its value
              at an end point of J, and each end point of J is one of gL, gH, −1, 1).
The constants lo3, hi3 enter as two extra box coordinates (4, 5) of width one grid unit.
Soundness: `check4CF_sound : check4CF … = true → BoydTeam.T3.RemBound4 …`.
-/
import GodelMonodromy.BoydTeam.T7.Rem4

set_option linter.constructorNameAsVariable false

namespace BoydTeam.T7.Rem4CF

open BoydTeam.T7 BoydTeam.T7.Ex BoydTeam.T7.Rem3 BoydTeam.T7.Rem4
open BoydTeam.T3 (RemBound4 In1 In2 In3 In4)

/-! ## Algebra -/

/-- γ3-free part of C4 (divided by S), with a = γ1, b = γ2. -/
noncomputable def A4r (K a b : ℝ) : ℝ :=
  a ^ 2 * (a ^ 2 * (-8 * b ^ 3 - 24 * K * b ^ 2 + (8 - 32 * K ^ 2) * b + (8 * K - 16 * K ^ 3))
    + (8 * b ^ 3 + 32 * K * b ^ 2 + (32 * K ^ 2 - 8) * b)) - 8 * K * b ^ 2

theorem C4_split (S K a b g e f : ℝ) : BoydF345A.SchurAlgebra5.C4 S K a b g e f =
    S * A4r K a b + (-16 * S * (a * ((1 - a ^ 2) * ((1 - b ^ 2) * (b + K))))) * g
      + (-8 * S * (b * ((1 - a ^ 2) * (1 - b ^ 2)))) * g ^ 2 := by
  unfold BoydF345A.SchurAlgebra5.C4 A4r; ring

/-- Concave parabola: A + B g + D g² ≤ A − B²/(4D) when D < 0. -/
theorem quad_le_vertex {A B D g : ℝ} (hD : D < 0) : A + B * g + D * g ^ 2 ≤ A - B * B / (4 * D) := by
  have h4 : 4 * D < 0 := by linarith
  set q := B * B / (4 * D) with hq
  have hq' : q * (4 * D) = B * B := div_mul_cancel₀ _ (ne_of_lt h4)
  have hX : (B * g + D * g ^ 2 + q) * (4 * D) = (2 * D * g + B) ^ 2 := by rw [add_mul, hq']; ring
  have hX0 : B * g + D * g ^ 2 + q ≤ 0 := by
    by_contra hc; push Not at hc
    have : (B * g + D * g ^ 2 + q) * (4 * D) < 0 := mul_neg_of_pos_of_neg hc h4
    nlinarith [sq_nonneg (2 * D * g + B)]
  linarith

/-- Convex parabola on [p, q]: the value is at most the larger end value. -/
theorem quad_le_ends {A B D p q g : ℝ} (hD : 0 ≤ D) (hp : p ≤ g) (hq : g ≤ q) :
    A + B * g + D * g ^ 2 ≤ max (A + B * p + D * p ^ 2) (A + B * q + D * q ^ 2) := by
  rcases eq_or_lt_of_le (le_trans hp hq) with hpq | hpq
  · have : g = p := le_antisymm (hpq ▸ hq) hp
    subst this; exact le_max_left _ _
  · have hqp : 0 < q - p := by linarith
    have iden : (q - g) * (A + B * p + D * p ^ 2) + (g - p) * (A + B * q + D * q ^ 2)
        - (q - p) * (A + B * g + D * g ^ 2) = D * (q - g) * (g - p) * (q - p) := by ring
    have hnn : 0 ≤ D * (q - g) * (g - p) * (q - p) := by
      have := mul_nonneg (mul_nonneg (mul_nonneg hD (by linarith : (0:ℝ) ≤ q - g)) (by linarith : (0:ℝ) ≤ g - p))
        hqp.le
      exact this
    set M := max (A + B * p + D * p ^ 2) (A + B * q + D * q ^ 2)
    have h1 : (q - g) * (A + B * p + D * p ^ 2) ≤ (q - g) * M :=
      mul_le_mul_of_nonneg_left (le_max_left _ _) (by linarith)
    have h2 : (g - p) * (A + B * q + D * q ^ 2) ≤ (g - p) * M :=
      mul_le_mul_of_nonneg_left (le_max_right _ _) (by linarith)
    have h3 : (q - p) * (A + B * g + D * g ^ 2) ≤ (q - p) * M := by nlinarith
    exact le_of_mul_le_mul_left h3 hqp

/-! ## Expressions (box coordinates 0 = S, 1 = K, 2 = I1, 3 = I2, 4 = lo3, 5 = hi3) -/

/-- Wrap: let γ1, 1−γ1², γ2, 1−γ2²; inside, bv0 = 1−γ2², bv1 = γ2, bv2 = 1−γ1², bv3 = γ1. -/
def pre (x : Ex) : Ex := lett eG1 (lett (omB 0) (lett Rem4.eG2 (lett (omB 0) x)))

def sq (x : Ex) : Ex := mul x x
/-- A4r(K, a, b). -/
def eA4r (a b : Ex) : Ex :=
  sub (mul (sq a) (add (mul (sq a) (add (add (add (mul (const (-8)) (mul b (sq b)))
        (mul (const (-24)) (mul eK (sq b)))) (mul (sub (const 8) (mul (const 32) (sq eK))) b))
        (sub (mul (const 8) eK) (mul (const 16) (mul eK (sq eK))))))
      (add (add (mul (const 8) (mul b (sq b))) (mul (const 32) (mul eK (sq b))))
        (mul (sub (mul (const 32) (sq eK)) (const 8)) b))))
    (mul (const 8) (mul eK (sq b)))
/-- 8 S (1−γ1²)(1−γ2²). -/
def eTop : Ex := mul (const 8) (mul eS (mul (bv 2) (bv 0)))
def eA (sig : ℤ) : Ex := add (mul (const sig) (mul eS (eA4r (bv 3) (bv 1)))) (sub eTop (mul (const 8) eS))
def eB (sig : ℤ) : Ex :=
  mul (const sig) (mul (const (-16)) (mul eS (mul (bv 3) (mul (bv 2) (mul (bv 0) (add (bv 1) eK))))))
def eD (sig : ℤ) : Ex :=
  sub (mul (const sig) (mul (const (-8)) (mul eS (mul (bv 1) (mul (bv 2) (bv 0)))))) eTop
/-- Sl3 = 6 S (1−γ1²)(1−γ2²). -/
def eSl3 : Ex := mul (const 6) (mul eS (mul (bv 2) (bv 0)))
def egL : Ex := div (sub (var 4) (eC3 (bv 3) (bv 2) (bv 1))) eSl3
def egH : Ex := div (sub (var 5) (eC3 (bv 3) (bv 2) (bv 1))) eSl3
def eF (sig : ℤ) (g : Ex) : Ex := add (eA sig) (add (mul (eB sig) g) (mul (eD sig) (mul g g)))
def eV (sig : ℤ) : Ex := sub (eA sig) (div (mul (eB sig) (eB sig)) (mul (const 4) (eD sig)))
def eCapB : Ex := mul (const 4) (mul eS (mul (bv 2) (bv 0)))

/-! ## Leaf test and checker -/

def ubLt (B : Box) (e : Ex) (t : ℚ) : Bool :=
  match ub B e with | some u => decide ((u : ℚ) < t * D) | none => false

def ubNonpos (B : Box) (e : Ex) : Bool :=
  match ub B e with | some u => decide (u ≤ 0) | none => false

def leafCF (sig : ℤ) (T : ℚ) (B : Box) : Bool :=
  ubLt B (pre eCapB) 1 ||
  (ubLt B (pre (eD sig)) 0 && ubLt B (pre (eV sig)) T) ||
  (ubNonpos B (pre (neg (eD sig))) && ubLt B (pre (eF sig egL)) T && ubLt B (pre (eF sig egH)) T &&
    ubLt B (pre (eF sig (const 1))) T && ubLt B (pre (eF sig (const (-1)))) T)

def checkCF (sig : ℤ) (T : ℚ) : BTree → Box → Bool
  | .leaf B', B => subL B B' && leafCF sig T B'
  | .node i c l r, B => checkCF sig T l (lhalf B i c) && checkCF sig T r (rhalf B i c)

theorem ubLt_sound {B : Box} {e : Ex} {t : ℚ} (h : ubLt B e t = true) {v : ℕ → ℝ} (hv : InBox B v) :
    e.eval v [] < (t : ℝ) ∧ DenOK v [] e := by
  unfold ubLt at h
  rcases hu : ub B e with _ | u <;> rw [hu] at h <;> simp only [Bool.false_eq_true, decide_eq_true_eq] at h
  exact ⟨lt_of_le_of_lt (ub_sound hu hv) (val_lt_of h), ub_den hu hv⟩

theorem ubNonpos_sound {B : Box} {e : Ex} (h : ubNonpos B e = true) {v : ℕ → ℝ} (hv : InBox B v) :
    e.eval v [] ≤ 0 := by
  unfold ubNonpos at h
  rcases hu : ub B e with _ | u <;> rw [hu] at h <;> simp only [Bool.false_eq_true, decide_eq_true_eq] at h
  refine le_trans (ub_sound hu hv) ?_
  unfold val; exact div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast h) D_posR.le

/-- What a passing leaf gives at a point. -/
def GoodCF (sig : ℤ) (T : ℚ) (v : ℕ → ℝ) : Prop :=
  ((pre eCapB).eval v [] < 1 ∧ DenOK v [] (pre eCapB)) ∨
  ((pre (eD sig)).eval v [] < 0 ∧ (pre (eV sig)).eval v [] < T ∧ DenOK v [] (pre (eV sig))) ∨
  ((pre (neg (eD sig))).eval v [] ≤ 0 ∧ (pre (eF sig egL)).eval v [] < T ∧ (pre (eF sig egH)).eval v [] < T ∧
    (pre (eF sig (const 1))).eval v [] < T ∧ (pre (eF sig (const (-1)))).eval v [] < T ∧
    DenOK v [] (pre (eF sig egL)) ∧ DenOK v [] (pre (eF sig egH)))

theorem leafCF_sound {sig : ℤ} {T : ℚ} {B : Box} (h : leafCF sig T B = true) {v : ℕ → ℝ} (hv : InBox B v) :
    GoodCF sig T v := by
  unfold leafCF at h
  simp only [Bool.or_eq_true, Bool.and_eq_true] at h
  rcases h with (h | ⟨h1, h2⟩) | ⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩
  · exact Or.inl (ubLt_sound h hv)
  · have a := ubLt_sound h1 hv; have b := ubLt_sound h2 hv
    exact Or.inr (Or.inl ⟨by simpa using a.1, b.1, b.2⟩)
  · have a := ubLt_sound h1 hv; have b := ubLt_sound h2 hv
    exact Or.inr (Or.inr ⟨ubNonpos_sound h0 hv, a.1, b.1, (ubLt_sound h3 hv).1, (ubLt_sound h4 hv).1, a.2, b.2⟩)

theorem checkCF_sound {sig : ℤ} {T : ℚ} : ∀ (t : BTree) (B : Box), checkCF sig T t B = true →
    ∀ v, InBox B v → GoodCF sig T v
  | .leaf B', B, h, v, hv => by
    unfold checkCF at h; rw [Bool.and_eq_true] at h
    exact leafCF_sound h.2 (subL_inBox B B' h.1 v hv)
  | .node i c l r, B, h, v, hv => by
    unfold checkCF at h
    rw [Bool.and_eq_true] at h
    rcases halves_cover hv i c with h' | h'
    · exact checkCF_sound l _ h.1 v h'
    · exact checkCF_sound r _ h.2 v h'

def box6 (sI kI i1I i2I l3I h3I : Itv) : Box := [sI, kI, i1I, i2I, l3I, h3I]

def sideCF (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I l3I h3I : Itv) (lo1 hi1 lo2 hi2 lo3 hi3 : ℚ) : Bool :=
  (decide (sig = 1) || decide (sig = -1)) && decide (0 ≤ x1) && decide (x2 ≤ 1) &&
  decide ((sI.lo : ℚ) ≤ sinhLo x1 * D) && decide (sinhHi x2 * D ≤ sI.hi) &&
  decide ((kI.lo : ℚ) ≤ coshLo x1 * D) && decide (coshHi x2 * D ≤ kI.hi) &&
  decide ((i1I.lo : ℚ) ≤ lo1 * D) && decide (hi1 * D ≤ i1I.hi) &&
  decide ((i2I.lo : ℚ) ≤ lo2 * D) && decide (hi2 * D ≤ i2I.hi) &&
  decide ((l3I.lo : ℚ) ≤ lo3 * D) && decide (lo3 * D ≤ l3I.hi) &&
  decide ((h3I.lo : ℚ) ≤ hi3 * D) && decide (hi3 * D ≤ h3I.hi) && decide (0 < sI.lo)

/-- **Certificate check, m = 4, closed form in γ3.** -/
def check4CF (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I l3I h3I : Itv) (lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ)
    (t : BTree) : Bool :=
  sideCF sig x1 x2 sI kI i1I i2I l3I h3I lo1 hi1 lo2 hi2 lo3 hi3 && checkCF sig T t (box6 sI kI i1I i2I l3I h3I)

/-! ## Soundness -/

theorem pre_den {v : ℕ → ℝ} {x y : Ex} (h : DenOK v [] (pre y)) (hx : ∀ ρ, DenOK v ρ x) : DenOK v [] (pre x) := by
  obtain ⟨a, b, c, d, -⟩ := h
  exact ⟨a, b, c, d, hx _⟩

theorem den_eA (sig : ℤ) (v : ℕ → ℝ) (ρ : List ℝ) : DenOK v ρ (eA sig) := by
  simp [DenOK, eA, eA4r, eTop, eS, eK, sq, Ex.sub]
theorem den_eB (sig : ℤ) (v : ℕ → ℝ) (ρ : List ℝ) : DenOK v ρ (eB sig) := by
  simp [DenOK, eB, eS, eK]
theorem den_eD (sig : ℤ) (v : ℕ → ℝ) (ρ : List ℝ) : DenOK v ρ (eD sig) := by
  simp [DenOK, eD, eTop, eS, Ex.sub]
theorem den_eFc (sig k : ℤ) (v : ℕ → ℝ) (ρ : List ℝ) : DenOK v ρ (eF sig (const k)) :=
  ⟨den_eA sig v ρ, ⟨den_eB sig v ρ, trivial⟩, den_eD sig v ρ, trivial, trivial⟩

noncomputable def pt6 (S K i1 i2 l3 h3 : ℝ) : ℕ → ℝ
  | 0 => S
  | 1 => K
  | 2 => i1
  | 3 => i2
  | 4 => l3
  | 5 => h3
  | _ => 0

set_option maxHeartbeats 2000000 in
theorem rem4CF_of_good {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ} {sI kI i1I i2I l3I h3I : Itv}
    (hside : sideCF sig x1 x2 sI kI i1I i2I l3I h3I lo1 hi1 lo2 hi2 lo3 hi3 = true)
    (hgood : ∀ v, InBox (box6 sI kI i1I i2I l3I h3I) v → GoodCF sig T v) :
    RemBound4 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T := by
  intro x γ1 γ2 γ3 γ4 hx1 hx2 hg1 hg2 hg3 hg4 hl1 hh1 hl2 hh2 hl3 hh3
  simp only [sideCF, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hside
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hsig, hx0⟩, hx21⟩, hs1⟩, hs2⟩, hk1⟩, hk2⟩, hb1⟩, hb2⟩, hb3⟩, hb4⟩, hc1⟩, hc2⟩,
    hc3⟩, hc4⟩, hSpos⟩ := hside
  set S := Real.sinh x with hSdef
  set K := Real.cosh x with hKdef
  obtain ⟨s1, s2, c1, c2⟩ := sinh_cosh_mem hx0 hx1 hx2 hx21
  have s1 : val sI.lo ≤ S := le_trans (val_le_of hs1) s1
  have s2 : S ≤ val sI.hi := le_trans s2 (le_val_of hs2)
  have c1 : val kI.lo ≤ K := le_trans (val_le_of hk1) c1
  have c2 : K ≤ val kI.hi := le_trans c2 (le_val_of hk2)
  have hS : 0 < S := lt_of_lt_of_le (val_pos hSpos) s1
  set i1 := In1 x γ1 with hi1def
  set i2 := In2 x γ1 γ2 with hi2def
  have hv : InBox (box6 sI kI i1I i2I l3I h3I) (pt6 S K i1 i2 (lo3 : ℝ) (hi3 : ℝ)) := by
    intro j
    match j with
    | 0 => exact ⟨s1, s2⟩
    | 1 => exact ⟨c1, c2⟩
    | 2 => exact ⟨le_trans (val_le_of hb1) hl1, le_trans hh1 (le_val_of hb2)⟩
    | 3 => exact ⟨le_trans (val_le_of hb3) hl2, le_trans hh2 (le_val_of hb4)⟩
    | 4 => exact ⟨val_le_of hc1, le_val_of hc2⟩
    | 5 => exact ⟨val_le_of hc3, le_val_of hc4⟩
    | j + 6 => simp [box6, Box.get, pt6, Itv.mem_zero]
  have hgd := hgood _ hv
  set p := pt6 S K i1 i2 (lo3 : ℝ) (hi3 : ℝ) with hp
  have eG1' : eG1.eval p [] = γ1 := by
    simp only [eG1, eS, Ex.eval_div, Ex.eval_mul, Ex.eval_const, Ex.eval_var, hp, pt6]
    show i1 / (((2 : ℤ) : ℝ) * S) = γ1
    rw [hi1def, In1, C1_eq5]; simp only [← hSdef]; push_cast
    rw [div_eq_iff (by positivity)]; ring
  have eG2' : ((mul (const 4) (mul eS (bv 0))).eval p [1 - γ1 * γ1, γ1] ≠ 0) →
      Rem4.eG2.eval p [1 - γ1 * γ1, γ1] = γ2 := by
    intro hd
    simp only [eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, List.getD_cons_zero, hp, pt6] at hd
    simp only [Rem4.eG2, eS, eK, Ex.eval_div, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv,
      List.getD_cons_zero, List.getD_cons_succ, hp, pt6]
    rw [hi2def, In2, C2_eq5]; simp only [← hSdef, ← hKdef]; push_cast at hd ⊢
    rw [div_eq_iff hd]; ring
  -- the four-level environment
  set ρ4 : List ℝ := [1 - γ2 * γ2, γ2, 1 - γ1 * γ1, γ1] with hρ4
  have pre_eval : ∀ x : Ex, DenOK p [] (pre x) → (pre x).eval p [] = x.eval p ρ4 ∧ DenOK p ρ4 x ∧
      (mul (const 4) (mul eS (bv 0))).eval p [1 - γ1 * γ1, γ1] ≠ 0 := by
    intro x hd
    obtain ⟨-, hd⟩ := hd
    rw [eG1'] at hd
    obtain ⟨-, hd⟩ := hd
    rw [omB_eval] at hd
    obtain ⟨⟨-, -, hd2⟩, hd⟩ := hd
    rw [eG2' hd2] at hd
    obtain ⟨-, hd⟩ := hd
    rw [omB_eval] at hd
    refine ⟨?_, hd, hd2⟩
    simp only [pre, Ex.eval_lett, eG1', omB_eval, eG2' hd2]
    rfl
  -- evaluations in ρ4
  have evA : (eA sig).eval p ρ4 = sig * (S * A4r K γ1 γ2) + 8 * (S * ((1 - γ1 * γ1) * (1 - γ2 * γ2))) - 8 * S := by
    simp only [eA, eA4r, eTop, sq, eS, eK, Ex.eval_add, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var,
      Ex.eval_bv, hρ4, List.getD_cons_zero, List.getD_cons_succ, hp, pt6]
    unfold A4r; push_cast; ring
  have evB : (eB sig).eval p ρ4 = sig * (-16 * S * (γ1 * ((1 - γ1 * γ1) * ((1 - γ2 * γ2) * (γ2 + K))))) := by
    simp only [eB, eS, eK, Ex.eval_add, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, hρ4,
      List.getD_cons_zero, List.getD_cons_succ, hp, pt6]
    push_cast; ring
  have evD : (eD sig).eval p ρ4 = sig * (-8 * S * (γ2 * ((1 - γ1 * γ1) * (1 - γ2 * γ2))))
      - 8 * (S * ((1 - γ1 * γ1) * (1 - γ2 * γ2))) := by
    simp only [eD, eTop, eS, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, hρ4,
      List.getD_cons_zero, List.getD_cons_succ, hp, pt6]
    push_cast; ring
  -- the true objective as a quadratic in γ3
  have hF : ∀ g : Ex, (eF sig g).eval p ρ4 =
      (eA sig).eval p ρ4 + (eB sig).eval p ρ4 * g.eval p ρ4 + (eD sig).eval p ρ4 * (g.eval p ρ4) ^ 2 := by
    intro g; simp only [eF, Ex.eval_add, Ex.eval_mul]; ring
  set Fq : ℝ → ℝ := fun g => (eA sig).eval p ρ4 + (eB sig).eval p ρ4 * g + (eD sig).eval p ρ4 * g ^ 2 with hFq
  have a1 := one_sub_sq_nonneg' hg1
  have a2 := one_sub_sq_nonneg' hg2
  have a3 := one_sub_sq_nonneg' hg3
  have hobj : (sig : ℝ) * In4 x γ1 γ2 γ3 γ4 - 2 * 4 * Real.sinh x ≤ Fq γ3 := by
    set Sl := 2 * 4 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (1 - γ3 ^ 2) with hSl
    have hSl0 : 0 ≤ Sl := by
      have := mul_nonneg (mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 2 * 4 * S) a1) a2) a3
      exact this
    have hsg : (sig : ℝ) * γ4 ≤ 1 := by
      rcases hsig with hs | hs <;> subst hs <;> push_cast <;> linarith [abs_le.mp hg4]
    have hmul : (sig : ℝ) * (Sl * γ4) ≤ Sl := by
      have := mul_le_mul_of_nonneg_left hsg hSl0
      have e : (sig : ℝ) * (Sl * γ4) = Sl * (sig * γ4) := by ring
      rw [e]; simpa using this
    have key : (sig : ℝ) * In4 x γ1 γ2 γ3 γ4 - 2 * 4 * Real.sinh x = Fq γ3 + ((sig : ℝ) * (Sl * γ4) - Sl) := by
      simp only [hFq, evA, evB, evD]
      rw [In4, C4_split, hSl]; simp only [← hSdef, ← hKdef]; ring
    rw [key]; linarith
  rcases hgd with ⟨hlt, hden⟩ | ⟨hDneg, hVlt, hden⟩ | ⟨hDnn, hL, hH, h1, hm1, hdL, hdH⟩
  · -- cap
    right
    obtain ⟨hval, -, -⟩ := pre_eval _ hden
    rw [hval] at hlt
    simp only [eCapB, eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, hρ4, List.getD_cons_zero,
      List.getD_cons_succ, hp, pt6] at hlt
    have e : 4 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) = ((4 : ℤ) : ℝ) * (S * ((1 - γ1 * γ1) * (1 - γ2 * γ2))) := by
      rw [hSdef]; push_cast; ring
    rw [e]; exact hlt
  · -- vertex
    left
    obtain ⟨hval, hdenV, -⟩ := pre_eval _ hden
    rw [hval] at hVlt
    have hD' : (eD sig).eval p ρ4 < 0 := by
      have := hDneg; rw [(pre_eval (eD sig) (pre_den hden (den_eD sig p))).1] at this; exact this
    have hV : (eV sig).eval p ρ4 = (eA sig).eval p ρ4 - (eB sig).eval p ρ4 * (eB sig).eval p ρ4 /
        (((4 : ℤ) : ℝ) * (eD sig).eval p ρ4) := by
      simp only [eV, Ex.eval_sub, Ex.eval_div, Ex.eval_mul, Ex.eval_const]
    rw [hV] at hVlt
    have := quad_le_vertex (A := (eA sig).eval p ρ4) (B := (eB sig).eval p ρ4) (g := γ3) hD'
    push_cast at hVlt this
    have : Fq γ3 < T := by simp only [hFq]; linarith
    linarith
  · -- convex
    left
    obtain ⟨hvL, hdL', hd2⟩ := pre_eval _ hdL
    obtain ⟨hvH, hdH', -⟩ := pre_eval _ hdH
    rw [hvL, hF] at hL; rw [hvH, hF] at hH
    have hDnn' : 0 ≤ (eD sig).eval p ρ4 := by
      have hdn : DenOK p [] (pre (neg (eD sig))) := pre_den hdL (fun ρ => den_eD sig p ρ)
      rw [(pre_eval _ hdn).1] at hDnn
      simp only [Ex.eval_neg] at hDnn; linarith
    have h1' : Fq 1 < T := by
      have hd1 : DenOK p [] (pre (eF sig (const 1))) := pre_den hdL (den_eFc sig _ p)
      rw [(pre_eval _ hd1).1, hF] at h1; simpa [hFq] using h1
    have hm1' : Fq (-1) < T := by
      have hd1 : DenOK p [] (pre (eF sig (const (-1)))) := pre_den hdL (den_eFc sig _ p)
      rw [(pre_eval _ hd1).1, hF] at hm1; simpa [hFq] using hm1
    -- the feasible interval for γ3
    have hγ2den := eG2' hd2
    have hSl3 : eSl3.eval p ρ4 ≠ 0 := by
      have : DenOK p ρ4 egL := hdL'.2.1.2
      exact this.2.2
    have hSl3v : eSl3.eval p ρ4 = 6 * (S * ((1 - γ1 * γ1) * (1 - γ2 * γ2))) := by
      simp only [eSl3, eS, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, hρ4, List.getD_cons_zero,
        List.getD_cons_succ, hp, pt6]; push_cast; ring
    have hpos : 0 < eSl3.eval p ρ4 := by
      rw [hSl3v] at hSl3 ⊢
      have h0 : 0 ≤ 6 * (S * ((1 - γ1 * γ1) * (1 - γ2 * γ2))) := by
        have := mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 6) hS.le)
          (mul_nonneg (show (0:ℝ) ≤ 1 - γ1 * γ1 by rw [← pow_two]; exact a1) (show (0:ℝ) ≤ 1 - γ2 * γ2 by rw [← pow_two]; exact a2))
        simpa [mul_assoc] using this
      exact lt_of_le_of_ne h0 (Ne.symm hSl3)
    have hC3 : (eC3 (bv 3) (bv 2) (bv 1)).eval p ρ4 = BoydF345A.SchurAlgebra5.C3 S K γ1 γ2 γ3 0 0 := by
      rw [C3_eq5]
      simp only [eC3, eS, eK, Ex.eval_add, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv, hρ4,
        List.getD_cons_zero, List.getD_cons_succ, hp, pt6]; push_cast; ring
    have hI3 : In3 x γ1 γ2 γ3 = BoydF345A.SchurAlgebra5.C3 S K γ1 γ2 γ3 0 0 + eSl3.eval p ρ4 * γ3 := by
      rw [In3, hSl3v]; simp only [← hSdef, ← hKdef]; ring
    have hgL : egL.eval p ρ4 ≤ γ3 := by
      simp only [egL, Ex.eval_div, Ex.eval_sub, Ex.eval_var, hp, pt6]
      rw [hC3, div_le_iff₀ hpos]; rw [hI3] at hl3; linarith
    have hgH : γ3 ≤ egH.eval p ρ4 := by
      simp only [egH, Ex.eval_div, Ex.eval_sub, Ex.eval_var, hp, pt6]
      rw [hC3, le_div_iff₀ hpos]; rw [hI3] at hh3; linarith
    have hg31 := abs_le.mp hg3
    -- end points of J = [max(gL, -1), min(gH, 1)]
    have hlo : max (egL.eval p ρ4) (-1) ≤ γ3 := max_le hgL hg31.1
    have hhi : γ3 ≤ min (egH.eval p ρ4) 1 := le_min hgH hg31.2
    have hconv := quad_le_ends (A := (eA sig).eval p ρ4) (B := (eB sig).eval p ρ4) hDnn' hlo hhi
    have e1 : Fq (max (egL.eval p ρ4) (-1)) < T := by
      rcases le_total (egL.eval p ρ4) (-1) with h | h
      · rw [max_eq_right h]; exact hm1'
      · rw [max_eq_left h]; simpa [hFq] using hL
    have e2 : Fq (min (egH.eval p ρ4) 1) < T := by
      rcases le_total (egH.eval p ρ4) 1 with h | h
      · rw [min_eq_left h]; simpa [hFq] using hH
      · rw [min_eq_right h]; exact h1'
    have : Fq γ3 < T := lt_of_le_of_lt hconv (max_lt e1 e2)
    linarith

/-- **check4CF_sound**: a passing closed-form certificate proves T3's `RemBound4`. -/
theorem check4CF_sound {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T : ℚ} {sI kI i1I i2I l3I h3I : Itv} {t : BTree}
    (h : check4CF sig x1 x2 sI kI i1I i2I l3I h3I lo1 hi1 lo2 hi2 lo3 hi3 T t = true) :
    RemBound4 sig x1 x2 lo1 hi1 lo2 hi2 lo3 hi3 T := by
  unfold check4CF at h; rw [Bool.and_eq_true] at h
  exact rem4CF_of_good h.1 (checkCF_sound t _ h.2)

/-- Generator (compiled code only). -/
def genCF (sig : ℤ) (T : ℚ) : ℕ → Box → Option BTree
  | 0, B => if leafCF sig T B then some (.leaf B) else none
  | n + 1, B =>
    if leafCF sig T B then some (.leaf B) else
      let i := widest B
      let c := (B.get i).mid
      match genCF sig T n (lhalf B i c) with
      | none => none
      | some l => match genCF sig T n (rhalf B i c) with
        | none => none
        | some r => some (.node i c l r)

end BoydTeam.T7.Rem4CF

#print axioms BoydTeam.T7.Rem4CF.check4CF_sound
