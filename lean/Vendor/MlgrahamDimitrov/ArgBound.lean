-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ArgBound.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36; all other comments removed (kept in a separate archive).
import Mathlib

open Complex Real

namespace LeanEval.ArgBound

theorem normSq_one_sub (t s : ℝ) :
    ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ ^ 2
      = 1 - 2 * s * Real.cos t + s ^ 2 := by
  have hexp : Complex.exp ((t : ℂ) * Complex.I)
      = (Real.cos t : ℂ) + (Real.sin t : ℂ) * Complex.I := by
    rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  have hns : Complex.normSq ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I))
      = 1 - 2 * s * Real.cos t + s ^ 2 := by
    rw [hexp]
    simp only [Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.mul_re,
      Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.one_re, Complex.one_im]
    ring_nf
    nlinarith [Real.sin_sq_add_cos_sq t]
  rw [← Complex.normSq_eq_norm_sq, hns]

theorem re_one_sub (t s : ℝ) :
    ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)).re = 1 - s * Real.cos t := by
  have hexp : Complex.exp ((t : ℂ) * Complex.I)
      = (Real.cos t : ℂ) + (Real.sin t : ℂ) * Complex.I := by
    rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [hexp]
  simp only [Complex.sub_re, Complex.mul_re, Complex.add_re, Complex.add_im, Complex.ofReal_re,
    Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.one_re]
  ring

theorem im_one_sub (t s : ℝ) :
    ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)).im = -(s * Real.sin t) := by
  have hexp : Complex.exp ((t : ℂ) * Complex.I)
      = (Real.cos t : ℂ) + (Real.sin t : ℂ) * Complex.I := by
    rw [Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  rw [hexp]
  simp only [Complex.sub_im, Complex.mul_im, Complex.add_re, Complex.add_im, Complex.ofReal_re,
    Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.one_im]
  ring

theorem re_pos {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    0 < ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)).re := by
  rw [re_one_sub]
  nlinarith [Real.neg_one_le_cos t, Real.cos_le_one t]

theorem denom_pos {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    0 < 1 - 2 * s * Real.cos t + s ^ 2 := by
  nlinarith [mul_le_mul_of_nonneg_left (Real.cos_le_one t) hs0,
    mul_pos (sub_pos.mpr hs1) (sub_pos.mpr hs1)]

theorem norm_pos {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    0 < ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  rw [norm_pos_iff]
  intro hcon
  have := re_pos hs0 hs1 t
  rw [hcon] at this
  simp at this

theorem abs_im_le {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    |((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)).im|
      ≤ s * ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  have hkey : |Real.sin t| ≤ ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    have h1 : |Real.sin t| ^ 2
        ≤ ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ ^ 2 := by
      rw [sq_abs, normSq_one_sub]
      nlinarith [sq_nonneg (Real.cos t - s), Real.sin_sq_add_cos_sq t]
    exact (pow_le_pow_iff_left₀ (abs_nonneg _) (norm_nonneg _) two_ne_zero).mp h1
  rw [im_one_sub, abs_neg, abs_mul, abs_of_nonneg hs0]
  exact mul_le_mul_of_nonneg_left hkey hs0

theorem arg_eq_arcsin {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I))
      = Real.arcsin (((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)).im
          / ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖) := by
  set w : ℂ := (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I) with hw
  have hre : 0 < w.re := re_pos hs0 hs1 t
  have hargbd : |Complex.arg w| < π / 2 := by
    rw [Complex.abs_arg_lt_pi_div_two_iff]
    exact Or.inl hre
  have hsin : Real.sin (Complex.arg w) = w.im / ‖w‖ := Complex.sin_arg w
  rw [← hsin, Real.arcsin_sin]
  · linarith [abs_lt.mp hargbd |>.1]
  · linarith [abs_lt.mp hargbd |>.2]

theorem abs_arg_le_arcsin {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    |Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I))| ≤ Real.arcsin s := by
  set w : ℂ := (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I) with hw
  have hn : 0 < ‖w‖ := norm_pos hs0 hs1 t
  rw [arg_eq_arcsin hs0 hs1 t]
  have hratio : |w.im / ‖w‖| ≤ s := by
    rw [abs_div, abs_of_pos hn, div_le_iff₀ hn]
    exact abs_im_le hs0 hs1 t
  rcases le_total 0 (w.im / ‖w‖) with hpos | hneg
  · rw [abs_of_nonneg (Real.arcsin_nonneg.mpr hpos)]
    exact Real.arcsin_le_arcsin (abs_le.mp hratio).2
  · rw [abs_of_nonpos (Real.arcsin_nonpos.mpr hneg), ← Real.arcsin_neg]
    exact Real.arcsin_le_arcsin (by linarith [(abs_le.mp hratio).1])

theorem mem_slitPlane {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I) ∈ Complex.slitPlane :=
  Complex.mem_slitPlane_iff.mpr (Or.inl (re_pos hs0 hs1 t))

theorem hasDerivAt_exp_t (t : ℝ) :
    HasDerivAt (fun t : ℝ => Complex.exp ((t : ℂ) * Complex.I))
      (Complex.exp ((t : ℂ) * Complex.I) * Complex.I) t := by
  have h1 : HasDerivAt (fun t : ℝ => (t : ℂ) * Complex.I) Complex.I t := by
    simpa using (Complex.ofRealCLM.hasDerivAt (x := t)).mul_const Complex.I
  simpa using h1.cexp

set_option maxHeartbeats 1600000 in

theorem hasDerivAt_arg {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    HasDerivAt (fun t : ℝ => Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)))
      ((s ^ 2 - s * Real.cos t) / (1 - 2 * s * Real.cos t + s ^ 2)) t := by
  set w : ℂ := (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I) with hw
  have hwne : w ≠ 0 := by
    intro hcon
    have := re_pos hs0 hs1 t
    rw [← hw, hcon] at this
    simp at this
  have hf : HasDerivAt (fun t : ℝ => (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I))
      (-((s : ℂ) * (Complex.exp ((t : ℂ) * Complex.I) * Complex.I))) t := by
    simpa using ((hasDerivAt_exp_t t).const_mul (s : ℂ)).const_sub (1 : ℂ)
  have hlog := (Complex.hasDerivAt_log (mem_slitPlane hs0 hs1 t)).comp t hf
  have him := Complex.imCLM.hasFDerivAt.comp_hasDerivAt t hlog
  have heq : (⇑Complex.imCLM ∘ Complex.log ∘
      fun t : ℝ => (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I))
      = fun t : ℝ => Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)) := by
    funext u
    simp [Complex.log_im]
  rw [heq] at him
  refine him.congr_deriv ?_
  have hnsq : Complex.normSq w = 1 - 2 * s * Real.cos t + s ^ 2 := by
    rw [Complex.normSq_eq_norm_sq]
    exact normSq_one_sub t s
  have hnsqpos : (0 : ℝ) < Complex.normSq w := by
    rw [hnsq]
    nlinarith [mul_le_mul_of_nonneg_left (Real.cos_le_one t) hs0,
      mul_pos (sub_pos.mpr hs1) (sub_pos.mpr hs1)]
  simp only [Complex.imCLM_apply, Complex.mul_im, Complex.inv_re, Complex.inv_im,
    Complex.neg_re, Complex.neg_im, Complex.mul_re, Complex.mul_im, Complex.I_re, Complex.I_im,
    Complex.ofReal_re, Complex.ofReal_im]
  rw [show ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)) = w from rfl]
  rw [re_one_sub, im_one_sub]
  have hexpre : (Complex.exp ((t : ℂ) * Complex.I)).re = Real.cos t :=
    Complex.exp_ofReal_mul_I_re t
  have hexpim : (Complex.exp ((t : ℂ) * Complex.I)).im = Real.sin t :=
    Complex.exp_ofReal_mul_I_im t
  rw [hexpre, hexpim, hnsq]
  field_simp
  congr 1
  nlinarith [Real.sin_sq_add_cos_sq t]

set_option maxHeartbeats 1600000 in

theorem hasDerivAt_logNorm {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) (t : ℝ) :
    HasDerivAt (fun s : ℝ => Real.log ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖)
      ((s - Real.cos t) / (1 - 2 * s * Real.cos t + s ^ 2)) s := by
  set w : ℂ := (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I) with hw
  have hg : HasDerivAt (fun s : ℝ => (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I))
      (-(Complex.exp ((t : ℂ) * Complex.I))) s := by
    simpa using ((Complex.ofRealCLM.hasDerivAt (x := s)).mul_const
      (Complex.exp ((t : ℂ) * Complex.I))).const_sub (1 : ℂ)
  have hlog := (Complex.hasDerivAt_log (mem_slitPlane hs0 hs1 t)).comp s hg
  have hre := Complex.reCLM.hasFDerivAt.comp_hasDerivAt s hlog
  have heq : (⇑Complex.reCLM ∘ Complex.log ∘
      fun s : ℝ => (1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I))
      = fun s : ℝ => Real.log ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
    funext u
    simp [Complex.log_re]
  rw [heq] at hre
  refine hre.congr_deriv ?_
  have hnsq : Complex.normSq w = 1 - 2 * s * Real.cos t + s ^ 2 := by
    rw [Complex.normSq_eq_norm_sq]
    exact normSq_one_sub t s
  simp only [Complex.reCLM_apply, Complex.mul_re, Complex.inv_re, Complex.inv_im,
    Complex.neg_re, Complex.neg_im]
  rw [show ((1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)) = w from rfl]
  rw [re_one_sub, im_one_sub, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, hnsq]
  field_simp
  congr 1
  nlinarith [Real.sin_sq_add_cos_sq t]

theorem deriv_arg_eq_mul_deriv_logNorm {s : ℝ} (t : ℝ) :
    (s ^ 2 - s * Real.cos t) / (1 - 2 * s * Real.cos t + s ^ 2)
      = s * ((s - Real.cos t) / (1 - 2 * s * Real.cos t + s ^ 2)) := by
  rw [mul_div_assoc']
  congr 1
  ring

theorem arg_at_arccos {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) :
    Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp ((Real.arccos s : ℂ) * Complex.I))
      = -Real.arcsin s := by
  set t : ℝ := Real.arccos s with ht
  have hcos : Real.cos t = s := Real.cos_arccos (by linarith) (by linarith)
  have hsin : Real.sin t = Real.sqrt (1 - s ^ 2) := by
    rw [ht, Real.sin_arccos]
  have hs2 : (0 : ℝ) < 1 - s ^ 2 := by nlinarith
  have hnorm : ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖
      = Real.sqrt (1 - s ^ 2) := by
    have hsq := normSq_one_sub t s
    rw [hcos] at hsq
    have : ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ ^ 2 = 1 - s ^ 2 := by
      rw [hsq]; ring
    rw [← Real.sqrt_sq (norm_nonneg _), this]
  rw [arg_eq_arcsin hs0 hs1, im_one_sub, hsin, hnorm]
  have hne : Real.sqrt (1 - s ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hs2)
  rw [show -(s * Real.sqrt (1 - s ^ 2)) / Real.sqrt (1 - s ^ 2) = -s by field_simp]
  exact Real.arcsin_neg s

theorem arg_at_neg_arccos {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s < 1) :
    Complex.arg ((1 : ℂ) - (s : ℂ) * Complex.exp (((-Real.arccos s : ℝ) : ℂ) * Complex.I))
      = Real.arcsin s := by
  set t : ℝ := -Real.arccos s with ht
  have hcos : Real.cos t = s := by
    rw [ht, Real.cos_neg]
    exact Real.cos_arccos (by linarith) (by linarith)
  have hsin : Real.sin t = -Real.sqrt (1 - s ^ 2) := by
    rw [ht, Real.sin_neg, Real.sin_arccos]
  have hs2 : (0 : ℝ) < 1 - s ^ 2 := by nlinarith
  have hnorm : ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖
      = Real.sqrt (1 - s ^ 2) := by
    have hsq := normSq_one_sub t s
    rw [hcos] at hsq
    have : ‖(1 : ℂ) - (s : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ ^ 2 = 1 - s ^ 2 := by
      rw [hsq]; ring
    rw [← Real.sqrt_sq (norm_nonneg _), this]
  rw [arg_eq_arcsin hs0 hs1, im_one_sub, hsin, hnorm]
  have hne : Real.sqrt (1 - s ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hs2)
  rw [show -(s * -Real.sqrt (1 - s ^ 2)) / Real.sqrt (1 - s ^ 2) = s by field_simp]

theorem norm_ge_abs_sin (r t : ℝ) :
    |Real.sin t| ≤ ‖(1 : ℂ) - (r : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ := by
  have h1 : |Real.sin t| ^ 2
      ≤ ‖(1 : ℂ) - (r : ℂ) * Complex.exp ((t : ℂ) * Complex.I)‖ ^ 2 := by
    rw [sq_abs, normSq_one_sub]
    nlinarith [sq_nonneg (r - Real.cos t), Real.sin_sq_add_cos_sq t]
  exact (pow_le_pow_iff_left₀ (abs_nonneg _) (norm_nonneg _) two_ne_zero).mp h1

end LeanEval.ArgBound
