-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/BoundaryLink.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.CircleProduct
import Vendor.MlgrahamDimitrov.CircleBoundary
import Vendor.MlgrahamDimitrov.TruncProfile

/-!
# The boundary value, as the elementary data

fedja's estimate is about `bMod` and `bArg`; the mean value is about the analytic `liftC`. On the
unit circle they are the same function:

  `liftC zs p (e^{iθ}) = bMod φ p θ · e^{i·bArg φ p θ}` ,   `zⱼ = e^{iφⱼ}` .

Away from the antipodes this is `lift_boundary`; at an antipode both sides vanish — the left because
a factor of the product is zero, the right because `bMod` is.
-/

open Complex Real

namespace LeanEval.BoundaryLink

open LeanEval.CircleProduct LeanEval.CircleBoundary

variable {n : ℕ} {zs : Fin n → ℂ} {φ p : Fin n → ℝ}

theorem quotient_exp (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I)) (θ : ℝ) (j : Fin n) :
    Complex.exp ((θ : ℂ) * Complex.I) / zs j
      = Complex.exp (((θ - φ j : ℝ) : ℂ) * Complex.I) := by
  rw [hzs j, ← Complex.exp_sub]
  congr 1
  push_cast
  ring

/-- A factor vanishes exactly at an antipode. -/
theorem root_iff (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I)) (θ : ℝ) (j : Fin n) :
    zs j + Complex.exp ((θ : ℂ) * Complex.I) = 0 ↔ Real.cos (red (θ - φ j) / 2) = 0 := by
  have hzj : zs j ≠ 0 := by rw [hzs j]; exact Complex.exp_ne_zero _
  constructor
  · intro h
    have hq : Complex.exp ((θ : ℂ) * Complex.I) / zs j = -1 := by
      field_simp
      linear_combination h
    rw [quotient_exp hzs θ j] at hq
    have hnorm : ‖(1 : ℂ) + Complex.exp (((θ - φ j : ℝ) : ℂ) * Complex.I)‖ = 0 := by
      rw [hq]
      simp
    rw [norm_one_add_exp_boundary] at hnorm
    have : |Real.cos (red (θ - φ j) / 2)| = 0 := by linarith
    exact abs_eq_zero.mp this
  · intro h
    have hnorm : ‖(1 : ℂ) + Complex.exp (((θ - φ j : ℝ) : ℂ) * Complex.I)‖ = 0 := by
      rw [norm_one_add_exp_boundary, h, abs_zero, mul_zero]
    have hzero : (1 : ℂ) + Complex.exp (((θ - φ j : ℝ) : ℂ) * Complex.I) = 0 :=
      norm_eq_zero.mp hnorm
    have hq : Complex.exp ((θ : ℂ) * Complex.I) / zs j = -1 := by
      rw [quotient_exp hzs θ j]
      linear_combination hzero
    field_simp at hq
    linear_combination hq

/-- **The boundary value of the extension is the elementary data.** -/
theorem liftC_circle (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I))
    (hp : ∀ j, 0 < p j) (θ : ℝ) :
    liftC zs p (Complex.exp ((θ : ℂ) * Complex.I))
      = ((bMod φ p θ : ℝ) : ℂ) * Complex.exp (((bArg φ p θ : ℝ) : ℂ) * Complex.I) := by
  classical
  by_cases hcase : ∃ j, Real.cos (red (θ - φ j) / 2) = 0
  · obtain ⟨j₀, hj₀⟩ := hcase
    have hroot : ∃ j, zs j + Complex.exp ((θ : ℂ) * Complex.I) = 0 :=
      ⟨j₀, (root_iff hzs θ j₀).mpr hj₀⟩
    have hbz : bMod φ p θ = 0 := by
      refine Finset.prod_eq_zero (Finset.mem_univ j₀) ?_
      have habs : |Real.cos ((θ - φ j₀) / 2)| = |Real.cos (red (θ - φ j₀) / 2)| :=
        (abs_cos_red_half _).symm
      rw [hj₀, abs_zero] at habs
      rw [habs, mul_zero]
      exact Real.zero_rpow (ne_of_gt (hp j₀))
    rw [liftC, if_pos hroot, hbz]
    simp
  · push_neg at hcase
    have hpos : ∀ j, 0 < Real.cos (red (θ - φ j) / 2) := by
      intro j
      have hmem := red_mem (θ - φ j)
      rcases eq_or_lt_of_le hmem.2 with heq | hlt
      · exact absurd (by rw [heq]; simp) (hcase j)
      · exact LeanEval.BoundaryProfile.cos_half_pos ⟨hmem.1, hlt⟩
    have hnoroot : ¬ ∃ j, zs j + Complex.exp ((θ : ℂ) * Complex.I) = 0 := by
      rintro ⟨j, hj⟩
      exact hcase j ((root_iff hzs θ j).mp hj)
    rw [liftC, if_neg hnoroot]
    rw [show lift zs p (Complex.exp ((θ : ℂ) * Complex.I))
        = Complex.exp (∑ j, (p j : ℂ)
            * Complex.log (1 + Complex.exp ((θ : ℂ) * Complex.I) / zs j)) from rfl]
    rw [Finset.sum_congr rfl fun j _ => by rw [quotient_exp hzs θ j]]
    exact lift_boundary φ p hpos

/-! ### Collision

`total_bound` gives `0 ≤ ∫` over one turn from any base point; the mean value gives the value of the
same integral as `2π·log‖2 − a‖`. Periodicity moves the base point, `liftC_circle` identifies the
integrands, and the two meet.
-/

theorem periodic_gInt (φ p : Fin n → ℝ) (κ : ℝ) :
    Function.Periodic (LeanEval.TruncProfile.gInt φ p κ) (2 * π) := by
  intro θ
  rw [LeanEval.TruncProfile.gInt, LeanEval.TruncProfile.gInt,
    (periodic_bMod φ p) θ, (periodic_bArg φ p) θ]

/-- **The collision.** -/
theorem log_norm_nonneg (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I))
    (hp : ∀ j, 0 < p j) {κ : ℝ}
    (hne : ∀ z ∈ Metric.closedBall (0 : ℂ) 1, (2 : ℂ) - (κ : ℂ) * liftC zs p z ≠ 0)
    {τ₀ : ℝ} (htotal : 0 ≤ ∫ θ in τ₀..(τ₀ + 2 * π), LeanEval.TruncProfile.gInt φ p κ θ) :
    0 ≤ Real.log ‖(2 : ℂ) - (κ : ℂ)‖ := by
  have hpi : (0 : ℝ) < π := Real.pi_pos
  -- move the base point
  have hshift : (∫ θ in τ₀..(τ₀ + 2 * π), LeanEval.TruncProfile.gInt φ p κ θ)
      = ∫ θ in (0 : ℝ)..(0 + 2 * π), LeanEval.TruncProfile.gInt φ p κ θ :=
    (periodic_gInt φ p κ).intervalIntegral_add_eq τ₀ 0
  -- identify the integrands
  have hident : (∫ θ in (0 : ℝ)..(0 + 2 * π), LeanEval.TruncProfile.gInt φ p κ θ)
      = ∫ θ in (0 : ℝ)..(2 * π),
          Real.log ‖(2 : ℂ) - (κ : ℂ) * liftC zs p (Complex.exp ((θ : ℂ) * Complex.I))‖ := by
    rw [zero_add]
    refine intervalIntegral.integral_congr fun θ _ => ?_
    rw [LeanEval.TruncProfile.gInt, liftC_circle hzs hp θ]
    push_cast
    ring_nf
  -- the circle average
  have hcm : ∀ θ : ℝ, circleMap 0 1 θ = Complex.exp ((θ : ℂ) * Complex.I) := by
    intro θ
    rw [circleMap]
    push_cast
    ring
  have hnorm : ∀ j, ‖zs j‖ = 1 := fun j => by
    rw [hzs j, Complex.norm_exp_ofReal_mul_I]
  have havg := circleAverage_boundary hnorm hp hne
  rw [Real.circleAverage_def] at havg
  have hint : (∫ θ in (0 : ℝ)..(2 * π),
      Real.log ‖(2 : ℂ) - (κ : ℂ) * liftC zs p (Complex.exp ((θ : ℂ) * Complex.I))‖)
      = ∫ θ in (0 : ℝ)..(2 * π),
          Real.log ‖(2 : ℂ) - (κ : ℂ) * liftC zs p (circleMap 0 1 θ)‖ := by
    refine intervalIntegral.integral_congr fun θ _ => ?_
    rw [hcm θ]
  rw [hshift, hident, hint] at htotal
  rw [smul_eq_mul] at havg
  rw [← havg]
  have hinv : (0 : ℝ) ≤ (2 * π)⁻¹ := by positivity
  exact mul_nonneg hinv htotal

/-- `gInt` is continuous: it is the log-modulus of the analytic boundary value. -/
theorem gInt_eq (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I)) (hp : ∀ j, 0 < p j)
    (κ : ℝ) : LeanEval.TruncProfile.gInt φ p κ
      = fun θ : ℝ => Real.log ‖(2 : ℂ) - (κ : ℂ)
          * liftC zs p (Complex.exp ((θ : ℂ) * Complex.I))‖ := by
  funext θ
  rw [LeanEval.TruncProfile.gInt, liftC_circle hzs hp θ]
  push_cast
  ring_nf

theorem continuous_gInt (hzs : ∀ j, zs j = Complex.exp ((φ j : ℂ) * Complex.I))
    (hp : ∀ j, 0 < p j) {κ : ℝ}
    (hne : ∀ z ∈ Metric.closedBall (0 : ℂ) 1, (2 : ℂ) - (κ : ℂ) * liftC zs p z ≠ 0) :
    Continuous (LeanEval.TruncProfile.gInt φ p κ) := by
  have hnorm : ∀ j, ‖zs j‖ = 1 := fun j => by
    rw [hzs j, Complex.norm_exp_ofReal_mul_I]
  rw [gInt_eq hzs hp κ]
  have hcirc : Continuous fun θ : ℝ => Complex.exp ((θ : ℂ) * Complex.I) := by fun_prop
  have hmaps : ∀ θ : ℝ, Complex.exp ((θ : ℂ) * Complex.I) ∈ Metric.closedBall (0 : ℂ) 1 := by
    intro θ
    simp [Metric.mem_closedBall, dist_zero_right, Complex.norm_exp_ofReal_mul_I]
  refine Continuous.log ?_ fun θ => norm_ne_zero_iff.mpr (hne _ (hmaps θ))
  refine Continuous.norm (continuous_const.sub (continuous_const.mul ?_))
  exact (continuousOn_liftC hnorm hp).comp_continuous hcirc hmaps

end LeanEval.BoundaryLink
