-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/PairingDecay.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.FaberPole
import Vendor.MlgrahamDimitrov.CoeffResidue
import Vendor.MlgrahamDimitrov.PolyaEndgame

/-!
# The decay hypothesis, supplied

`PolyaEndgame` asks for monic polynomials `pₙ` of degree `n` with
`‖pairing (pᵢ·pⱼ)‖ ≤ C·λ^{i+j}` and `λ < 1`. This file produces them.

The polynomials are the Faber polynomials of the **rescaled** map `g_ρ`, so that the estimate holds
on the level curve `{(g w)⁻¹ : ‖w‖ = r''}` the residue transfer integrates over — the pole condition
is exactly `ρ < r''`, by injectivity of `g`. Then `CoeffResidue.norm_pairing_le` converts the
level-curve bound into a bound on the pairing, and the decay rate is `(ρ·‖G 0‖·r)⁻¹`.
-/

open Set Metric Complex Finset
open scoped Topology

namespace LeanEval.PairingDecay

open LeanEval.Faber LeanEval.FaberPole LeanEval.ResidueTransfer LeanEval.CoeffResidue
open LeanEval.TaylorRemainder LeanEval.Pairing

variable {g G : ℂ → ℂ}

/-- The level curve, as a compact set of reciprocals. -/
theorem isCompact_levelCurve (hd : Data g G) {s : ℝ} (hs : 0 < s) (hs1 : s < 1) :
    IsCompact ((fun w => (g w)⁻¹) '' sphere (0 : ℂ) s) := by
  refine (isCompact_sphere (0 : ℂ) s).image_of_continuousOn ?_
  refine ContinuousOn.inv₀ (hd.gd.continuousOn.mono (sphere_sub hs hs1)) ?_
  exact fun w hw => g_ne_zero hd hs hs1 hw

/-- **The decay bound.** -/
theorem exists_pairing_decay (hd : Data g G) (hginj : Set.InjOn g (ball (0 : ℂ) 1))
    {ρ s r : ℝ} (hρ0 : 0 < ρ) (hρs : ρ < s) (hs1 : s < 1) (hr : 0 < r) (hr1 : r < 1)
    {U : Set ℂ} (hUo : IsOpen U) (h0 : (0 : ℂ) ∈ U)
    (hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U) {H : ℂ → ℂ} (hH : DifferentiableOn ℂ H U)
    (hHc : ContinuousOn (fun w => H (g w)) (sphere (0 : ℂ) s))
    {M : ℝ} (hM : ∀ w ∈ sphere (0 : ℂ) s, ‖H (g w) * (g w)⁻¹ * deriv g w‖ ≤ M) :
    ∃ (p : ℕ → Polynomial ℂ) (C : ℝ), 0 ≤ C ∧ (∀ i, (p i).Monic) ∧ (∀ i, (p i).natDegree = i) ∧
      ∀ i j : ℕ, ‖pairing (coeff H) (i + j + 1) (p i * p j)‖
        ≤ C * ((‖G 0‖⁻¹ / (ρ * r)) ^ (i + j)) := by
  classical
  have hs0 : 0 < s := lt_trans hρ0 hρs
  have hρ1 : ρ < 1 := lt_trans hρs hs1
  have hsetup : Setup (gRho g ρ) (GRho G ρ) :=
    setup_rescale ⟨hd.gd, hd.Gd, hd.Gne, hd.gG⟩ hρ0 hρ1
  set Z : Set ℂ := (fun w => (g w)⁻¹) '' sphere (0 : ℂ) s with hZ
  have hZc : IsCompact Z := isCompact_levelCurve hd hs0 hs1
  have hZne : Z.Nonempty := by
    refine ⟨(g (s : ℂ))⁻¹, ⟨(s : ℂ), ?_, rfl⟩⟩
    simp only [mem_sphere_iff_norm, sub_zero, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hs0]
  -- the pole condition: the rescaled image stops short of the level curve
  have hpole : ∀ z ∈ Z, ∀ w ∈ ball (0 : ℂ) 1, z * gRho g ρ w - 1 ≠ 0 := by
    rintro _ ⟨w'', hw'', rfl⟩ w hw hcon
    have hw''s : ‖w''‖ = s := by simpa [mem_sphere_iff_norm] using hw''
    have hgne : g w'' ≠ 0 := g_ne_zero hd hs0 hs1 hw''
    have hgeq : g ((ρ : ℂ) * w) = g w'' := by
      have h2 := sub_eq_zero.mp hcon
      rw [gRho] at h2
      field_simp at h2
      exact h2
    have hmem1 : (ρ : ℂ) * w ∈ ball (0 : ℂ) 1 := mapsTo_rho hρ0 hρ1 hw
    have hmem2 : w'' ∈ ball (0 : ℂ) 1 := sphere_sub hs0 hs1 hw''
    have heq := hginj hmem1 hmem2 hgeq
    have hnorm : ρ * ‖w‖ = s := by
      have hcg := congrArg (fun z : ℂ => ‖z‖) heq
      simpa [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0, hw''s] using hcg
    have hw1 : ‖w‖ < 1 := by simpa [mem_ball, dist_zero_right] using hw
    nlinarith [hnorm, hw1, hρ0, hρs]
  -- the Faber polynomials of the rescaled map, on that curve
  obtain ⟨C₀, hC₀, hfam⟩ := exists_monic_norm_le_of_pole hsetup hZc hZne hpole hr hr1
  choose p hmon hdeg hbd using hfam
  have hGρ : ‖GRho G ρ 0‖⁻¹ / r = ‖G 0‖⁻¹ / (ρ * r) := by
    rw [GRho_zero, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ0, mul_inv]
    field_simp
  have hM0 : 0 ≤ M := by
    refine le_trans (norm_nonneg _) (hM (s : ℂ) ?_)
    simp only [mem_sphere_iff_norm, sub_zero, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hs0]
  refine ⟨p, s * (M * C₀ ^ 2), by positivity, hmon, hdeg, fun i j => ?_⟩
  -- the level-curve bound for each factor
  have hcurve : ∀ n : ℕ, ∀ w ∈ sphere (0 : ℂ) s,
      ‖(p n).eval (g w)⁻¹‖ ≤ C₀ * (‖G 0‖⁻¹ / (ρ * r)) ^ n := by
    intro n w hw
    have hz : (g w)⁻¹ ∈ Z := ⟨w, hw, rfl⟩
    have h := hbd n _ hz
    rwa [hGρ] at h
  set lam : ℝ := ‖G 0‖⁻¹ / (ρ * r) with hlam
  have hlam0 : 0 ≤ lam := by
    rw [hlam]
    positivity
  have hS : ∀ w ∈ sphere (0 : ℂ) s,
      ‖(p i * p j).eval (g w)⁻¹‖ ≤ (C₀ * lam ^ i) * (C₀ * lam ^ j) := by
    intro w hw
    rw [Polynomial.eval_mul, norm_mul]
    exact mul_le_mul (hcurve i w hw) (hcurve j w hw) (norm_nonneg _)
      (le_trans (norm_nonneg _) (hcurve i w hw))
  have hdegij : (p i * p j).natDegree < i + j + 1 := by
    refine lt_of_le_of_lt Polynomial.natDegree_mul_le ?_
    rw [hdeg, hdeg]
    omega
  have hpair := norm_pairing_le hd hs0 hs1 hUo h0 hrange hH hHc (p i * p j) hdegij hM hS
    (by positivity)
  refine hpair.trans (le_of_eq ?_)
  rw [hlam]
  ring

/-- **The Pólya conclusion, assembled**: if the Taylor coefficients of `H` are integers and the
rescaled conformal quantity is below `1`, the integer sequence satisfies a linear recurrence. -/
theorem exists_recurrence_of_conformal (hd : Data g G) (hginj : Set.InjOn g (ball (0 : ℂ) 1))
    {ρ s r : ℝ} (hρ0 : 0 < ρ) (hρs : ρ < s) (hs1 : s < 1) (hr : 0 < r) (hr1 : r < 1)
    {U : Set ℂ} (hUo : IsOpen U) (h0 : (0 : ℂ) ∈ U)
    (hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U) {H : ℂ → ℂ} (hH : DifferentiableOn ℂ H U)
    (hHc : ContinuousOn (fun w => H (g w)) (sphere (0 : ℂ) s))
    {M : ℝ} (hM : ∀ w ∈ sphere (0 : ℂ) s, ‖H (g w) * (g w)⁻¹ * deriv g w‖ ≤ M)
    {a : ℕ → ℤ} (hcoeff : ∀ k, TaylorRemainder.coeff H k = ((a k : ℤ) : ℂ))
    (hlam : ‖G 0‖⁻¹ / (ρ * r) < 1) :
    ∃ q, ∃ c : Fin q → ℚ, ∀ n, ((a (n + q) : ℚ)) = ∑ t : Fin q, c t * ((a (n + t) : ℚ)) := by
  obtain ⟨p, C, hC, hmon, hdeg, hbound⟩ :=
    exists_pairing_decay hd hginj hρ0 hρs hs1 hr hr1 hUo h0 hrange hH hHc hM
  refine LeanEval.PolyaEndgame.exists_recurrence_of_decay hmon hdeg hC (by positivity) hlam ?_
  intro i j
  have hfun : (fun n => ((a n : ℤ) : ℂ)) = TaylorRemainder.coeff H := by
    funext n
    exact (hcoeff n).symm
  rw [hfun]
  exact hbound i j

end LeanEval.PairingDecay
