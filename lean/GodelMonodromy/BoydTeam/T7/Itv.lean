/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  Verified interval arithmetic on a fixed dyadic grid.

A number is an integer MANTISSA m standing for the real m / 2^P (`val m`).  An interval `I : Itv` is a pair of
mantissas `lo, hi`; `I.mem x` means  lo/2^P ≤ x ≤ hi/2^P  for a REAL number x.  Products and reciprocals are
rounded outward (floor for the lower end, ceiling for the upper end), sums are exact.  Every operation has a
soundness lemma: if the inputs contain x and y, the output contains x + y, -x, x * y, 1/x (the last when the
input does not contain 0).

Why integers and not ℚ: the Lean kernel evaluates these functions (`decide +kernel`, no `native_decide`).
A kernel `ℚ` value carries proof terms (normal form, nonzero denominator) that grow with the computation that
produced it, which made long chains of ℚ operations quadratic.  `ℤ` arithmetic reduces to the kernel's
GMP-accelerated `Nat` operations and carries no proofs.
-/
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace BoydTeam.T7

/-- Grid exponent: mantissa m stands for m / 2^P. -/
def P : ℕ := 40
/-- 2^P as an integer. -/
def D : ℤ := 2 ^ P

theorem D_pos : (0 : ℤ) < D := by unfold D; positivity
theorem D_posR : (0 : ℝ) < (D : ℝ) := by exact_mod_cast D_pos

/-- The real number represented by a mantissa. -/
noncomputable def val (m : ℤ) : ℝ := (m : ℝ) / (D : ℝ)

theorem val_le_val {a b : ℤ} (h : a ≤ b) : val a ≤ val b := by
  unfold val; exact div_le_div_of_nonneg_right (by exact_mod_cast h) D_posR.le

/-- Floor and ceiling of n / D. -/
def fdiv (n : ℤ) : ℤ := n / D
def cdiv (n : ℤ) : ℤ := -((-n) / D)

theorem fdiv_le (n : ℤ) : (fdiv n : ℝ) * D ≤ n := by
  have := Int.ediv_mul_le n (ne_of_gt D_pos); unfold fdiv; exact_mod_cast this

theorem le_cdiv (n : ℤ) : (n : ℝ) ≤ (cdiv n : ℝ) * D := by
  have := Int.ediv_mul_le (-n) (ne_of_gt D_pos)
  unfold cdiv; push_cast
  have h : (((-n) / D : ℤ) : ℝ) * D ≤ -(n : ℝ) := by exact_mod_cast this
  linarith

/-- Kernel-friendly min / max on ℤ. -/
def zmin (a b : ℤ) : ℤ := if a ≤ b then a else b
def zmax (a b : ℤ) : ℤ := if a ≤ b then b else a

theorem zmin_eq (a b : ℤ) : zmin a b = min a b := by
  unfold zmin; split_ifs with h
  · exact (min_eq_left h).symm
  · exact (min_eq_right (le_of_lt (not_le.mp h))).symm

theorem zmax_eq (a b : ℤ) : zmax a b = max a b := by
  unfold zmax; split_ifs with h
  · exact (max_eq_right h).symm
  · exact (max_eq_left (le_of_lt (not_le.mp h))).symm

/-- A closed interval [lo/2^P, hi/2^P]. -/
structure Itv where
  lo : ℤ
  hi : ℤ
deriving Repr

namespace Itv

/-- `I.mem x`:  lo/2^P ≤ x ≤ hi/2^P  (x real). -/
def mem (I : Itv) (x : ℝ) : Prop := val I.lo ≤ x ∧ x ≤ val I.hi

def zero : Itv := ⟨0, 0⟩
/-- The integer k (exact). -/
def ofInt (k : ℤ) : Itv := ⟨k * D, k * D⟩
/-- The single point m / 2^P. -/
def pt (m : ℤ) : Itv := ⟨m, m⟩

def add (I J : Itv) : Itv := ⟨I.lo + J.lo, I.hi + J.hi⟩
def neg (I : Itv) : Itv := ⟨-I.hi, -I.lo⟩
def mul (I J : Itv) : Itv :=
  let a := I.lo * J.lo
  let b := I.lo * J.hi
  let c := I.hi * J.lo
  let d := I.hi * J.hi
  ⟨fdiv (zmin (zmin a b) (zmin c d)), cdiv (zmax (zmax a b) (zmax c d))⟩
/-- `I` does not contain 0. -/
def nz (I : Itv) : Bool := decide (0 < I.lo) || decide (I.hi < 0)
/-- Reciprocal of a positive interval: 1/x ∈ [D²/hi, D²/lo] / D. -/
def invPos (I : Itv) : Itv := ⟨(D * D) / I.hi, -((-(D * D)) / I.lo)⟩
/-- Reciprocal (meaningful when `I.nz`). -/
def inv (I : Itv) : Itv := if 0 < I.lo then invPos I else neg (invPos (neg I))
/-- A grid point inside (or at the edge of) the interval, used as the centre. -/
def mid (I : Itv) : ℤ := (I.lo + I.hi) / 2
/-- `I − m` (exact). -/
def dev (I : Itv) (m : ℤ) : Itv := ⟨I.lo - m, I.hi - m⟩

theorem mem_zero {x : ℝ} : zero.mem x ↔ x = 0 := by
  simp only [mem, zero, val, Int.cast_zero, zero_div]; constructor
  · rintro ⟨h1, h2⟩; linarith
  · rintro rfl; simp

theorem mem_ofInt (k : ℤ) : (ofInt k).mem (k : ℝ) := by
  have h : val (k * D) = (k : ℝ) := by
    unfold val; push_cast; field_simp [ne_of_gt D_posR]
  exact ⟨h.le, h.ge⟩

theorem mem_pt (m : ℤ) : (pt m).mem (val m) := ⟨le_rfl, le_rfl⟩

theorem val_add (a b : ℤ) : val (a + b) = val a + val b := by unfold val; push_cast; ring
theorem val_neg (a : ℤ) : val (-a) = -val a := by unfold val; push_cast; ring
theorem val_sub (a b : ℤ) : val (a - b) = val a - val b := by unfold val; push_cast; ring

theorem mem_add {I J : Itv} {x y : ℝ} (hx : I.mem x) (hy : J.mem y) : (I.add J).mem (x + y) := by
  obtain ⟨h1, h2⟩ := hx; obtain ⟨h3, h4⟩ := hy
  refine ⟨?_, ?_⟩ <;> simp only [add, val_add] <;> linarith

theorem mem_neg {I : Itv} {x : ℝ} (hx : I.mem x) : I.neg.mem (-x) := by
  obtain ⟨h1, h2⟩ := hx
  refine ⟨?_, ?_⟩ <;> simp only [neg, val_neg] <;> linarith

/-- For a ≤ x ≤ b:  min(a y, b y) ≤ x y ≤ max(a y, b y). -/
theorem mul_between {a b x y : ℝ} (h1 : a ≤ x) (h2 : x ≤ b) :
    min (a * y) (b * y) ≤ x * y ∧ x * y ≤ max (a * y) (b * y) := by
  rcases le_total 0 y with hy | hy
  · exact ⟨le_trans (min_le_left _ _) (mul_le_mul_of_nonneg_right h1 hy),
      le_trans (mul_le_mul_of_nonneg_right h2 hy) (le_max_right _ _)⟩
  · exact ⟨le_trans (min_le_right _ _) (mul_le_mul_of_nonpos_right h2 hy),
      le_trans (mul_le_mul_of_nonpos_right h1 hy) (le_max_left _ _)⟩

/-- Real interval product: x ∈ [a, b], y ∈ [c, d] ⟹ x y between the min and max of the 4 corner products. -/
theorem mul_corners {a b c d x y : ℝ} (h1 : a ≤ x) (h2 : x ≤ b) (h3 : c ≤ y) (h4 : y ≤ d) :
    min (min (a * c) (a * d)) (min (b * c) (b * d)) ≤ x * y ∧
    x * y ≤ max (max (a * c) (a * d)) (max (b * c) (b * d)) := by
  obtain ⟨m1, M1⟩ := mul_between (y := y) h1 h2
  obtain ⟨m2, M2⟩ := mul_between (y := a) h3 h4
  obtain ⟨m3, M3⟩ := mul_between (y := b) h3 h4
  rw [mul_comm c a, mul_comm d a, mul_comm y a] at m2 M2
  rw [mul_comm c b, mul_comm d b, mul_comm y b] at m3 M3
  refine ⟨le_trans ?_ m1, le_trans M1 ?_⟩
  · exact le_min (le_trans (min_le_left _ _) m2) (le_trans (min_le_right _ _) m3)
  · exact max_le (le_trans M2 (le_max_left _ _)) (le_trans M3 (le_max_right _ _))

theorem val_mul_le (a b : ℤ) : val a * val b = ((a * b : ℤ) : ℝ) / ((D : ℝ) * D) := by
  unfold val; push_cast; field_simp

theorem mem_mul {I J : Itv} {x y : ℝ} (hx : I.mem x) (hy : J.mem y) : (I.mul J).mem (x * y) := by
  obtain ⟨h1, h2⟩ := hx; obtain ⟨h3, h4⟩ := hy
  obtain ⟨e1, e2⟩ := mul_corners h1 h2 h3 h4
  have hD := D_posR
  have hDD : (0 : ℝ) < (D : ℝ) * D := by positivity
  simp only [val_mul_le] at e1 e2
  rw [min_div_div_right hDD.le, min_div_div_right hDD.le, min_div_div_right hDD.le] at e1
  rw [max_div_div_right hDD.le, max_div_div_right hDD.le, max_div_div_right hDD.le] at e2
  refine ⟨?_, ?_⟩
  · simp only [mul]
    set n := zmin (zmin (I.lo * J.lo) (I.lo * J.hi)) (zmin (I.hi * J.lo) (I.hi * J.hi))
    have hn : (n : ℝ) = min (min (((I.lo * J.lo : ℤ)) : ℝ) ((I.lo * J.hi : ℤ) : ℝ))
        (min ((I.hi * J.lo : ℤ) : ℝ) ((I.hi * J.hi : ℤ) : ℝ)) := by
      simp only [n, zmin_eq]; push_cast; rfl
    rw [← hn] at e1
    have hf := fdiv_le n
    unfold val
    calc ((fdiv n : ℤ) : ℝ) / D = ((fdiv n : ℤ) : ℝ) * D / ((D : ℝ) * D) := by field_simp
      _ ≤ (n : ℝ) / ((D : ℝ) * D) := div_le_div_of_nonneg_right hf hDD.le
      _ ≤ x * y := e1
  · simp only [mul]
    set n := zmax (zmax (I.lo * J.lo) (I.lo * J.hi)) (zmax (I.hi * J.lo) (I.hi * J.hi))
    have hn : (n : ℝ) = max (max (((I.lo * J.lo : ℤ)) : ℝ) ((I.lo * J.hi : ℤ) : ℝ))
        (max ((I.hi * J.lo : ℤ) : ℝ) ((I.hi * J.hi : ℤ) : ℝ)) := by
      simp only [n, zmax_eq]; push_cast; rfl
    rw [← hn] at e2
    have hf := le_cdiv n
    unfold val
    calc x * y ≤ (n : ℝ) / ((D : ℝ) * D) := e2
      _ ≤ ((cdiv n : ℤ) : ℝ) * D / ((D : ℝ) * D) := div_le_div_of_nonneg_right hf hDD.le
      _ = ((cdiv n : ℤ) : ℝ) / D := by field_simp

theorem nz_ne {I : Itv} {x : ℝ} (hI : I.nz = true) (hx : I.mem x) : x ≠ 0 := by
  obtain ⟨h1, h2⟩ := hx
  simp only [nz, Bool.or_eq_true, decide_eq_true_eq] at hI
  have hD := D_posR
  rcases hI with h | h
  · have : (0 : ℝ) < val I.lo := by unfold val; exact div_pos (by exact_mod_cast h) hD
    exact ne_of_gt (by linarith)
  · have : val I.hi < 0 := by unfold val; exact div_neg_of_neg_of_pos (by exact_mod_cast h) hD
    exact ne_of_lt (by linarith)

theorem mem_invPos {I : Itv} {x : ℝ} (hlo : 0 < I.lo) (hx : I.mem x) : I.invPos.mem (1 / x) := by
  obtain ⟨h1, h2⟩ := hx
  have hD := D_posR
  have hl : (0 : ℝ) < (I.lo : ℝ) := by exact_mod_cast hlo
  have hh : (0 : ℝ) < (I.hi : ℝ) := by
    have : (I.lo : ℝ) / D ≤ (I.hi : ℝ) / D := le_trans h1 h2
    have := (div_le_div_iff_of_pos_right hD).mp this; linarith
  have hx0 : 0 < x := lt_of_lt_of_le (div_pos hl hD) h1
  have hhz : (0 : ℤ) < I.hi := by exact_mod_cast hh
  unfold val at h1 h2
  refine ⟨?_, ?_⟩
  · -- floor(D²/hi)/D ≤ D/hi ≤ 1/x
    have e := Int.ediv_mul_le (D * D) (ne_of_gt hhz)
    have e' : (((D * D) / I.hi : ℤ) : ℝ) * I.hi ≤ (D : ℝ) * D := by exact_mod_cast e
    unfold invPos val
    have step : (((D * D) / I.hi : ℤ) : ℝ) / D ≤ (D : ℝ) / I.hi := by
      rw [div_le_div_iff₀ hD hh]; nlinarith
    have step2 : (D : ℝ) / I.hi ≤ 1 / x := by
      rw [div_le_div_iff₀ hh hx0]
      have := (le_div_iff₀ hD).mp h2; linarith
    linarith
  · have e := Int.ediv_mul_le (-(D * D)) (ne_of_gt hlo)
    have e' : (((-(D * D)) / I.lo : ℤ) : ℝ) * I.lo ≤ -((D : ℝ) * D) := by exact_mod_cast e
    unfold invPos val
    have step : (D : ℝ) / I.lo ≤ ((-((-(D * D)) / I.lo) : ℤ) : ℝ) / D := by
      rw [div_le_div_iff₀ hl hD]; push_cast; nlinarith
    have step2 : 1 / x ≤ (D : ℝ) / I.lo := by
      rw [div_le_div_iff₀ hx0 hl]
      have := (div_le_iff₀ hD).mp h1; linarith
    linarith

theorem mem_inv {I : Itv} {x : ℝ} (hI : I.nz = true) (hx : I.mem x) : I.inv.mem (1 / x) := by
  unfold inv
  split_ifs with h
  · exact mem_invPos h hx
  · simp only [nz, Bool.or_eq_true, decide_eq_true_eq] at hI
    have hhi : I.hi < 0 := hI.resolve_left h
    have hn : 0 < I.neg.lo := by simp only [neg]; omega
    have := mem_neg (mem_invPos hn (mem_neg hx))
    rwa [one_div_neg_eq_neg_one_div, neg_neg] at this

theorem mem_dev {I : Itv} {x : ℝ} (m : ℤ) (hx : I.mem x) : (I.dev m).mem (x - val m) := by
  obtain ⟨h1, h2⟩ := hx
  refine ⟨?_, ?_⟩ <;> simp only [dev, val_sub] <;> linarith

end Itv

end BoydTeam.T7
