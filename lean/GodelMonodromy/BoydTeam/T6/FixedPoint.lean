/-
T6 (AI-only, unrefereed, 12 Dec 2026).  Verified fixed-point interval arithmetic for kernel-checked
certificates.

A signed number is a pair of natural numbers `⟨p, n⟩` read as `(p - n) / D` with `D = 2^50`.  (The Lean kernel
evaluates `Nat` arithmetic with GMP; `Int` arithmetic is about 100 times slower there, measured: 20000 `Int`
additions took 17 s, the same on `Nat` under 2 s.)  An interval `I : Iv` (two such numbers) *contains* a real
`x` when `lo ≤ x ≤ hi`.  Every operation below comes with a theorem saying that it maps contained values to a
contained value (directed rounding: lower ends rounded down, upper ends rounded up).  Nothing is floating point.
-/
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Rify
import Mathlib.Tactic.FieldSimp

namespace BoydTeam.T6

/-- The scale `D = 2^50`. -/
def D : ℕ := 1125899906842624

theorem D_eq : (D : ℝ) = 2 ^ 50 := by norm_num [D]
theorem D_pos : (0 : ℝ) < D := by rw [D_eq]; positivity
theorem D_posN : 0 < D := by norm_num [D]

/-- Signed number `p - n` (unscaled). -/
structure SZ where
  p : ℕ
  n : ℕ
deriving Repr, DecidableEq

/-- Its value as an (unscaled) real number. -/
def SZ.r (a : SZ) : ℝ := (a.p : ℝ) - a.n

/-- The real number represented: `(p - n) / D`. -/
noncomputable def fx (a : SZ) : ℝ := a.r / D

def SZ.ofNat (k : ℕ) : SZ := ⟨k, 0⟩
def SZ.norm (a : SZ) : SZ := if Nat.ble a.n a.p then ⟨a.p - a.n, 0⟩ else ⟨0, a.n - a.p⟩
def SZ.add (a b : SZ) : SZ := SZ.norm ⟨a.p + b.p, a.n + b.n⟩
def SZ.neg (a : SZ) : SZ := ⟨a.n, a.p⟩
def SZ.sub (a b : SZ) : SZ := SZ.norm ⟨a.p + b.n, a.n + b.p⟩
def SZ.mulRaw (a b : SZ) : SZ := SZ.norm ⟨a.p * b.p + a.n * b.n, a.p * b.n + a.n * b.p⟩
/-- `a ≤ b` decided on naturals. -/
def SZ.le (a b : SZ) : Bool := Nat.ble (a.p + b.n) (b.p + a.n)
def SZ.lt (a b : SZ) : Bool := Nat.blt (a.p + b.n) (b.p + a.n)
def SZ.mn (a b : SZ) : SZ := if SZ.le a b then a else b
def SZ.mx (a b : SZ) : SZ := if SZ.le a b then b else a
/-- Floor division by a positive natural `d` (unscaled). -/
def SZ.fdiv (a : SZ) (d : ℕ) : SZ :=
  let a := a.norm
  if a.n = 0 then ⟨a.p / d, 0⟩ else ⟨0, (a.n + d - 1) / d⟩
/-- Ceiling division. -/
def SZ.cdiv (a : SZ) (d : ℕ) : SZ := (a.neg.fdiv d).neg

theorem SZ.r_norm (a : SZ) : a.norm.r = a.r := by
  unfold SZ.norm SZ.r
  split_ifs with h
  · simp only [Nat.ble_eq] at h; simp [Nat.cast_sub h]
  · simp only [Nat.ble_eq, not_le] at h; simp [Nat.cast_sub h.le]
theorem SZ.r_add (a b : SZ) : (a.add b).r = a.r + b.r := by
  unfold SZ.add; rw [SZ.r_norm]; unfold SZ.r; push_cast; ring
theorem SZ.r_neg (a : SZ) : a.neg.r = -a.r := by unfold SZ.neg SZ.r; ring
theorem SZ.r_sub (a b : SZ) : (a.sub b).r = a.r - b.r := by
  unfold SZ.sub; rw [SZ.r_norm]; unfold SZ.r; push_cast; ring
theorem SZ.r_mulRaw (a b : SZ) : (a.mulRaw b).r = a.r * b.r := by
  unfold SZ.mulRaw; rw [SZ.r_norm]; unfold SZ.r; push_cast; ring
theorem SZ.r_ofNat (k : ℕ) : (SZ.ofNat k).r = k := by simp [SZ.ofNat, SZ.r]
theorem SZ.le_iff (a b : SZ) : SZ.le a b = true ↔ a.r ≤ b.r := by
  unfold SZ.le SZ.r; rw [Nat.ble_eq]
  constructor
  · intro h; have : ((a.p + b.n : ℕ) : ℝ) ≤ (b.p + a.n : ℕ) := by exact_mod_cast h
    push_cast at this; linarith
  · intro h; have : ((a.p + b.n : ℕ) : ℝ) ≤ (b.p + a.n : ℕ) := by push_cast; linarith
    exact_mod_cast this
theorem SZ.lt_iff (a b : SZ) : SZ.lt a b = true ↔ a.r < b.r := by
  unfold SZ.lt SZ.r; rw [Nat.blt_eq]
  constructor
  · intro h; have : ((a.p + b.n : ℕ) : ℝ) < (b.p + a.n : ℕ) := by exact_mod_cast h
    push_cast at this; linarith
  · intro h; have : ((a.p + b.n : ℕ) : ℝ) < (b.p + a.n : ℕ) := by push_cast; linarith
    exact_mod_cast this
theorem SZ.r_mn (a b : SZ) : (SZ.mn a b).r = min a.r b.r := by
  unfold SZ.mn; split_ifs with h
  · rw [min_eq_left ((SZ.le_iff a b).mp h)]
  · rw [min_eq_right]; have := mt (SZ.le_iff a b).mpr h; push Not at this; exact this.le
theorem SZ.r_mx (a b : SZ) : (SZ.mx a b).r = max a.r b.r := by
  unfold SZ.mx; split_ifs with h
  · rw [max_eq_right ((SZ.le_iff a b).mp h)]
  · rw [max_eq_left]; have := mt (SZ.le_iff a b).mpr h; push Not at this; exact this.le

theorem SZ.fdiv_le (a : SZ) {d : ℕ} (hd : 0 < d) : (a.fdiv d).r * d ≤ a.r := by
  rw [← SZ.r_norm a]
  unfold SZ.fdiv
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  generalize a.norm = b
  simp only
  split_ifs with h
  · simp only [SZ.r, h, Nat.cast_zero, sub_zero]
    exact_mod_cast Nat.div_mul_le_self b.p d
  · simp only [SZ.r, Nat.cast_zero, zero_sub, neg_mul]
    have key : b.n ≤ (b.n + d - 1) / d * d := by
      have h1 := Nat.div_add_mod (b.n + d - 1) d
      have h2 := Nat.mod_lt (b.n + d - 1) hd
      rw [Nat.mul_comm]; omega
    have : (b.n : ℝ) ≤ ((b.n + d - 1) / d : ℕ) * d := by exact_mod_cast key
    linarith [(Nat.cast_nonneg b.p : (0:ℝ) ≤ b.p)]

theorem SZ.le_cdiv (a : SZ) {d : ℕ} (hd : 0 < d) : a.r ≤ (a.cdiv d).r * d := by
  unfold SZ.cdiv; rw [SZ.r_neg]
  have := SZ.fdiv_le a.neg hd; rw [SZ.r_neg] at this; linarith

/-- Scaled products, rounded down / up. -/
def mulDn (a b : SZ) : SZ := (a.mulRaw b).fdiv D
def mulUp (a b : SZ) : SZ := (a.mulRaw b).cdiv D

theorem fx_mulDn (a b : SZ) : fx (mulDn a b) ≤ fx a * fx b := by
  unfold fx mulDn
  have h := SZ.fdiv_le (a.mulRaw b) D_posN
  rw [SZ.r_mulRaw] at h
  have hD := D_pos
  rw [div_mul_div_comm, div_le_div_iff₀ hD (by positivity)]; nlinarith

theorem fx_mulUp (a b : SZ) : fx a * fx b ≤ fx (mulUp a b) := by
  unfold fx mulUp
  have h := SZ.le_cdiv (a.mulRaw b) D_posN
  rw [SZ.r_mulRaw] at h
  have hD := D_pos
  rw [div_mul_div_comm, div_le_div_iff₀ (by positivity) hD]; nlinarith

theorem fx_le_iff {a b : SZ} : fx a ≤ fx b ↔ a.r ≤ b.r := by
  unfold fx; rw [div_le_div_iff_of_pos_right D_pos]
theorem fx_lt_iff {a b : SZ} : fx a < fx b ↔ a.r < b.r := by
  unfold fx; rw [div_lt_div_iff_of_pos_right D_pos]
theorem fx_add (a b : SZ) : fx (a.add b) = fx a + fx b := by unfold fx; rw [SZ.r_add]; ring
theorem fx_sub (a b : SZ) : fx (a.sub b) = fx a - fx b := by unfold fx; rw [SZ.r_sub]; ring
theorem fx_neg (a : SZ) : fx a.neg = -fx a := by unfold fx; rw [SZ.r_neg]; ring
theorem fx_min (a b : SZ) : fx (SZ.mn a b) = min (fx a) (fx b) := by
  unfold fx; rw [SZ.r_mn]; exact (min_div_div_right D_pos.le _ _).symm
theorem fx_max (a b : SZ) : fx (SZ.mx a b) = max (fx a) (fx b) := by
  unfold fx; rw [SZ.r_mx]; exact (max_div_div_right D_pos.le _ _).symm

/-! ## Intervals -/

structure Iv where
  lo : SZ
  hi : SZ
deriving Repr, DecidableEq

/-- `x ∈ I`. -/
def Iv.mem (I : Iv) (x : ℝ) : Prop := fx I.lo ≤ x ∧ x ≤ fx I.hi

def Iv.pt (a : SZ) : Iv := ⟨a, a⟩
def Iv.add (I J : Iv) : Iv := ⟨I.lo.add J.lo, I.hi.add J.hi⟩
def Iv.neg (I : Iv) : Iv := ⟨I.hi.neg, I.lo.neg⟩
def Iv.sub (I J : Iv) : Iv := ⟨I.lo.sub J.hi, I.hi.sub J.lo⟩
def Iv.mulGen (I J : Iv) : Iv :=
  ⟨SZ.mn (SZ.mn (mulDn I.lo J.lo) (mulDn I.lo J.hi)) (SZ.mn (mulDn I.hi J.lo) (mulDn I.hi J.hi)),
   SZ.mx (SZ.mx (mulUp I.lo J.lo) (mulUp I.lo J.hi)) (SZ.mx (mulUp I.hi J.lo) (mulUp I.hi J.hi))⟩
/-- Interval product, with fast paths when the signs are known (2 products instead of 8). -/
def Iv.mul (I J : Iv) : Iv :=
  let z := SZ.ofNat 0
  if SZ.le z I.lo then
    if SZ.le z J.lo then ⟨mulDn I.lo J.lo, mulUp I.hi J.hi⟩
    else if SZ.le J.hi z then ⟨mulDn I.hi J.lo, mulUp I.lo J.hi⟩
    else ⟨mulDn I.hi J.lo, mulUp I.hi J.hi⟩
  else if SZ.le I.hi z then
    if SZ.le z J.lo then ⟨mulDn I.lo J.hi, mulUp I.hi J.lo⟩
    else if SZ.le J.hi z then ⟨mulDn I.hi J.hi, mulUp I.lo J.lo⟩
    else Iv.mulGen I J
  else if SZ.le z J.lo then ⟨mulDn I.lo J.hi, mulUp I.hi J.hi⟩
  else Iv.mulGen I J
/-- Enclosure of the exact rational `p / q` (`p` signed, `q > 0`). -/
def Iv.ofRat (p : SZ) (q : ℕ) : Iv := ⟨(p.mulRaw (SZ.ofNat D)).fdiv q, (p.mulRaw (SZ.ofNat D)).cdiv q⟩
/-- Division by a positive natural number. -/
def Iv.divNat (I : Iv) (q : ℕ) : Iv := ⟨I.lo.fdiv q, I.hi.cdiv q⟩
/-- Multiplication by a natural number. -/
def Iv.mulNat (I : Iv) (k : ℕ) : Iv := ⟨I.lo.mulRaw (SZ.ofNat k), I.hi.mulRaw (SZ.ofNat k)⟩
/-- Upper bound of `|x|`. -/
def Iv.absHi (I : Iv) : SZ := SZ.mx I.hi I.lo.neg
/-- Reciprocal of an interval with positive lower end. -/
def Iv.recip (I : Iv) : Iv :=
  ⟨(SZ.ofNat (D * D)).fdiv I.hi.norm.p, (SZ.ofNat (D * D)).cdiv I.lo.norm.p⟩
/-- Hull of two intervals. -/
def Iv.join (I J : Iv) : Iv := ⟨SZ.mn I.lo J.lo, SZ.mx I.hi J.hi⟩
/-- Widen by `e ≥ 0` on both sides. -/
def Iv.widen (I : Iv) (e : ℕ) : Iv := ⟨I.lo.sub (SZ.ofNat e), I.hi.add (SZ.ofNat e)⟩
/-- `1` as an interval. -/
def Iv.one : Iv := Iv.pt (SZ.ofNat D)

theorem fx_ofNat (k : ℕ) : fx (SZ.ofNat k) = k / D := by unfold fx; rw [SZ.r_ofNat]
theorem fx_one : fx (SZ.ofNat D) = 1 := by rw [fx_ofNat]; exact div_self D_pos.ne'

theorem Iv.mem_pt (a : SZ) : (Iv.pt a).mem (fx a) := ⟨le_rfl, le_rfl⟩
theorem Iv.mem_one : Iv.one.mem 1 := by rw [← fx_one]; exact Iv.mem_pt _

theorem Iv.mem_add {I J : Iv} {x y : ℝ} (hx : I.mem x) (hy : J.mem y) : (I.add J).mem (x + y) := by
  unfold Iv.mem Iv.add at *; simp only [fx_add]; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

theorem Iv.mem_neg {I : Iv} {x : ℝ} (hx : I.mem x) : I.neg.mem (-x) := by
  unfold Iv.mem Iv.neg at *; simp only [fx_neg]; constructor <;> linarith [hx.1, hx.2]

theorem Iv.mem_sub {I J : Iv} {x y : ℝ} (hx : I.mem x) (hy : J.mem y) : (I.sub J).mem (x - y) := by
  unfold Iv.mem Iv.sub at *; simp only [fx_sub]; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

/-- Real corner lemma: a product of two numbers in intervals lies between the extreme corner products. -/
theorem corner_bounds {l h l' h' x y : ℝ} (hx1 : l ≤ x) (hx2 : x ≤ h) (hy1 : l' ≤ y) (hy2 : y ≤ h') :
    min (min (l * l') (l * h')) (min (h * l') (h * h')) ≤ x * y ∧
      x * y ≤ max (max (l * l') (l * h')) (max (h * l') (h * h')) := by
  have a1 : min (l * y) (h * y) ≤ x * y ∧ x * y ≤ max (l * y) (h * y) := by
    rcases le_total 0 y with hy | hy
    · exact ⟨min_le_of_left_le (by nlinarith), le_max_of_le_right (by nlinarith)⟩
    · exact ⟨min_le_of_right_le (by nlinarith), le_max_of_le_left (by nlinarith)⟩
  have a2 : ∀ c : ℝ, min (c * l') (c * h') ≤ c * y ∧ c * y ≤ max (c * l') (c * h') := by
    intro c
    rcases le_total 0 c with hc | hc
    · exact ⟨min_le_of_left_le (by nlinarith), le_max_of_le_right (by nlinarith)⟩
    · exact ⟨min_le_of_right_le (by nlinarith), le_max_of_le_left (by nlinarith)⟩
  obtain ⟨b1, b2⟩ := a2 l
  obtain ⟨c1, c2⟩ := a2 h
  constructor
  · have m1 : min (min (l * l') (l * h')) (min (h * l') (h * h')) ≤ l * y :=
      le_trans (min_le_left _ _) b1
    have m2 : min (min (l * l') (l * h')) (min (h * l') (h * h')) ≤ h * y :=
      le_trans (min_le_right _ _) c1
    exact le_trans (le_min m1 m2) a1.1
  · have m1 : l * y ≤ max (max (l * l') (l * h')) (max (h * l') (h * h')) :=
      le_trans b2 (le_max_left _ _)
    have m2 : h * y ≤ max (max (l * l') (l * h')) (max (h * l') (h * h')) :=
      le_trans c2 (le_max_right _ _)
    exact le_trans a1.2 (max_le m1 m2)

theorem Iv.mem_mulGen {I J : Iv} {x y : ℝ} (hx : I.mem x) (hy : J.mem y) : (I.mulGen J).mem (x * y) := by
  obtain ⟨h1, h2⟩ := corner_bounds hx.1 hx.2 hy.1 hy.2
  unfold Iv.mem Iv.mulGen
  simp only [fx_min, fx_max]
  constructor
  · refine le_trans ?_ h1
    exact min_le_min (min_le_min (fx_mulDn _ _) (fx_mulDn _ _)) (min_le_min (fx_mulDn _ _) (fx_mulDn _ _))
  · refine le_trans h2 ?_
    exact max_le_max (max_le_max (fx_mulUp _ _) (fx_mulUp _ _)) (max_le_max (fx_mulUp _ _) (fx_mulUp _ _))

theorem fx_zero : fx (SZ.ofNat 0) = 0 := by unfold fx; rw [SZ.r_ofNat]; simp

theorem SZ.le_iff_fx (a b : SZ) : SZ.le a b = true ↔ fx a ≤ fx b := by rw [SZ.le_iff, fx_le_iff]

/-- The six sign cases of the fast product, on reals. -/
theorem mulcase_pp {l h l' h' x y : ℝ} (a : 0 ≤ l) (hx1 : l ≤ x) (hx2 : x ≤ h) (b : 0 ≤ l') (hy1 : l' ≤ y)
    (hy2 : y ≤ h') : l * l' ≤ x * y ∧ x * y ≤ h * h' := ⟨by nlinarith, by nlinarith⟩
theorem mulcase_pn {l h l' h' x y : ℝ} (a : 0 ≤ l) (hx1 : l ≤ x) (hx2 : x ≤ h) (hy1 : l' ≤ y) (hy2 : y ≤ h')
    (b : h' ≤ 0) : h * l' ≤ x * y ∧ x * y ≤ l * h' := ⟨by nlinarith, by nlinarith⟩
theorem mulcase_ps {l h l' h' x y : ℝ} (a : 0 ≤ l) (hx1 : l ≤ x) (hx2 : x ≤ h) (hy1 : l' ≤ y) (hy2 : y ≤ h')
    (b1 : l' < 0) (b2 : 0 < h') : h * l' ≤ x * y ∧ x * y ≤ h * h' := ⟨by nlinarith, by nlinarith⟩
theorem mulcase_np {l h l' h' x y : ℝ} (hx1 : l ≤ x) (hx2 : x ≤ h) (a : h ≤ 0) (b : 0 ≤ l') (hy1 : l' ≤ y)
    (hy2 : y ≤ h') : l * h' ≤ x * y ∧ x * y ≤ h * l' := ⟨by nlinarith, by nlinarith⟩
theorem mulcase_nn {l h l' h' x y : ℝ} (hx1 : l ≤ x) (hx2 : x ≤ h) (a : h ≤ 0) (hy1 : l' ≤ y) (hy2 : y ≤ h')
    (b : h' ≤ 0) : h * h' ≤ x * y ∧ x * y ≤ l * l' := ⟨by nlinarith, by nlinarith⟩
theorem mulcase_sp {l h l' h' x y : ℝ} (hx1 : l ≤ x) (hx2 : x ≤ h) (a1 : l < 0) (a2 : 0 < h) (b : 0 ≤ l')
    (hy1 : l' ≤ y) (hy2 : y ≤ h') : l * h' ≤ x * y ∧ x * y ≤ h * h' := ⟨by nlinarith, by nlinarith⟩

theorem Iv.mem_mul {I J : Iv} {x y : ℝ} (hx : I.mem x) (hy : J.mem y) : (I.mul J).mem (x * y) := by
  have hx' := hx
  have hy' := hy
  obtain ⟨a1, a2⟩ := hx
  obtain ⟨b1, b2⟩ := hy
  have fin : ∀ {u v w t : SZ}, fx u * fx v ≤ x * y → x * y ≤ fx w * fx t →
      (⟨mulDn u v, mulUp w t⟩ : Iv).mem (x * y) := fun h1 h2 =>
    ⟨le_trans (fx_mulDn _ _) h1, le_trans h2 (fx_mulUp _ _)⟩
  unfold Iv.mul
  simp only [SZ.le_iff_fx, fx_zero]
  by_cases c1 : 0 ≤ fx I.lo
  · simp only [c1, ite_true]
    by_cases c2 : 0 ≤ fx J.lo
    · simp only [c2, ite_true]; obtain ⟨u, v⟩ := mulcase_pp c1 a1 a2 c2 b1 b2; exact fin u v
    · simp only [c2, ite_false]
      by_cases c3 : fx J.hi ≤ 0
      · simp only [c3, ite_true]; obtain ⟨u, v⟩ := mulcase_pn c1 a1 a2 b1 b2 c3; exact fin u v
      · simp only [c3, ite_false]; push Not at c2 c3
        obtain ⟨u, v⟩ := mulcase_ps c1 a1 a2 b1 b2 c2 c3; exact fin u v
  · simp only [c1, ite_false]
    by_cases c4 : fx I.hi ≤ 0
    · simp only [c4, ite_true]
      by_cases c5 : 0 ≤ fx J.lo
      · simp only [c5, ite_true]; obtain ⟨u, v⟩ := mulcase_np a1 a2 c4 c5 b1 b2; exact fin u v
      · simp only [c5, ite_false]
        by_cases c6 : fx J.hi ≤ 0
        · simp only [c6, ite_true]; obtain ⟨u, v⟩ := mulcase_nn a1 a2 c4 b1 b2 c6; exact fin u v
        · simp only [c6, ite_false]; exact Iv.mem_mulGen hx' hy'
    · simp only [c4, ite_false]
      by_cases c7 : 0 ≤ fx J.lo
      · simp only [c7, ite_true]; push Not at c1 c4
        obtain ⟨u, v⟩ := mulcase_sp a1 a2 c1 c4 c7 b1 b2; exact fin u v
      · simp only [c7, ite_false]; exact Iv.mem_mulGen hx' hy'

theorem Iv.mem_ofRat (p : SZ) {q : ℕ} (hq : 0 < q) : (Iv.ofRat p q).mem (p.r / q) := by
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hD := D_pos
  unfold Iv.mem Iv.ofRat fx
  have e : (p.mulRaw (SZ.ofNat D)).r = p.r * D := by rw [SZ.r_mulRaw, SZ.r_ofNat]
  constructor
  · have h := SZ.fdiv_le (p.mulRaw (SZ.ofNat D)) hq
    rw [e] at h
    rw [div_le_div_iff₀ hD hqR]; nlinarith
  · have h := SZ.le_cdiv (p.mulRaw (SZ.ofNat D)) hq
    rw [e] at h
    rw [div_le_div_iff₀ hqR hD]; nlinarith

theorem Iv.mem_divNat {I : Iv} {x : ℝ} (hx : I.mem x) {q : ℕ} (hq : 0 < q) : (I.divNat q).mem (x / q) := by
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hD := D_pos
  unfold Iv.mem Iv.divNat fx at *
  obtain ⟨h1, h2⟩ := hx
  rw [div_le_iff₀ hD] at h1
  rw [le_div_iff₀ hD] at h2
  have ha := SZ.fdiv_le I.lo hq
  have hb := SZ.le_cdiv I.hi hq
  constructor
  · simp only; rw [div_le_div_iff₀ hD hqR]; linarith
  · simp only; rw [div_le_div_iff₀ hqR hD]; linarith

theorem Iv.mem_mulNat {I : Iv} {x : ℝ} (hx : I.mem x) (k : ℕ) : (I.mulNat k).mem (x * k) := by
  have hD := D_pos
  have hk : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  unfold Iv.mem Iv.mulNat fx at *
  rw [SZ.r_mulRaw, SZ.r_mulRaw, SZ.r_ofNat]
  obtain ⟨h1, h2⟩ := hx
  constructor
  · rw [mul_div_right_comm]; exact mul_le_mul_of_nonneg_right h1 hk
  · rw [mul_div_right_comm]; exact mul_le_mul_of_nonneg_right h2 hk

theorem Iv.abs_le {I : Iv} {x : ℝ} (hx : I.mem x) : |x| ≤ fx I.absHi := by
  unfold Iv.absHi; rw [fx_max, fx_neg]
  rcases le_total 0 x with h | h
  · rw [abs_of_nonneg h]; exact le_max_of_le_left hx.2
  · rw [abs_of_nonpos h]; exact le_max_of_le_right (by linarith [hx.1])

theorem Iv.mem_join_left {I J : Iv} {x : ℝ} (hx : I.mem x) : (I.join J).mem x := by
  unfold Iv.mem Iv.join at *; rw [fx_min, fx_max]
  exact ⟨min_le_of_left_le hx.1, le_max_of_le_left hx.2⟩

theorem Iv.mem_widen {I : Iv} {x : ℝ} (hx : I.mem x) (e : ℕ) {y : ℝ} (hy : |y| ≤ e / D) :
    (I.widen e).mem (x + y) := by
  unfold Iv.mem Iv.widen at *
  rw [fx_sub, fx_add, fx_ofNat]
  obtain ⟨h1, h2⟩ := _root_.abs_le.mp hy
  constructor <;> linarith [hx.1, hx.2]

theorem SZ.norm_pos {a : SZ} (ha : 0 < a.r) : (a.norm.p : ℝ) = a.r ∧ 0 < a.norm.p := by
  have hlt : a.n < a.p := by
    unfold SZ.r at ha
    have : (a.n : ℝ) < a.p := by linarith
    exact_mod_cast this
  have hb : Nat.ble a.n a.p = true := Nat.ble_eq.mpr hlt.le
  simp only [SZ.norm, hb, ite_true]
  refine ⟨?_, by omega⟩
  unfold SZ.r; rw [Nat.cast_sub hlt.le]

/-- Reciprocal: needs the lower end positive (checked as a Boolean by the caller). -/
theorem Iv.mem_recip {I : Iv} {x : ℝ} (hx : I.mem x) (hpos : SZ.lt (SZ.ofNat 0) I.lo = true) :
    I.recip.mem x⁻¹ := by
  have hD := D_pos
  rw [SZ.lt_iff, SZ.r_ofNat] at hpos
  simp only [Nat.cast_zero] at hpos
  have hhi : 0 < I.hi.r := by
    have := le_trans hx.1 hx.2; rw [fx_le_iff] at this; linarith
  have npos : ∀ a : SZ, 0 < a.r → (a.norm.p : ℝ) = a.r ∧ 0 < a.norm.p := fun a ha => SZ.norm_pos ha
  obtain ⟨eh, hh⟩ := npos I.hi hhi
  obtain ⟨el, hl⟩ := npos I.lo hpos
  have hxpos : 0 < x := lt_of_lt_of_le (by unfold fx; positivity) hx.1
  unfold Iv.mem Iv.recip fx at *
  obtain ⟨h1, h2⟩ := hx
  have hDD : (SZ.ofNat (D * D)).r = (D : ℝ) * D := by rw [SZ.r_ofNat]; push_cast; ring
  have hxD : x * D ≤ I.hi.r := (le_div_iff₀ hD).mp h2
  have hLx : I.lo.r ≤ x * D := (div_le_iff₀ hD).mp h1
  constructor
  · have h := SZ.fdiv_le (SZ.ofNat (D * D)) hh
    rw [hDD, eh] at h
    simp only
    generalize ((SZ.ofNat (D * D)).fdiv I.hi.norm.p).r = f at h ⊢
    have key : f * x ≤ D := by
      rcases le_total 0 f with hf | hf
      · have : f * (x * D) ≤ f * I.hi.r := mul_le_mul_of_nonneg_left hxD hf
        nlinarith
      · nlinarith
    rw [inv_eq_one_div, div_le_div_iff₀ hD hxpos]; linarith
  · have h := SZ.le_cdiv (SZ.ofNat (D * D)) hl
    rw [hDD, el] at h
    simp only
    generalize ((SZ.ofNat (D * D)).cdiv I.lo.norm.p).r = c at h ⊢
    have hc : 0 < c := by
      by_contra hc; push Not at hc
      have : c * I.lo.r ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hc hpos.le
      nlinarith
    have key : (D : ℝ) ≤ c * x := by
      have : c * I.lo.r ≤ c * (x * D) := mul_le_mul_of_nonneg_left hLx hc.le
      nlinarith
    rw [inv_eq_one_div, div_le_div_iff₀ hxpos hD]; linarith

end BoydTeam.T6
