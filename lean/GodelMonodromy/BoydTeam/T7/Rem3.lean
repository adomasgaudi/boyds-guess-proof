/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  The Schur-remainder branch and bound for m = 3,
checked by the Lean kernel.

## The statement (`RemBound3`)
A real Schur function c = e^{-x} exp(Σ I_n z^n / n) has Schur parameters γ0 = e^{-x}, γ1, γ2, γ3 ∈ [-1, 1] and
(BOYD-F345 (2.2); Lean: `BoydF345.SchurAlgebra3.schur_I_formula`), with S = sinh x, K = cosh x,
  I1 = C1 + 2 S γ1,  I2 = C2 + 4 S (1-γ1²) γ2,  I3 = C3 + 6 S (1-γ1²)(1-γ2²) γ3.
`RemBound3 sig x1 x2 lo1 hi1 lo2 hi2 T` says: for every such data with x ∈ [x1, x2], I1 ∈ [lo1, hi1],
I2 ∈ [lo2, hi2],
      sig · I3 − 6 sinh x < T     or     4 sinh x (1 − γ1²) < 1.
This is what `schur_rig3.prove_box(3, sig, x1, x2, [lo1, lo2], [hi1, hi2], T, sub=True, cap=True)` (and
`unified/spec_schur.prove_remainder`) claim; the second alternative gives |S_3| < 3 by Lemma S0'.

## The checker
Coordinates (S, K, I1, I2) ranging over the box [sinhLo x1, sinhHi x2] × [coshLo x1, coshHi x2] × [lo1, hi1]
× [lo2, hi2].  In these coordinates the feasible set IS the box, and
  γ1 = I1 / (2S),   γ2 = (I2 − C2) / (4 S (1 − γ1²)),
  sig·I3 − 6 sinh x ≤ Φ := sig·C3 + 6 S (1−γ1²)(1−γ2²) − 6 S       (|γ3| ≤ 1).
A leaf box passes if the verified upper bound (`Slope.ub`) of Φ is < T, or that of 4 S (1 − γ1²) is < 1.
`checkT tree B` checks an explicitly given box tree (cut values stored as literals).
Soundness: `checkT_sound`, `rem3_of_good`, `check3T_sound`.
-/
import GodelMonodromy.BoydTeam.T7.Slope
import GodelMonodromy.BoydTeam.T7.SinhCosh
import GodelMonodromy.BoydF345.SchurAlgebra3

namespace BoydTeam.T7.Rem3

open BoydTeam.T7 BoydTeam.T7.Ex
open BoydF345.SchurAlgebra3 (C1 C2 C3)

/-! ## The statement -/

/-- **Schur remainder bound, m = 3** (the claim of `schur_rig3.prove_box` with `sub = True, cap = True`). -/
def RemBound3 (sig : ℤ) (x1 x2 lo1 hi1 lo2 hi2 T : ℚ) : Prop :=
  ∀ x γ1 γ2 γ3 : ℝ, (x1 : ℝ) ≤ x → x ≤ (x2 : ℝ) → |γ1| ≤ 1 → |γ2| ≤ 1 → |γ3| ≤ 1 →
    (lo1 : ℝ) ≤ C1 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3 + 2 * 1 * Real.sinh x * γ1 →
    C1 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3 + 2 * 1 * Real.sinh x * γ1 ≤ (hi1 : ℝ) →
    (lo2 : ℝ) ≤ C2 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3 + 2 * 2 * Real.sinh x * (1 - γ1 ^ 2) * γ2 →
    C2 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3 + 2 * 2 * Real.sinh x * (1 - γ1 ^ 2) * γ2 ≤ (hi2 : ℝ) →
    (sig : ℝ) * (C3 (Real.sinh x) (Real.cosh x) γ1 γ2 γ3
        + 2 * 3 * Real.sinh x * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * γ3) - 2 * 3 * Real.sinh x < (T : ℝ)
      ∨ 4 * Real.sinh x * (1 - γ1 ^ 2) < 1

/-! ## Expressions in the coordinates 0 = S, 1 = K, 2 = I1, 3 = I2 -/

def eS : Ex := var 0
def eK : Ex := var 1
/-- γ1 = I1 / (2S). -/
def eG1 : Ex := div (var 2) (mul (const 2) eS)
/-- 1 − γ1², with γ1 = `bv 0`. -/
def eOm1 : Ex := sub (const 1) (mul (bv 0) (bv 0))
/-- γ2 = (I2 − C2)/(4 S (1 − γ1²)),  C2 = −4 S K γ1²,  with 1 − γ1² = `bv 0`, γ1 = `bv 1`. -/
def eG2 : Ex :=
  div (sub (var 3) (mul (const (-4)) (mul eS (mul eK (mul (bv 1) (bv 1)))))) (mul (const 4) (mul eS (bv 0)))
/-- Φ / S with γ2 = `bv 0`, 1 − γ1² = `bv 1`, γ1 = `bv 2`:
sig·( −6 γ1 (1−γ1²) γ2 (γ2 + 2K) + (8K² − 2) γ1³ ) + 6 ((1−γ1²)(1−γ2²) − 1). -/
def ePhiCore (sig : ℤ) : Ex :=
  add (mul (const sig)
      (add (mul (const (-6)) (mul (bv 2) (mul (bv 1) (mul (bv 0) (add (bv 0) (mul (const 2) eK))))))
        (mul (sub (mul (const 8) (mul eK eK)) (const 2)) (mul (bv 2) (mul (bv 2) (bv 2))))))
    (mul (const 6) (sub (mul (bv 1) (sub (const 1) (mul (bv 0) (bv 0)))) (const 1)))
/-- Φ = sig·C3 + 6 S (1−γ1²)(1−γ2²) − 6 S, with γ1, 1 − γ1², γ2 computed once (`lett`). -/
def ePhi (sig : ℤ) : Ex := lett eG1 (lett eOm1 (lett eG2 (mul eS (ePhiCore sig))))
/-- 4 S (1 − γ1²). -/
def eCap : Ex := lett eG1 (mul (const 4) (mul eS eOm1))

/-! ## Grid helpers -/

theorem val_le_of {m : ℤ} {q : ℚ} (h : (m : ℚ) ≤ q * D) : val m ≤ (q : ℝ) := by
  unfold val; rw [div_le_iff₀ D_posR]; exact_mod_cast h
theorem le_val_of {m : ℤ} {q : ℚ} (h : q * D ≤ (m : ℚ)) : (q : ℝ) ≤ val m := by
  unfold val; rw [le_div_iff₀ D_posR]; exact_mod_cast h
theorem val_lt_of {m : ℤ} {q : ℚ} (h : (m : ℚ) < q * D) : val m < (q : ℝ) := by
  unfold val; rw [div_lt_iff₀ D_posR]; exact_mod_cast h
theorem val_lt_one {m : ℤ} (h : m < D) : val m < 1 := by
  unfold val; rw [div_lt_one D_posR]; exact_mod_cast h
theorem val_pos {m : ℤ} (h : 0 < m) : 0 < val m := by
  unfold val; exact div_pos (by exact_mod_cast h) D_posR
theorem val_lt_val {a b : ℤ} (h : a < b) : val a < val b := by
  unfold val; exact div_lt_div_of_pos_right (by exact_mod_cast h) D_posR
theorem val_two_mul (a : ℤ) : val (2 * a) = 2 * val a := by unfold val; push_cast; ring
theorem val_neg (a : ℤ) : val (-a) = -val a := by unfold val; push_cast; ring

/-! ## Leaf check, splitting, the branch and bound -/

def leafOK (sig : ℤ) (T : ℚ) (B : Box) : Bool :=
  (match ub B (ePhi sig) with | some u => decide ((u : ℚ) < T * D) | none => false) ||
  (match ub B eCap with | some u => decide (u < D) | none => false)

def setAt : List Itv → ℕ → Itv → List Itv
  | [], _, _ => []
  | _ :: l, 0, I => I :: l
  | a :: l, n + 1, I => a :: setAt l n I

/-- The two halves of `B` when coordinate `i` is cut at the value `c` (any rational: soundness does not
depend on `c`, so the cut values can be stored as literals in a certificate). -/
def lhalf (B : Box) (i : ℕ) (c : ℤ) : Box := setAt B i ⟨(B.get i).lo, c⟩
def rhalf (B : Box) (i : ℕ) (c : ℤ) : Box := setAt B i ⟨c, (B.get i).hi⟩

/-- An explicit box tree (the certificate format): `node i c l r` cuts coordinate i at the value c;
`leaf B'` carries a literal box B' that must contain the leaf's box (this keeps the kernel's work per leaf
independent of the depth). -/
inductive BTree where
  | leaf (B' : Box)
  | node (i : ℕ) (c : ℤ) (l r : BTree)

/-- Short names for certificates. -/
abbrev L (B' : Box) : BTree := .leaf B'
abbrev N (i : ℕ) (c : ℤ) (l r : BTree) : BTree := .node i c l r

/-- `subL B B'`: same length and every interval of B lies in the corresponding interval of B'. -/
def subL : Box → Box → Bool
  | [], [] => true
  | a :: as, b :: bs => decide (b.lo ≤ a.lo) && decide (a.hi ≤ b.hi) && subL as bs
  | _, _ => false

theorem subL_inBox : ∀ (B B' : Box), subL B B' = true → ∀ v, InBox B v → InBox B' v
  | [], [], _, v, hv => hv
  | a :: as, b :: bs, h, v, hv => by
    simp only [subL, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    intro i
    rcases i with _ | i
    · have := hv 0
      simp only [Box.get, List.getD_cons_zero] at this ⊢
      exact ⟨le_trans (val_le_val h1) this.1, le_trans this.2 (val_le_val h2)⟩
    · have := subL_inBox as bs h3 (fun j => v (j + 1)) (fun j => by simpa [Box.get] using hv (j + 1)) i
      simpa [Box.get] using this
  | [], _ :: _, h, _, _ => by simp [subL] at h
  | _ :: _, [], h, _, _ => by simp [subL] at h

/-- Check a box tree: every leaf box passes `leafOK`. -/
def checkT (sig : ℤ) (T : ℚ) : BTree → Box → Bool
  | .leaf B', B => subL B B' && leafOK sig T B'
  | .node i c l r, B => checkT sig T l (lhalf B i c) && checkT sig T r (rhalf B i c)

/-! ## Soundness of splitting -/

theorem getD_setAt : ∀ (l : List Itv) (i j : ℕ) (I : Itv),
    (setAt l i I).getD j Itv.zero = if i = j ∧ i < l.length then I else l.getD j Itv.zero
  | [], i, j, I => by simp [setAt]
  | a :: l, 0, 0, I => by simp [setAt]
  | a :: l, 0, j + 1, I => by simp [setAt]
  | a :: l, i + 1, 0, I => by simp [setAt]
  | a :: l, i + 1, j + 1, I => by
    simp only [setAt, List.getD_cons_succ, List.length_cons]
    rw [getD_setAt l i j I]
    by_cases h : i = j <;> simp [h]

theorem halves_cover {B : Box} {v : ℕ → ℝ} (hv : InBox B v) (i : ℕ) (c : ℤ) :
    InBox (lhalf B i c) v ∨ InBox (rhalf B i c) v := by
  have hi := hv i
  rcases le_total (v i) (val c) with h | h
  · left; intro j
    simp only [lhalf, Box.get, getD_setAt]
    split_ifs with hj
    · obtain ⟨rfl, -⟩ := hj; exact ⟨hi.1, h⟩
    · exact hv j
  · right; intro j
    simp only [rhalf, Box.get, getD_setAt]
    split_ifs with hj
    · obtain ⟨rfl, -⟩ := hj; exact ⟨h, hi.2⟩
    · exact hv j

/-! ## Soundness of the checks -/

/-- What a passing box gives at each of its points. -/
def Good (sig : ℤ) (T : ℚ) (v : ℕ → ℝ) : Prop := (ePhi sig).eval v [] < (T : ℝ) ∨ eCap.eval v [] < 1

theorem leafOK_sound {sig : ℤ} {T : ℚ} {B : Box} (h : leafOK sig T B = true) {v : ℕ → ℝ} (hv : InBox B v) :
    Good sig T v := by
  unfold leafOK at h
  rw [Bool.or_eq_true] at h
  rcases h with h | h
  · left
    rcases hu : ub B (ePhi sig) with _ | u <;> rw [hu] at h <;> simp only [Bool.false_eq_true] at h
    simp only [decide_eq_true_eq] at h
    exact lt_of_le_of_lt (ub_sound hu hv) (val_lt_of h)
  · right
    rcases hu : ub B eCap with _ | u <;> rw [hu] at h <;> simp only [Bool.false_eq_true] at h
    simp only [decide_eq_true_eq] at h
    exact lt_of_le_of_lt (ub_sound hu hv) (val_lt_one h)

theorem checkT_sound {sig : ℤ} {T : ℚ} : ∀ (t : BTree) (B : Box), checkT sig T t B = true →
    ∀ v, InBox B v → Good sig T v
  | .leaf B', B, h, v, hv => by
    unfold checkT at h; rw [Bool.and_eq_true] at h
    exact leafOK_sound h.2 (subL_inBox B B' h.1 v hv)
  | .node i c l r, B, h, v, hv => by
    unfold checkT at h
    rw [Bool.and_eq_true] at h
    rcases halves_cover hv i c with h' | h'
    · exact checkT_sound l _ h.1 v h'
    · exact checkT_sound r _ h.2 v h'

/-! ## From the box statement to `RemBound3` -/

/-- The root box of an x-cell, given by four grid intervals (literals in a certificate) for S, K, I1, I2. -/
def box0 (sI kI i1I i2I : Itv) : Box := [sI, kI, i1I, i2I]

/-- Side conditions on the data (decidable inequalities, checked once per cell):  sig = ±1,  0 ≤ x1,  x2 ≤ 1,
sI ⊇ [sinhLo x1, sinhHi x2],  kI ⊇ [coshLo x1, coshHi x2],  i1I ⊇ [lo1, hi1],  i2I ⊇ [lo2, hi2],
0 < sI.lo,  and  |I1| < 2 sI.lo  on i1I (so that |γ1| < 1 at every feasible point). -/
def sideOK (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I : Itv) (lo1 hi1 lo2 hi2 : ℚ) : Bool :=
  (decide (sig = 1) || decide (sig = -1)) && decide (0 ≤ x1) && decide (x2 ≤ 1) &&
  decide ((sI.lo : ℚ) ≤ sinhLo x1 * D) && decide (sinhHi x2 * D ≤ sI.hi) &&
  decide ((kI.lo : ℚ) ≤ coshLo x1 * D) && decide (coshHi x2 * D ≤ kI.hi) &&
  decide ((i1I.lo : ℚ) ≤ lo1 * D) && decide (hi1 * D ≤ i1I.hi) &&
  decide ((i2I.lo : ℚ) ≤ lo2 * D) && decide (hi2 * D ≤ i2I.hi) &&
  decide (0 < sI.lo) && decide (i1I.hi < 2 * sI.lo) && decide (-(2 * sI.lo) < i1I.lo)

/-- **Certificate check** for one x-cell: side conditions, then every leaf of the box tree `t` passes. -/
def check3T (sig : ℤ) (x1 x2 : ℚ) (sI kI i1I i2I : Itv) (lo1 hi1 lo2 hi2 T : ℚ) (t : BTree) : Bool :=
  sideOK sig x1 x2 sI kI i1I i2I lo1 hi1 lo2 hi2 && checkT sig T t (box0 sI kI i1I i2I)

theorem C3_eq (S K γ1 γ2 γ3 : ℝ) : C3 S K γ1 γ2 γ3 =
    S * ((-6) * (γ1 * ((1 - γ1 * γ1) * (γ2 * (γ2 + 2 * K)))) + (8 * (K * K) - 2) * (γ1 * (γ1 * γ1))) := by
  unfold C3; ring

theorem one_sub_sq_nonneg' {g : ℝ} (h : |g| ≤ 1) : 0 ≤ 1 - g ^ 2 := by
  have := abs_le.mp h; nlinarith

/-- The point (S, K, I1, I2), extended by 0. -/
noncomputable def pt4 (S K i1 i2 : ℝ) : ℕ → ℝ
  | 0 => S
  | 1 => K
  | 2 => i1
  | 3 => i2
  | _ => 0

/-- **Soundness of the box statement**: if every point of the root box is `Good`, `RemBound3` holds. -/
theorem rem3_of_good {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 T : ℚ} {sI kI i1I i2I : Itv}
    (hside : sideOK sig x1 x2 sI kI i1I i2I lo1 hi1 lo2 hi2 = true)
    (hgood : ∀ v, InBox (box0 sI kI i1I i2I) v → Good sig T v) :
    RemBound3 sig x1 x2 lo1 hi1 lo2 hi2 T := by
  intro x γ1 γ2 γ3 hx1 hx2 hg1 hg2 hg3 hl1 hh1 hl2 hh2
  simp only [sideOK, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hside
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hsig, hx0⟩, hx21⟩, hs1⟩, hs2⟩, hk1⟩, hk2⟩, hb1⟩, hb2⟩, hb3⟩, hb4⟩, hSpos⟩, hhi1⟩, hlo1⟩ := hside
  set S := Real.sinh x with hSdef
  set K := Real.cosh x with hKdef
  have hx0' : (0 : ℝ) ≤ x1 := by exact_mod_cast hx0
  have hx21' : ((x2 : ℚ) : ℝ) ≤ 1 := by exact_mod_cast hx21
  obtain ⟨s1, s2, c1, c2⟩ := sinh_cosh_mem hx0 hx1 hx2 hx21
  have s1 : val sI.lo ≤ S := le_trans (val_le_of hs1) s1
  have s2 : S ≤ val sI.hi := le_trans s2 (le_val_of hs2)
  have c1 : val kI.lo ≤ K := le_trans (val_le_of hk1) c1
  have c2 : K ≤ val kI.hi := le_trans c2 (le_val_of hk2)
  have hSlo : (0 : ℝ) < val sI.lo := val_pos hSpos
  have hS : 0 < S := lt_of_lt_of_le hSlo s1
  set i1 := C1 S K γ1 γ2 γ3 + 2 * 1 * S * γ1 with hi1def
  set i2 := C2 S K γ1 γ2 γ3 + 2 * 2 * S * (1 - γ1 ^ 2) * γ2 with hi2def
  have hi1' : i1 = 2 * S * γ1 := by simp only [hi1def, C1]; ring
  -- |γ1| < 1
  have l1 : val i1I.lo ≤ i1 := le_trans (val_le_of hb1) hl1
  have h1 : i1 ≤ val i1I.hi := le_trans hh1 (le_val_of hb2)
  have l2 : val i2I.lo ≤ i2 := le_trans (val_le_of hb3) hl2
  have h2 : i2 ≤ val i2I.hi := le_trans hh2 (le_val_of hb4)
  have hhi1' : val i1I.hi < 2 * val sI.lo := by
    have := val_lt_val hhi1; rwa [val_two_mul] at this
  have hlo1' : -(2 * val sI.lo) < val i1I.lo := by
    have := val_lt_val hlo1; rwa [val_neg, val_two_mul] at this
  have hγ1lt : γ1 < 1 := by
    by_contra hc; push Not at hc
    have : 2 * S ≤ 2 * S * γ1 := by nlinarith
    linarith
  have hγ1gt : -1 < γ1 := by
    by_contra hc; push Not at hc
    have : 2 * S * γ1 ≤ -(2 * S) := by nlinarith
    linarith
  have hom : 1 - γ1 * γ1 ≠ 0 := by nlinarith
  have hom2 : 1 - γ1 ^ 2 ≠ 0 := by nlinarith
  -- the point lies in the root box
  have hv : InBox (box0 sI kI i1I i2I) (pt4 S K i1 i2) := by
    intro j
    match j with
    | 0 => exact ⟨s1, s2⟩
    | 1 => exact ⟨c1, c2⟩
    | 2 => exact ⟨l1, h1⟩
    | 3 => exact ⟨l2, h2⟩
    | j + 4 => simp [box0, Box.get, pt4, Itv.mem_zero]
  have hgd := hgood _ hv
  -- evaluate the expressions at the point
  set p := pt4 S K i1 i2 with hp
  have eG1' : eG1.eval p [] = γ1 := by
    simp only [eG1, eS, Ex.eval_div, Ex.eval_mul, Ex.eval_const, Ex.eval_var, hp, pt4]
    rw [hi1']; push_cast; field_simp
  have eOm1' : eOm1.eval p [γ1] = 1 - γ1 * γ1 := by
    simp [eOm1]
  have eG2' : eG2.eval p [1 - γ1 * γ1, γ1] = γ2 := by
    simp only [eG2, eS, eK, Ex.eval_div, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv,
      List.getD_cons_zero, List.getD_cons_succ, hp, pt4]
    rw [hi2def]; unfold C2; push_cast
    field_simp
    ring
  have ePhi' : (ePhi sig).eval p [] =
      sig * C3 S K γ1 γ2 γ3 + 6 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) - 6 * S := by
    simp only [ePhi, Ex.eval_lett, eG1', eOm1', eG2']
    simp only [ePhiCore, eS, eK, Ex.eval_add, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv,
      List.getD_cons_zero, List.getD_cons_succ, hp, pt4]
    rw [C3_eq]; push_cast; ring
  have eCap' : eCap.eval p [] = 4 * S * (1 - γ1 ^ 2) := by
    simp only [eCap, Ex.eval_lett, eG1']
    simp only [eS, eOm1, Ex.eval_sub, Ex.eval_mul, Ex.eval_const, Ex.eval_var, Ex.eval_bv,
      List.getD_cons_zero, hp, pt4]
    push_cast; ring
  rcases hgd with h | h
  · left
    rw [ePhi'] at h
    have hSl : 0 ≤ 2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) := by
      have a1 := one_sub_sq_nonneg' hg1
      have a2 := one_sub_sq_nonneg' hg2
      have := mul_nonneg (mul_nonneg (by linarith : (0:ℝ) ≤ 2 * 3 * S) a1) a2
      exact this
    have hsg : (sig : ℝ) * γ3 ≤ 1 := by
      rcases hsig with hs | hs <;> subst hs <;> push_cast <;> linarith [abs_le.mp hg3]
    have : (sig : ℝ) * (2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * γ3) ≤ 2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) := by
      have := mul_le_mul_of_nonneg_left hsg hSl
      have e : (sig : ℝ) * (2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * γ3)
          = 2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * (sig * γ3) := by ring
      rw [e]; simpa using this
    have key : (sig : ℝ) * (C3 S K γ1 γ2 γ3 + 2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * γ3) - 2 * 3 * S
        = (sig * C3 S K γ1 γ2 γ3 + 6 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) - 6 * S)
          + ((sig : ℝ) * (2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2) * γ3) - 2 * 3 * S * (1 - γ1 ^ 2) * (1 - γ2 ^ 2)) := by
      ring
    rw [key]; linarith
  · right; rw [eCap'] at h; exact h

/-- **check3T_sound.** -/
theorem check3T_sound {sig : ℤ} {x1 x2 lo1 hi1 lo2 hi2 T : ℚ} {sI kI i1I i2I : Itv} {t : BTree}
    (h : check3T sig x1 x2 sI kI i1I i2I lo1 hi1 lo2 hi2 T t = true) :
    RemBound3 sig x1 x2 lo1 hi1 lo2 hi2 T := by
  unfold check3T at h; rw [Bool.and_eq_true] at h
  exact rem3_of_good h.1 (checkT_sound t _ h.2)

/-! ## Certificate generator (not part of any proof)

`genT fuel B` searches a box tree by bisecting the widest coordinate at its midpoint (depth-first, at most
`fuel` levels); `#eval` it and paste the printed tree.  The kernel then only CHECKS the tree (`checkT`),
whose cut values are literals: this keeps every box end point a literal and the kernel evaluation linear. -/
def widestAux : List Itv → ℕ → ℕ → ℤ → ℕ
  | [], _, best, _ => best
  | I :: l, k, best, w => if w < I.hi - I.lo then widestAux l (k + 1) k (I.hi - I.lo) else widestAux l (k + 1) best w
def widest (B : Box) : ℕ := widestAux B 0 0 (-1)

def genT (sig : ℤ) (T : ℚ) : ℕ → Box → Option BTree
  | 0, B => if leafOK sig T B then some (.leaf B) else none
  | n + 1, B =>
    if leafOK sig T B then some (.leaf B) else
      let i := widest B
      let c := (B.get i).mid
      match genT sig T n (lhalf B i c) with
      | none => none
      | some l => match genT sig T n (rhalf B i c) with
        | none => none
        | some r => some (.node i c l r)

def BTree.size : BTree → ℕ
  | .leaf _ => 1
  | .node _ _ l r => l.size + r.size

def intLean (z : ℤ) : String := "(" ++ toString z ++ ")"

/-- Lean source text of a tree. -/
def BTree.toLean : BTree → String
  | .leaf B => "(L [" ++ String.intercalate ", " (B.map fun I => "⟨" ++ intLean I.lo ++ ", " ++ intLean I.hi ++ "⟩") ++ "])"
  | .node i c l r => "(N " ++ toString i ++ " " ++ intLean c ++ " " ++ l.toLean ++ " " ++ r.toLean ++ ")"

end BoydTeam.T7.Rem3
