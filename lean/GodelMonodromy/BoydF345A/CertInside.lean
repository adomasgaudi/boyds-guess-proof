/-
Lean agent A (AI-written, 12 Dec 2026, unrefereed).
(ii) inside step of the certificate lemma (BOYD-F.md Lemma 5 (ii); BOYD-REFEREE-F.md section 3 (ii)), strip form
w = log z, -ℓ ≤ Re w ≤ 0 (ℓ = log(1/r2)):  N·W = log‖F‖;  if  W ≤ w0 on |z| = 1  (C0)  and
W(r2 e^{iθ}) ≤ w0 + w1 Lam  (C2)  with  w1 ≤ 0,  ℓ ≤ Lam, then  W(z) ≤ w0 + w1 log(1/|z|)  on the annulus.
(iii) the bookkeeping: per-root inequalities + Σ_roots W ≥ 0 (resultant hypothesis) ⟹ the certificate bound.
-/
import GodelMonodromy.BoydF345A.StripMax
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace BoydF345A.CertInside

open Complex BoydF345A.StripMax

theorem inside_max (F : ℂ → ℂ) (hF : Differentiable ℂ F) (N : ℕ) (w0 w1 ℓ Lam : ℝ) (hℓ : 0 < ℓ)
    (hw1 : w1 ≤ 0) (hLam : ℓ ≤ Lam)
    (h0 : ∀ θ : ℝ, ‖F (exp (θ * I))‖ ≤ Real.exp (N * w0))
    (h2 : ∀ θ : ℝ, ‖F (exp (-ℓ + θ * I))‖ ≤ Real.exp (N * (w0 + w1 * Lam)))
    (w : ℂ) (hw : -ℓ ≤ w.re) (hw' : w.re ≤ 0) :
    ‖F (exp w)‖ ≤ Real.exp (N * (w0 + w1 * (-w.re))) := by
  set H : ℂ → ℂ := fun w => F (exp w) * exp (-(N * w0 : ℂ) + (N * w1 : ℂ) * w) with hHdef
  have hnorm : ∀ w : ℂ, ‖H w‖ = ‖F (exp w)‖ * Real.exp (-(N * w0) + N * w1 * w.re) := by
    intro w
    simp only [hHdef, norm_mul, norm_exp]
    congr 2
    simp
  have hHd : Differentiable ℂ H := by
    apply Differentiable.mul (hF.comp differentiable_exp)
    apply Differentiable.cexp
    fun_prop
  have hper : ∀ w, ‖H (w + 2 * Real.pi * I)‖ = ‖H w‖ := by
    intro w
    rw [hnorm, hnorm]
    have e1 : exp (w + 2 * Real.pi * I) = exp w := by rw [exp_add, exp_two_pi_mul_I, mul_one]
    rw [e1]
    simp
  have hedge0 : ∀ v : ℂ, v.re = 0 → ‖H v‖ ≤ 1 := by
    intro v hv
    rw [hnorm, hv]
    have hv' : v = (v.im : ℂ) * I := by apply Complex.ext <;> simp [hv]
    rw [hv'] at *
    have := h0 v.im
    calc ‖F (exp (↑v.im * I))‖ * Real.exp (-(N * w0) + N * w1 * 0)
        = ‖F (exp (↑v.im * I))‖ * Real.exp (-(N * w0)) := by ring_nf
      _ ≤ Real.exp (N * w0) * Real.exp (-(N * w0)) := mul_le_mul_of_nonneg_right this (Real.exp_pos _).le
      _ = 1 := by rw [← Real.exp_add]; simp
  have hedgeℓ : ∀ v : ℂ, v.re = -ℓ → ‖H v‖ ≤ 1 := by
    intro v hv
    rw [hnorm, hv]
    have hv' : v = -(ℓ : ℂ) + (v.im : ℂ) * I := by apply Complex.ext <;> simp [hv]
    have := h2 v.im
    rw [← hv'] at this
    have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
    have hle : Real.exp (N * (w0 + w1 * Lam)) * Real.exp (-(N * w0) + N * w1 * -ℓ) ≤ 1 := by
      rw [← Real.exp_add]
      apply Real.exp_le_one_iff.mpr
      have : N * w1 * (Lam - ℓ) ≤ 0 := by
        apply mul_nonpos_of_nonpos_of_nonneg
        · exact mul_nonpos_of_nonneg_of_nonpos hN hw1
        · linarith
      nlinarith
    calc ‖F (exp v)‖ * Real.exp (-(N * w0) + N * w1 * -ℓ)
        ≤ Real.exp (N * (w0 + w1 * Lam)) * Real.exp (-(N * w0) + N * w1 * -ℓ) :=
          mul_le_mul_of_nonneg_right this (Real.exp_pos _).le
      _ ≤ 1 := hle
  have hb := strip_bound H (-ℓ) 0 (by linarith) hHd hper hedgeℓ hedge0 w hw hw'
  rw [hnorm] at hb
  have hpos := Real.exp_pos (N * (w0 + w1 * (-w.re)))
  have := mul_le_mul_of_nonneg_right hb hpos.le
  rw [mul_assoc, ← Real.exp_add, one_mul] at this
  have e : -(↑N * w0) + ↑N * w1 * w.re + ↑N * (w0 + w1 * -w.re) = 0 := by ring
  rwa [e, Real.exp_zero, mul_one] at this

/-- (iii) bookkeeping.  Outside roots j ∈ Out with t_j ∈ (0, τ], inside roots i ∈ In with u_i:
per-root bounds, Σ t_j = x = Σ u_i, and Σ over ALL roots of W ≥ 0 (each Res(P, Φ_q) is a nonzero integer)
give  sig O_n ≤ lam x + τ (a (#Out) + (#In) w0 + w1 x). -/
theorem cert_sum {ι κ : Type*} (Out : Finset ι) (In : Finset κ) (τ a lam w0 w1 x : ℝ)
    (O t Wout : ι → ℝ) (u Win : κ → ℝ)
    (hout : ∀ j ∈ Out, O j ≤ τ * a + lam * t j - τ * Wout j)
    (hin : ∀ i ∈ In, Win i ≤ w0 + w1 * u i)
    (hx_out : ∑ j ∈ Out, t j = x) (hx_in : ∑ i ∈ In, u i = x)
    (hres : 0 ≤ ∑ j ∈ Out, Wout j + ∑ i ∈ In, Win i) (hτ : 0 ≤ τ) :
    ∑ j ∈ Out, O j ≤ lam * x + τ * (a * Out.card + In.card * w0 + w1 * x) := by
  have h1 : ∑ j ∈ Out, O j ≤ ∑ j ∈ Out, (τ * a + lam * t j - τ * Wout j) := Finset.sum_le_sum hout
  have h2 : ∑ i ∈ In, Win i ≤ ∑ i ∈ In, (w0 + w1 * u i) := Finset.sum_le_sum hin
  have e1 : ∑ j ∈ Out, (τ * a + lam * t j - τ * Wout j)
      = τ * a * Out.card + lam * (∑ j ∈ Out, t j) - τ * (∑ j ∈ Out, Wout j) := by
    rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.mul_sum,
      ← Finset.mul_sum]; ring
  have e2 : ∑ i ∈ In, (w0 + w1 * u i) = In.card * w0 + w1 * (∑ i ∈ In, u i) := by
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, ← Finset.mul_sum]
  rw [e1, hx_out] at h1
  rw [e2, hx_in] at h2
  have k1 : τ * (-(∑ j ∈ Out, Wout j)) ≤ τ * (∑ i ∈ In, Win i) := mul_le_mul_of_nonneg_left (by linarith) hτ
  have k2 : τ * (∑ i ∈ In, Win i) ≤ τ * (In.card * w0 + w1 * x) := mul_le_mul_of_nonneg_left h2 hτ
  nlinarith

end BoydF345A.CertInside
