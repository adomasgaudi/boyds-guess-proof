/-
T6 (AI-only, unrefereed, 12 Dec 2026).  A kernel-checkable upper bound for `log x`, `x > 0`, from a fixed-point
upper bound of `x`.

For `Y = y·D` (an integer): write `Y = 2^e · (16 + j)/16 · 1/(1 - t)` with `0 ≤ t < 1/16`, `0 ≤ j ≤ 15`
(the program checks the two integer inequalities that make this true).  Then
`log (Y / D) = (e - 50) log 2 + log((16+j)/16) - log(1 - t)`;
`log 2` comes from Mathlib (`Real.log_two_lt_d9`, `log_two_gt_d9`), and `-log(1 - s)` for `s = t` and
`s = j/(16+j)` is bounded by its Taylor series with Mathlib's remainder bound `Real.abs_log_sub_add_sum_range_le`.
If the integer check fails, the program returns `y - 1` (always `≥ log y`).
-/
import GodelMonodromy.BoydTeam.T6.FixedPoint
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Complex.ExponentialBounds

namespace BoydTeam.T6

open Finset

/-- Partial sums `Σ_{t<i} x^(t+1)/(t+1)`; state: fuel, `i`, `x^(i+1)`, sum. -/
def serLoop (X : Iv) : ℕ → ℕ → Iv → Iv → Iv
  | 0, _, _, acc => acc
  | f + 1, i, pw, acc => serLoop X f (i + 1) (pw.mul X) (acc.add (pw.divNat (i + 1)))

theorem serLoop_sound {X : Iv} {x : ℝ} (hX : X.mem x) :
    ∀ f i pw acc, pw.mem (x ^ (i + 1)) → acc.mem (∑ t ∈ range i, x ^ (t + 1) / (t + 1)) →
      (serLoop X f i pw acc).mem (∑ t ∈ range (i + f), x ^ (t + 1) / (t + 1)) := by
  intro f
  induction f with
  | zero => intro i pw acc _ h; simp only [serLoop]; simpa using h
  | succ f ih =>
    intro i pw acc hpw hacc
    simp only [serLoop]
    have e : i + (f + 1) = (i + 1) + f := by ring
    rw [e]
    apply ih
    · rw [pow_succ]; exact Iv.mem_mul hpw hX
    · rw [sum_range_succ]
      have := Iv.mem_divNat hpw (q := i + 1) (by omega)
      push_cast at this
      exact Iv.mem_add hacc this

def zeroIv : Iv := ⟨SZ.ofNat 0, SZ.ofNat 0⟩
theorem mem_zeroIv : zeroIv.mem 0 := by unfold zeroIv Iv.mem; rw [fx_ofNat]; simp

/-- Upper bound of `-log(1 - x)` for `x ∈ X`, `0 ≤ x ≤ b < 1`, `K` terms, plus `rem` units of `1/D`. -/
def negLogUp (X : Iv) (K rem : ℕ) : SZ := ((serLoop X K 0 X zeroIv).hi).add (SZ.ofNat rem)

theorem negLogUp_sound {X : Iv} {x : ℝ} (hX : X.mem x) (h0 : 0 ≤ x) {b : ℝ} (hb : x ≤ b) (hb1 : b < 1)
    (K rem : ℕ) (hrem : b ^ (K + 1) / (1 - b) ≤ rem / D) :
    -Real.log (1 - x) ≤ fx (negLogUp X K rem) := by
  have hs := serLoop_sound hX K 0 X zeroIv (by simpa using hX) (by simpa using mem_zeroIv)
  rw [zero_add] at hs
  have hx1 : |x| < 1 := by rw [abs_of_nonneg h0]; linarith
  have ht := Real.abs_log_sub_add_sum_range_le hx1 K
  rw [abs_of_nonneg h0] at ht
  have hmono : x ^ (K + 1) / (1 - x) ≤ b ^ (K + 1) / (1 - b) := by
    exact div_le_div₀ (pow_nonneg (h0.trans hb) _) (pow_le_pow_left₀ h0 hb _) (by linarith) (by linarith)
  unfold negLogUp
  rw [fx_add, fx_ofNat]
  have := (abs_le.mp ht).1
  linarith [hs.2]

/-- Table: upper bound of `log ((16 + j)/16)` (`j ≤ 15`), 60 terms. -/
def logTab (j : ℕ) : SZ := negLogUp (Iv.ofRat (SZ.ofNat j) (16 + j)) 60 1

theorem logTab_sound (j : ℕ) (hj : j ≤ 15) : Real.log ((16 + j) / 16) ≤ fx (logTab j) := by
  have hq : (0 : ℝ) < 16 + j := by positivity
  have hjR : (j : ℝ) ≤ 15 := by exact_mod_cast hj
  set x : ℝ := (j : ℝ) / (16 + j)
  have hx : (Iv.ofRat (SZ.ofNat j) (16 + j)).mem x := by
    have := Iv.mem_ofRat (SZ.ofNat j) (q := 16 + j) (by omega)
    rw [SZ.r_ofNat] at this; push_cast at this; exact this
  have h0 : 0 ≤ x := by positivity
  have hb : x ≤ 15 / 31 := by
    rw [div_le_div_iff₀ hq (by norm_num)]; nlinarith
  have hrem : ((15 : ℝ) / 31) ^ (60 + 1) / (1 - 15 / 31) ≤ (1 : ℕ) / D := by
    rw [D_eq]; norm_num
  have h := negLogUp_sound hx h0 hb (by norm_num) 60 1 hrem
  have e : Real.log ((16 + j) / 16) = -Real.log (1 - x) := by
    have : 1 - x = 16 / (16 + j) := by
      simp only [x]; field_simp; ring
    rw [this, Real.log_div (by norm_num) hq.ne', Real.log_div hq.ne' (by norm_num)]; ring
  rw [e]; exact h

/-- The table `logTab` as literals (so the kernel does not recompute it); `tabLit_ok` checks it. -/
def tabLit : ℕ → ℕ
  | 0 => 1
  | 1 => 68257256055548
  | 2 => 132611908873218
  | 3 => 193486188264660
  | 4 => 251237303637254
  | 5 => 306170144930450
  | 6 => 358547026200094
  | 7 => 408595261537584
  | 8 => 456513127446967
  | 9 => 502474607274452
  | 10 => 546633204560029
  | 11 => 589125036320124
  | 12 => 630071363504198
  | 13 => 669580677210687
  | 14 => 707750431084157
  | _ => 744668489545952

theorem tabLit_all : (List.range 16).all (fun j => SZ.le (logTab j) (SZ.ofNat (tabLit j))) = true := by
  decide +kernel

theorem tabLit_ok (j : ℕ) (hj : j ≤ 15) : Real.log ((16 + j) / 16) ≤ fx (SZ.ofNat (tabLit j)) := by
  have h := List.all_eq_true.mp tabLit_all j (List.mem_range.mpr (by omega))
  rw [SZ.le_iff] at h
  exact le_trans (logTab_sound j hj) (fx_le_iff.mpr h)

/-- `log 2` enclosure from Mathlib's 9-digit bounds. -/
def log2Iv : Iv := ⟨(Iv.ofRat (SZ.ofNat 6931471803) 10000000000).lo, (Iv.ofRat (SZ.ofNat 6931471808) 10000000000).hi⟩

theorem mem_log2 : log2Iv.mem (Real.log 2) := by
  have h1 := (Iv.mem_ofRat (SZ.ofNat 6931471803) (q := 10000000000) (by norm_num)).1
  have h2 := (Iv.mem_ofRat (SZ.ofNat 6931471808) (q := 10000000000) (by norm_num)).2
  rw [SZ.r_ofNat] at h1 h2
  have p1 := Real.log_two_gt_d9
  have p2 := Real.log_two_lt_d9
  unfold log2Iv Iv.mem
  constructor
  · refine le_trans h1 ?_; norm_num at p1 ⊢; linarith
  · refine le_trans ?_ h2; norm_num at p2 ⊢; linarith

/-- Integer binary logarithm by bisection (the kernel evaluates `Nat.log2` slowly); any value is sound because
`logUp` re-checks the inequalities it needs. -/
def blog (Y lo hi : ℕ) : ℕ → ℕ
  | 0 => lo
  | f + 1 => if Nat.ble hi (lo + 1) then lo else
      if Nat.ble (2 ^ ((lo + hi) / 2)) Y then blog Y ((lo + hi) / 2) hi f else blog Y lo ((lo + hi) / 2) f

/-- Upper bound for `log (fx y)` (valid whenever `0 < x ≤ fx y`). -/
def logUp (y : SZ) : SZ :=
  let Y := y.norm.p
  let e := blog Y 0 256 9
  let pe := 2 ^ e
  let j := (16 * (Y - pe)) / pe
  if Nat.blt 0 y.norm.p && y.norm.n == 0 && Nat.ble ((16 + j) * pe) (16 * Y) && Nat.blt (16 * Y) ((17 + j) * pe)
      && Nat.ble j 15 then
    let t := Iv.ofRat (SZ.ofNat (16 * Y - (16 + j) * pe)) (16 * Y)
    -- (e - 50) log 2, rounded up:  interval product of [log 2] and the exact integer e - 50
    let l2' := (log2Iv.mul (Iv.pt ((SZ.ofNat (e * D)).sub (SZ.ofNat (50 * D))))).hi
    (l2'.add (SZ.ofNat (tabLit j))).add (negLogUp t 12 1)
  else y.sub (SZ.ofNat D)

theorem logUp_sound {x : ℝ} (hx : 0 < x) {y : SZ} (hy : x ≤ fx y) : Real.log x ≤ fx (logUp y) := by
  have hyp : 0 < fx y := lt_of_lt_of_le hx hy
  have hlog_mono : Real.log x ≤ Real.log (fx y) := Real.log_le_log hx hy
  unfold logUp
  simp only
  split_ifs with hg
  · simp only [Bool.and_eq_true, beq_iff_eq] at hg
    obtain ⟨⟨⟨⟨g0, g1⟩, g2⟩, g3⟩, g4⟩ := hg
    have g0' := Nat.blt_eq.mp g0
    have g2' := Nat.ble_eq.mp g2
    have g3' := Nat.blt_eq.mp g3
    have g4' := Nat.ble_eq.mp g4
    set Y := y.norm.p with hYdef
    set e := blog Y 0 256 9
    set pe := 2 ^ e with hpe
    set j := (16 * (Y - pe)) / pe
    have hpe0 : 0 < pe := by positivity
    have hYR : fx y = (Y : ℝ) / D := by
      unfold fx; rw [← SZ.r_norm]; unfold SZ.r; rw [g1]; simp; rfl
    have hYpos : (0 : ℝ) < Y := by exact_mod_cast g0'
    have hpeR : (0 : ℝ) < pe := by exact_mod_cast hpe0
    have hjR : (j : ℝ) ≤ 15 := by exact_mod_cast g4'
    have g2R : ((16 + j : ℕ) : ℝ) * pe ≤ 16 * Y := by exact_mod_cast g2'
    have g3R : (16 * Y : ℝ) < ((17 + j : ℕ) : ℝ) * pe := by exact_mod_cast g3'
    push_cast at g2R g3R
    -- t = (16Y - (16+j) pe) / (16 Y)
    set t : ℝ := ((16 * Y - (16 + j) * pe : ℕ) : ℝ) / (16 * Y : ℕ)
    have htR : t = 1 - (16 + j) * pe / (16 * Y) := by
      simp only [t]; rw [Nat.cast_sub g2']; push_cast; field_simp
    have hT : (Iv.ofRat (SZ.ofNat (16 * Y - (16 + j) * pe)) (16 * Y)).mem t := by
      have := Iv.mem_ofRat (SZ.ofNat (16 * Y - (16 + j) * pe)) (q := 16 * Y) (by omega)
      rw [SZ.r_ofNat] at this; exact this
    have ht0 : 0 ≤ t := by rw [htR]; rw [sub_nonneg, div_le_one (by positivity)]; linarith
    have ht1 : t ≤ 1 / 16 := by
      have hB : (0 : ℝ) < 16 * Y := by positivity
      have h15 : (15 : ℝ) / 16 ≤ (16 + j) * pe / (16 * Y) := by
        rw [div_le_div_iff₀ (by norm_num) hB]
        have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg j
        nlinarith
      rw [htR]; linarith
    have hrem : ((1 : ℝ) / 16) ^ (12 + 1) / (1 - 1 / 16) ≤ (1 : ℕ) / D := by rw [D_eq]; norm_num
    have hneg := negLogUp_sound hT ht0 ht1 (by norm_num) 12 1 hrem
    have htab := tabLit_ok j g4'
    -- (e - 50) log 2
    have hE : (Iv.pt ((SZ.ofNat (e * D)).sub (SZ.ofNat (50 * D)))).mem ((e : ℝ) - 50) := by
      have := Iv.mem_pt ((SZ.ofNat (e * D)).sub (SZ.ofNat (50 * D)))
      rw [fx_sub, fx_ofNat, fx_ofNat] at this
      convert this using 1; push_cast; field_simp [D_pos.ne']
    have hl2 := (Iv.mem_mul mem_log2 hE).2
    -- the identity  log(Y/D) = (e-50) log 2 + log((16+j)/16) - log(1 - t)
    have h1t : 1 - t = (16 + j) * pe / (16 * Y) := by rw [htR]; ring
    have hid : Real.log (fx y) = Real.log 2 * ((e : ℝ) - 50) + Real.log ((16 + j) / 16) + -Real.log (1 - t) := by
      rw [hYR, h1t]
      have hD50 : (D : ℝ) = 2 ^ (50 : ℕ) := D_eq
      have hpe2 : (pe : ℝ) = 2 ^ e := by rw [hpe]; push_cast; ring
      have hYeq : (Y : ℝ) / D = (2 : ℝ) ^ e * ((16 + j) / 16) / ((16 + j) * pe / (16 * Y)) / 2 ^ (50 : ℕ) := by
        rw [hpe2, ← hD50]; field_simp
      rw [hYeq, Real.log_div (by positivity) (by positivity), Real.log_div (by positivity) (by positivity),
        Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_pow]
      ring
    rw [fx_add, fx_add]
    linarith
  · -- fallback: log x ≤ x - 1 ≤ fx y - 1
    rw [fx_sub, fx_one]
    have := Real.log_le_sub_one_of_pos hx
    linarith

end BoydTeam.T6
