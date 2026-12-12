import Mathlib

namespace GodelMonodromy.TheoremJ

open Real Set

theorem theorem_J {N : ℕ} (w : Fin N → ℂ) (hw : ∀ j, ‖w j‖ = 1)
    (q : Fin N → ℝ) (hq : ∀ j, 0 < q j) (n : ℝ) (hsum : ∑ j, q j = 2 * n)
    (m : ℕ) (τ : ℕ → ℝ) (hτ : ∀ k < m, τ k < τ (k + 1)) (hturn : τ m = τ 0 + 2 * π)
    (hzero : ∀ k ≤ m, ∏ j, ‖Complex.exp ((τ k : ℂ) * Complex.I) - w j‖ ^ q j = 0)
    (hfree : ∀ k < m, ∀ θ ∈ Ioo (τ k) (τ (k + 1)),
      ∏ j, ‖Complex.exp ((θ : ℂ) * Complex.I) - w j‖ ^ q j ≠ 0)
    (M : ℕ → ℝ)
    (hM : ∀ k < m, ∀ θ ∈ Icc (τ k) (τ (k + 1)),
      ∏ j, ‖Complex.exp ((θ : ℂ) * Complex.I) - w j‖ ^ q j ≤ M k)
    (lam : ℝ) (hlam : ∀ k < m, M k < lam) :
    2 * π * Real.log (lam / (lam - 1))
      ≤ (1 / n) * ∑ k ∈ Finset.range m, ∫ s in (0 : ℝ)..(M k / lam), 2 / s * Real.arcsin s := by
  sorry

end GodelMonodromy.TheoremJ
