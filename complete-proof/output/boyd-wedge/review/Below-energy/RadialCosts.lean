import Fejer
import INTERFACES
import Mathlib.MeasureTheory.Integral.IntervalIntegral.TrapezoidalRule

open Finset
open scoped BigOperators ComplexConjugate

namespace BoydClean.Below

noncomputable section

theorem fejer_eq_range {N : ℕ} (hN : 0 < N) (z : ℂ) :
    fejer N z = fejerRange N z := by
  have he : (range N).erase 0 = Ico 1 N := by
    ext n
    simp only [mem_erase, mem_range, mem_Ico]
    omega
  have hsum := sum_erase_add (s := range N) (a := 0)
    (f := fun n => (1 - (n : ℝ) / N) * (z ^ n).re) (mem_range.mpr hN)
  rw [he] at hsum
  simp only [Nat.cast_zero, zero_div, sub_zero, pow_zero, Complex.one_re, one_mul] at hsum
  unfold fejer fejerRange
  linarith

theorem sinh_log_ratio_lower {x y : ℝ} (hy : 0 < y) (hyx : y ≤ x) :
    Real.log (x / y) ≤ Real.log (Real.sinh x / Real.sinh y) := by
  have hx := hy.trans_le hyx
  have h := Nine.sinhc_mono_of_pos hy hyx
  rw [Nine.sinhc, if_neg hy.ne', Nine.sinhc, if_neg hx.ne'] at h
  refine Real.log_le_log (div_pos hx hy) ?_
  apply (div_le_div_iff₀ hy (Real.sinh_pos_iff.mpr hy)).mpr
  have hh := (div_le_div_iff₀ hy hx).mp h
  linarith

private theorem exp_sub_pos_eq_sinh (x : ℝ) :
    Real.exp (2 * x) - 1 = 2 * Real.exp x * Real.sinh x := by
  rw [Real.sinh_eq, show 2 * x = x + x by ring, Real.exp_add, Real.exp_neg]
  field_simp [Real.exp_ne_zero x]

private theorem one_sub_exp_eq_sinh (x : ℝ) :
    1 - Real.exp (-2 * x) = 2 * Real.exp (-x) * Real.sinh x := by
  rw [Real.sinh_eq, show -2 * x = -x + -x by ring, Real.exp_add, Real.exp_neg]
  field_simp [Real.exp_ne_zero x]

theorem green_diagonal_scalar {c l : ℝ} (hc : 0 < c) (hl : l ≤ c) (hne : l ≠ 0) :
    Real.log ((2 * c - l) / |l|) ≤
      green (Real.exp c) (Real.exp (2 * l) : ℝ) := by
  have hX : 0 < 2 * c - l := by linarith
  have hXl : |l| ≤ 2 * c - l := by
    rw [abs_le]
    constructor <;> linarith
  have hAbs : |1 - Real.exp (2 * l)| =
      2 * Real.exp l * Real.sinh |l| := by
    rcases lt_or_gt_of_ne hne with hn | hp
    · rw [abs_of_nonpos hn.le, abs_of_nonneg (sub_nonneg.mpr (Real.exp_le_one_iff.mpr (by linarith))),
        show 2 * l = -2 * -l by ring, one_sub_exp_eq_sinh, neg_neg]
    · rw [abs_of_nonneg hp.le, abs_of_nonpos (sub_nonpos.mpr (Real.one_le_exp_iff.mpr (by linarith))),
        neg_sub, exp_sub_pos_eq_sinh]
  have hnum : 1 - Real.exp (2 * l) / Real.exp c ^ 4 =
      2 * Real.exp (-(2 * c - l)) * Real.sinh (2 * c - l) := by
    rw [← Real.exp_nat_mul, ← Real.exp_sub, ← one_sub_exp_eq_sinh]
    congr 2
    push_cast
    ring
  have hnorm1 : ‖1 - (Real.exp (2 * l) : ℂ) / (((Real.exp c) ^ 4 : ℝ) : ℂ)‖ =
      2 * Real.exp (-(2 * c - l)) * Real.sinh (2 * c - l) := by
    rw [← Complex.ofReal_div, ← Complex.ofReal_one, ← Complex.ofReal_sub, hnum,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos]
    positivity
  have hnorm2 : ‖1 - (Real.exp (2 * l) : ℂ)‖ = 2 * Real.exp l * Real.sinh |l| := by
    rw [← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs, hAbs]
  rw [green, hnorm1, hnorm2]
  have he : (Real.exp c) ^ 2 * Real.exp (-(2 * c - l)) = Real.exp l := by
    rw [← Real.exp_nat_mul, ← Real.exp_add]
    congr 1
    push_cast
    ring
  have hz : Real.exp c ^ 2 * (2 * Real.exp (-(2 * c - l)) * Real.sinh (2 * c - l)) /
      (2 * Real.exp l * Real.sinh |l|) = Real.sinh (2 * c - l) / Real.sinh |l| := by
    rw [show (Real.exp c) ^ 2 * (2 * Real.exp (-(2 * c - l)) * Real.sinh (2 * c - l)) =
      2 * ((Real.exp c) ^ 2 * Real.exp (-(2 * c - l))) * Real.sinh (2 * c - l) by ring, he]
    exact mul_div_mul_left _ _ (by positivity)
  rw [hz]
  exact sinh_log_ratio_lower (abs_pos.mpr hne) hXl

def poisson (k z : ℝ) : ℝ := Real.sinh z / (Real.cosh z - k)

theorem mul_poisson_mono {k : ℝ} (hk : k ≤ 1) :
    MonotoneOn (fun z => z * poisson k z) (Set.Ioi 0) := by
  have hp (x : ℝ) (hx : 0 < x) : 0 < Real.cosh x - k :=
    sub_pos.mpr (hk.trans_lt (Real.one_lt_cosh.mpr hx.ne'))
  have hderiv (x : ℝ) (hx : 0 < x) :
      HasDerivAt (fun z => z * poisson k z)
        ((Real.cosh x - 1) * (Real.sinh x - x) / (Real.cosh x - k) ^ 2 +
          (1 - k) * (Real.sinh x + x * Real.cosh x) / (Real.cosh x - k) ^ 2) x := by
    have h := (hasDerivAt_id x).mul
      ((Real.hasDerivAt_sinh x).div ((Real.hasDerivAt_cosh x).sub_const k) (hp x hx).ne')
    convert h using 1
    · rfl
    · simp only [id_eq, Pi.div_apply, one_mul]
      field_simp [(hp x hx).ne']
      nlinarith [Real.cosh_sq_sub_sinh_sq x,
      congrArg (fun t => x * t) (Real.cosh_sq_sub_sinh_sq x)]
  apply monotoneOn_of_deriv_nonneg (convex_Ioi _)
  · intro x hx
    exact (hderiv x hx).continuousAt.continuousWithinAt
  · intro x hx
    rw [interior_Ioi] at hx
    exact (hderiv x hx).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [interior_Ioi] at hx
    rw [(hderiv x hx).deriv]
    apply add_nonneg
    · exact div_nonneg (mul_nonneg (sub_nonneg.mpr (Real.one_le_cosh x))
        (sub_nonneg.mpr (Real.self_le_sinh_iff.mpr hx.le))) (sq_nonneg _)
    · have hcosh := Real.cosh_pos x
      have hsinh := Real.sinh_nonneg_iff.mpr hx.le
      have hk' := sub_nonneg.mpr hk
      exact div_nonneg (mul_nonneg hk' (add_nonneg hsinh (mul_nonneg hx.le hcosh.le))) (sq_nonneg _)

theorem fejerFactor_mono {L : ℕ} (hL : 0 < L) :
    MonotoneOn (fejerFactor L) (Set.Ioi 0) := by
  intro x hx y _ hxy
  have hL' : 0 < (L : ℝ) := by exact_mod_cast hL
  have hx' : 0 < x := hx
  have hdy : 0 < (L : ℝ) * y := mul_pos hL' (hx'.trans_le hxy)
  unfold fejerFactor
  apply sub_le_sub_left
  have he := Real.exp_le_exp.mpr (show -(L : ℝ) * y ≤ -(L : ℝ) * x by
    linarith [mul_le_mul_of_nonneg_left hxy hL'.le])
  calc
    _ ≤ (1 + Real.exp (-(L : ℝ) * x)) / ((L : ℝ) * y) :=
      div_le_div_of_nonneg_right (by linarith) hdy.le
    _ ≤ _ := div_le_div_of_nonneg_left (by positivity) (mul_pos hL' hx')
      (mul_le_mul_of_nonneg_left hxy hL'.le)

private theorem trapezoid_one_convex {f : ℝ → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a < b) (hcv : ConvexOn ℝ (Set.Icc a b) f) :
    0 ≤ trapezoidal_error f 1 a b := by
  let g := fun x => f a + (f b - f a) / (b - a) * (x - a)
  have hg : Continuous g := by fun_prop
  have hline (x : ℝ) (hx : x ∈ Set.Icc a b) : f x ≤ g x := by
    let t := (x - a) / (b - a)
    have ht : 0 ≤ t := div_nonneg (sub_nonneg.mpr hx.1) (sub_pos.mpr hab).le
    have ht1 : t ≤ 1 := (div_le_one (sub_pos.mpr hab)).mpr (by linarith [hx.2])
    have h := hcv.2 (Set.left_mem_Icc.mpr hab.le) (Set.right_mem_Icc.mpr hab.le)
      (sub_nonneg.mpr ht1) ht (sub_add_cancel 1 t)
    simp only [smul_eq_mul] at h
    have he : (1 - t) * a + t * b = x := by
      dsimp [t]
      field_simp
      ring
    rw [he] at h
    have hh : (1 - t) * f a + t * f b = g x := by dsimp [g, t]; ring
    exact h.trans_eq hh
  have hAnti (x : ℝ) :
      HasDerivAt (fun x => f a * x + ((f b - f a) / (b - a) / 2) * (x - a) ^ 2)
        (g x) x := by
    convert ((hasDerivAt_id x).const_mul (f a)).add
      ((((hasDerivAt_id x).sub_const a).pow 2).const_mul ((f b - f a) / (b - a) / 2)) using 1
    · rfl
    · simp [g, id_eq]
      <;> ring
  have hIntegral := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun x _ => hAnti x) (hg.intervalIntegrable a b)
  have hBound := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume) hab.le (hf.intervalIntegrable a b)
    (hg.intervalIntegrable a b) hline
  rw [hIntegral] at hBound
  rw [trapezoidal_error, trapezoidal_integral_one, sub_nonneg]
  refine hBound.trans_eq ?_
  field_simp
  <;> ring

private def shape (t x : ℝ) : ℝ := (1 - x) * Real.exp (-t * x)

private theorem shape_convex {t a b : ℝ} (ht : 0 ≤ t) (hb : b ≤ 1) :
    ConvexOn ℝ (Set.Icc a b) (shape t) := by
  let f' := fun x => (-1 - t * (1 - x)) * Real.exp (-t * x)
  let f'' := fun x => (2 * t + t ^ 2 * (1 - x)) * Real.exp (-t * x)
  have h1 (x : ℝ) : HasDerivAt (shape t) (f' x) x := by
    convert ((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)).mul
      (((hasDerivAt_id x).const_mul (-t)).exp) using 1
    · rfl
    · simp only [f', id_eq, Pi.sub_apply, zero_sub, mul_one]
      ring
  have h2 (x : ℝ) : HasDerivAt f' (f'' x) x := by
    convert ((hasDerivAt_const x (-1 : ℝ)).sub
      (((hasDerivAt_const x (1 : ℝ)).sub (hasDerivAt_id x)).const_mul t)).mul
      (((hasDerivAt_id x).const_mul (-t)).exp) using 1
    · rfl
    · simp only [f'', id_eq, Pi.sub_apply, zero_sub, mul_one]
      ring
  refine convexOn_of_hasDerivWithinAt2_nonneg (convex_Icc _ _)
    (fun x _ => (h1 x).continuousAt.continuousWithinAt)
    (fun x _ => (h1 x).hasDerivWithinAt) (fun x _ => (h2 x).hasDerivWithinAt) ?_
  intro x hx
  have hx' := (interior_subset hx : x ∈ Set.Icc a b)
  have hx1 : 0 ≤ 1 - x := sub_nonneg.mpr (hx'.2.trans hb)
  dsimp [f'']
  positivity

private theorem shape_integral {t : ℝ} (ht : 0 < t) :
    (∫ x in (0 : ℝ)..1, shape t x) = (t - 1 + Real.exp (-t)) / t ^ 2 := by
  have hder (x : ℝ) :
      HasDerivAt (fun x => ((t * x - t + 1) / t ^ 2) * Real.exp (-t * x))
        (shape t x) x := by
    convert (((((hasDerivAt_id x).const_mul t).sub_const t).add_const 1).div_const
      (t ^ 2)).mul (((hasDerivAt_id x).const_mul (-t)).exp) using 1
    · rfl
    · simp only [shape, id_eq, mul_one]
      field_simp
      <;> ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hder x)
    ((show Continuous (shape t) by unfold shape; fun_prop).intervalIntegrable _ _)]
  simp
  ring

theorem fejer_diagonal_scalar {L d : ℕ} (hL : 0 < L) (hd : 0 < d) {X : ℝ} (hX : 0 < X) :
    J L X ≤ fejer (L * d) (Real.exp (-2 * X / d) : ℝ) / d := by
  let N := L * d
  let t := 2 * (L : ℝ) * X
  let f := shape t
  have hd' : 0 < (d : ℝ) := by exact_mod_cast hd
  have hL' : 0 < (L : ℝ) := by exact_mod_cast hL
  have hN : 0 < N := Nat.mul_pos hL hd
  have hN' : 0 < (N : ℝ) := by exact_mod_cast hN
  have ht : 0 < t := by dsimp [t]; positivity
  have hf : Continuous f := by show Continuous (fun x => (1 - x) * Real.exp (-t * x)); fun_prop
  have hend : (0 : ℝ) + N * (1 / (N : ℝ)) = 1 := by simp [hN'.ne']
  have herr := sum_trapezoidal_error_adjacent_intervals (f := f) (a := 0)
    (h := 1 / (N : ℝ)) hN (hf.intervalIntegrable _ _)
  rw [hend] at herr
  have htrap : (∫ x in (0 : ℝ)..1, f x) ≤ trapezoidal_integral f N 0 1 := by
    apply sub_nonneg.mp
    change 0 ≤ trapezoidal_error f N 0 1
    rw [← herr]
    apply Finset.sum_nonneg
    intro i hi
    apply trapezoid_one_convex hf
    · have hp : 0 < (1 : ℝ) / N := by positivity
      linarith
    · apply shape_convex ht.le
      have hi' : (i : ℝ) + 1 ≤ N := by exact_mod_cast mem_range.mp hi
      simpa [div_eq_mul_inv] using (div_le_one hN').mpr hi'
  have hshape (n : ℕ) :
      f (n / (N : ℝ)) = (1 - (n : ℝ) / N) * (((Real.exp (-2 * X / d) : ℝ) : ℂ) ^ n).re := by
    dsimp [f, shape]
    rw [← Complex.ofReal_pow, Complex.ofReal_re, ← Real.exp_nat_mul]
    congr 2
    simp only [t, N, Nat.cast_mul]
    field_simp
    <;> ring
  have he : trapezoidal_integral f N 0 1 =
      fejerRange N (Real.exp (-2 * X / d) : ℝ) / (2 * N) := by
    rw [fejerRange, ← Nat.sub_one_add_one_eq_of_pos hN, sum_range_succ']
    rw [Nat.sub_one_add_one_eq_of_pos hN]
    have hf0 : f 0 = 1 := by simp [f, shape]
    have hf1 : f 1 = 0 := by simp [f, shape]
    simp only [trapezoidal_integral, sub_zero, one_mul, mul_one, add_zero, zero_add, hf0, hf1,
      zero_div, Nat.cast_zero, pow_zero,
      Complex.one_re]
    have hsum : ∑ k ∈ range (N - 1), f ((k + 1) / (N : ℝ)) =
        ∑ k ∈ range (N - 1), (1 - (↑(k + 1) : ℝ) / N) *
          (((Real.exp (-2 * X / d) : ℝ) : ℂ) ^ (k + 1)).re := by
      apply sum_congr rfl
      intro k _
      simpa only [Nat.cast_add, Nat.cast_one] using hshape (k + 1)
    push_cast only [Nat.cast_add, Nat.cast_one] at hsum ⊢
    rw [hsum]
    field_simp
    <;> ring
  rw [he] at htrap
  change (∫ x in (0 : ℝ)..1, shape t x) ≤ _ at htrap
  rw [shape_integral ht] at htrap
  rw [fejer_eq_range hN]
  have heq : 2 * (L : ℝ) *
      (fejerRange N (Real.exp (-2 * X / d) : ℝ) / (2 * N)) =
      fejerRange N (Real.exp (-2 * X / d) : ℝ) / d := by
    dsimp [N]
    push_cast
    field_simp
  rw [← heq]
  convert mul_le_mul_of_nonneg_left htrap (show 0 ≤ 2 * (L : ℝ) by positivity) using 1
  unfold J
  dsimp only [t]
  ring

end
end BoydClean.Below
