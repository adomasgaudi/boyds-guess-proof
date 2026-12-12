-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/LogPotential.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.Equalize

/-!
# The logarithmic potential of a weighted configuration, and its gradient

For weights `p` and positions `x` on the circle, the arm functional is a maximum of

```
pot p x t = Σ_j p_j · log ‖e^{it} − e^{i x_j}‖ = Σ_j p_j · log (2 sin((t − x_j)/2))
```

over `t` in an arc — the logarithm of `∏_j |z − z_j|^{p_j}`. Since `Real.log` is even, the second
form needs no absolute value.

What the equalisation argument consumes is the **gradient in the positions**, with `t` held fixed:

```
∂ pot / ∂x_j = − (p_j / 2) · cot((t − x_j)/2),
```

which is exactly `Equalize.row`. Holding `t` fixed is legitimate — the joint max-min over positions
*and* tips is attained with the tips at their argmaxes — and it is what removes any need for an
envelope theorem.
-/

open Complex Real

namespace LeanEval.LogPotential

/-- The chord length in half-angle form. -/
lemma norm_exp_sub_exp (t x : ℝ) :
    ‖Complex.exp ((t : ℂ) * I) - Complex.exp ((x : ℂ) * I)‖ = |2 * Real.sin ((t - x) / 2)| := by
  rw [CotRows.exp_sub_exp]
  have h1 : ‖Complex.exp ((((t + x) / 2 : ℝ) : ℂ) * I)‖ = 1 := by
    simp [Complex.norm_exp]
  have h2 : ‖Complex.sin ((((t - x) / 2 : ℝ)) : ℂ)‖ = |Real.sin ((t - x) / 2)| := by
    rw [← Complex.ofReal_sin, Complex.norm_real, Real.norm_eq_abs]
  rw [norm_mul, norm_mul, norm_mul, h1, h2]
  simp [abs_mul]

/-- The logarithmic potential. -/
noncomputable def pot {n : ℕ} (p x : Fin n → ℝ) (t : ℝ) : ℝ :=
  ∑ j, p j * Real.log (2 * Real.sin ((t - x j) / 2))

/-- The potential is the logarithm of the weighted product of distances. -/
lemma pot_eq {n : ℕ} (p x : Fin n → ℝ) (t : ℝ) :
    pot p x t = ∑ j, p j * Real.log ‖Complex.exp ((t : ℂ) * I) - Complex.exp ((x j : ℂ) * I)‖ := by
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [norm_exp_sub_exp, Real.log_abs]

/-- One coordinate of the gradient. -/
lemma hasDerivAt_term {t c : ℝ} (h : Real.sin ((t - c) / 2) ≠ 0) :
    HasDerivAt (fun y : ℝ => Real.log (2 * Real.sin ((t - y) / 2)))
      (-(1 / 2) * (Real.cos ((t - c) / 2) / Real.sin ((t - c) / 2))) c := by
  have hs : HasDerivAt (fun y : ℝ => 2 * Real.sin ((t - y) / 2))
      (2 * (Real.cos ((t - c) / 2) * (-1 / 2))) c := by
    have h1 : HasDerivAt (fun y : ℝ => (t - y) / 2) (-1 / 2) c := by
      have h0 := (((hasDerivAt_id c).const_sub t).div_const 2)
      simpa using h0
    exact ((Real.hasDerivAt_sin _).comp c h1).const_mul 2
  have hne : 2 * Real.sin ((t - c) / 2) ≠ 0 := by
    simpa using h
  have := hs.log hne
  convert this using 1
  field_simp

/-- **The gradient of the potential in the positions** is the cotangent row. -/
theorem hasFDerivAt_pot {n : ℕ} (p : Fin n → ℝ) (t : ℝ) (x : Fin n → ℝ)
    (h : ∀ j, Real.sin ((t - x j) / 2) ≠ 0) :
    HasFDerivAt (fun y : Fin n → ℝ => pot p y t)
      (∑ j, (Equalize.row p t x j) •
        (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ)) x := by
  have key : ∀ j : Fin n, HasFDerivAt (fun y : Fin n → ℝ => p j * Real.log (2 * Real.sin ((t - y j) / 2)))
      ((Equalize.row p t x j) •
        (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ)) x := by
    intro j
    have h1 : HasFDerivAt (fun y : Fin n → ℝ => Real.log (2 * Real.sin ((t - y j) / 2)))
        ((-(1 / 2) * (Real.cos ((t - x j) / 2) / Real.sin ((t - x j) / 2))) •
          (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ)) x := by
      have hproj : HasFDerivAt (fun y : Fin n → ℝ => y j)
          (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ) x := by
        exact (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ).hasFDerivAt
      exact (hasDerivAt_term (h j)).comp_hasFDerivAt x hproj
    have h3 := h1.const_mul (p j)
    have hcoef : p j • ((-(1 / 2) * (Real.cos ((t - x j) / 2) / Real.sin ((t - x j) / 2))) •
        (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ))
        = (Equalize.row p t x j) • (ContinuousLinearMap.proj j : (Fin n → ℝ) →L[ℝ] ℝ) := by
      rw [smul_smul]
      congr 1
      simp only [Equalize.row]
      ring
    rw [← hcoef]
    simpa using h3
  have hsum := HasFDerivAt.sum (fun j (_ : j ∈ Finset.univ) => key j)
  have heq : (∑ j, fun y : Fin n → ℝ => p j * Real.log (2 * Real.sin ((t - y j) / 2)))
      = fun y : Fin n → ℝ => pot p y t := by
    funext y
    simp [pot, Finset.sum_apply]
  rwa [heq] at hsum

end LeanEval.LogPotential
