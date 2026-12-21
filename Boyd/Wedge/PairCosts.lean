import AnalyticTools.RealAnalysis.Fejer
import Boyd.Wedge.Gamma
import Boyd.Wedge.Interfaces
import AnalyticTools.RealAnalysis.Poisson
import Boyd.Wedge.Resultant

open AnalyticTools CertCheck

open Polynomial Set Finset
open scoped ComplexConjugate

namespace BoydClean.Below

noncomputable section

private theorem sinh_log_ratio_lower {x y : ℝ} (hy : 0 < y) (hyx : y ≤ x) :
    Real.log (x / y) ≤ Real.log (Real.sinh x / Real.sinh y) := by
  have hx := hy.trans_le hyx
  have h := AnalyticTools.sinhc_mono_of_pos hy hyx
  rw [AnalyticTools.sinhc, if_neg hy.ne', AnalyticTools.sinhc, if_neg hx.ne'] at h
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
      resultantKernel (Real.exp c) (Real.exp (2 * l) : ℝ) := by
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
  rw [resultantKernel, ← Complex.ofReal_pow, hnorm1, hnorm2]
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

theorem radial_pair_formulas {P : ℤ[X]} (hP : NonReciprocalUnit P) (hR : SmallHouse P) {a b : ℂ}
    (ha : a ∈ outsideRoots P) (hb : b ∈ insideRoots P) :
    0 < depth P b ∧ 0 < height P a ∧ height P a ≤ C ∧ ∃ q : ℂ, ‖q‖ = 1 ∧
      reflectedGreen a b =
        (radialLog q.re ((depth P b + height P a) / d P) -
          radialLog q.re ((depth P b - height P a) / d P)) / 2 ∧
      resultantKernel (rho P) (b * conj a) =
        (radialLog q.re ((depth P b + 4 * C - height P a) / d P) -
          radialLog q.re ((depth P b - height P a) / d P)) / 2 ∧
      b * conj a / (rho P : ℂ) ^ 4 =
        (Real.exp (-(depth P b + 4 * C - height P a) / d P) : ℂ) * q := by
  have hd := d_pos hP
  have hC := C_pos
  have haR : a ∈ rts P := (Multiset.mem_filter.mp ha).1
  have hbR : b ∈ rts P := (Multiset.mem_filter.mp hb).1
  have ha0 := root_ne_zero hP.admissible.coeff0 haR
  have hb0 := root_ne_zero hP.admissible.coeff0 hbR
  have ha' := norm_pos_iff.mpr ha0
  have hb' := norm_pos_iff.mpr hb0
  have ha1 : 1 < ‖a‖ := (Multiset.mem_filter.mp ha).2
  have hb1 : ‖b‖ < 1 := (Multiset.mem_filter.mp hb).2
  let w := depth P b
  let ξ := height P a
  let k := -((w - ξ) / d P)
  let q := b * conj a / (Real.exp k : ℂ)
  have hw : w / d P = -Real.log ‖b‖ := by dsimp [w, depth]; field_simp
  have hξ : ξ / d P = Real.log ‖a‖ := by dsimp [ξ, height]; field_simp
  have hw0 : 0 < w := by
    dsimp [w, depth]
    exact neg_pos.mpr (mul_neg_of_pos_of_neg hd (Real.log_neg hb' hb1))
  have hξ0 : 0 < ξ := mul_pos hd (Real.log_pos ha1)
  have he : Real.exp k = ‖b‖ * ‖a‖ := by
    rw [show k = Real.log ‖b‖ + Real.log ‖a‖ by dsimp [k]; linarith [sub_div w ξ (d P)],
      Real.exp_add, Real.exp_log hb', Real.exp_log ha']

  have hq : ‖q‖ = 1 := by
    dsimp only [q]
    rw [norm_div, norm_mul, Complex.norm_conj, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (Real.exp_pos _), he, div_self (mul_ne_zero hb'.ne' ha'.ne')]
  have hq1 : b * conj a = (Real.exp (-((w - ξ) / d P)) : ℂ) * q := by
    dsimp [q, k]
    field_simp
  have hq2 : b / a = (Real.exp (-((w + ξ) / d P)) : ℂ) * q := by
    have haSq : a * conj a = ((‖a‖ ^ 2 : ℝ) : ℂ) := by
      rw [Complex.ofReal_pow]
      exact Complex.mul_conj' a
    have hExp : Real.exp (-((w + ξ) / d P)) * ‖a‖ ^ 2 = Real.exp k := by
      rw [← Real.exp_log ha', ← Real.exp_nat_mul, ← Real.exp_add]
      congr 1
      dsimp [k]
      push_cast
      linarith [add_div w ξ (d P), sub_div w ξ (d P)]
    dsimp only [q]
    have hEc := congrArg Complex.ofReal hExp
    rw [Complex.ofReal_mul, ← haSq] at hEc
    rw [← hEc]
    have hz : (Real.exp (-((w + ξ) / d P)) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (Real.exp_ne_zero _)
    have hc : conj a ≠ 0 := (_root_.map_ne_zero (starRingEnd ℂ)).mpr ha0
    field_simp [ha0, hz, hc]
    <;> ring
  have hq3 : b * conj a / (rho P : ℂ) ^ 4 =
      (Real.exp (-((w + 4 * C - ξ) / d P)) : ℂ) * q := by
    nth_rw 1 [hq1]
    rw [mul_div_right_comm, ← Complex.ofReal_pow, ← Complex.ofReal_div, rho,
      ← Real.exp_nat_mul, ← Real.exp_sub]
    congr 3
    push_cast
    ring

  have hne : 1 - b * conj a ≠ 0 := by
    exact one_sub_mul_conj_ne hP hbR haR
  have hξC : ξ ≤ C := by
    have hRa := Real.log_le_log ha' (hR a haR)
    simp only [rho, Real.log_exp] at hRa
    dsimp [ξ, height]
    nlinarith [(le_div_iff₀ hd).mp hRa]
  have hX : 0 < (w + 4 * C - ξ) / d P := div_pos (by linarith) hd

  have h0 := polar_log_norm hq (show 1 - (Real.exp (-((w - ξ) / d P)) : ℂ) * q ≠ 0 by rwa [← hq1])
  have h1 := polar_log_norm hq (polar_ne_zero_of_pos hq (div_pos (add_pos hw0 hξ0) hd))
  have h2 := polar_log_norm hq (polar_ne_zero_of_pos hq hX)
  refine ⟨hw0, hξ0, hξC, q, hq, ?_, ?_, by simpa only [neg_div] using hq3⟩
  · unfold reflectedGreen
    change Real.log (‖1 - b / a‖ / ‖1 - conj a * b‖) + _ = _
    rw [mul_comm (conj a) b, hq2, hq1,
      Real.log_div (norm_ne_zero_iff.mpr (polar_ne_zero_of_pos hq (div_pos (add_pos hw0 hξ0) hd)))
        (norm_ne_zero_iff.mpr (by rwa [← hq1])), h1, h0]
    change _ = (radialLog q.re ((w + ξ) / d P) - radialLog q.re ((w - ξ) / d P)) / 2
    linarith [add_div w ξ (d P), sub_div w ξ (d P)]
  · unfold resultantKernel
    have hρ : rho P ≠ 0 := Real.exp_ne_zero _
    rw [hq3, Real.log_div (mul_ne_zero (pow_ne_zero _ hρ)
      (norm_ne_zero_iff.mpr (polar_ne_zero_of_pos hq hX))) (norm_ne_zero_iff.mpr hne),
      Real.log_mul (pow_ne_zero _ hρ)
        (norm_ne_zero_iff.mpr (polar_ne_zero_of_pos hq hX)), hq1, h0, h2,
      Real.log_pow, rho, Real.log_exp]
    change _ = (radialLog q.re ((w + 4 * C - ξ) / d P) - radialLog q.re ((w - ξ) / d P)) / 2
    push_cast
    ring

theorem fejer_cross_lower {L d : ℕ} (hL : 0 < L) (hd : 0 < d) {X : ℝ} (hX : 0 < X)
    {q : ℂ} (hq : ‖q‖ = 1) :
    fejerFactor L X * poisson q.re (X / d) ≤
      fejer (L * d) ((Real.exp (-(X / d)) : ℂ) * q) := by
  let x := X / (d : ℝ)
  let r := Real.exp (-x)
  let z := (r : ℂ) * q
  let N := L * d
  have hN : 0 < N := Nat.mul_pos hL hd
  have hL' : 0 < (L : ℝ) := by exact_mod_cast hL
  have hd' : 0 < (d : ℝ) := by exact_mod_cast hd
  have hx : 0 < x := div_pos hX hd'
  have hr : 0 < r := Real.exp_pos _
  have hn : ‖z‖ = r := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr, hq, mul_one]
  have hz : z ≠ 1 := (sub_ne_zero.mp (polar_ne_zero_of_pos hq hx)).symm
  have hqre : q.re ≤ 1 := (le_abs_self _).trans ((Complex.abs_re_le_norm q).trans_eq hq)
  have hD := radial_pos hqre hx
  have hX' : (L : ℝ) * x * d = L * X := by dsimp [x]; field_simp
  have hNx : (N : ℝ) * x = L * X := by
    simpa [N, Nat.cast_mul, mul_assoc, mul_comm, mul_left_comm] using hX'
  have hNpos : 0 < (N : ℝ) := by exact_mod_cast hN

  have hP : 1 + 2 * (z / (1 - z)).re = poisson q.re x := by
    rw [poisson_kernel_eq hz, hn, polar_norm_sq hq x, poisson]
    have h : 1 - r ^ 2 = 2 * r * Real.sinh x := by
      dsimp [r]
      rw [Real.sinh_eq, ← Real.exp_nat_mul]
      push_cast
      have he : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
      have h₁ : Real.exp (2 * -x) = Real.exp (-x) * Real.exp (-x) := by
        rw [← Real.exp_add]; congr 1; ring
      rw [h₁]
      linarith
    rw [h]
    change 2 * r * Real.sinh x / (2 * r * (Real.cosh x - q.re)) = _
    field_simp
  have hzp : ‖z ^ N‖ = Real.exp (-(L : ℝ) * X) := by
    rw [norm_pow, hn]
    change Real.exp (-x) ^ N = _
    rw [← Real.exp_nat_mul, mul_neg, hNx]
    congr 1
    ring

  have hE : (z * (1 - z ^ N) / (1 - z) ^ 2).re ≤
      r * (1 + Real.exp (-(L : ℝ) * X)) / ‖1 - z‖ ^ 2 := by
    refine (le_abs_self _).trans ((Complex.abs_re_le_norm _).trans ?_)
    rw [norm_div, norm_mul, norm_pow, hn]
    refine div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left ?_ hr.le) (sq_nonneg _)
    simpa only [norm_one, hzp] using norm_sub_le (1 : ℂ) (z ^ N)
  have hS : (L : ℝ) * X ≤ (N : ℝ) * Real.sinh x := by
    rw [← hNx]
    exact mul_le_mul_of_nonneg_left (Real.self_le_sinh_iff.mpr hx.le) hNpos.le
  have hB : 2 / (N : ℝ) * (r * (1 + Real.exp (-(L : ℝ) * X)) / ‖1 - z‖ ^ 2) ≤
      (1 + Real.exp (-(L : ℝ) * X)) / ((L : ℝ) * X) * poisson q.re x := by
    rw [polar_norm_sq hq x, poisson]
    have hen : 0 < 1 + Real.exp (-(L : ℝ) * X) := by positivity
    field_simp
    nlinarith [mul_le_mul_of_nonneg_left hS (show 0 ≤ 2 * r * (1 + Real.exp (-(L : ℝ) * X)) by positivity)]
  have hE' := (mul_le_mul_of_nonneg_left hE (show 0 ≤ 2 / (N : ℝ) by positivity)).trans hB
  change fejerFactor L X * poisson q.re x ≤ fejer N z
  rw [fejer_closed hN hz, hP, fejerFactor, sub_mul, one_mul]
  linarith

private theorem cross_direct {κ d w ξ : ℝ} (hκ : κ ≤ 1) (hd : 0 < d) (hξ : 0 < ξ) (hξC : ξ ≤ C)
    (hwC : C < w) :
    Real.log (1 + 2 * C / (w + C)) / spanLog w C *
        ((radialLog κ ((w + ξ) / d) - radialLog κ ((w - ξ) / d)) / 2) ≤
      (radialLog κ ((w + 4 * C - ξ) / d) - radialLog κ ((w - ξ) / d)) / 2 -
        (radialLog κ ((w + ξ) / d) - radialLog κ ((w - ξ) / d)) / 2 := by
  have hC := C_pos
  set a' := (w - ξ) / d
  set b' := (w + ξ) / d
  set c' := (w + 3 * ξ) / d
  have ha' : 0 < a' := div_pos (by linarith) hd
  have hab : a' ≤ b' := div_le_div_of_nonneg_right (by linarith) hd.le
  have hbc : b' ≤ c' := div_le_div_of_nonneg_right (by linarith) hd.le
  have hb' := ha'.trans_le hab
  have hspan : Real.log b' - Real.log a' = spanLog w ξ := by
    simp only [a', b', spanLog]
    rw [Real.log_div (by linarith) hd.ne', Real.log_div (by linarith) hd.ne']
    ring
  have hwξ : 0 < w + ξ := by linarith
  have hplus : Real.log c' - Real.log b' = Real.log (1 + 2 * ξ / (w + ξ)) := by
    rw [← Real.log_div (hb'.trans_le hbc).ne' hb'.ne']
    congr 1
    simp only [b', c']
    field_simp
    ring

  have hupp := hspan ▸ radial_step_upper hκ ha' hab le_rfl
  have hlow := hplus ▸ radial_step_lower hκ hb' hbc
  have hmid : radialLog κ c' ≤ radialLog κ ((w + 4 * C - ξ) / d) :=
    radialLog_mono hκ (hb'.trans_le hbc) (div_le_div_of_nonneg_right (by linarith) hd.le)

  have hwC0 : 0 < w + C := by linarith
  have hrat := log_ratio_antitone (a := 2 * ξ / (w + ξ)) (b := 2 * C / (w + C))
    ⟨div_pos (by linarith) hwξ, (div_lt_one hwξ).mpr (by linarith)⟩
    ⟨div_pos (by linarith) hwC0, (div_lt_one hwC0).mpr (by linarith)⟩
    ((div_le_div_iff₀ hwξ hwC0).mpr (by nlinarith))
  simp only at hrat
  rw [← spanLog_eq hξ (by linarith), ← spanLog_eq hC hwC] at hrat
  have hg0 : 0 ≤ radialLog κ b' - radialLog κ a' := sub_nonneg.mpr (radialLog_mono hκ ha' hab)
  have hs := spanLog_pos hξ (by linarith : ξ < w)
  calc _ ≤ Real.log (1 + 2 * ξ / (w + ξ)) / spanLog w ξ * ((radialLog κ b' - radialLog κ a') / 2) :=
        mul_le_mul_of_nonneg_right hrat (by linarith)
    _ ≤ Real.log (1 + 2 * ξ / (w + ξ)) / spanLog w ξ * (b' * poisson κ b' * spanLog w ξ / 2) :=
        mul_le_mul_of_nonneg_left (by linarith)
          (div_nonneg (Real.log_nonneg (by have := div_pos (by linarith : 0 < 2 * ξ) hwξ; linarith))
            hs.le)
    _ = b' * poisson κ b' * Real.log (1 + 2 * ξ / (w + ξ)) / 2 := by field_simp
    _ ≤ _ := by linarith

private theorem cross_poisson {κ d w ξ : ℝ} (hκ : κ ≤ 1) (hd : 0 < d) (hξ : 0 < ξ) (hξC : ξ ≤ C)
    (hwC : C < w) :
    2 * d * ((radialLog κ ((w + ξ) / d) - radialLog κ ((w - ξ) / d)) / 2) ≤
      (w + 3 * C) * spanLog w C * poisson κ ((w + 4 * C - ξ) / d) := by
  have hC := C_pos
  have hX : 0 < (w + 4 * C - ξ) / d := div_pos (by linarith) hd
  have hup := radial_step_upper hκ (div_pos (by linarith : 0 < w - ξ) hd)
    (div_le_div_of_nonneg_right (by linarith) hd.le) (div_le_div_of_nonneg_right
      (by linarith : w + ξ ≤ w + 4 * C - ξ) hd.le)
  rw [Real.log_div (by linarith) hd.ne', Real.log_div (by linarith) hd.ne',
    show Real.log (w + ξ) - Real.log d - (Real.log (w - ξ) - Real.log d) = spanLog w ξ by
      simp only [spanLog]; ring] at hup
  have hmono : (w + 4 * C - ξ) * spanLog w ξ ≤ (w + 3 * C) * spanLog w C := by
    simpa [show w + 4 * C - C = w + 3 * C by ring] using
      span_height_mono hC hwC ⟨hξ.le, hξC⟩ (right_mem_Icc.mpr hC.le) hξC
  have hp : 0 ≤ poisson κ ((w + 4 * C - ξ) / d) :=
    div_nonneg (Real.sinh_nonneg_iff.mpr hX.le) (radial_pos hκ hX).le
  calc _ = d * (radialLog κ ((w + ξ) / d) - radialLog κ ((w - ξ) / d)) := by ring
    _ ≤ d * ((w + 4 * C - ξ) / d * poisson κ ((w + 4 * C - ξ) / d) * spanLog w ξ) :=
        mul_le_mul_of_nonneg_left hup hd.le
    _ = (w + 4 * C - ξ) * spanLog w ξ * poisson κ ((w + 4 * C - ξ) / d) := by field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_right hmono hp

theorem cross {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) (a : ℂ) (ha : a ∈ outsideRoots P)
    (b : ℂ) (hb : b ∈ insideRoots P) :
    Gamma L h (depth P b) * reflectedGreen a b ≤ pairCost P L h b a := by
  obtain ⟨hw, hξ, hξC, q, hq, hg, hG, hz⟩ := radial_pair_formulas hP hR ha hb
  set w := depth P b
  set ξ := height P a
  have hκ : q.re ≤ 1 := (le_abs_self _).trans ((Complex.abs_re_le_norm q).trans_eq hq)
  have hC := C_pos
  have hd := d_pos hP
  have hX : 0 < w + 4 * C - ξ := by linarith
  have hN := Nat.mul_pos hs.1 hP.admissible.natDegree_pos

  have hF := fejer_cross_lower hs.1 hP.admissible.natDegree_pos hX hq
  rw [← neg_div, ← hz] at hF
  have hF0 : 0 ≤ fejer (L * P.natDegree) (b * conj a / (rho P : ℂ) ^ 4) := by
    rw [hz]
    refine fejer_nonneg hN ?_
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (Real.exp_pos _).le, hq, mul_one]
    exact Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (by linarith) hd.le)
  have hh : 0 ≤ h / (2 * d P) := div_nonneg hs.2.1 (by positivity)
  simp only [pairCost]
  rw [hg, hG]
  by_cases hwC : w ≤ C
  ·
    rw [Gamma, if_pos hwC, one_mul]
    have : radialLog q.re ((w + ξ) / d P) ≤ radialLog q.re ((w + 4 * C - ξ) / d P) :=
      radialLog_mono hκ (div_pos (by linarith) hd) (div_le_div_of_nonneg_right (by linarith) hd.le)
    linarith [mul_nonneg hh hF0]
  have hwC' := lt_of_not_ge hwC
  have h1 := cross_direct hκ hd hξ hξC hwC'
  have h2 := cross_poisson hκ hd hξ hξC hwC'

  have h3C : w + 3 * C ≤ w + 4 * C - ξ := by linarith
  have hφ := fejerFactor_mono hs.1 (by linarith : 0 < w + 3 * C) hX h3C
  have hφ0 : 0 ≤ fejerFactor L (w + 3 * C) := hs.2.2.2.trans
    (fejerFactor_mono hs.1 (by linarith : 0 < 3 * C) (by linarith : 0 < w + 3 * C) (by linarith))
  have hspan := spanLog_pos hC hwC'
  have hp : 0 ≤ poisson q.re ((w + 4 * C - ξ) / d P) := div_nonneg
    (Real.sinh_nonneg_iff.mpr (div_pos hX hd).le) (radial_pos hκ (div_pos hX hd)).le

  have h3 : h * fejerFactor L (w + 3 * C) / (w + 3 * C) / spanLog w C *
      ((radialLog q.re ((w + ξ) / d P) - radialLog q.re ((w - ξ) / d P)) / 2) ≤
      h / (2 * d P) * fejer (L * P.natDegree) (b * conj a / (rho P : ℂ) ^ 4) := by
    have key := mul_le_mul_of_nonneg_left h2 (div_nonneg (mul_nonneg hs.2.1 hφ0)
      (mul_pos (mul_pos (by linarith : (0 : ℝ) < 2 * d P) (by linarith : (0 : ℝ) < w + 3 * C)) hspan).le)
    have e : h * fejerFactor L (w + 3 * C) / (2 * d P * (w + 3 * C) * spanLog w C) *
        ((w + 3 * C) * spanLog w C * poisson q.re ((w + 4 * C - ξ) / d P)) =
        h / (2 * d P) * (fejerFactor L (w + 3 * C) * poisson q.re ((w + 4 * C - ξ) / d P)) := by
      field_simp
    rw [e] at key
    refine le_trans (le_of_eq ?_) (key.trans (mul_le_mul_of_nonneg_left
      ((mul_le_mul_of_nonneg_right hφ hp).trans hF) hh))
    field_simp
  rw [Gamma, if_neg hwC]
  simp only
  rw [← spanLog_eq hC hwC', add_div, add_mul, add_mul, one_mul]
  linarith

theorem pair_nonneg {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) {a b : ℂ} (ha : a ∈ rts P) (hb : b ∈ rts P) :
    0 ≤ pairCost P L h a b := by
  have hρ := one_lt_rho hP
  have hρ0 : 0 < rho P := by linarith
  have hS : 0 < rho P ^ 2 := by positivity
  have hz : ‖a * conj b‖ ≤ rho P ^ 2 := by
    rw [norm_mul, Complex.norm_conj, sq]
    exact mul_le_mul (hR a ha) (hR b hb) (norm_nonneg _) hρ0.le
  have hne := one_sub_mul_conj_ne hP ha hb
  have hρc : (rho P : ℂ) ≠ 0 := by exact_mod_cast hρ0.ne'
  have hn := norm_one_sub_conj_mul_le ((rho P ^ 2 : ℝ) : ℂ) (a * conj b / ((rho P ^ 2 : ℝ) : ℂ))
    (by simpa [abs_of_pos hS] using (one_lt_pow₀ hρ two_ne_zero).le)
    (by rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hS.le]; exact (div_le_one hS).mpr hz)
  rw [Complex.conj_ofReal, mul_div_cancel₀ _ (by exact_mod_cast hS.ne'),
    show ((rho P ^ 2 : ℝ) : ℂ) - a * conj b / ((rho P ^ 2 : ℝ) : ℂ) =
      ((rho P ^ 2 : ℝ) : ℂ) * (1 - a * conj b / (rho P : ℂ) ^ 4) by
        push_cast; field_simp,
    norm_mul, Complex.norm_real, Real.norm_of_nonneg hS.le] at hn
  have hp : ‖a * conj b / (rho P : ℂ) ^ 4‖ ≤ 1 := by
    rw [norm_div, norm_pow, Complex.norm_real, Real.norm_of_nonneg hρ0.le, div_le_one (by positivity)]
    nlinarith [one_lt_pow₀ hρ two_ne_zero]
  exact add_nonneg (Real.log_nonneg ((one_le_div (norm_pos_iff.mpr hne)).mpr hn))
    (mul_nonneg (div_nonneg hs.2.1 (by positivity))
      (fejer_nonneg (Nat.mul_pos hs.1 hP.admissible.natDegree_pos) hp))

private theorem diagonal_bound {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) {a : ℂ} (ha : a ∈ rts P) :
    Real.log ((2 * C - height P a) / |height P a|) +
      h / 2 * J L (2 * C - height P a) ≤ pairCost P L h a a := by
  have hd := d_pos hP
  have happ : 0 < ‖a‖ := norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 ha)
  have hc : ‖a‖ ≠ 1 := hP.toCircleFreeUnit.noCircle a ha
  have hlog : Real.log ‖a‖ ≤ C / d P := by
    simpa [rho] using Real.log_le_log happ (hR a ha)
  have hlogne : Real.log ‖a‖ ≠ 0 := by
    intro h
    exact hc (by simpa [h] using (Real.exp_log happ).symm)
  have hx : 0 < 2 * C - height P a := by
    have hh := (le_div_iff₀ hd).mp hlog
    unfold height
    nlinarith [C_pos]
  have hpair : a * conj a = (Real.exp (2 * Real.log ‖a‖) : ℝ) := by
    rw [Complex.mul_conj, ← Complex.sq_norm, show 2 * Real.log ‖a‖ =
      Real.log ‖a‖ + Real.log ‖a‖ by ring, Real.exp_add, Real.exp_log happ, sq]
  have hg := green_diagonal_scalar (div_pos C_pos hd) hlog hlogne
  rw [← hpair] at hg
  have hrate : (2 * (C / d P) - Real.log ‖a‖) / |Real.log ‖a‖| =
      (2 * C - height P a) / |height P a| := by
    rw [height, abs_mul, abs_of_pos hd]
    field_simp
    <;> ring
  rw [hrate] at hg
  have hf := J_le_fejer hs.1 hP.admissible.natDegree_pos hx
  have harg : a * conj a / (rho P : ℂ) ^ 4 =
      (Real.exp (-2 * (2 * C - height P a) / d P) : ℝ) := by
    rw [hpair, ← Complex.ofReal_pow, ← Complex.ofReal_div, rho, ← Real.exp_nat_mul, ← Real.exp_sub]
    congr 2
    dsimp [height]
    push_cast
    field_simp
    <;> ring
  have hh := mul_le_mul_of_nonneg_left hf (show 0 ≤ h / 2 by linarith [hs.2.1])
  unfold pairCost
  change _ ≤ resultantKernel (rho P) (a * conj a) + _
  rw [harg]
  convert add_le_add hg hh using 1
  unfold rho
  field_simp
  <;> ring

theorem diagonal_in {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) (b : ℂ) (hb : b ∈ insideRoots P) :
    diagonalIn L h (depth P b) ≤ pairCost P L h b b := by
  have hlog : Real.log ‖b‖ < 0 := Real.log_neg (norm_pos_iff.mpr
    (root_ne_zero hP.admissible.coeff0 (Multiset.mem_of_mem_filter hb))) (Multiset.mem_filter.mp hb).2
  have hh : height P b < 0 := mul_neg_of_pos_of_neg (d_pos hP) hlog
  have hdepth : depth P b = -height P b := rfl
  unfold diagonalIn
  rw [hdepth, show 1 + 2 * C / -height P b = (2 * C - height P b) / |height P b| by
    rw [abs_of_neg hh]
    field_simp [hh.ne]
    ring, ← sub_eq_add_neg]
  exact diagonal_bound hP hR hs (Multiset.mem_of_mem_filter hb)

theorem diagonal_out {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) (a : ℂ) (ha : a ∈ outsideRoots P) :
    fOut L h (height P a) ≤ pairCost P L h a a := by
  have hlog := Real.log_pos (Multiset.mem_filter.mp ha).2
  have hh : 0 < height P a := mul_pos (d_pos hP) hlog
  simpa only [abs_of_pos hh, fOut] using diagonal_bound hP hR hs (Multiset.mem_of_mem_filter ha)

end
end BoydClean.Below
