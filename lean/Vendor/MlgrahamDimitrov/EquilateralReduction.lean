-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/EquilateralReduction.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Hedgehog
import Vendor.MlgrahamDimitrov.InvertedComplement

/-!
# A hedgehog is contained in the equilateral star of its own directions

Every spike `bⱼ` lies on the segment to `R·e^{iθ}` where `θ = arg bⱼ` is one of the `N` distinct
spike directions. So **a hedgehog with spikes of length at most `R` is contained in the equilateral
star of arm `R` in those directions** — a containment of sets, with no capacity theory in it at all.

That containment is the whole content of this file; what happens to the star afterwards is
`StarContainment`'s business.
-/

open Set Metric Complex Finset
open scoped Topology

namespace LeanEval.EquilateralReduction

open LeanEval.Hedgehog LeanEval.InvertedComplement

/-- The equilateral star of unit arms in the prescribed directions. -/
noncomputable def unitStar {N : ℕ} (θ : Fin N → ℝ) : Fin N → ℂ :=
  fun k => Complex.exp ((θ k : ℂ) * Complex.I)

theorem norm_unitStar {N : ℕ} (θ : Fin N → ℝ) (k : Fin N) : ‖unitStar θ k‖ = 1 := by
  rw [unitStar, Complex.norm_exp_ofReal_mul_I]

theorem unitStar_ne_zero {N : ℕ} (θ : Fin N → ℝ) (k : Fin N) : unitStar θ k ≠ 0 := by
  intro h
  have := norm_unitStar θ k
  rw [h, norm_zero] at this
  norm_num at this

/-- Each spike lies inside the star of arm `R` in its own direction. -/
theorem hedgehog_subset_star {ι : Type} [Fintype ι] [Nonempty ι] {b : ι → ℂ} {R : ℝ} (hR : 0 < R)
    (hbb : ∀ j, ‖b j‖ ≤ R) {N : ℕ} {θ : Fin N → ℝ}
    (hθ : ∀ j : ι, ∃ k : Fin N, θ k = (b j).arg) :
    hedgehog b ⊆ hedgehog (fun k => (R : ℂ) * unitStar θ k) := by
  intro z hz
  obtain ⟨j, hj⟩ := mem_hedgehog.mp hz
  obtain ⟨k, hk⟩ := hθ j
  rw [segment_eq_image] at hj
  obtain ⟨t, ht, hval⟩ := hj
  set r : ℝ := ‖b j‖ with hr
  have hbj : b j = (r : ℂ) * unitStar θ k := by
    rw [unitStar, hk, hr]
    exact (Complex.norm_mul_exp_arg_mul_I (b j)).symm
  have hr0 : 0 ≤ r := by rw [hr]; exact norm_nonneg _
  have hrR : r ≤ R := by rw [hr]; exact hbb j
  refine mem_hedgehog.mpr ⟨k, ?_⟩
  rw [segment_eq_image]
  refine ⟨t * (r / R), ⟨mul_nonneg ht.1 (by positivity), ?_⟩, ?_⟩
  · have h1 : r / R ≤ 1 := by
      rw [div_le_one hR]
      exact hrR
    nlinarith [ht.1, ht.2, hr0, h1]
  · simp only [smul_zero, zero_add, Complex.real_smul] at hval ⊢
    rw [← hval, hbj]
    have hRne : ((R : ℝ) : ℂ) ≠ 0 := by exact_mod_cast ne_of_gt hR
    push_cast
    field_simp

/-! ### The reduction -/

theorem preconnected_invCompl {ι : Type*} (b : ι → ℂ) : IsPreconnected (invCompl b) :=
  (isSimplyConnected_invCompl (b := b)).isPathConnected.isConnected.isPreconnected

end LeanEval.EquilateralReduction
