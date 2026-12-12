-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/FaberPole.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Faber

/-!
# Faber estimates away from the poles, and the rescaled map

`FaberGeneral` derives the pole condition `z·g(w) ≠ 1` from membership in the compact set, which
confines the estimate to sets whose reciprocals avoid the image of the whole disc. The Pólya
argument needs the polynomials to be small **on a level curve** as well, and a level curve sits
inside that image.

The fix is to rescale: run the Faber construction with `g_ρ(w) = g(ρw)`, whose image is only
`g(ball 0 ρ)`. Then any point whose reciprocal is `g(w'')` with `ρ < ‖w''‖` satisfies the pole
condition, so the estimate covers the compact set *and* the level curves beyond radius `ρ` at once.
The price is the constant: the conformal radius `‖G 0‖⁻¹` becomes `‖G 0‖⁻¹/ρ`, so the decay rate is
`c/(ρr)` instead of `c/r` — still below `1` when `c < 1` and `ρ, r` are close enough to `1`.
-/

open Set Metric Complex Finset
open scoped Topology

namespace LeanEval.FaberPole

open LeanEval.Faber

variable {g G : ℂ → ℂ} {r : ℝ}

/-- **The Faber estimate on any compact set avoiding the poles.** -/
theorem exists_monic_norm_le_of_pole (hs : Setup g G) {Z : Set ℂ} (hZc : IsCompact Z)
    (hZne : Z.Nonempty) (hpole : ∀ z ∈ Z, ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0)
    (hr : 0 < r) (hr1 : r < 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, ∃ q : Polynomial ℂ, q.Monic ∧ q.natDegree = n ∧
      ∀ z ∈ Z, ‖q.eval z‖ ≤ C * (‖G 0‖⁻¹ / r) ^ n := by
  classical
  have hsph : sphere (0 : ℂ) r ⊆ ball (0 : ℂ) 1 := Faber.sphere_subset hr1 hr.le
  obtain ⟨A, hA⟩ := (isCompact_sphere (0 : ℂ) r).exists_bound_of_continuousOn
    ((Faber.differentiableOn_fint hs 0).continuousOn.mono hsph)
  have hprod : IsCompact (Z ×ˢ sphere (0 : ℂ) r) := hZc.prod (isCompact_sphere (0 : ℂ) r)
  have hrmem : (r : ℂ) ∈ sphere (0 : ℂ) r := by
    simp only [mem_sphere_iff_norm, sub_zero, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hr]
  obtain ⟨z₀, hz₀⟩ := hZne
  have hne : (Z ×ˢ sphere (0 : ℂ) r).Nonempty := ⟨(z₀, (r : ℂ)), hz₀, hrmem⟩
  have hcont : ContinuousOn (fun q : ℂ × ℂ => ‖q.1 * g q.2 - 1‖) (Z ×ˢ sphere (0 : ℂ) r) := by
    refine ContinuousOn.norm (ContinuousOn.sub ?_ continuousOn_const)
    exact continuousOn_fst.mul ((hs.gd.continuousOn.mono hsph).comp continuousOn_snd
      fun q hq => hq.2)
  obtain ⟨q, hqmem, hqmin⟩ := hprod.exists_isMinOn hne hcont
  set B : ℝ := ‖q.1 * g q.2 - 1‖ with hB
  have hB0 : 0 < B := by
    rw [hB, norm_pos_iff]
    exact hpole q.1 hqmem.1 q.2 (hsph hqmem.2)
  have hBle : ∀ z ∈ Z, ∀ w ∈ sphere (0 : ℂ) r, B ≤ ‖z * g w - 1‖ := by
    intro z hz w hw
    exact hqmin (Set.mk_mem_prod hz hw)
  refine ⟨max (A / B) 1, lt_of_lt_of_le one_pos (le_max_right _ _),
    fun n => ⟨Faber.faberPoly g G n r, Faber.faberPoly_monic g G n r,
      Faber.faberPoly_natDegree g G n r, fun z hz => ?_⟩⟩
  have hnorm := Faber.norm_faberPoly_eval_le hs hr hr1 n (hpole z hz) hA (hBle z hz) hB0
  exact hnorm.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))

/-! ### The rescaled map -/

/-- The map restricted to a smaller disc, reparametrised. -/
noncomputable def gRho (g : ℂ → ℂ) (ρ : ℝ) : ℂ → ℂ := fun w => g ((ρ : ℂ) * w)

/-- Its normalised factor. -/
noncomputable def GRho (G : ℂ → ℂ) (ρ : ℝ) : ℂ → ℂ := fun w => (ρ : ℂ) * G ((ρ : ℂ) * w)

theorem mapsTo_rho {ρ : ℝ} (hρ0 : 0 < ρ) (hρ1 : ρ < 1) :
    Set.MapsTo (fun w : ℂ => (ρ : ℂ) * w) (ball (0 : ℂ) 1) (ball (0 : ℂ) 1) := by
  intro w hw
  simp only [mem_ball, dist_zero_right, norm_mul, Complex.norm_real, Real.norm_eq_abs,
    abs_of_pos hρ0] at hw ⊢
  have h1 : ρ * ‖w‖ < ρ * 1 := mul_lt_mul_of_pos_left hw hρ0
  rw [mul_one] at h1
  linarith

theorem setup_rescale (hs : Setup g G) {ρ : ℝ} (hρ0 : 0 < ρ) (hρ1 : ρ < 1) :
    Setup (gRho g ρ) (GRho G ρ) where
  gd := by
    refine DifferentiableOn.comp hs.gd ?_ (mapsTo_rho hρ0 hρ1)
    exact (differentiable_id.const_mul _).differentiableOn
  Gd := by
    refine DifferentiableOn.const_mul (DifferentiableOn.comp hs.Gd ?_ (mapsTo_rho hρ0 hρ1)) _
    exact (differentiable_id.const_mul _).differentiableOn
  Gne := fun w hw => mul_ne_zero (by exact_mod_cast ne_of_gt hρ0) (hs.Gne _ (mapsTo_rho hρ0 hρ1 hw))
  gG := by
    intro w
    rw [gRho, GRho, hs.gG ((ρ : ℂ) * w)]
    ring

theorem GRho_zero (G : ℂ → ℂ) (ρ : ℝ) : GRho G ρ 0 = (ρ : ℂ) * G 0 := by
  rw [GRho, mul_zero]

end LeanEval.FaberPole
