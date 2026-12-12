-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ExtProper.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.ExtImage

/-!
# The exterior map is proper: `‖F(z)‖ → ∞`

`‖F(z)‖ = ‖z‖·∏ⱼ‖zⱼ + z⁻¹‖^{pⱼ} ≥ ‖z‖·(1 − ‖z‖⁻¹)^{Σpⱼ} = ‖z‖·(1 − ‖z‖⁻¹)²`, using nothing but
the triangle inequality and `Σpⱼ = 2`. So `F` is proper on the exterior, which is what turns "the
image is open" into "the image is everything outside the boundary curve".
-/

open Set Metric Complex Filter
open scoped Topology

namespace LeanEval.ExtProper

open LeanEval.CircleProduct LeanEval.Starlike LeanEval.ExtImage

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

/-- `∏ x^{pⱼ} = x^{Σpⱼ}` for `x > 0`. -/
theorem prod_rpow_const {x : ℝ} (hx : 0 < x) (p : Fin n → ℝ) :
    (∏ j, x ^ p j) = x ^ (∑ j, p j) := by
  have hterm : ∀ j : Fin n, x ^ p j = Real.exp (Real.log x * p j) := fun j =>
    Real.rpow_def_of_pos hx _
  rw [Finset.prod_congr rfl fun j _ => hterm j, ← Real.exp_sum, Real.rpow_def_of_pos hx,
    Finset.mul_sum]

/-- **The lower bound on the modulus.** -/
theorem norm_ext_ge (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 ≤ p j) (hsum : ∑ j, p j = 2)
    {z : ℂ} (hz : 1 < ‖z‖) : ‖z‖ * (1 - ‖z‖⁻¹) ^ (2 : ℝ) ≤ ‖ext zs p z‖ := by
  have hz0 : ‖z‖ ≠ 0 := by
    intro h
    rw [h] at hz
    linarith
  have hinv : ‖z⁻¹‖ < 1 := by
    rw [norm_inv, inv_lt_one_iff₀]
    exact Or.inr hz
  have hpos : 0 < 1 - ‖z⁻¹‖ := by linarith
  have hnoroot : ∀ j, zs j + z⁻¹ ≠ 0 := by
    intro j hcon
    have : ‖z⁻¹‖ = 1 := by
      have hzeq : z⁻¹ = -zs j := by linear_combination hcon
      rw [hzeq, norm_neg, hzs j]
    linarith
  have hnormlift : ‖lift zs p z⁻¹‖ = ∏ j, ‖zs j + z⁻¹‖ ^ p j := norm_lift' hzs hnoroot
  have hfac : ∀ j, (1 - ‖z⁻¹‖) ^ p j ≤ ‖zs j + z⁻¹‖ ^ p j := by
    intro j
    refine Real.rpow_le_rpow (le_of_lt hpos) ?_ (hp j)
    have := norm_sub_norm_le (zs j) (-z⁻¹)
    rw [sub_neg_eq_add, norm_neg, hzs j] at this
    linarith
  have hprod : (1 - ‖z⁻¹‖) ^ (2 : ℝ) ≤ ∏ j, ‖zs j + z⁻¹‖ ^ p j := by
    calc (1 - ‖z⁻¹‖) ^ (2 : ℝ) = ∏ j, (1 - ‖z⁻¹‖) ^ p j := by
          rw [prod_rpow_const hpos, hsum]
      _ ≤ ∏ j, ‖zs j + z⁻¹‖ ^ p j :=
          Finset.prod_le_prod₀ (fun j _ => Real.rpow_nonneg (le_of_lt hpos) _) fun j _ => hfac j -- PORT: prod_le_prod -> prod_le_prod₀ (Mathlib rename)
  rw [Starlike.ext, norm_mul, hnormlift]
  have hprod' : (1 - ‖z‖⁻¹) ^ (2 : ℝ) ≤ ∏ j, ‖zs j + z⁻¹‖ ^ p j := by
    rwa [norm_inv] at hprod
  exact mul_le_mul_of_nonneg_left hprod' (norm_nonneg z)

/-- **Properness**: outside a large disc the modulus is large. -/
theorem norm_ext_large (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 ≤ p j) (hsum : ∑ j, p j = 2)
    {M : ℝ} (hM : 0 < M) : ∃ R : ℝ, 1 < R ∧ ∀ z : ℂ, R ≤ ‖z‖ → M < ‖ext zs p z‖ := by
  refine ⟨max 2 (4 * M + 2), ?_, fun z hz => ?_⟩
  · have : (0 : ℝ) < 4 * M + 2 := by linarith
    exact lt_of_lt_of_le (by norm_num) (le_max_left 2 (4 * M + 2))
  · have h2 : (2 : ℝ) ≤ ‖z‖ := le_trans (le_max_left _ _) hz
    have hM2 : 4 * M + 2 ≤ ‖z‖ := le_trans (le_max_right _ _) hz
    have hz1 : 1 < ‖z‖ := by linarith
    have hzpos : 0 < ‖z‖ := by linarith
    have hinv : ‖z‖⁻¹ ≤ 1 / 2 := by
      rw [inv_le_comm₀ hzpos (by norm_num)]
      linarith
    have hinvpos : 0 < ‖z‖⁻¹ := by positivity
    have hbase : (1 : ℝ) / 2 ≤ 1 - ‖z‖⁻¹ := by linarith
    have hsq : ((1 : ℝ) / 2) ^ (2 : ℝ) ≤ (1 - ‖z‖⁻¹) ^ (2 : ℝ) :=
      Real.rpow_le_rpow (by norm_num) hbase (by norm_num)
    have hval : ((1 : ℝ) / 2) ^ (2 : ℝ) = 1 / 4 := by
      rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
      norm_num
    rw [hval] at hsq
    have hge := norm_ext_ge hzs hp hsum hz1
    have hchain : ‖z‖ * (1 / 4) ≤ ‖z‖ * (1 - ‖z‖⁻¹) ^ (2 : ℝ) :=
      mul_le_mul_of_nonneg_left hsq (le_of_lt hzpos)
    have : M < ‖z‖ * (1 / 4) := by linarith
    linarith

end LeanEval.ExtProper
