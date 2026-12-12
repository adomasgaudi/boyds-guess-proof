-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/HedgehogOf.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Hedgehog
import Vendor.MlgrahamDimitrov.SpikeCount
import Vendor.MlgrahamDimitrov.Descent

/-!
# The hedgehog attached to an algebraic number

Dimitrov's argument runs on the hedgehog whose spikes reach the conjugates of `α²` and `α⁴`. This
file assembles it from the pieces built earlier and records the two facts the Archimedean estimate
consumes:

* **spike lengths** are at most `house α ^ 4`, so the normalisation `diam ≤ 1` holds as soon as
  `house α ^ 4 ≤ 1/2`;
* **spike count** is at most `2m`, `m` the number of distinct arguments — the `SpikeCount` bound,
  which is what turns Dubinin's `N`-spike estimate into the benchmark's `2^{1/(4m)}`.
-/

open Finset NumberField LeanEval.Hedgehog LeanEval.SpikeCount LeanEval.Descent

namespace LeanEval.HedgehogOf

variable {K : Type*} [Field K] [NumberField K]

/-- The spike endpoints: the conjugates of `α²` and of `α⁴`. -/
noncomputable def spikes (α : K) : (K →+* ℂ) ⊕ (K →+* ℂ) → ℂ :=
  Sum.elim (fun σ => σ (α ^ 2)) (fun σ => σ (α ^ 4))

/-- The hedgehog attached to `α`. -/
noncomputable def hedgehogOf (α : K) : Set ℂ := hedgehog (spikes α)

instance : Nonempty ((K →+* ℂ) ⊕ (K →+* ℂ)) := ⟨Sum.inl (Classical.arbitrary _)⟩

/-- Every spike is at most `house α ^ 4` long. -/
theorem norm_spikes_le (α : K) (h1 : 1 ≤ house α) (j : (K →+* ℂ) ⊕ (K →+* ℂ)) :
    ‖spikes α j‖ ≤ house α ^ 4 := by
  have h0 : (0 : ℝ) ≤ house α := house_nonneg α
  cases j with
  | inl σ =>
      have : ‖σ (α ^ 2)‖ ≤ house (α ^ 2) := norm_embedding_le_house _ σ
      rw [house_pow] at this
      exact this.trans (pow_le_pow_right₀ h1 (by norm_num))
  | inr σ =>
      have : ‖σ (α ^ 4)‖ ≤ house (α ^ 4) := norm_embedding_le_house _ σ
      rwa [house_pow] at this

/-- The hedgehog is compact, connected and contains the origin. -/
theorem isCompact_hedgehogOf (α : K) : IsCompact (hedgehogOf α) := isCompact_hedgehog _
theorem isConnected_hedgehogOf (α : K) : IsConnected (hedgehogOf α) := isConnected_hedgehog _
theorem zero_mem_hedgehogOf (α : K) : (0 : ℂ) ∈ hedgehogOf α := zero_mem_hedgehog _
theorem frontier_compl_hedgehogOf_subset (α : K) :
    frontier (hedgehogOf α)ᶜ ⊆ hedgehogOf α := frontier_compl_subset _

/-- **The normalisation the logarithmic kernel assumes**, in terms of the house. -/
theorem dist_le_one_of_mem_hedgehogOf {α : K} (h1 : 1 ≤ house α) (h2 : house α ^ 4 ≤ 1 / 2)
    {z w : ℂ} (hz : z ∈ hedgehogOf α) (hw : w ∈ hedgehogOf α) : ‖z - w‖ ≤ 1 :=
  dist_le_one_of_mem (fun j => (norm_spikes_le α h1 j).trans h2) hz hw

/-- **The `m`-refinement, on the hedgehog.** The number of distinct spike *directions* is at most
twice the number of distinct arguments of `α` — the count Dubinin's estimate is applied with. -/
theorem card_spike_directions_le (α : K) (hα : α ≠ 0) :
    (univ.image fun j : (K →+* ℂ) ⊕ (K →+* ℂ) => (spikes α j).arg).card
      ≤ 2 * (univ.image fun σ : K →+* ℂ => (σ α).arg).card := by
  classical
  refine le_trans (le_of_eq ?_) (card_spikes_le_two_mul α hα)
  congr 1
  ext θ
  simp only [Finset.mem_image, Finset.mem_union, Finset.mem_univ, true_and, spikes]
  constructor
  · rintro ⟨j, rfl⟩
    cases j with
    | inl σ => exact Or.inl ⟨σ, rfl⟩
    | inr σ => exact Or.inr ⟨σ, rfl⟩
  · rintro (⟨σ, rfl⟩ | ⟨σ, rfl⟩)
    · exact ⟨Sum.inl σ, rfl⟩
    · exact ⟨Sum.inr σ, rfl⟩

end LeanEval.HedgehogOf
