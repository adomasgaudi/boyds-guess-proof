-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/SpikeCount.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# Counting the hedgehog's spikes

The benchmark states the house bound with `m`, the number of **distinct arguments** among the
complex conjugates of `α` — a sharpening of Dimitrov's Theorem 1, which uses the degree `n`.

The refinement enters through the hedgehog. Its spikes point at the `α²` and `α⁴` conjugates, so
the number of *distinct* spikes is

  `#{arg (σ α²)} ∪ {arg (σ α⁴)} ≤ 2m`,

because each of those argument sets is the image of the `m`-element set `{arg (σ α)}` under a map:
`arg (w^k)` depends on `w` only through `arg w`, the modulus contributing a positive real factor
that `arg` ignores. That inequality is exactly what makes Dubinin's bound with `N ≤ 2m` spikes
deliver `2^{1/(4m)}`.
-/

open Finset Complex

namespace LeanEval.SpikeCount

variable {K : Type*} [Field K] [NumberField K]

/-- The argument of a power depends on the argument alone. -/
theorem arg_pow_eq (w : ℂ) (hw : w ≠ 0) (k : ℕ) :
    (w ^ k).arg = ((Complex.exp ((w.arg : ℂ) * Complex.I)) ^ k).arg := by
  have habs : w = (‖w‖ : ℂ) * Complex.exp ((w.arg : ℂ) * Complex.I) :=
    (Complex.norm_mul_exp_arg_mul_I w).symm
  have hpos : (0 : ℝ) < ‖w‖ := norm_pos_iff.mpr hw
  calc (w ^ k).arg
      = (((‖w‖ : ℂ) * Complex.exp ((w.arg : ℂ) * Complex.I)) ^ k).arg := by rw [← habs]
    _ = (((‖w‖ ^ k : ℝ) : ℂ) * (Complex.exp ((w.arg : ℂ) * Complex.I)) ^ k).arg := by
        rw [mul_pow]; push_cast; ring_nf
    _ = ((Complex.exp ((w.arg : ℂ) * Complex.I)) ^ k).arg :=
        Complex.arg_real_mul _ (pow_pos hpos k)

/-- The set of arguments of the `k`-th powers of the conjugates is no larger than the set of
arguments of the conjugates themselves. -/
theorem card_image_arg_pow_le (α : K) (hα : α ≠ 0) (k : ℕ) :
    (univ.image fun σ : K →+* ℂ => (σ (α ^ k)).arg).card
      ≤ (univ.image fun σ : K →+* ℂ => (σ α).arg).card := by
  classical
  have hfac : (univ.image fun σ : K →+* ℂ => (σ (α ^ k)).arg)
      = (univ.image fun σ : K →+* ℂ => (σ α).arg).image
          (fun θ : ℝ => ((Complex.exp ((θ : ℂ) * Complex.I)) ^ k).arg) := by
    rw [Finset.image_image]
    refine Finset.image_congr fun σ _ => ?_
    have hσ : σ α ≠ 0 := by
      simpa using fun h => hα ((map_eq_zero_iff σ σ.injective).mp h)
    rw [map_pow]
    exact arg_pow_eq (σ α) hσ k
  rw [hfac]
  exact Finset.card_image_le

/-- **At most `2m` spikes.** The hedgehog's spike directions come from the `α²` and `α⁴`
conjugates, so their number is at most twice the number of distinct arguments of `α`. -/
theorem card_spikes_le_two_mul (α : K) (hα : α ≠ 0) :
    ((univ.image fun σ : K →+* ℂ => (σ (α ^ 2)).arg)
      ∪ (univ.image fun σ : K →+* ℂ => (σ (α ^ 4)).arg)).card
      ≤ 2 * (univ.image fun σ : K →+* ℂ => (σ α).arg).card := by
  classical
  calc ((univ.image fun σ : K →+* ℂ => (σ (α ^ 2)).arg)
        ∪ (univ.image fun σ : K →+* ℂ => (σ (α ^ 4)).arg)).card
      ≤ (univ.image fun σ : K →+* ℂ => (σ (α ^ 2)).arg).card
        + (univ.image fun σ : K →+* ℂ => (σ (α ^ 4)).arg).card := Finset.card_union_le _ _
    _ ≤ (univ.image fun σ : K →+* ℂ => (σ α).arg).card
        + (univ.image fun σ : K →+* ℂ => (σ α).arg).card :=
        add_le_add (card_image_arg_pow_le α hα 2) (card_image_arg_pow_le α hα 4)
    _ = 2 * (univ.image fun σ : K →+* ℂ => (σ α).arg).card := by ring

end LeanEval.SpikeCount
