-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/Descent.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# The descent step

Dimitrov's proof of the house bound is an induction on the degree. When `P₂ = ∏(X − αᵢ²)` is
*reducible*, the minimal polynomial `Q` of `α²` has degree `n/2` with root set `{αᵢ²}`, and the
theorem for `Q` yields it for `P`. The arithmetic that makes the descent close is

  `house (α²) = (house α)²`,

so a bound `house (α²) ≥ 2^{1/(4·(n/2))} = 2^{1/(2n)}` gives `house α ≥ 2^{1/(4n)}` — exactly the
statement at degree `n`.

Mathlib has only the inequality `house_pow_le`. The equality is what the descent needs, and it is
what this file supplies.
-/

open Finset NumberField

namespace LeanEval.Descent

variable {K : Type*} [Field K] [NumberField K]

/-- **The house is multiplicative on powers.** Mathlib's `house_pow_le` gives only `≤`; the descent
needs equality, which holds because `x ↦ x^k` is monotone and commutes with a finite `sup'`. -/
theorem house_pow (α : K) (k : ℕ) : house (α ^ k) = house α ^ k := by
  have hmono : Monotone (fun x : NNReal => x ^ k) := fun a b h => pow_le_pow_left' h k
  rw [house_eq_sup', house_eq_sup']
  have h1 : (fun φ : K →+* ℂ => ‖φ (α ^ k)‖₊)
      = (fun x : NNReal => x ^ k) ∘ (fun φ : K →+* ℂ => ‖φ α‖₊) := by
    funext φ
    simp [map_pow, nnnorm_pow]
  rw [h1, ← Finset.apply_sup'_eq_sup'_comp _ _ (fun x y => hmono.map_max)]
  push_cast
  rfl

/-- The descent inequality: a house bound at the squared element transfers to the element. -/
theorem le_house_of_le_house_sq {α : K} {c : ℝ} (hc : 0 ≤ c)
    (h : c ^ 2 ≤ house (α ^ 2)) : c ≤ house α := by
  rw [house_pow] at h
  exact le_of_pow_le_pow_left₀ two_ne_zero (house_nonneg α) h

/-- The form the induction uses: from `2 ^ (1 / (2n)) ≤ house (α²)` conclude
`2 ^ (1 / (4n)) ≤ house α`. -/
theorem rpow_le_house_of_sq {α : K} {n : ℝ} (hn : 0 < n)
    (h : (2 : ℝ) ^ (1 / (2 * n)) ≤ house (α ^ 2)) :
    (2 : ℝ) ^ (1 / (4 * n)) ≤ house α := by
  refine le_house_of_le_house_sq (Real.rpow_nonneg (by norm_num) _) ?_
  rw [← Real.rpow_natCast ((2 : ℝ) ^ (1 / (4 * n))) 2, ← Real.rpow_mul (by norm_num)]
  refine le_trans (le_of_eq ?_) h
  congr 1
  push_cast
  field_simp
  ring

end LeanEval.Descent
