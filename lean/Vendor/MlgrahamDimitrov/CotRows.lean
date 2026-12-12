-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/CotRows.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.CotIndep

/-!
# The independence, in cotangent form

`CotIndep` is stated for the circle variable. This file states it for the angles themselves, which
is the shape the first-order condition at a max-min configuration produces:

```
Σ_k λ_k · cot ((θ_k − ψ_j) / 2) = 0   for every position ψ_j
```

forces `λ = 0`, as soon as there are strictly fewer tips `θ_k` than positions `ψ_j`.

The bridge is the pair of half-angle factorisations

```
e^{iθ} + e^{iψ} = 2 cos((θ−ψ)/2) · e^{i(θ+ψ)/2},
e^{iθ} − e^{iψ} = 2i sin((θ−ψ)/2) · e^{i(θ+ψ)/2},
```

which also supply, for free, the fact that two angles give the same point of the circle exactly when
the half-angle sine vanishes.
-/

open Complex

namespace LeanEval.CotRows

/-- `e^{iB} − e^{−iB} = 2i sin B`. -/
lemma exp_sub_exp_neg (B : ℂ) : exp (B * I) - exp (-B * I) = 2 * I * Complex.sin B := by
  rw [Complex.exp_mul_I, Complex.exp_mul_I, Complex.cos_neg, Complex.sin_neg]
  ring

/-- `e^{iB} + e^{−iB} = 2 cos B`. -/
lemma exp_add_exp_neg (B : ℂ) : exp (B * I) + exp (-B * I) = 2 * Complex.cos B := by
  rw [Complex.exp_mul_I, Complex.exp_mul_I, Complex.cos_neg, Complex.sin_neg]
  ring

private lemma split (θ ψ : ℝ) :
    ((θ : ℂ)) = (((θ + ψ) / 2 : ℝ) : ℂ) + (((θ - ψ) / 2 : ℝ) : ℂ) ∧
    ((ψ : ℂ)) = (((θ + ψ) / 2 : ℝ) : ℂ) + -(((θ - ψ) / 2 : ℝ) : ℂ) := by
  constructor <;> (push_cast; ring)

/-- Half-angle factorisation of a difference of two points of the circle. -/
lemma exp_sub_exp (θ ψ : ℝ) :
    exp (θ * I) - exp (ψ * I)
      = 2 * I * Complex.sin (((θ - ψ) / 2 : ℝ)) * exp ((((θ + ψ) / 2 : ℝ)) * I) := by
  obtain ⟨h1, h2⟩ := split θ ψ
  rw [h1, h2, add_mul, add_mul, Complex.exp_add, Complex.exp_add, ← mul_sub,
    exp_sub_exp_neg]
  ring

/-- Half-angle factorisation of a sum of two points of the circle. -/
lemma exp_add_exp (θ ψ : ℝ) :
    exp (θ * I) + exp (ψ * I)
      = 2 * Complex.cos (((θ - ψ) / 2 : ℝ)) * exp ((((θ + ψ) / 2 : ℝ)) * I) := by
  obtain ⟨h1, h2⟩ := split θ ψ
  rw [h1, h2, add_mul, add_mul, Complex.exp_add, Complex.exp_add, ← mul_add,
    exp_add_exp_neg]
  ring

/-- Two angles name the same point of the circle exactly when the half-angle sine vanishes. -/
lemma exp_ne_exp_iff (θ ψ : ℝ) :
    exp (θ * I) ≠ exp (ψ * I) ↔ Real.sin ((θ - ψ) / 2) ≠ 0 := by
  have hE : Complex.exp ((((θ + ψ) / 2 : ℝ) : ℂ) * I) ≠ 0 := Complex.exp_ne_zero _
  have key : exp (θ * I) - exp (ψ * I) = 0 ↔ Real.sin ((θ - ψ) / 2) = 0 := by
    rw [exp_sub_exp]
    rw [show (Complex.sin (((θ - ψ) / 2 : ℝ) : ℂ)) = ((Real.sin ((θ - ψ) / 2) : ℝ) : ℂ) from
      (Complex.ofReal_sin _).symm]
    simp only [mul_eq_zero, hE, or_false, Complex.I_ne_zero, false_or,
      OfNat.ofNat_ne_zero, mul_eq_zero]
    exact Complex.ofReal_eq_zero
  simpa [sub_eq_zero] using not_congr key

/-- **The cotangent form of the independence.**

Fewer tips than positions, and a vanishing cotangent combination at every position, force the
combination to be trivial. -/
theorem eq_zero_of_sum_cot {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}
    (θ : ι → ℝ) (ψ : Fin n → ℝ)
    (hθ : Function.Injective fun k => exp ((θ k : ℂ) * I))
    (hψ : Function.Injective fun j => exp ((ψ j : ℂ) * I))
    (hne : ∀ k j, Real.sin ((θ k - ψ j) / 2) ≠ 0)
    (hcard : Fintype.card ι < n)
    (lam : ι → ℝ)
    (h : ∀ j, ∑ k, lam k * (Real.cos ((θ k - ψ j) / 2) / Real.sin ((θ k - ψ j) / 2)) = 0) :
    ∀ k, lam k = 0 := by
  set ω : ι → ℂ := fun k => exp ((θ k : ℂ) * I) with hω
  set w : Fin n → ℂ := fun j => exp ((ψ j : ℂ) * I) with hw
  have key : ∀ k, (lam k : ℂ) = 0 := by
    refine CotIndep.eq_zero_of_forall_eval ω (fun k => (lam k : ℂ)) hθ
      (fun k => Complex.exp_ne_zero _) w hψ hcard fun j => ?_
    -- Each summand carries the same product; what is left is the cotangent sum.
    have ratio : ∀ k, ω k + w j
        = (ω k - w j) * (((Real.cos ((θ k - ψ j) / 2) : ℝ) : ℂ) /
            (I * ((Real.sin ((θ k - ψ j) / 2) : ℝ) : ℂ))) := by
      intro k
      have hs : ((Real.sin ((θ k - ψ j) / 2) : ℝ) : ℂ) ≠ 0 := by
        exact_mod_cast hne k j
      have h1 := exp_add_exp (θ k) (ψ j)
      have h2 := exp_sub_exp (θ k) (ψ j)
      rw [← Complex.ofReal_sin] at h2
      rw [← Complex.ofReal_cos] at h1
      rw [hω, hw]
      simp only []
      rw [h1, h2]
      field_simp
    have step : ∀ k ∈ (Finset.univ : Finset ι),
        (lam k : ℂ) * (ω k + w j) * ∏ m ∈ Finset.univ.erase k, (ω m - w j)
          = (∏ m, (ω m - w j)) *
              ((lam k : ℂ) * (((Real.cos ((θ k - ψ j) / 2) : ℝ) : ℂ) /
                (I * ((Real.sin ((θ k - ψ j) / 2) : ℝ) : ℂ)))) := by
      intro k _
      rw [ratio k, ← Finset.mul_prod_erase _ (fun m => ω m - w j) (Finset.mem_univ k)]
      ring
    rw [Finset.sum_congr rfl step, ← Finset.mul_sum]
    have hzero : ∑ k, (lam k : ℂ) * (((Real.cos ((θ k - ψ j) / 2) : ℝ) : ℂ) /
        (I * ((Real.sin ((θ k - ψ j) / 2) : ℝ) : ℂ))) = 0 := by
      have : ∑ k, (lam k : ℂ) * (((Real.cos ((θ k - ψ j) / 2) : ℝ) : ℂ) /
          (I * ((Real.sin ((θ k - ψ j) / 2) : ℝ) : ℂ)))
          = (1 / I) * ∑ k, ((lam k * (Real.cos ((θ k - ψ j) / 2) /
              Real.sin ((θ k - ψ j) / 2)) : ℝ) : ℂ) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun k _ => ?_
        push_cast
        field_simp
      rw [this, ← Complex.ofReal_sum, h j]
      simp
    rw [hzero, mul_zero]
  intro k
  exact_mod_cast key k

end LeanEval.CotRows
