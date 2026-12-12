-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/PolyaInstance.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.PairingDecay
import Vendor.MlgrahamDimitrov.FaberBound

/-!
# The Pólya conclusion, instantiated at the Riemann map

`PairingDecay` works with abstract disc-side data `g = w·G w`; here it is fed the actual inverse of
the Riemann map of the inverted complement, and the constants are chosen: with `c = ‖deriv f 0‖ < 1`,
take `ρ = r = (1+c)/2`, so that `ρ·r > c` — the inequality `(1−c)² > 0` — and `s = (ρ+1)/2` for the
contour. The two compactness bounds (the integrand on the contour) come from continuity on a sphere.

What comes out is the statement the arithmetic side consumes: **conformal radius below `1` forces the
integer coefficient sequence to satisfy a linear recurrence.**
-/

open Set Metric Complex
open scoped Topology

namespace LeanEval.PolyaInstance

open LeanEval.InvertedComplement LeanEval.DiscInverse LeanEval.ResidueTransfer
open LeanEval.TaylorRemainder LeanEval.PairingDecay

variable {ι : Type*} [Finite ι] {b : ι → ℂ} {f : ℂ → ℂ}

/-- The inverse of a conformal map is injective on the disc. -/
theorem injOn_inv_of {U : Set ℂ} (hbij : Set.BijOn f U (ball (0 : ℂ) 1)) :
    Set.InjOn (DiscInverse.inv f U) (ball (0 : ℂ) 1) := by
  intro w₁ h₁ w₂ h₂ heq
  have e₁ := DiscInverse.f_inv hbij h₁
  have e₂ := DiscInverse.f_inv hbij h₂
  rw [← e₁, ← e₂, heq]

/-- The inverse of the Riemann map is injective on the disc. -/
theorem injOn_inv (hbij : Set.BijOn f (invCompl b) (ball (0 : ℂ) 1)) :
    Set.InjOn (DiscInverse.inv f (invCompl b)) (ball (0 : ℂ) 1) := by
  intro w₁ h₁ w₂ h₂ heq
  have e₁ := DiscInverse.f_inv hbij h₁
  have e₂ := DiscInverse.f_inv hbij h₂
  rw [← e₁, ← e₂, heq]

/-- **The Pólya conclusion at any conformal map of a domain containing the origin.**

`U` here is not the hedgehog's own inverted complement: it is any open, preconnected `U ∋ 0` carried
conformally onto the disc with `‖f′(0)‖ < 1`, on which the continued series `H` is analytic. Taking
`U` to be the inverted complement of a *containing* set — whose conformal map is an explicit
formula — is what removes the need for an existence theorem. -/
theorem exists_recurrence_of_conformal_lt_one_of {U : Set ℂ}
    (hUo : IsOpen U) (hUc : IsPreconnected U) (h0 : (0 : ℂ) ∈ U)
    (hfd : DifferentiableOn ℂ f U) (hbij : Set.BijOn f U (ball (0 : ℂ) 1))
    (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) (hc1 : ‖deriv f 0‖ < 1)
    {H : ℂ → ℂ} (hH : DifferentiableOn ℂ H U)
    {a : ℕ → ℤ} (hcoeff : ∀ k, TaylorRemainder.coeff H k = ((a k : ℤ) : ℂ)) :
    ∃ q, ∃ c : Fin q → ℚ, ∀ n, ((a (n + q) : ℚ)) = ∑ t : Fin q, c t * ((a (n + t) : ℚ)) := by
  classical
  set g : ℂ → ℂ := DiscInverse.inv f U with hg
  set G : ℂ → ℂ := DiscInverse.normInv f U with hG
  have hsetup : LeanEval.Faber.Setup g G :=
    LeanEval.FaberBound.setup_of U hUo hUc h0 hfd hbij hf0 hd0
  have hdata : Data g G := ⟨hsetup.gd, hsetup.Gd, hsetup.Gne, hsetup.gG⟩
  have hginj : Set.InjOn g (ball (0 : ℂ) 1) := injOn_inv_of hbij
  have hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U := fun w hw => DiscInverse.inv_mem hbij hw
  -- the constants
  set c : ℝ := ‖deriv f 0‖ with hc
  have hc0 : 0 ≤ c := norm_nonneg _
  set u : ℝ := (1 + c) / 2 with hu
  have hu0 : 0 < u := by rw [hu]; linarith
  have hu1 : u < 1 := by rw [hu]; linarith
  have huc : c < u * u := by
    rw [hu]
    nlinarith [sq_nonneg (1 - c)]
  set s : ℝ := (u + 1) / 2 with hs
  have hus : u < s := by rw [hs]; linarith
  have hs1 : s < 1 := by rw [hs]; linarith
  have hs0 : 0 < s := lt_trans hu0 hus
  have hG0 : ‖G 0‖ = ‖deriv f 0‖⁻¹ :=
    DiscInverse.norm_normInv_zero hUo hUc hfd hbij h0 hf0 hd0
  have hlam : ‖G 0‖⁻¹ / (u * u) < 1 := by
    rw [hG0, inv_inv, div_lt_one (by positivity)]
    exact huc
  have hsph : sphere (0 : ℂ) s ⊆ ball (0 : ℂ) 1 := sphere_sub hs0 hs1
  have hgc : ContinuousOn g (sphere (0 : ℂ) s) := hdata.gd.continuousOn.mono hsph
  have hgne : ∀ w ∈ sphere (0 : ℂ) s, g w ≠ 0 := fun w hw => g_ne_zero hdata hs0 hs1 hw
  have hHgc : ContinuousOn (fun w => H (g w)) (sphere (0 : ℂ) s) := by
    refine hH.continuousOn.comp hgc fun w hw => hrange w (hsph hw)
  have hderivc : ContinuousOn (deriv g) (sphere (0 : ℂ) s) :=
    (hdata.gd.deriv isOpen_ball).continuousOn.mono hsph
  have hcontint : ContinuousOn (fun w => H (g w) * (g w)⁻¹ * deriv g w) (sphere (0 : ℂ) s) :=
    (hHgc.mul (hgc.inv₀ hgne)).mul hderivc
  obtain ⟨M, hM⟩ := (isCompact_sphere (0 : ℂ) s).exists_bound_of_continuousOn hcontint
  exact exists_recurrence_of_conformal hdata hginj hu0 hus hs1 hu0 hu1 hUo h0
    hrange hH hHgc hM hcoeff hlam

/-- **The Pólya conclusion at the Riemann map.** -/
theorem exists_recurrence_of_conformal_lt_one {Mb : ℝ} (hMb : 0 < Mb) (hbb : ∀ j, ‖b j‖ ≤ Mb)
    (hUc : IsPreconnected (invCompl b))
    (hfd : DifferentiableOn ℂ f (invCompl b)) (hbij : Set.BijOn f (invCompl b) (ball (0 : ℂ) 1))
    (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) (hc1 : ‖deriv f 0‖ < 1)
    {H : ℂ → ℂ} (hH : DifferentiableOn ℂ H (invCompl b))
    {a : ℕ → ℤ} (hcoeff : ∀ k, TaylorRemainder.coeff H k = ((a k : ℤ) : ℂ)) :
    ∃ q, ∃ c : Fin q → ℚ, ∀ n, ((a (n + q) : ℚ)) = ∑ t : Fin q, c t * ((a (n + t) : ℚ)) := by
  classical
  set U : Set ℂ := invCompl b with hU
  have hUo : IsOpen U := isOpen_invCompl b Mb hMb hbb
  set g : ℂ → ℂ := DiscInverse.inv f U with hg
  set G : ℂ → ℂ := DiscInverse.normInv f U with hG
  have hsetup : LeanEval.Faber.Setup g G :=
    LeanEval.FaberBound.setup hUo hUc hfd hbij hf0 hd0
  have hdata : Data g G := ⟨hsetup.gd, hsetup.Gd, hsetup.Gne, hsetup.gG⟩
  have hginj : Set.InjOn g (ball (0 : ℂ) 1) := injOn_inv hbij
  have hrange : ∀ w ∈ ball (0 : ℂ) 1, g w ∈ U := fun w hw => DiscInverse.inv_mem hbij hw
  -- the constants
  set c : ℝ := ‖deriv f 0‖ with hc
  have hc0 : 0 ≤ c := norm_nonneg _
  set u : ℝ := (1 + c) / 2 with hu
  have hu0 : 0 < u := by rw [hu]; linarith
  have hu1 : u < 1 := by rw [hu]; linarith
  have huc : c < u * u := by
    rw [hu]
    nlinarith [sq_nonneg (1 - c)]
  set s : ℝ := (u + 1) / 2 with hs
  have hus : u < s := by rw [hs]; linarith
  have hs1 : s < 1 := by rw [hs]; linarith
  have hs0 : 0 < s := lt_trans hu0 hus
  -- the norm of `G 0`
  have hG0 : ‖G 0‖ = ‖deriv f 0‖⁻¹ :=
    DiscInverse.norm_normInv_zero hUo hUc hfd hbij zero_mem_invCompl hf0 hd0
  have hlam : ‖G 0‖⁻¹ / (u * u) < 1 := by
    rw [hG0, inv_inv, div_lt_one (by positivity)]
    exact huc
  -- the integrand is bounded on the contour
  have hsph : sphere (0 : ℂ) s ⊆ ball (0 : ℂ) 1 := sphere_sub hs0 hs1
  have hgc : ContinuousOn g (sphere (0 : ℂ) s) := hdata.gd.continuousOn.mono hsph
  have hgne : ∀ w ∈ sphere (0 : ℂ) s, g w ≠ 0 := fun w hw => g_ne_zero hdata hs0 hs1 hw
  have hHgc : ContinuousOn (fun w => H (g w)) (sphere (0 : ℂ) s) := by
    refine hH.continuousOn.comp hgc fun w hw => hrange w (hsph hw)
  have hderivc : ContinuousOn (deriv g) (sphere (0 : ℂ) s) :=
    (hdata.gd.deriv isOpen_ball).continuousOn.mono hsph
  have hcontint : ContinuousOn (fun w => H (g w) * (g w)⁻¹ * deriv g w) (sphere (0 : ℂ) s) :=
    (hHgc.mul (hgc.inv₀ hgne)).mul hderivc
  obtain ⟨M, hM⟩ := (isCompact_sphere (0 : ℂ) s).exists_bound_of_continuousOn hcontint
  exact exists_recurrence_of_conformal hdata hginj hu0 hus hs1 hu0 hu1 hUo zero_mem_invCompl
    hrange hH hHgc hM hcoeff hlam

end LeanEval.PolyaInstance
