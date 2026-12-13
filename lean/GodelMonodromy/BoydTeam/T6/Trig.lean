/-
T6 (AI-only, unrefereed, 12 Dec 2026).  Kernel-checkable enclosures of `cos (π a / b)` and `sin (π a / b)` for
an integer `a` and a positive integer `b`.

Method: reduce `a / b` modulo 2 into `[-1, 1]`; put `y = π a' / (4 b)`, so `|y| ≤ π/4 < 1`; Taylor polynomials
of degree 19 / 20 for `cos y`, `sin y` with the remainder bound of Mathlib's `Complex.exp_bound`; then the
double-angle formulas twice.  `π` enters only through Mathlib's 20-digit bounds `Real.pi_gt_d20`, `pi_lt_d20`.
-/
import GodelMonodromy.BoydTeam.T6.FixedPoint
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.Exponential

namespace BoydTeam.T6

open Finset

/-! ## Taylor sums -/

/-- `(-1)^k y^(2k) / (2k)!` -/
noncomputable def tC (y : ℝ) (k : ℕ) : ℝ := (-1) ^ k * y ^ (2 * k) / (2 * k).factorial
/-- `(-1)^k y^(2k+1) / (2k+1)!` -/
noncomputable def tS (y : ℝ) (k : ℕ) : ℝ := (-1) ^ k * y ^ (2 * k + 1) / (2 * k + 1).factorial

theorem tC_succ (y : ℝ) (k : ℕ) : tC y (k + 1) = -(tC y k * (y * y)) / ((2 * k + 1) * (2 * k + 2) : ℕ) := by
  unfold tC
  have e : 2 * (k + 1) = 2 * k + 1 + 1 := by ring
  rw [e, Nat.factorial_succ, Nat.factorial_succ]
  push_cast
  have h1 : ((2 * k).factorial : ℝ) ≠ 0 := by positivity
  field_simp
  ring

theorem tS_succ (y : ℝ) (k : ℕ) : tS y (k + 1) = -(tS y k * (y * y)) / ((2 * k + 2) * (2 * k + 3) : ℕ) := by
  unfold tS
  have e : 2 * (k + 1) + 1 = 2 * k + 1 + 1 + 1 := by ring
  rw [e, Nat.factorial_succ, Nat.factorial_succ]
  push_cast
  have h1 : ((2 * k + 1).factorial : ℝ) ≠ 0 := by positivity
  field_simp
  ring

/-- The complex exponential partial sum splits into the cosine and sine partial sums. -/
theorem exp_partial_split (y : ℝ) (L : ℕ) :
    ∑ m ∈ range (2 * L), ((y : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((∑ k ∈ range L, tC y k : ℝ) : ℂ) + ((∑ k ∈ range L, tS y k : ℝ) : ℂ) * Complex.I := by
  induction L with
  | zero => simp
  | succ L ih =>
    have e : 2 * (L + 1) = 2 * L + 1 + 1 := by ring
    rw [e, sum_range_succ, sum_range_succ, ih, sum_range_succ, sum_range_succ]
    have hI2 : ((y : ℂ) * Complex.I) ^ (2 * L) = (((-1) ^ L * y ^ (2 * L) : ℝ) : ℂ) := by
      rw [mul_pow, pow_mul Complex.I, Complex.I_sq]; push_cast; ring
    have hI3 : ((y : ℂ) * Complex.I) ^ (2 * L + 1) = (((-1) ^ L * y ^ (2 * L + 1) : ℝ) : ℂ) * Complex.I := by
      rw [pow_succ, hI2]; push_cast; ring
    rw [hI2, hI3]
    unfold tC tS
    push_cast
    ring

/-- Taylor remainder for cosine and sine (`|y| ≤ 1`, `L ≥ 1`). -/
theorem cos_sin_taylor (y : ℝ) (hy : |y| ≤ 1) (L : ℕ) (hL : 0 < L) :
    |Real.cos y - ∑ k ∈ range L, tC y k| ≤ ((2 * L).succ : ℝ) * ((2 * L).factorial * ((2 * L : ℕ) : ℝ))⁻¹ ∧
    |Real.sin y - ∑ k ∈ range L, tS y k| ≤ ((2 * L).succ : ℝ) * ((2 * L).factorial * ((2 * L : ℕ) : ℝ))⁻¹ := by
  have hx : ‖(y : ℂ) * Complex.I‖ ≤ 1 := by
    rw [norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]; exact hy
  have hb := Complex.exp_bound hx (n := 2 * L) (by omega)
  rw [exp_partial_split] at hb
  have hn1 : ‖(y : ℂ) * Complex.I‖ ^ (2 * L) ≤ 1 := pow_le_one₀ (norm_nonneg _) hx
  have hpos : (0 : ℝ) ≤ ((2 * L).succ : ℝ) * ((2 * L).factorial * ((2 * L : ℕ) : ℝ))⁻¹ := by positivity
  have hb' := le_trans hb (by
    calc ‖(y : ℂ) * Complex.I‖ ^ (2 * L) * (((2 * L).succ : ℝ) * ((2 * L).factorial * ((2 * L : ℕ) : ℝ))⁻¹)
        ≤ 1 * (((2 * L).succ : ℝ) * ((2 * L).factorial * ((2 * L : ℕ) : ℝ))⁻¹) :=
          mul_le_mul_of_nonneg_right hn1 hpos
      _ = _ := one_mul _)
  set z := Complex.exp ((y : ℂ) * Complex.I) -
      (((∑ k ∈ range L, tC y k : ℝ) : ℂ) + ((∑ k ∈ range L, tS y k : ℝ) : ℂ) * Complex.I) with hz
  have hre : z.re = Real.cos y - ∑ k ∈ range L, tC y k := by
    rw [hz, Complex.sub_re, Complex.exp_ofReal_mul_I_re]; simp
  have him : z.im = Real.sin y - ∑ k ∈ range L, tS y k := by
    rw [hz, Complex.sub_im, Complex.exp_ofReal_mul_I_im]; simp
  exact ⟨by rw [← hre]; exact le_trans (Complex.abs_re_le_norm z) hb',
         by rw [← him]; exact le_trans (Complex.abs_im_le_norm z) hb'⟩

/-! ## The interval Taylor loop -/

/-- State: index `k`, cosine term, sine term, cosine sum, sine sum. -/
def csLoop (Y2 : Iv) : ℕ → ℕ → Iv → Iv → Iv → Iv → Iv × Iv
  | 0, _, _, _, sc, ss => (sc, ss)
  | fuel + 1, k, tc, ts, sc, ss =>
      csLoop Y2 fuel (k + 1) (((tc.mul Y2).neg).divNat ((2 * k + 1) * (2 * k + 2)))
        (((ts.mul Y2).neg).divNat ((2 * k + 2) * (2 * k + 3))) (sc.add tc) (ss.add ts)

theorem csLoop_sound (y : ℝ) (Y2 : Iv) (hY2 : Y2.mem (y * y)) :
    ∀ fuel k tc ts sc ss, tc.mem (tC y k) → ts.mem (tS y k) →
      sc.mem (∑ j ∈ range k, tC y j) → ss.mem (∑ j ∈ range k, tS y j) →
      (csLoop Y2 fuel k tc ts sc ss).1.mem (∑ j ∈ range (k + fuel), tC y j) ∧
      (csLoop Y2 fuel k tc ts sc ss).2.mem (∑ j ∈ range (k + fuel), tS y j) := by
  intro fuel
  induction fuel with
  | zero => intro k tc ts sc ss _ _ hc hs; exact ⟨hc, hs⟩
  | succ fuel ih =>
    intro k tc ts sc ss htc hts hsc hss
    simp only [csLoop]
    have e : k + (fuel + 1) = (k + 1) + fuel := by ring
    rw [e]
    apply ih
    · rw [tC_succ]; exact Iv.mem_divNat (Iv.mem_neg (Iv.mem_mul htc hY2)) (by positivity)
    · rw [tS_succ]; exact Iv.mem_divNat (Iv.mem_neg (Iv.mem_mul hts hY2)) (by positivity)
    · rw [sum_range_succ]; exact Iv.mem_add hsc htc
    · rw [sum_range_succ]; exact Iv.mem_add hss hts

/-- Number of Taylor pairs. -/
def nTay : ℕ := 10

theorem taylor_rem_small :
    ((2 * nTay).succ : ℝ) * ((2 * nTay).factorial * ((2 * nTay : ℕ) : ℝ))⁻¹ ≤ (1 : ℕ) / (D : ℝ) := by
  rw [D_eq]; norm_num [nTay, Nat.factorial]

/-- Cosine and sine of `y` for `y ∈ Y`, `|y| ≤ 1` (the caller proves `|y| ≤ 1`). -/
def cosSinSmall (Y : Iv) : Iv × Iv :=
  let r := csLoop (Y.mul Y) nTay 0 Iv.one Y ⟨SZ.ofNat 0, SZ.ofNat 0⟩ ⟨SZ.ofNat 0, SZ.ofNat 0⟩
  (r.1.widen 1, r.2.widen 1)

theorem mem_zero : (⟨SZ.ofNat 0, SZ.ofNat 0⟩ : Iv).mem 0 := by
  unfold Iv.mem; rw [fx_ofNat]; simp

theorem cosSinSmall_sound {Y : Iv} {y : ℝ} (hy : Y.mem y) (hy1 : |y| ≤ 1) :
    (cosSinSmall Y).1.mem (Real.cos y) ∧ (cosSinSmall Y).2.mem (Real.sin y) := by
  have h0c : Iv.one.mem (tC y 0) := by unfold tC; simpa using Iv.mem_one
  have h0s : Y.mem (tS y 0) := by unfold tS; simpa using hy
  obtain ⟨hc, hs⟩ := csLoop_sound y (Y.mul Y) (Iv.mem_mul hy hy) nTay 0 Iv.one Y _ _ h0c h0s
    (by simpa using mem_zero) (by simpa using mem_zero)
  rw [zero_add] at hc hs
  obtain ⟨tc, ts⟩ := cos_sin_taylor y hy1 nTay (by norm_num [nTay])
  have hr := taylor_rem_small
  unfold cosSinSmall
  simp only
  constructor
  · have := Iv.mem_widen hc 1 (y := Real.cos y - ∑ k ∈ range nTay, tC y k) (le_trans tc hr)
    simpa using this
  · have := Iv.mem_widen hs 1 (y := Real.sin y - ∑ k ∈ range nTay, tS y k) (le_trans ts hr)
    simpa using this

/-! ## π and the full enclosure -/

def piIv : Iv :=
  ⟨(Iv.ofRat (SZ.ofNat 314159265358979323846) 100000000000000000000).lo,
   (Iv.ofRat (SZ.ofNat 314159265358979323847) 100000000000000000000).hi⟩

theorem mem_pi : piIv.mem Real.pi := by
  have h1 := (Iv.mem_ofRat (SZ.ofNat 314159265358979323846) (q := 100000000000000000000) (by norm_num)).1
  have h2 := (Iv.mem_ofRat (SZ.ofNat 314159265358979323847) (q := 100000000000000000000) (by norm_num)).2
  rw [SZ.r_ofNat] at h1 h2
  have p1 := Real.pi_gt_d20
  have p2 := Real.pi_lt_d20
  unfold piIv Iv.mem
  constructor
  · refine le_trans h1 ?_; norm_num at p1 ⊢; linarith
  · refine le_trans ?_ h2; norm_num at p2 ⊢; linarith

/-- Double angle: from enclosures of `cos y`, `sin y` to enclosures of `cos 2y`, `sin 2y`. -/
def dbl (cs : Iv × Iv) : Iv × Iv :=
  (((cs.1.mul cs.1).mulNat 2).sub Iv.one, (cs.2.mul cs.1).mulNat 2)

theorem dbl_sound {cs : Iv × Iv} {y : ℝ} (h : cs.1.mem (Real.cos y) ∧ cs.2.mem (Real.sin y)) :
    (dbl cs).1.mem (Real.cos (2 * y)) ∧ (dbl cs).2.mem (Real.sin (2 * y)) := by
  unfold dbl
  constructor
  · rw [Real.cos_two_mul]
    have := Iv.mem_sub (Iv.mem_mulNat (Iv.mem_mul h.1 h.1) 2) Iv.mem_one
    convert this using 1; push_cast; ring
  · rw [Real.sin_two_mul]
    have := Iv.mem_mulNat (Iv.mem_mul h.2 h.1) 2
    convert this using 1; push_cast; ring

/-- Enclosures of `cos (π a / b)` and `sin (π a / b)` (`b > 0`). -/
def cisPi (a : SZ) (b : ℕ) : Iv × Iv :=
  -- k = floor((a + b) / (2b)),  a' = a - 2 b k  ∈ [-b, b)
  let k := (a.add (SZ.ofNat b)).fdiv (2 * b)
  let a' := a.sub (k.mulRaw (SZ.ofNat (2 * b)))
  if SZ.le a'.neg (SZ.ofNat b) && SZ.le a' (SZ.ofNat b) && Nat.blt 0 b then
    dbl (dbl (cosSinSmall (piIv.mul (Iv.ofRat a' (4 * b)))))
  else
    (⟨(SZ.ofNat D).neg, SZ.ofNat D⟩, ⟨(SZ.ofNat D).neg, SZ.ofNat D⟩)

theorem mem_unit (x : ℝ) (h1 : -1 ≤ x) (h2 : x ≤ 1) : (⟨(SZ.ofNat D).neg, SZ.ofNat D⟩ : Iv).mem x := by
  unfold Iv.mem; rw [fx_neg, fx_one]; exact ⟨h1, h2⟩

theorem cisPi_sound (a : SZ) (b : ℕ) :
    (cisPi a b).1.mem (Real.cos (Real.pi * a.r / b)) ∧ (cisPi a b).2.mem (Real.sin (Real.pi * a.r / b)) := by
  unfold cisPi
  simp only
  set k := (a.add (SZ.ofNat b)).fdiv (2 * b)
  set a' := a.sub (k.mulRaw (SZ.ofNat (2 * b)))
  split_ifs with hg
  · simp only [Bool.and_eq_true] at hg
    obtain ⟨⟨g1, g2⟩, g3⟩ := hg
    rw [SZ.le_iff, SZ.r_neg, SZ.r_ofNat] at g1
    rw [SZ.le_iff, SZ.r_ofNat] at g2
    have hb : 0 < b := Nat.blt_eq.mp g3
    have hbR : (0 : ℝ) < b := by exact_mod_cast hb
    -- k is an integer
    have hkint : k.r = ((k.p : ℤ) - k.n : ℤ) := by unfold SZ.r; push_cast; ring
    have ha' : a'.r = a.r - k.r * (2 * b) := by
      simp only [a', SZ.r_sub, SZ.r_mulRaw, SZ.r_ofNat]; push_cast; ring
    -- the angle
    set y := Real.pi * (a'.r / (4 * b : ℕ)) with hy
    have hY : (piIv.mul (Iv.ofRat a' (4 * b))).mem y := Iv.mem_mul mem_pi (Iv.mem_ofRat a' (by omega))
    have hy1 : |y| ≤ 1 := by
      rw [hy, abs_mul, abs_of_pos Real.pi_pos]
      have : |a'.r / (4 * b : ℕ)| ≤ 1 / 4 := by
        rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < (4 * b : ℕ)), div_le_iff₀ (by positivity)]
        push_cast; rw [abs_le]; constructor <;> linarith
      have p4 := Real.pi_lt_four
      calc Real.pi * |a'.r / (4 * b : ℕ)| ≤ Real.pi * (1 / 4) :=
            mul_le_mul_of_nonneg_left this Real.pi_pos.le
        _ ≤ 1 := by linarith
    have h4 := dbl_sound (dbl_sound (cosSinSmall_sound hY hy1))
    have e : Real.pi * a.r / b = 2 * (2 * y) + ((k.p : ℤ) - k.n : ℤ) * (2 * Real.pi) := by
      rw [hy, ← hkint]
      have : a.r = a'.r + k.r * (2 * b) := by rw [ha']; ring
      rw [this]; push_cast; field_simp; ring
    rw [e, Real.cos_add_int_mul_two_pi, Real.sin_add_int_mul_two_pi]
    exact h4
  · exact ⟨mem_unit _ (Real.neg_one_le_cos _) (Real.cos_le_one _),
           mem_unit _ (Real.neg_one_le_sin _) (Real.sin_le_one _)⟩

end BoydTeam.T6
