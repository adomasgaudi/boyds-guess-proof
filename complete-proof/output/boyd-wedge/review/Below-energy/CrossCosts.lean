import RadialCosts
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

open Polynomial Set Finset
open scoped ComplexConjugate BigOperators

namespace BoydClean.Below

noncomputable section

def radialLog (k x : ℝ) : ℝ := Real.log (Real.cosh x - k)

private theorem radial_pos {k x : ℝ} (hk : k ≤ 1) (hx : 0 < x) :
    0 < Real.cosh x - k := sub_pos.mpr (hk.trans_lt (Real.one_lt_cosh.mpr hx.ne'))

private theorem radial_deriv {k x : ℝ} (hk : k ≤ 1) (hx : 0 < x) :
    HasDerivAt (radialLog k) (poisson k x) x :=
  ((Real.hasDerivAt_cosh x).sub_const k).log (radial_pos hk hx).ne'

private theorem log_compare {a b K : ℝ} {f f' : ℝ → ℝ} (ha : 0 < a) (hab : a ≤ b)
    (hf : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x)
    (hK : ∀ x ∈ Icc a b, x * f' x ≤ K) :
    f b - f a ≤ K * (Real.log b - Real.log a) := by
  have hg (x : ℝ) (hx : x ∈ Icc a b) :
      HasDerivAt (fun x => K * Real.log x - f x) (K / x - f' x) x := by
    have h := ((Real.hasDerivAt_log (ha.trans_le hx.1).ne').const_mul K).sub (hf x hx)
    rw [div_eq_mul_inv]
    exact h
  have hm := monotoneOn_of_deriv_nonneg (convex_Icc a b)
    (fun x hx => (hg x hx).continuousAt.continuousWithinAt)
    (fun x hx => (hg x (interior_subset hx)).differentiableAt.differentiableWithinAt)
    (fun x hx => by
      have hx' := interior_subset hx
      rw [(hg x hx').deriv, sub_nonneg]
      exact (le_div_iff₀ (ha.trans_le hx'.1)).mpr (by simpa [mul_comm] using hK x hx'))
  have hh := hm (left_mem_Icc.mpr hab) (right_mem_Icc.mpr hab) hab
  linarith

theorem radial_step_upper {k a b X : ℝ} (hk : k ≤ 1) (ha : 0 < a) (hab : a ≤ b)
    (hbX : b ≤ X) :
    radialLog k b - radialLog k a ≤ X * poisson k X * (Real.log b - Real.log a) := by
  apply log_compare ha hab (fun x hx => radial_deriv hk (ha.trans_le hx.1))
  intro x hx
  exact mul_poisson_mono hk (ha.trans_le hx.1) (ha.trans_le (hab.trans hbX)) (hx.2.trans hbX)

theorem radial_step_lower {k a b : ℝ} (hk : k ≤ 1) (ha : 0 < a) (hab : a ≤ b) :
    a * poisson k a * (Real.log b - Real.log a) ≤ radialLog k b - radialLog k a := by
  have h := log_compare (K := -(a * poisson k a)) (f := fun x => -radialLog k x)
    (f' := fun x => -poisson k x) ha hab (fun x hx => (radial_deriv hk (ha.trans_le hx.1)).neg)
    (fun x hx => by
      rw [mul_neg, neg_le_neg_iff]
      exact mul_poisson_mono hk ha (ha.trans_le hx.1) hx.1)
  linarith

theorem radial_reflected_le_direct {k d C w xi : ℝ} (hk : k ≤ 1) (hd : 0 < d)
    (hw : 0 < w) (hxi : 0 < xi) (hcap : xi ≤ C) :
    (radialLog k ((w + xi) / d) - radialLog k ((w - xi) / d)) / 2 ≤
      (radialLog k ((w + 4 * C - xi) / d) - radialLog k ((w - xi) / d)) / 2 := by
  have hp := radial_pos hk (div_pos (add_pos hw hxi) hd)
  have hc : Real.cosh ((w + xi) / d) ≤ Real.cosh ((w + 4 * C - xi) / d) := by
    have h1 : 0 < (w + xi) / d := by positivity
    have h2 : (w + xi) / d ≤ (w + 4 * C - xi) / d := by
      exact div_le_div_of_nonneg_right (by linarith) hd.le
    rw [Real.cosh_le_cosh, abs_of_pos h1, abs_of_pos (h1.trans_le h2)]
    exact h2
  unfold radialLog
  linarith [Real.log_le_log hp (sub_le_sub_right hc k)]

private theorem log_relative_upper {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Real.log b - Real.log a ≤ (b - a) / a := by
  rw [← Real.log_div hb.ne' ha.ne']
  have hh := Real.log_le_sub_one_of_pos (div_pos hb ha)
  rwa [sub_div, div_self ha.ne']

private theorem log_relative_lower {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (b - a) / b ≤ Real.log b - Real.log a := by
  have h := log_relative_upper hb ha
  rw [← neg_sub b a, neg_div] at h
  linarith

theorem log_ratio_antitone : AntitoneOn
    (fun t : ℝ => Real.log (1 + t) / (-Real.log (1 - t))) (Ioo 0 1) := by
  intro s hs t ht hst
  let r := (1 - s) / (1 + s)
  let f := fun x : ℝ => Real.log (1 + x) + r * Real.log (1 - x)
  have hd (x : ℝ) (hx : x ∈ Icc 0 t) :
      HasDerivAt f ((2 * (s - x)) / ((1 + s) * (1 + x) * (1 - x))) x := by
    have hxp : 0 < 1 + x := by linarith [hx.1]
    have hxm : 0 < 1 - x := by linarith [hx.2, ht.2]
    have h := (((hasDerivAt_id x).const_add 1).log hxp.ne').add
      ((((hasDerivAt_id x).const_sub 1).log hxm.ne').const_mul r)
    convert h using 1
    · rfl
    · simp only [r, id_eq]
      have hs' : 0 < 1 + s := by linarith [hs.1]
      field_simp [hxp.ne', hxm.ne', hs'.ne']
      <;> ring
  have hd0 (x : ℝ) (hx : x ∈ Icc 0 t) : 0 < (1 + s) * (1 + x) * (1 - x) := by
    exact mul_pos (mul_pos (by linarith [hs.1]) (by linarith [hx.1])) (by linarith [hx.2, ht.2])
  have hmon : MonotoneOn f (Icc 0 s) := by
    have hh (x : ℝ) (hx : x ∈ Icc 0 s) := hd x ⟨hx.1, hx.2.trans hst⟩
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
      (fun x hx => (hh x hx).continuousAt.continuousWithinAt)
      (fun x hx => (hh x (interior_subset hx)).differentiableAt.differentiableWithinAt)
    intro x hx
    have hx' := interior_subset hx
    rw [(hh x hx').deriv]
    exact div_nonneg (by linarith [hx'.2]) (hd0 x ⟨hx'.1, hx'.2.trans hst⟩).le
  have hanti : AntitoneOn f (Icc s t) := by
    have hh (x : ℝ) (hx : x ∈ Icc s t) := hd x ⟨hs.1.le.trans hx.1, hx.2⟩
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun x hx => (hh x hx).continuousAt.continuousWithinAt)
      (fun x hx => (hh x (interior_subset hx)).differentiableAt.differentiableWithinAt)
    intro x hx
    have hx' := interior_subset hx
    rw [(hh x hx').deriv]
    exact div_nonpos_of_nonpos_of_nonneg (by linarith [hx'.1]) (hd0 x ⟨hs.1.le.trans hx'.1, hx'.2⟩).le
  have hfs : 0 ≤ f s := by
    simpa [f] using hmon (left_mem_Icc.mpr hs.1.le) (right_mem_Icc.mpr hs.1.le) hs.1.le
  have hft := hanti (left_mem_Icc.mpr hst) (right_mem_Icc.mpr hst) hst
  have hs0 : 0 < -Real.log (1 - s) := neg_pos.mpr (Real.log_neg (by linarith [hs.2]) (by linarith [hs.1]))
  have ht0 : 0 < -Real.log (1 - t) := neg_pos.mpr (Real.log_neg (by linarith [ht.2]) (by linarith [ht.1]))
  have hle : -Real.log (1 - s) ≤ -Real.log (1 - t) :=
    neg_le_neg (Real.log_le_log (by linarith [ht.2]) (by linarith))
  apply (div_le_div_iff₀ ht0 hs0).mpr
  have hmul := mul_nonneg hfs (sub_nonneg.mpr hle)
  have hmul' := mul_le_mul_of_nonneg_right hft hs0.le
  dsimp [f] at *
  nlinarith

theorem gamma_one_le {L : ℕ} {h w : ℝ} (hs : Spectral L h) (hw : 0 < w) :
    1 ≤ Gamma L h w := by
  have hC : 0 < C := by norm_num [C, BoydNine.C]
  by_cases hwC : w ≤ C
  · simp [Gamma, hwC]
  · have hwC' := lt_of_not_ge hwC
    have ht0 : 0 < 2 * C / (w + C) := by positivity
    have ht1 : 2 * C / (w + C) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
    have hF := hs.2.2.2.trans (fejerFactor_mono hs.1
      (show 0 < 3 * C by positivity) (show 0 < w + 3 * C by positivity) (le_add_of_nonneg_left hw.le))
    have hlog := Real.log_nonneg (show 1 ≤ 1 + 2 * C / (w + C) by linarith)
    have hden := neg_pos.mpr (Real.log_neg
      (show 0 < 1 - 2 * C / (w + C) by linarith) (show 1 - 2 * C / (w + C) < 1 by linarith))
    rw [Gamma, if_neg hwC]
    exact le_add_of_nonneg_right (div_nonneg
      (add_nonneg hlog (div_nonneg (mul_nonneg hs.2.1 hF) (by positivity))) hden.le)

private theorem polar_norm_sq {q : ℂ} (hq : ‖q‖ = 1) (x : ℝ) :
    ‖1 - (Real.exp (-x) : ℂ) * q‖ ^ 2 =
      2 * Real.exp (-x) * (Real.cosh x - q.re) := by
  have hq' := congrArg (fun x : ℝ => x ^ 2) hq
  rw [Complex.sq_norm, Complex.normSq_apply] at hq'
  rw [Complex.sq_norm, Complex.normSq_apply, Real.cosh_eq]
  simp only [Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im,
    Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul,
    sub_zero, add_zero, zero_sub]
  have he : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  linear_combination Real.exp (-x) ^ 2 * hq' - he

private theorem polar_log_norm {q : ℂ} (hq : ‖q‖ = 1) {x : ℝ}
    (hx : 1 - (Real.exp (-x) : ℂ) * q ≠ 0) :
    Real.log ‖1 - (Real.exp (-x) : ℂ) * q‖ =
      (Real.log 2 - x + radialLog q.re x) / 2 := by
  have hn := norm_pos_iff.mpr hx
  have hs := polar_norm_sq hq x
  have hp : 0 < Real.cosh x - q.re := by
    have h := hs ▸ (pow_pos hn 2)
    exact pos_of_mul_pos_right h (by positivity)
  have he := congrArg Real.log hs
  rw [Real.log_pow, Real.log_mul (by positivity) hp.ne',
    Real.log_mul (by norm_num) (Real.exp_ne_zero _), Real.log_exp] at he
  unfold radialLog
  norm_num only [Nat.cast_ofNat] at he
  linarith

private theorem polar_ne_zero_of_pos {q : ℂ} (hq : ‖q‖ = 1) {x : ℝ} (hx : 0 < x) :
    1 - (Real.exp (-x) : ℂ) * q ≠ 0 := by
  apply sub_ne_zero.mpr
  intro he
  have hn := congrArg norm he
  rw [norm_one, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _),
    hq, mul_one] at hn
  have hlt : Real.exp (-x) < 1 := Real.exp_lt_one_iff.mpr (neg_lt_zero.mpr hx)
  linarith

theorem radial_pair_formulas {P : ℤ[X]} (hP : NonReciprocalUnit P) (hR : SmallHouse P) {a b : ℂ}
    (ha : a ∈ outsideRoots P) (hb : b ∈ insideRoots P) :
    ∃ q : ℂ, ‖q‖ = 1 ∧
      reflectedGreen a b =
        (radialLog q.re ((depth P b + height P a) / d P) -
          radialLog q.re ((depth P b - height P a) / d P)) / 2 ∧
      resultantKernel (rho P) (b * conj a) =
        (radialLog q.re ((depth P b + 4 * C - height P a) / d P) -
          radialLog q.re ((depth P b - height P a) / d P)) / 2 ∧
      b * conj a / (rho P : ℂ) ^ 4 =
        (Real.exp (-(depth P b + 4 * C - height P a) / d P) : ℂ) * q := by
  have hd : 0 < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have hC : 0 < C := by norm_num [C, BoydNine.C]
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
    obtain ⟨i, hi⟩ := root_index_of_mem hbR
    obtain ⟨j, hj⟩ := root_index_of_mem haR
    simpa only [hi, hj] using pair_ne_zero hP i j
  have hX : 0 < (w + 4 * C - ξ) / d P := by
    have hRa := Real.log_le_log ha' (hR a haR)
    simp only [rho, Real.log_exp] at hRa
    have hξC : ξ ≤ C := by
      dsimp [ξ, height]
      nlinarith [(le_div_iff₀ hd).mp hRa]
    exact div_pos (by linarith) hd
  have h0 := polar_log_norm hq (show 1 - (Real.exp (-((w - ξ) / d P)) : ℂ) * q ≠ 0 by rwa [← hq1])
  have h1 := polar_log_norm hq (polar_ne_zero_of_pos hq (div_pos (add_pos hw0 hξ0) hd))
  have h2 := polar_log_norm hq (polar_ne_zero_of_pos hq hX)
  refine ⟨q, hq, ?_, ?_, by simpa only [neg_div] using hq3⟩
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

private def spanLog (w x : ℝ) : ℝ := Real.log (w + x) - Real.log (w - x)

private theorem spanLog_eq {w x : ℝ} (hx : 0 < x) (hxw : x < w) :
    spanLog w x = -Real.log (1 - 2 * x / (w + x)) := by
  have hp : 0 < w + x := by linarith
  have hm : 0 < w - x := by linarith
  unfold spanLog
  rw [show 1 - 2 * x / (w + x) = (w - x) / (w + x) by
      field_simp
      ring,
    Real.log_div hm.ne' hp.ne']
  ring

private theorem spanLog_pos {w x : ℝ} (hx : 0 < x) (hxw : x < w) : 0 < spanLog w x :=
  sub_pos.mpr (Real.log_lt_log (by linarith) (by linarith))

private theorem span_height_mono {w c : ℝ} (hc : 0 < c) (hw : c < w) :
    MonotoneOn (fun x => (w + 4 * c - x) * spanLog w x) (Icc 0 c) := by
  have hd (x : ℝ) (hx : x ∈ Icc 0 c) :
      HasDerivAt (fun x => (w + 4 * c - x) * spanLog w x)
        ((w + 4 * c - x) * (2 * w / ((w - x) * (w + x))) - spanLog w x) x := by
    have hp : 0 < w + x := by linarith [hx.1]
    have hm : 0 < w - x := by linarith [hx.2]
    have h := ((hasDerivAt_id x).const_sub (w + 4 * c)).mul
      ((((hasDerivAt_id x).const_add w).log hp.ne').sub
        (((hasDerivAt_id x).const_sub w).log hm.ne'))
    convert h using 1
    · rfl
    · simp only [spanLog, Pi.sub_apply, id_eq]
      field_simp [hp.ne', hm.ne']
      <;> ring
  apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    (fun x hx => (hd x hx).continuousAt.continuousWithinAt)
    (fun x hx => (hd x (interior_subset hx)).differentiableAt.differentiableWithinAt)
  intro x hx
  have hx' := interior_subset hx
  have hp : 0 < w + x := by linarith [hx'.1]
  have hm : 0 < w - x := by linarith [hx'.2]
  rw [(hd x hx').deriv, sub_nonneg]
  have h := log_relative_upper hm hp
  have h1 : w + 4 * c - x ≥ 2 * x := by linarith [hx'.2]
  have h2 : w + x ≤ 2 * w := by linarith [hx'.2]
  refine h.trans ?_
  rw [← mul_div_assoc]
  apply (div_le_div_iff₀ hm (mul_pos hm hp)).mpr
  have hin : (w + x - (w - x)) * (w + x) ≤ (w + 4 * c - x) * (2 * w) := by
    calc
      _ = (2 * x) * (w + x) := by ring
      _ ≤ _ := mul_le_mul h1 h2 hp.le (by linarith)
  nlinarith [mul_le_mul_of_nonneg_left hin hm.le]

private theorem span_depth_anti {c : ℝ} (hc : 0 < c) :
    AntitoneOn (fun w => (w + 3 * c) * spanLog w c) (Ioi c) := by
  have hd (w : ℝ) (hw : w ∈ Ioi c) :
      HasDerivAt (fun w => (w + 3 * c) * spanLog w c)
        (spanLog w c - (w + 3 * c) * (2 * c / ((w - c) * (w + c)))) w := by
    have hw' : c < w := hw
    have hp : 0 < w + c := by linarith
    have hm : 0 < w - c := by linarith
    have h := ((hasDerivAt_id w).add_const (3 * c)).mul
      ((((hasDerivAt_id w).add_const c).log hp.ne').sub
        (((hasDerivAt_id w).sub_const c).log hm.ne'))
    convert h using 1
    · rfl
    · simp only [spanLog, Pi.sub_apply, id_eq]
      field_simp [hp.ne', hm.ne']
      <;> ring
  apply antitoneOn_of_deriv_nonpos (convex_Ioi _)
    (fun w hw => (hd w hw).continuousAt.continuousWithinAt)
    (fun w hw => (hd w (interior_subset hw)).differentiableAt.differentiableWithinAt)
  intro w hw
  have hw' : c < w := interior_subset hw
  have hp : 0 < w + c := by linarith
  have hm : 0 < w - c := by linarith
  rw [(hd w hw').deriv, sub_nonpos]
  refine (log_relative_upper hm hp).trans ?_
  rw [← mul_div_assoc]
  apply (div_le_div_iff₀ hm (mul_pos hm hp)).mpr
  have hh : (w + c - (w - c)) * (w + c) ≤ (w + 3 * c) * (2 * c) := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_left hh hm.le]

theorem gamma_mono {L : ℕ} {h : ℝ} (hs : Spectral L h) :
    MonotoneOn (Gamma L h) (Ioi 0) := by
  have hC : 0 < C := by norm_num [C, BoydNine.C]
  intro a ha b hb hab
  by_cases haC : a ≤ C
  · rw [Gamma, if_pos haC]
    exact gamma_one_le hs hb
  · have ha' := lt_of_not_ge haC
    have hb' := ha'.trans_le hab
    let t := fun x => 2 * C / (x + C)
    have ht (x : ℝ) (hx : C < x) : t x ∈ Set.Ioo 0 1 := by
      have hx' : 0 < x + C := by linarith
      exact ⟨div_pos (by positivity) hx', (div_lt_one hx').mpr (by linarith)⟩
    have htba : t b ≤ t a :=
      div_le_div_of_nonneg_left (by positivity) (by linarith) (by linarith)
    have hh := log_ratio_antitone (ht b hb') (ht a ha') htba
    have hf := fejerFactor_mono hs.1
      (show 0 < a + 3 * C by linarith) (show 0 < b + 3 * C by linarith)
      (show a + 3 * C ≤ b + 3 * C from add_le_add hab le_rfl)
    have hf0 : 0 ≤ fejerFactor L (a + 3 * C) := hs.2.2.2.trans
      (fejerFactor_mono hs.1 (show 0 < 3 * C by positivity) (show 0 < a + 3 * C by linarith)
        (by linarith))
    have hx : 0 < (b + 3 * C) * spanLog b C := mul_pos (by linarith) (spanLog_pos hC hb')
    have hy := span_depth_anti hC ha' hb' hab
    have hz : fejerFactor L (a + 3 * C) / ((a + 3 * C) * spanLog a C) ≤
        fejerFactor L (b + 3 * C) / ((b + 3 * C) * spanLog b C) :=
      (div_le_div_of_nonneg_left hf0 hx hy).trans (div_le_div_of_nonneg_right hf hx.le)
    rw [Gamma, if_neg haC, Gamma, if_neg hb'.not_ge]
    change 1 + (Real.log (1 + t a) + h * fejerFactor L (a + 3 * C) / (a + 3 * C)) /
      (-Real.log (1 - t a)) ≤ 1 + (Real.log (1 + t b) +
        h * fejerFactor L (b + 3 * C) / (b + 3 * C)) / (-Real.log (1 - t b))
    rw [add_div, add_div, div_div, div_div, mul_div_assoc, mul_div_assoc]
    have he (x : ℝ) (hx : C < x) : -Real.log (1 - t x) = spanLog x C := (spanLog_eq hC hx).symm
    have hza := mul_le_mul_of_nonneg_left hz hs.2.1
    dsimp only at hh
    rw [he a ha', he b hb'] at hh ⊢
    linarith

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
  rw [fejer_eq_range hN, fejer_closed hN hz, hP, fejerFactor, sub_mul, one_mul]
  linarith

theorem reflectedGreen_le_resultantKernel {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) {a b : ℂ} (ha : a ∈ outsideRoots P) (hb : b ∈ insideRoots P) :
    reflectedGreen a b ≤ resultantKernel (rho P) (b * conj a) := by
  obtain ⟨q, hq, hg, hG, _⟩ := radial_pair_formulas hP hR ha hb
  have hk : q.re ≤ 1 := (le_abs_self _).trans ((Complex.abs_re_le_norm q).trans_eq hq)
  have hd : 0 < d P := by exact_mod_cast hP.admissible.natDegree_pos
  have hb' := norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 (Multiset.mem_filter.mp hb).1)
  have hw : 0 < depth P b :=
    neg_pos.mpr (mul_neg_of_pos_of_neg hd (Real.log_neg hb' (Multiset.mem_filter.mp hb).2))
  have ha' : 1 < ‖a‖ := (Multiset.mem_filter.mp ha).2
  have hξ : 0 < height P a := mul_pos hd (Real.log_pos ha')
  have hlog := Real.log_le_log (zero_lt_one.trans ha') (hR a (Multiset.mem_filter.mp ha).1)
  rw [rho, Real.log_exp] at hlog
  have hcap : height P a ≤ C := by
    rw [height, mul_comm]
    exact (le_div_iff₀ hd).mp hlog
  rw [hg, hG]
  exact radial_reflected_le_direct hk hd hw hξ hcap

theorem cross {P : ℤ[X]} {L : ℕ} {h : ℝ} (hP : NonReciprocalUnit P)
    (hR : SmallHouse P) (hs : Spectral L h) (a : ℂ) (ha : a ∈ outsideRoots P)
    (b : ℂ) (hb : b ∈ insideRoots P) :
    Gamma L h (depth P b) * reflectedGreen a b ≤ pairCost P L h b a := by
  obtain ⟨q, hq, hg, hG, hz⟩ := radial_pair_formulas hP hR ha hb
  have hk : q.re ≤ 1 := (le_abs_self _).trans ((Complex.abs_re_le_norm q).trans_eq hq)
  have hC : 0 < C := by norm_num [C, BoydNine.C]
  have hd : 0 < d P := by exact_mod_cast hP.admissible.natDegree_pos
  let w := depth P b
  let ξ := height P a
  let X := w + 4 * C - ξ
  let g := reflectedGreen a b
  let G := resultantKernel (rho P) (b * conj a)
  let F := fejer (L * P.natDegree) (b * conj a / (rho P : ℂ) ^ 4)
  have hw : 0 < w := by
    have hb' := norm_pos_iff.mpr (root_ne_zero hP.admissible.coeff0 (Multiset.mem_filter.mp hb).1)
    exact neg_pos.mpr (mul_neg_of_pos_of_neg hd (Real.log_neg hb' (Multiset.mem_filter.mp hb).2))
  have hξ : 0 < ξ := mul_pos hd (Real.log_pos (Multiset.mem_filter.mp ha).2)
  have hcap : ξ ≤ C := by
    have h := Real.log_le_log (zero_lt_one.trans (Multiset.mem_filter.mp ha).2)
      (hR a (Multiset.mem_filter.mp ha).1)
    rw [rho, Real.log_exp] at h
    simpa [ξ, height, mul_comm] using (le_div_iff₀ hd).mp h
  have hX : 0 < X := by dsimp [X]; linarith
  change g = _ at hg
  change G = _ at hG
  have hGg : g ≤ G := by
    rw [hg, hG]
    exact radial_reflected_le_direct hk hd hw hξ hcap
  have hF0 : 0 ≤ F := by
    dsimp only [F]
    rw [hz, fejer_eq_range (Nat.mul_pos hs.1 hP.admissible.natDegree_pos)]
    apply fejer_nonneg (Nat.mul_pos hs.1 hP.admissible.natDegree_pos)
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _), hq, mul_one]
    exact Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hX.le) hd.le)
  change Gamma L h w * g ≤ G + h / (2 * d P) * F
  by_cases hwC : w ≤ C
  · rw [Gamma, if_pos hwC, one_mul]
    exact hGg.trans (le_add_of_nonneg_right (mul_nonneg (div_nonneg hs.2.1 (by positivity)) hF0))
  have hwC' := lt_of_not_ge hwC
  have hwξ := hcap.trans_lt hwC'
  let a' := (w - ξ) / d P
  let b' := (w + ξ) / d P
  let c' := (w + 3 * ξ) / d P
  let X' := X / d P
  have ha' : 0 < a' := div_pos (sub_pos.mpr hwξ) hd
  have hab : a' < b' := div_lt_div_of_pos_right (by linarith) hd
  have hbc : b' < c' := div_lt_div_of_pos_right (by linarith) hd
  have hcX : c' ≤ X' := div_le_div_of_nonneg_right (by dsimp [X]; linarith) hd.le
  have hlogspan : Real.log b' - Real.log a' = spanLog w ξ := by
    dsimp [a', b', spanLog]
    rw [Real.log_div (by positivity) hd.ne', Real.log_div (by linarith) hd.ne']
    ring
  have hlogplus : Real.log c' - Real.log b' = Real.log (1 + 2 * ξ / (w + ξ)) := by
    rw [← Real.log_div (ha'.trans (hab.trans hbc)).ne' (ha'.trans hab).ne']
    congr 1
    dsimp [b', c']
    field_simp
    <;> ring
  have hspan := spanLog_pos hξ hwξ
  have hb' := ha'.trans hab
  have hg0 : 0 ≤ g := by
    rw [hg]
    change 0 ≤ (radialLog q.re b' - radialLog q.re a') / 2
    exact div_nonneg (sub_nonneg.mpr (Real.log_le_log (radial_pos hk ha')
      (sub_le_sub_right (Real.cosh_le_cosh.mpr (by simpa [abs_of_pos ha', abs_of_pos hb'] using hab.le)) _)))
      (by norm_num)
  have hlow := radial_step_lower hk hb' hbc.le
  have hupp := radial_step_upper hk ha' hab.le (le_refl b')
  rw [hlogplus] at hlow
  rw [hlogspan] at hupp
  have ht1 : 0 < 2 * ξ / (w + ξ) := by positivity
  have ht2 : 2 * ξ / (w + ξ) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
  have ht3 : 0 < 2 * C / (w + C) := by positivity
  have ht4 : 2 * C / (w + C) < 1 := (div_lt_one (by positivity)).mpr (by linarith)
  have htt : 2 * ξ / (w + ξ) ≤ 2 * C / (w + C) := by
    apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
    nlinarith [mul_le_mul_of_nonneg_left hcap hw.le]
  have hrat := log_ratio_antitone ⟨ht1, ht2⟩ ⟨ht3, ht4⟩ htt
  dsimp only at hrat
  rw [← spanLog_eq hξ hwξ, ← spanLog_eq hC hwC'] at hrat
  have hratio : Real.log (1 + 2 * C / (w + C)) / spanLog w C * g ≤ G - g := by
    refine (mul_le_mul_of_nonneg_right hrat hg0).trans ?_
    have hlogs : 0 ≤ Real.log (1 + 2 * ξ / (w + ξ)) := Real.log_nonneg (by linarith)
    have hbound := mul_le_mul_of_nonneg_left hupp (div_nonneg hlogs hspan.le)
    have hmid : radialLog q.re c' ≤ radialLog q.re X' :=
      Real.log_le_log (radial_pos hk (hb'.trans hbc))
        (sub_le_sub_right (Real.cosh_le_cosh.mpr (by
          simpa [abs_of_pos (hb'.trans hbc), abs_of_pos ((hb'.trans hbc).trans_le hcX)] using hcX)) _)
    rw [hg, hG]
    change _ * ((radialLog q.re b' - radialLog q.re a') / 2) ≤
      (radialLog q.re X' - radialLog q.re a') / 2 - (radialLog q.re b' - radialLog q.re a') / 2
    have hcancel : Real.log (1 + 2 * ξ / (w + ξ)) / spanLog w ξ *
        (b' * poisson q.re b' * spanLog w ξ) =
        b' * poisson q.re b' * Real.log (1 + 2 * ξ / (w + ξ)) := by field_simp; <;> ring
    rw [hcancel] at hbound
    have hfin := div_le_div_of_nonneg_right
      (hbound.trans (hlow.trans (sub_le_sub_right hmid _))) (show (0 : ℝ) ≤ 2 by norm_num)
    convert hfin using 1 <;> ring
  let X₀ := w + 3 * C
  have hX₀ : 0 < X₀ := by dsimp [X₀]; positivity
  have hX₀X : X₀ ≤ X := by dsimp [X₀, X]; linarith
  have hfac := fejerFactor_mono hs.1 hX₀ hX hX₀X
  have hfac0 : 0 ≤ fejerFactor L X₀ := hs.2.2.2.trans
    (fejerFactor_mono hs.1 (show 0 < 3 * C by positivity) hX₀ (by dsimp [X₀]; linarith))
  have hF := fejer_cross_lower hs.1 hP.admissible.natDegree_pos hX hq
  have hF' : fejerFactor L X * poisson q.re X' ≤ F := by
    simpa only [F, hz, X', X, w, ξ, neg_div] using hF
  have hspanm := span_height_mono hC hwC' (show ξ ∈ Icc 0 C from ⟨hξ.le, hcap⟩)
    (right_mem_Icc.mpr hC.le) hcap
  have hspanm' : X * spanLog w ξ ≤ X₀ * spanLog w C := by
    simpa [X, X₀, show w + 4 * C - C = w + 3 * C by ring] using hspanm
  have hp0 : 0 ≤ poisson q.re X' :=
    div_nonneg (Real.sinh_nonneg_iff.mpr (div_pos hX hd).le) (radial_pos hk (div_pos hX hd)).le
  have hgu := radial_step_upper hk ha' hab.le (hbc.le.trans hcX)
  rw [hlogspan] at hgu
  have hgup : 2 * d P * g ≤ X₀ * spanLog w C * poisson q.re X' := by
    have h := mul_le_mul_of_nonneg_left hgu hd.le
    rw [hg]
    change 2 * d P * ((radialLog q.re b' - radialLog q.re a') / 2) ≤ _
    have hh := mul_le_mul_of_nonneg_right hspanm' hp0
    have he : d P * (X' * poisson q.re X' * spanLog w ξ) =
        X * spanLog w ξ * poisson q.re X' := by dsimp [X']; field_simp; <;> ring
    rw [he] at h
    linarith
  have hscaled : fejerFactor L X₀ * poisson q.re X' ≤ F :=
    (mul_le_mul_of_nonneg_right hfac hp0).trans hF'
  have hden := mul_pos hX₀ (spanLog_pos hC hwC')
  have hcost : (h * fejerFactor L X₀ / X₀) / spanLog w C * g ≤ h / (2 * d P) * F := by
    have hgg : 2 * d P * g / (X₀ * spanLog w C) ≤ poisson q.re X' :=
      (div_le_iff₀ hden).mpr (by simpa only [mul_comm (poisson q.re X')] using hgup)
    have hmul := mul_le_mul_of_nonneg_left hgg hfac0
    have hinner : 2 * d P * (fejerFactor L X₀ / (X₀ * spanLog w C) * g) ≤ F := by
      convert hmul.trans hscaled using 1
      ring
    have hx : fejerFactor L X₀ / (X₀ * spanLog w C) * g ≤ F / (2 * d P) :=
      (le_div_iff₀ (show 0 < 2 * d P by positivity)).mpr
        (by rwa [mul_comm _ (2 * d P)])
    have hh := mul_le_mul_of_nonneg_left hx hs.2.1
    rw [div_div]
    convert hh using 1 <;> ring
  rw [Gamma, if_neg hwC]
  dsimp only
  rw [← spanLog_eq hC hwC', add_div, add_mul, add_mul, one_mul]
  change g + (Real.log (1 + 2 * C / (w + C)) / spanLog w C * g +
    (h * fejerFactor L X₀ / X₀) / spanLog w C * g) ≤ _
  linarith

end
end BoydClean.Below
