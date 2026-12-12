import Mathlib

/-!
# The chain of Theorem F(k) (BOYD-F345.md section 3; BOYD-F.md 10.1; `f345_code/pipe.py region`)

AI-written (Lean fork L2, 12 Dec 2026), unrefereed.  Nothing here is a statement about polynomials directly:
the analytic facts are taken as explicitly named HYPOTHESES (fields of structures / arguments), never as axioms:

* `CertBound`      : conclusion of the certificate lemma (maximum principle + resultants), BOYD-F.md 10.1 step 3.
* `TrivialBound`   : |O_n| <= 2 n x2 * shcUp(n L0 s2) on a cell (sinh(y)/y increasing + Taylor bound).
* `SchurS0`        : |S_m| <= 4 m sinh x                             (BOYD-F345.md (S0)).
* `SchurM1`, `SchurM2plus`, `SchurM2minus`, `CrudeRem` : the m = 1, 2 closed forms and Lemma 4 (BOYD-F.md).
* `BBResult`       : what `schur_rig3.prove_box(..., sub=True, cap=True)` proves for a group of x-cells.
* `tanh_le_self`   : tanh y <= y for y >= 0 (taken as hypothesis `htanh`).

What IS proved here (no `sorry`):
* `corner_bound`   : the certificate bound is maximised over a cell at one of its four corners
                     (separate convexity in s and in x; needs L0 >= 0).
* `cover_index`    : the cell grid covers [0,1] (closed at both ends).
* `cell_of_point`  : every (s, x) with s in [s_lo, s_hi], 0 < x <= L0 (1 - k s) lies in some cell
                     [s1,s2] x [x1,x2] of `pipe.region` (x-top taken at s1, which needs k >= 0).
* `round_up_gt`    : Python's  Fr(int(v*N)+1, N)  is > v  for every rational v (int = truncation toward 0).
* `fold_min_attained` : min over a list (with a default) is one of its elements.
* `cellB_sound`    : sig * O_n <= Bcell for the actual configuration (given CertBound/TrivialBound).
* `group_sound`    : a B&B proof on a group (union x-range, max box, min threshold) gives the cell statement.
* `cell_contradiction` : every mode of the per-cell check (skip, direct, B&B) contradicts |S_m| >= m.
* `m2_minus_rem`   : the m = 2, sig = -1 remainder used by the code is valid.
* `theta_lt`, `L0_gt` : theta < p2 from the sign change; exp(2 L0) > p2^3  ==>  L0 > (3/2) log theta.
* `chain`          : the assembled statement for one degree d and one configuration.
-/

namespace BoydF345Chain

open Real

noncomputable section

/-! ## A. Corner lemma -/

/-- An affine function on an interval is bounded by the larger end-point value. -/
lemma affine_le_max_ends {p q t t1 t2 : ℝ} (h1 : t1 ≤ t) (h2 : t ≤ t2) :
    p + q * t ≤ max (p + q * t1) (p + q * t2) := by
  rcases le_total 0 q with hq | hq
  · exact le_max_of_le_right (by nlinarith)
  · exact le_max_of_le_left (by nlinarith)

/-- The maximum of two affine functions is bounded on an interval by its larger end-point value. -/
lemma max2_affine_le_max_ends {p1 q1 p2 q2 t t1 t2 : ℝ} (h1 : t1 ≤ t) (h2 : t ≤ t2) :
    max (p1 + q1 * t) (p2 + q2 * t) ≤
      max (max (p1 + q1 * t1) (p2 + q2 * t1)) (max (p1 + q1 * t2) (p2 + q2 * t2)) := by
  have a := affine_le_max_ends (p := p1) (q := q1) h1 h2
  have b := affine_le_max_ends (p := p2) (q := q2) h1 h2
  refine max_le ?_ ?_
  · refine le_trans a (max_le ?_ ?_)
    · exact le_max_of_le_left (le_max_left _ _)
    · exact le_max_of_le_right (le_max_left _ _)
  · refine le_trans b (max_le ?_ ?_)
    · exact le_max_of_le_left (le_max_right _ _)
    · exact le_max_of_le_right (le_max_right _ _)

/-- The certificate bound of Lemma 5' in the variable s = 1/d (as in `pipe.bound`):
  lam x + L0 max(0, a (1 - k s) + s (k w0 + w1 x)). -/
def certBound (lam L0 a w0 w1 k s x : ℝ) : ℝ :=
  lam * x + L0 * max 0 (a * (1 - k * s) + s * (k * w0 + w1 * x))

/-- L0 * max 0 y = max 0 (L0 * y) for L0 >= 0. -/
lemma mul_max0 {L0 y : ℝ} (hL : 0 ≤ L0) : L0 * max 0 y = max 0 (L0 * y) := by
  rcases le_total 0 y with hy | hy
  · rw [max_eq_right hy, max_eq_right (mul_nonneg hL hy)]
  · rw [max_eq_left hy, max_eq_left (mul_nonpos_of_nonneg_of_nonpos hL hy), mul_zero]

/-- Convexity in s (x fixed): the bound at s in [s1,s2] is at most the larger end value. -/
lemma certBound_s {lam L0 a w0 w1 k s s1 s2 x : ℝ} (hL : 0 ≤ L0) (h1 : s1 ≤ s) (h2 : s ≤ s2) :
    certBound lam L0 a w0 w1 k s x ≤
      max (certBound lam L0 a w0 w1 k s1 x) (certBound lam L0 a w0 w1 k s2 x) := by
  unfold certBound
  -- inner = a + s * (k w0 + w1 x - a k), affine in s
  have key : max 0 (a * (1 - k * s) + s * (k * w0 + w1 * x)) ≤
      max (max 0 (a * (1 - k * s1) + s1 * (k * w0 + w1 * x)))
          (max 0 (a * (1 - k * s2) + s2 * (k * w0 + w1 * x))) := by
    have e : ∀ t, a * (1 - k * t) + t * (k * w0 + w1 * x) = a + (k * w0 + w1 * x - a * k) * t := by
      intro t; ring
    rw [e s, e s1, e s2]
    have := affine_le_max_ends (p := a) (q := k * w0 + w1 * x - a * k) h1 h2
    refine max_le ?_ ?_
    · exact le_max_of_le_left (le_max_left _ _)
    · rcases le_total (a + (k * w0 + w1 * x - a * k) * s1) (a + (k * w0 + w1 * x - a * k) * s2) with h | h
      · rw [max_eq_right h] at this; exact le_max_of_le_right (le_trans this (le_max_right _ _))
      · rw [max_eq_left h] at this; exact le_max_of_le_left (le_trans this (le_max_right _ _))
  have := mul_le_mul_of_nonneg_left key hL
  rcases le_total (max 0 (a * (1 - k * s1) + s1 * (k * w0 + w1 * x)))
      (max 0 (a * (1 - k * s2) + s2 * (k * w0 + w1 * x))) with h | h
  · rw [max_eq_right h] at this
    exact le_max_of_le_right (by linarith)
  · rw [max_eq_left h] at this
    exact le_max_of_le_left (by linarith)

/-- Convexity in x (s fixed): with L0 >= 0 the bound is the maximum of two affine functions of x. -/
lemma certBound_x {lam L0 a w0 w1 k s x x1 x2 : ℝ} (hL : 0 ≤ L0) (h1 : x1 ≤ x) (h2 : x ≤ x2) :
    certBound lam L0 a w0 w1 k s x ≤
      max (certBound lam L0 a w0 w1 k s x1) (certBound lam L0 a w0 w1 k s x2) := by
  have e : ∀ t, certBound lam L0 a w0 w1 k s t =
      max (0 + lam * t) ((L0 * (a * (1 - k * s) + s * k * w0)) + (lam + L0 * s * w1) * t) := by
    intro t; unfold certBound; rw [mul_max0 hL]
    rw [← max_add_add_left]; congr 1 <;> ring
  rw [e x, e x1, e x2]
  have := max2_affine_le_max_ends (p1 := 0) (q1 := lam) (p2 := L0 * (a * (1 - k * s) + s * k * w0))
    (q2 := lam + L0 * s * w1) h1 h2
  exact this

/-- Maximum of a function over the four corners of a cell. -/
def cornerMax (f : ℝ → ℝ → ℝ) (s1 s2 x1 x2 : ℝ) : ℝ :=
  max (max (f s1 x1) (f s1 x2)) (max (f s2 x1) (f s2 x2))

/-- **Corner lemma** (what `pipe.cell_B` relies on): on [s1,s2] x [x1,x2] the certificate bound is at most
its maximum over the four corners. -/
theorem corner_bound {lam L0 a w0 w1 k s s1 s2 x x1 x2 : ℝ} (hL : 0 ≤ L0)
    (hs1 : s1 ≤ s) (hs2 : s ≤ s2) (hx1 : x1 ≤ x) (hx2 : x ≤ x2) :
    certBound lam L0 a w0 w1 k s x ≤ cornerMax (certBound lam L0 a w0 w1 k) s1 s2 x1 x2 := by
  unfold cornerMax
  have hs := certBound_s (lam := lam) (a := a) (w0 := w0) (w1 := w1) (k := k) (x := x) hL hs1 hs2
  have ha := certBound_x (lam := lam) (a := a) (w0 := w0) (w1 := w1) (k := k) (s := s1) hL hx1 hx2
  have hb := certBound_x (lam := lam) (a := a) (w0 := w0) (w1 := w1) (k := k) (s := s2) hL hx1 hx2
  refine le_trans hs (max_le ?_ ?_)
  · exact le_trans ha (le_max_left _ _)
  · exact le_trans hb (le_max_right _ _)

/-! ## B. Rounding and minima -/

/-- Python's `int()` on a rational: truncation toward zero. -/
def pyTrunc (y : ℚ) : ℤ := if 0 ≤ y then ⌊y⌋ else ⌈y⌉

lemma pyTrunc_gt (y : ℚ) : (pyTrunc y : ℚ) > y - 1 := by
  unfold pyTrunc
  split_ifs with h
  · have := Int.sub_one_lt_floor y; linarith
  · have := Int.le_ceil y; linarith

/-- `R(v) = Fr(int(v*N)+1, N)` (pipe.py, N = RND = 10^7) is strictly above v. -/
theorem round_up_gt (v : ℚ) (N : ℕ) (hN : 0 < N) :
    v < ((pyTrunc (v * N) : ℚ) + 1) / N := by
  have h := pyTrunc_gt (v * N)
  have hN' : (0 : ℚ) < N := by exact_mod_cast hN
  rw [lt_div_iff₀ hN']; linarith

/-- The minimum of `default :: l` is attained: it is `default` or an element of `l`. -/
theorem fold_min_attained (l : List ℝ) (b : ℝ) :
    l.foldl min b = b ∨ l.foldl min b ∈ l := by
  induction l generalizing b with
  | nil => left; rfl
  | cons c l ih =>
    simp only [List.foldl_cons, List.mem_cons]
    rcases ih (min b c) with h | h
    · rcases min_choice b c with h' | h'
      · left; rw [h, h']
      · right; left; rw [h, h']
    · right; right; exact h

/-! ## C. The cell cover -/

/-- Every t in [0,1] lies in some closed cell [i/n, (i+1)/n], i < n. -/
theorem cover_index (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (n : ℕ) (hn : 0 < n) :
    ∃ i : ℕ, i < n ∧ (i : ℝ) / n ≤ t ∧ t ≤ ((i : ℝ) + 1) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  by_cases h : t * n < n
  · refine ⟨⌊t * n⌋₊, ?_, ?_, ?_⟩
    · have := Nat.floor_lt (mul_nonneg ht0 hn'.le) |>.mpr h
      exact_mod_cast this
    · rw [div_le_iff₀ hn']; exact Nat.floor_le (mul_nonneg ht0 hn'.le)
    · rw [le_div_iff₀ hn']; exact (Nat.lt_floor_add_one _).le
  · refine ⟨n - 1, by omega, ?_, ?_⟩
    · rw [div_le_iff₀ hn']
      have : ((n - 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast Nat.sub_le n 1
      push Not at h; nlinarith
    · rw [le_div_iff₀ hn']
      have : ((n - 1 : ℕ) : ℝ) + 1 = n := by
        rw [Nat.cast_sub (by omega)]; simp
      rw [this]; nlinarith

/-- The cells of `pipe.region`:  s-cell i: [s_lo + (s_hi - s_lo) i/ns, s_lo + (s_hi - s_lo)(i+1)/ns],
x-top of s-cell i: L0 (1 - k s1), x-cell j: [xtop j/nx, xtop (j+1)/nx]. -/
def sCell (slo shi : ℝ) (ns i : ℕ) : ℝ × ℝ :=
  (slo + (shi - slo) * i / ns, slo + (shi - slo) * (i + 1) / ns)

def xTop (L0 k s1 : ℝ) : ℝ := L0 * (1 - k * s1)

def xCell (xtop : ℝ) (nx j : ℕ) : ℝ × ℝ := (xtop * j / nx, xtop * (j + 1) / nx)

/-- **Cover lemma.** If slo <= s <= shi, 0 < x <= L0 (1 - k s), k >= 0, L0 >= 0, then (s, x) lies in a cell.
(The x-top is evaluated at the LEFT end s1 of the s-cell; that is an upper bound for L0 (1 - k s) only
because k >= 0 and L0 >= 0.) -/
theorem cell_of_point {slo shi s x L0 k : ℝ} {ns nx : ℕ} (hns : 0 < ns) (hnx : 0 < nx)
    (hlo : slo ≤ s) (hhi : s ≤ shi) (hx0 : 0 < x) (hxt : x ≤ L0 * (1 - k * s)) (hk : 0 ≤ k) (hL : 0 ≤ L0) :
    ∃ i j : ℕ, i < ns ∧ j < nx ∧
      (sCell slo shi ns i).1 ≤ s ∧ s ≤ (sCell slo shi ns i).2 ∧
      (xCell (xTop L0 k (sCell slo shi ns i).1) nx j).1 ≤ x ∧
      x ≤ (xCell (xTop L0 k (sCell slo shi ns i).1) nx j).2 := by
  have hns' : (0 : ℝ) < ns := by exact_mod_cast hns
  have hnx' : (0 : ℝ) < nx := by exact_mod_cast hnx
  -- s-index
  obtain ⟨i, hi, hi1, hi2⟩ : ∃ i : ℕ, i < ns ∧ slo + (shi - slo) * i / ns ≤ s ∧ s ≤ slo + (shi - slo) * (i + 1) / ns := by
    rcases eq_or_lt_of_le (le_trans hlo hhi) with heq | hlt
    · refine ⟨0, hns, ?_, ?_⟩ <;> simp [← heq] <;> linarith [le_antisymm (heq ▸ hhi) hlo]
    · have hd : 0 < shi - slo := by linarith
      obtain ⟨i, hi, h1, h2⟩ := cover_index ((s - slo) / (shi - slo)) (div_nonneg (by linarith) hd.le)
        ((div_le_one hd).mpr (by linarith)) ns hns
      refine ⟨i, hi, ?_, ?_⟩
      · rw [div_le_div_iff₀ hns' hd] at h1
        have : (shi - slo) * i / ns ≤ s - slo := by rw [div_le_iff₀ hns']; nlinarith
        linarith
      · rw [div_le_div_iff₀ hd hns'] at h2
        have : s - slo ≤ (shi - slo) * (i + 1) / ns := by rw [le_div_iff₀ hns']; nlinarith
        linarith
  -- x-top at s1 dominates
  set s1 := slo + (shi - slo) * i / ns with hs1
  have htop : x ≤ xTop L0 k s1 := by
    unfold xTop
    have : L0 * (1 - k * s) ≤ L0 * (1 - k * s1) := by
      apply mul_le_mul_of_nonneg_left _ hL; nlinarith
    linarith
  have htpos : 0 < xTop L0 k s1 := lt_of_lt_of_le hx0 htop
  obtain ⟨j, hj, h1, h2⟩ := cover_index (x / xTop L0 k s1) (div_nonneg hx0.le htpos.le)
    ((div_le_one htpos).mpr htop) nx hnx
  refine ⟨i, j, hi, hj, hi1, hi2, ?_, ?_⟩
  · show xTop L0 k s1 * j / nx ≤ x
    rw [div_le_iff₀ hnx']; rw [div_le_div_iff₀ hnx' htpos] at h1; nlinarith
  · show x ≤ xTop L0 k s1 * (j + 1) / nx
    rw [le_div_iff₀ hnx']; rw [div_le_div_iff₀ htpos hnx'] at h2; nlinarith

/-! ## D. Per-cell bound on sig * O_n -/

/-- A certificate as the region check sees it (n, sig, d0 and the four numbers). -/
structure Cert where
  n : ℕ
  sig : ℝ
  d0 : ℝ
  a : ℝ
  lam : ℝ
  w0 : ℝ
  w1 : ℝ

/-- HYPOTHESIS (certificate lemma, BOYD-F.md 10.1 step 3, proved in Arb by `fverify.verify_cert`):
for the configuration (degree d, k inside roots, log M = x, outside statistics O) and every certificate
with d >= d0:  sig O_n <= certBound(.., s = 1/d, x). -/
def CertBound (L0 k d x : ℝ) (O : ℕ → ℝ) (c : Cert) : Prop :=
  c.d0 ≤ d → c.sig * O c.n ≤ certBound c.lam L0 c.a c.w0 c.w1 k (1 / d) x

/-- **cellB_sound.** Suppose `Bcell` is >= the value the code computed:  either the trivial bound
`triv` (a valid bound on the cell by `TrivialBound`) or the corner maximum of some certificate `c`
with matching (n, sig) and s2 * d0 <= 1.  Then sig O_n <= Bcell for the configuration. -/
theorem cellB_sound {L0 k d x s1 s2 x1 x2 sig Bcell triv : ℝ} {n : ℕ} {O : ℕ → ℝ}
    (hL : 0 ≤ L0) (hd : 0 < d) (hs1 : s1 ≤ 1 / d) (hs2 : 1 / d ≤ s2) (hx1 : x1 ≤ x) (hx2 : x ≤ x2)
    (htriv : sig * O n ≤ triv)
    (hchoice : triv ≤ Bcell ∨ ∃ c : Cert, c.n = n ∧ c.sig = sig ∧ s2 * c.d0 ≤ 1 ∧ CertBound L0 k d x O c ∧
        cornerMax (certBound c.lam L0 c.a c.w0 c.w1 k) s1 s2 x1 x2 ≤ Bcell) :
    sig * O n ≤ Bcell := by
  rcases hchoice with h | ⟨c, hn, hsig, hd0, hc, hle⟩
  · linarith
  · have hdd : c.d0 ≤ d := by
      have h1 : (1 / d) * c.d0 ≤ 1 := by
        rcases le_total 0 c.d0 with h0 | h0
        · exact le_trans (mul_le_mul_of_nonneg_right hs2 h0) hd0
        · have : (1 / d) * c.d0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) h0
          linarith
      rw [one_div, inv_mul_le_iff₀ hd] at h1; linarith
    have := hc hdd
    rw [hn, hsig] at this
    exact le_trans this (le_trans (corner_bound hL hs1 hs2 hx1 hx2) hle)

/-! ## E. The per-cell check -/

/-- The modes in which `pipe.region` accepts a (cell, m, sig):
* `skip`  : 4 sh < 1                                   (Lemma S0 alone),
* `direct`: rem < m - B - 2 m sh with a valid remainder `rem` (m = 1: 0; m = 2: closed forms; m >= 3: crude),
* `bb`    : B&B proved  sig I_m - 2 m sinh x < T  or  |S_m| < m  (cap), with T = m - B - 2 m sh.     -/
inductive Mode (m : ℕ) (x sh B Sm Im : ℝ) (sig : ℝ) : Prop
  | skip (h : 4 * sh < 1)
  | direct (rem : ℝ) (hvalid : sig * Im ≤ 2 * m * Real.sinh x + rem) (hcheck : rem < m - B - 2 * m * sh)
  | bb (T : ℝ) (hT : T = m - B - 2 * m * sh) (hbb : sig * Im - 2 * m * Real.sinh x < T ∨ |Sm| < m)

/-- **cell_contradiction.**  With  m <= sig S_m,  S_m = I_m + O_m,  sig O_m <= B,  sinh x <= sh,
and Lemma S0 (|S_m| <= 4 m sinh x), every accepted mode is contradictory. -/
theorem cell_contradiction {m : ℕ} {x sh B Sm Im Om sig : ℝ} (hm1 : 1 ≤ m)
    (hsig : sig = 1 ∨ sig = -1) (hS : Sm = Im + Om) (hSm : (m : ℝ) ≤ sig * Sm)
    (hsh : Real.sinh x ≤ sh) (hB : sig * Om ≤ B) (hS0 : |Sm| ≤ 4 * m * Real.sinh x)
    (hmode : Mode m x sh B Sm Im sig) : False := by
  have habs : sig * Sm ≤ |Sm| := by
    rcases hsig with h | h <;> subst h
    · simp [le_abs_self]
    · simpa using neg_le_abs Sm
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hsplit : sig * Sm = sig * Im + sig * Om := by rw [hS]; ring
  cases hmode with
  | skip h =>
    have : 4 * (m : ℝ) * Real.sinh x ≤ 4 * m * sh := by nlinarith
    have hm1' : (1 : ℝ) ≤ m := by exact_mod_cast hm1
    nlinarith
  | direct rem hv hc =>
    have : 2 * (m : ℝ) * Real.sinh x ≤ 2 * m * sh := by nlinarith
    linarith
  | bb T hT hbb =>
    rcases hbb with h | h
    · have : 2 * (m : ℝ) * Real.sinh x ≤ 2 * m * sh := by nlinarith
      linarith
    · linarith

/-- The m = 2, sig = -1 remainder of the code:  rem = (x2/2) Bmax1^2  is valid, given the closed form
-I_2 <= 4 sinh x + tanh(x/2) I_1^2  (`SchurM2minus`), tanh(y) <= y (`htanh`), x <= x2, |I_1| <= Bmax1. -/
theorem m2_minus_rem {x x2 I1 I2 Bmax1 : ℝ} (hx : 0 ≤ x) (hxx : x ≤ x2) (hI1 : |I1| ≤ Bmax1)
    (htanh : Real.tanh (x / 2) ≤ x / 2)
    (hM2 : -I2 ≤ 4 * Real.sinh x + Real.tanh (x / 2) * I1 ^ 2) :
    (-1) * I2 ≤ 2 * (2 : ℕ) * Real.sinh x + x2 / 2 * Bmax1 ^ 2 := by
  have hsq : I1 ^ 2 ≤ Bmax1 ^ 2 := by
    have := sq_abs I1; rw [← this]; exact pow_le_pow_left₀ (abs_nonneg _) hI1 2
  have ht0 : 0 ≤ Real.tanh (x / 2) := by
    rw [Real.tanh_eq_sinh_div_cosh]; exact div_nonneg (Real.sinh_nonneg_iff.mpr (by linarith)) (Real.cosh_pos _).le
  have h1 : Real.tanh (x / 2) * I1 ^ 2 ≤ x / 2 * Bmax1 ^ 2 :=
    mul_le_mul htanh hsq (sq_nonneg _) (by linarith)
  have h2 : x / 2 * Bmax1 ^ 2 ≤ x2 / 2 * Bmax1 ^ 2 := by nlinarith [sq_nonneg Bmax1]
  push_cast; linarith

/-! ## F. Group of x-cells (`pipe._task`) -/

/-- **group_sound.**  If the B&B statement is proved on the union x-range [gx1, gx2], on the box
[-maxBp, maxBm] (coordinatewise maxima), with threshold Tg <= every cell threshold, then for a configuration in
one cell of the group (x in [x1,x2] subset [gx1,gx2], box [-Bp, Bm] inside) the cell statement holds with that
cell's threshold.  The B&B statement is a universally quantified property `P x I T` that is monotone in T. -/
theorem group_sound {m : ℕ} (P : ℝ → (ℕ → ℝ) → ℝ → Prop)
    (hmono : ∀ x I T T', T ≤ T' → P x I T → P x I T')
    {gx1 gx2 Tg x Tc : ℝ} {gBp gBm Bp Bm I : ℕ → ℝ}
    (hBB : ∀ x' I', gx1 ≤ x' → x' ≤ gx2 → (∀ n, 1 ≤ n → n < m → -gBp n ≤ I' n ∧ I' n ≤ gBm n) → P x' I' Tg)
    (hx1 : gx1 ≤ x) (hx2 : x ≤ gx2)
    (hbox : ∀ n, 1 ≤ n → n < m → -Bp n ≤ I n ∧ I n ≤ Bm n)
    (hBp : ∀ n, Bp n ≤ gBp n) (hBm : ∀ n, Bm n ≤ gBm n) (hT : Tg ≤ Tc) :
    P x I Tc := by
  apply hmono x I Tg Tc hT
  apply hBB x I hx1 hx2
  intro n h1 h2
  obtain ⟨a, b⟩ := hbox n h1 h2
  exact ⟨le_trans (neg_le_neg (hBp n)) a, le_trans b (hBm n)⟩

/-! ## G. The constant L0 and the reduction -/

/-- theta < p2 from theta^3 = theta + 1, theta >= 1, p2 >= 1 and p2^3 - p2 - 1 > 0 (exact sign check). -/
theorem theta_lt {θ p2 : ℝ} (hθ : θ ^ 3 = θ + 1) (hθ1 : 1 ≤ θ) (hp : 1 ≤ p2) (hs : p2 ^ 3 - p2 - 1 > 0) :
    θ < p2 := by
  by_contra h; push Not at h
  have : θ ^ 3 - θ - (p2 ^ 3 - p2) = (θ - p2) * (θ ^ 2 + θ * p2 + p2 ^ 2 - 1) := by ring
  have hpos : 0 ≤ (θ - p2) * (θ ^ 2 + θ * p2 + p2 ^ 2 - 1) := mul_nonneg (by linarith) (by nlinarith)
  nlinarith

/-- exp(2 L0) > p2^3 and 0 < theta < p2  ==>  (3/2) log theta < L0. -/
theorem L0_gt {θ p2 L0 : ℝ} (hθ : 0 < θ) (hlt : θ < p2) (he : Real.exp (2 * L0) > p2 ^ 3) :
    (3 / 2) * Real.log θ < L0 := by
  have hp : 0 < p2 := lt_trans hθ hlt
  have h1 : Real.log θ < Real.log p2 := Real.log_lt_log hθ hlt
  have h2 : Real.log (p2 ^ 3) < 2 * L0 := by
    rw [← Real.exp_lt_exp, Real.exp_log (by positivity)]; exact he
  rw [Real.log_pow] at h2; push_cast at h2
  linarith

/-- G < theta^(3/2) (G > 0) gives log G < L0. -/
theorem logG_lt {θ G L0 : ℝ} (hθ : 0 < θ) (hG : 0 < G) (hGt : G < θ ^ ((3 : ℝ) / 2))
    (hL : (3 / 2) * Real.log θ < L0) : Real.log G < L0 := by
  have := Real.log_lt_log hG hGt
  rw [Real.log_rpow hθ] at this; linarith

/-! ## H. Assembly for one configuration -/

/-- The analytic and arithmetic data of one configuration (P of degree d with k roots inside, first
nonzero index m, sig = sign S_m), as hypotheses. -/
structure Config where
  d : ℝ
  k : ℝ
  m : ℕ
  x : ℝ
  L : ℝ
  sig : ℝ
  Sm : ℝ
  I : ℕ → ℝ
  O : ℕ → ℝ
  hd : 0 < d
  hk : 0 ≤ k
  /-- m >= 1 (the first index with S_m != 0; needed: with m = 0 the skip rule proves nothing) -/
  hm1 : 1 ≤ m
  hsig : sig = 1 ∨ sig = -1
  /-- S_m = I_m + O_m -/
  hS : Sm = I m + O m
  /-- |S_m| >= m with the sign: m <= sig S_m (Lemma 1, m | S_m and S_m != 0) -/
  hSm : (m : ℝ) ≤ sig * Sm
  /-- x = log M <= L (1 - k/d) and x > 0 -/
  hx0 : 0 < x
  hxL : x ≤ L * (1 - k * (1 / d))
  /-- HYPOTHESIS SchurS0 (BOYD-F345.md (S0)) -/
  hS0 : |Sm| ≤ 4 * m * Real.sinh x

/-- **chain** (one configuration, one sign).  Suppose L < L0 (from G < theta^(3/2) via `L0_gt`, `logG_lt`),
the degree lies in [slo, shi] as s = 1/d, and for the cell (i, j) containing (1/d, x) (given by
`cell_of_point`) the code's value B satisfies sig O_m <= B (by `cellB_sound`) and the check accepted
(m, sig) in some mode for an upper bound `sh` of sinh on the cell.  Then False.  -/
theorem chain (c : Config) {L0 slo shi : ℝ} {ns nx : ℕ} (hns : 0 < ns) (hnx : 0 < nx) (hL0 : 0 ≤ L0)
    (hLL : c.L < L0)
    (hlo : slo ≤ 1 / c.d) (hhi : 1 / c.d ≤ shi) (hk1 : c.k * (1 / c.d) ≤ 1)
    (Bfun sh : ℕ → ℕ → ℝ)
    (hshv : ∀ i j, Real.sinh ((xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).2) ≤ sh i j)
    (hBv : ∀ i j, i < ns → j < nx →
        (sCell slo shi ns i).1 ≤ 1 / c.d → 1 / c.d ≤ (sCell slo shi ns i).2 →
        (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).1 ≤ c.x →
        c.x ≤ (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).2 →
        c.sig * c.O c.m ≤ Bfun i j)
    (hacc : ∀ i j, i < ns → j < nx →
        (sCell slo shi ns i).1 ≤ 1 / c.d → 1 / c.d ≤ (sCell slo shi ns i).2 →
        (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).1 ≤ c.x →
        c.x ≤ (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).2 →
        Mode c.m c.x (sh i j) (Bfun i j) c.Sm (c.I c.m) c.sig) :
    False := by
  have hxt : c.x ≤ L0 * (1 - c.k * (1 / c.d)) := by
    have : 0 ≤ 1 - c.k * (1 / c.d) := by linarith
    nlinarith [c.hxL]
  obtain ⟨i, j, hi, hj, h1, h2, h3, h4⟩ := cell_of_point hns hnx hlo hhi c.hx0 hxt c.hk hL0
  have hsh : Real.sinh c.x ≤ sh i j :=
    le_trans (Real.sinh_le_sinh.mpr h4) (hshv i j)
  exact cell_contradiction c.hm1 c.hsig c.hS c.hSm hsh (hBv i j hi hj h1 h2 h3 h4) c.hS0
    (hacc i j hi hj h1 h2 h3 h4)

end

end BoydF345Chain

#print axioms BoydF345Chain.corner_bound
#print axioms BoydF345Chain.round_up_gt
#print axioms BoydF345Chain.fold_min_attained
#print axioms BoydF345Chain.cell_of_point
#print axioms BoydF345Chain.cellB_sound
#print axioms BoydF345Chain.cell_contradiction
#print axioms BoydF345Chain.m2_minus_rem
#print axioms BoydF345Chain.group_sound
#print axioms BoydF345Chain.theta_lt
#print axioms BoydF345Chain.L0_gt
#print axioms BoydF345Chain.logG_lt
#print axioms BoydF345Chain.chain
