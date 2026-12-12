-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ArgHalving.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.SpikeCount

/-!
# The arguments halve in the descent case

When the conjugate set is closed under negation — which is exactly the descent case — the arguments
of the squares are at most **half** as many as the arguments themselves: each argument `θ` has a
partner `arg(−w)` with the same square, and the two are distinct.

That factor of two is what makes the descent close: `Descent.rpow_le_house_of_sq` needs the bound
for `α²` at exponent `1/(2m)`, i.e. the benchmark for `α²` at `m' ≤ m/2`.
-/

open Finset Complex

namespace LeanEval.ArgHalving

variable {K : Type*} [Field K] [NumberField K]

/-- The argument of `−w` differs from that of `w`. -/
theorem arg_neg_ne {w : ℂ} (hw : w ≠ 0) : (-w).arg ≠ w.arg := by
  intro heq
  have h1 : ‖-w‖ = ‖w‖ := norm_neg w
  have h2 : -w = w := by
    conv_lhs => rw [← Complex.norm_mul_exp_arg_mul_I (-w)]
    conv_rhs => rw [← Complex.norm_mul_exp_arg_mul_I w]
    rw [h1, heq]
  have : (2 : ℂ) * w = 0 := by linear_combination -h2
  rcases mul_eq_zero.mp this with h | h
  · norm_num at h
  · exact hw h

/-- **The arguments of the squares are at most half as many.** -/
theorem two_mul_card_image_arg_sq_le (α : K) (hα : α ≠ 0)
    (hneg : ∀ σ : K →+* ℂ, ∃ τ : K →+* ℂ, τ α = -(σ α)) :
    2 * (univ.image fun σ : K →+* ℂ => (σ (α ^ 2)).arg).card
      ≤ (univ.image fun σ : K →+* ℂ => (σ α).arg).card := by
  classical
  set A : Finset ℝ := univ.image fun σ : K →+* ℂ => (σ α).arg with hA
  set A' : Finset ℝ := univ.image fun σ : K →+* ℂ => (σ (α ^ 2)).arg with hA'
  set F : ℝ → ℝ := fun θ => ((Complex.exp ((θ : ℂ) * Complex.I)) ^ 2).arg with hF
  have hσne : ∀ σ : K →+* ℂ, σ α ≠ 0 := by
    intro σ
    simpa using fun h => hα ((map_eq_zero_iff σ σ.injective).mp h)
  -- `F` sends the arguments to the arguments of the squares
  have hmaps : ∀ θ ∈ A, F θ ∈ A' := by
    intro θ hθ
    obtain ⟨σ, -, rfl⟩ := Finset.mem_image.mp hθ
    refine Finset.mem_image.mpr ⟨σ, Finset.mem_univ σ, ?_⟩
    rw [map_pow]
    exact LeanEval.SpikeCount.arg_pow_eq (σ α) (hσne σ) 2
  -- every fibre has at least two elements
  have hfib : ∀ β ∈ A', 2 ≤ (A.filter fun θ => F θ = β).card := by
    intro β hβ
    obtain ⟨σ, -, hσ⟩ := Finset.mem_image.mp hβ
    obtain ⟨τ, hτ⟩ := hneg σ
    have hmem1 : (σ α).arg ∈ A.filter fun θ => F θ = β := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨σ, Finset.mem_univ σ, rfl⟩, ?_⟩
      show F ((σ α).arg) = β
      rw [← hσ, map_pow]
      exact (LeanEval.SpikeCount.arg_pow_eq (σ α) (hσne σ) 2).symm
    have hmem2 : (τ α).arg ∈ A.filter fun θ => F θ = β := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨τ, Finset.mem_univ τ, rfl⟩, ?_⟩
      have hsq : (τ α) ^ 2 = (σ α) ^ 2 := by rw [hτ]; ring
      show F ((τ α).arg) = β
      rw [← hσ, map_pow, ← hsq]
      exact (LeanEval.SpikeCount.arg_pow_eq (τ α) (hσne τ) 2).symm
    have hne : (τ α).arg ≠ (σ α).arg := by
      rw [hτ]
      exact arg_neg_ne (hσne σ)
    exact Finset.one_lt_card.mpr ⟨(σ α).arg, hmem1, (τ α).arg, hmem2, fun h => hne h.symm⟩
  exact Finset.mul_card_image_le_card_of_maps_to hmaps 2 hfib

end LeanEval.ArgHalving
