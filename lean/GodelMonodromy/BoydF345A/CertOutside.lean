/-
Lean agent A (AI-written, 12 Dec 2026, unrefereed).
Maximum-principle step (i) of the certificate lemma (BOYD-F.md Lemma 5; BOYD-REFEREE-F.md section 3), stated for an
arbitrary entire F (in the application F(z) = ∏_q Φ_q(z)^{N c_q}, N a common denominator of the rational weights,
so N·W = log‖F‖).  In strip coordinates z = e^w, 0 ≤ Re w ≤ τ:

  if  ‖F(e^{iθ})‖ ≤ e^{N a}  (C0)  and  ‖F(e^{τ+iθ})‖ · exp(N sig 2 sinh(nτ) cos(nθ)/τ) ≤ e^{N(a+lam)}  for all θ,
  then for every w in the strip
        ‖F(e^w)‖ · exp(N sig Re(e^{nw} - e^{-nw})/τ) ≤ exp(N a + N lam Re(w)/τ).

At an outside root α = e^w (Re w = t_j ∈ (0, τ]) this is  sig 2 sinh(n t) cos(nθ) ≤ τ a + lam t - τ W(α),  the
inequality summed in the certificate lemma.  The passage from the code's (C1) at radius R1 ≥ e^τ with the factor
kap ≥ sinh(nτ)/(nτ) to the hypothesis `h1` here is elementary and not formalised (listed in LEAN-A.md).
-/
import GodelMonodromy.BoydF345A.StripMax
import Mathlib.Analysis.SpecialFunctions.Complex.Log

namespace BoydF345A.CertOutside

open Complex BoydF345A.StripMax

/-- Re(e^{nw} - e^{-nw}) on the line Re w = t equals 2 sinh(n t) cos(n Im w). -/
theorem re_sinh_term (n : ℕ) (w : ℂ) :
    (exp (n * w) - exp (-(n * w))).re = 2 * Real.sinh (n * w.re) * Real.cos (n * w.im) := by
  rw [sub_re, exp_re, exp_re]
  simp only [mul_re, natCast_re, natCast_im, zero_mul, sub_zero, mul_im, zero_add, neg_re, neg_im]
  rw [Real.cos_neg, Real.sinh_eq]
  ring

theorem outside_max (F : ℂ → ℂ) (hF : Differentiable ℂ F) (n N : ℕ) (sig a lam τ : ℝ) (hτ : 0 < τ)
    (h0 : ∀ θ : ℝ, ‖F (exp (θ * I))‖ ≤ Real.exp (N * a))
    (h1 : ∀ θ : ℝ, ‖F (exp (τ + θ * I))‖ * Real.exp (N * sig * (2 * Real.sinh (n * τ) * Real.cos (n * θ)) / τ)
        ≤ Real.exp (N * (a + lam)))
    (w : ℂ) (hw0 : 0 ≤ w.re) (hwτ : w.re ≤ τ) :
    ‖F (exp w)‖ * Real.exp (N * sig * (exp (n * w) - exp (-(n * w))).re / τ)
      ≤ Real.exp (N * a + N * lam * w.re / τ) := by
  -- H(w) = F(e^w) · exp(N sig (e^{nw} - e^{-nw})/τ - N a - N lam w/τ)
  set H : ℂ → ℂ := fun w => F (exp w) *
      exp ((N * sig : ℂ) * (exp (n * w) - exp (-(n * w))) / τ - (N * a : ℂ) - (N * lam : ℂ) * w / τ) with hHdef
  have hnorm : ∀ w : ℂ, ‖H w‖ = ‖F (exp w)‖ *
      Real.exp (N * sig * (exp (n * w) - exp (-(n * w))).re / τ - N * a - N * lam * w.re / τ) := by
    intro w
    simp only [hHdef, norm_mul, norm_exp]
    congr 2
    simp only [sub_re, div_re, mul_re, ofReal_re, ofReal_im, natCast_re, natCast_im]
    simp [normSq_ofReal]
    field_simp
  have hHd : Differentiable ℂ H := by
    apply Differentiable.mul (hF.comp differentiable_exp)
    apply Differentiable.cexp
    fun_prop
  have hper : ∀ w, ‖H (w + 2 * Real.pi * I)‖ = ‖H w‖ := by
    intro w
    rw [hnorm, hnorm]
    have e1 : exp (w + 2 * Real.pi * I) = exp w := by rw [exp_add, exp_two_pi_mul_I, mul_one]
    have e2 : exp (n * (w + 2 * Real.pi * I)) = exp (n * w) := by
      rw [mul_add, exp_add]
      have : exp (n * (2 * Real.pi * I)) = 1 := by
        rw [show (n : ℂ) * (2 * Real.pi * I) = n * (2 * Real.pi * I) from rfl]
        exact exp_nat_mul_two_pi_mul_I n
      rw [this, mul_one]
    have e3 : exp (-(n * (w + 2 * Real.pi * I))) = exp (-(n * w)) := by
      rw [mul_add, neg_add, exp_add]
      have : exp (-(n * (2 * Real.pi * I))) = 1 := by
        rw [exp_neg, exp_nat_mul_two_pi_mul_I n, inv_one]
      rw [this, mul_one]
    rw [e1, e2, e3]
    simp
  -- edges
  have hedge0 : ∀ v : ℂ, v.re = 0 → ‖H v‖ ≤ 1 := by
    intro v hv
    rw [hnorm, re_sinh_term, hv]
    simp only [mul_zero, Real.sinh_zero, zero_mul, mul_zero, zero_div, sub_zero]
    have hv' : v = (v.im : ℂ) * I := by
      apply Complex.ext <;> simp [hv]
    rw [hv'] at *
    have := h0 v.im
    calc ‖F (exp (↑v.im * I))‖ * Real.exp (0 - N * a) = ‖F (exp (↑v.im * I))‖ * Real.exp (-(N * a)) := by ring_nf
      _ ≤ Real.exp (N * a) * Real.exp (-(N * a)) :=
          mul_le_mul_of_nonneg_right this (Real.exp_pos _).le
      _ = 1 := by rw [← Real.exp_add]; simp
  have hedgeτ : ∀ v : ℂ, v.re = τ → ‖H v‖ ≤ 1 := by
    intro v hv
    rw [hnorm, re_sinh_term, hv]
    have hv' : v = (τ : ℂ) + (v.im : ℂ) * I := by
      apply Complex.ext <;> simp [hv]
    have := h1 v.im
    rw [← hv'] at this
    have hsplit : Real.exp (N * sig * (2 * Real.sinh (n * τ) * Real.cos (n * v.im)) / τ - N * a - N * lam * τ / τ)
        = Real.exp (N * sig * (2 * Real.sinh (n * τ) * Real.cos (n * v.im)) / τ) * Real.exp (-(N * (a + lam))) := by
      rw [← Real.exp_add]; congr 1; field_simp; ring
    rw [hsplit, ← mul_assoc]
    calc ‖F (exp v)‖ * Real.exp (N * sig * (2 * Real.sinh (n * τ) * Real.cos (n * v.im)) / τ) *
          Real.exp (-(N * (a + lam))) ≤ Real.exp (N * (a + lam)) * Real.exp (-(N * (a + lam))) :=
          mul_le_mul_of_nonneg_right this (Real.exp_pos _).le
      _ = 1 := by rw [← Real.exp_add]; simp
  have hb := strip_bound H 0 τ hτ hHd hper hedge0 hedgeτ w hw0 hwτ
  rw [hnorm] at hb
  have hsplit2 : Real.exp (N * sig * (exp (n * w) - exp (-(n * w))).re / τ - N * a - N * lam * w.re / τ)
      = Real.exp (N * sig * (exp (n * w) - exp (-(n * w))).re / τ) * Real.exp (-(N * a + N * lam * w.re / τ)) := by
    rw [← Real.exp_add]; congr 1; ring
  rw [hsplit2, ← mul_assoc] at hb
  have hpos := Real.exp_pos (N * a + N * lam * w.re / τ)
  have := mul_le_mul_of_nonneg_right hb hpos.le
  rwa [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one, one_mul] at this

end BoydF345A.CertOutside
