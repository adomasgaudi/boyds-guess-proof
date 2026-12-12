-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/FaberBound.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Faber
import Vendor.MlgrahamDimitrov.DiscInverse
import Vendor.MlgrahamDimitrov.InvertedComplement

/-!
# From the Faber estimate to monic polynomials small on the hedgehog

`Faber` produces, for abstract disc data `g`, `G`, a monic polynomial of degree `n` with
`‖p_n(z)‖ ≤ A/B · (‖G 0‖⁻¹ / r)ⁿ`. This file supplies that data from the Riemann map of the inverted
complement and extracts the two constants by compactness:

* `A` bounds `g'/G` on the circle `|w| = r`;
* `B` is a **uniform positive lower bound** for `‖z·g(w) − 1‖` over `z ∈ K` and `|w| = r`. It is
  positive because `1/z` is never in the inverted complement, which is exactly the range of `g`.

Neither constant depends on `n`, so `limsup ‖p_n‖_K^{1/n} ≤ c/r` with `c = ‖deriv f 0‖` the
conformal radius — for every `r < 1`.
-/

open Set Metric Complex
open scoped Topology

namespace LeanEval.FaberBound

open LeanEval.Hedgehog LeanEval.InvertedComplement LeanEval.DiscInverse LeanEval.Faber

variable {ι : Type*} [Finite ι] {b : ι → ℂ} {f : ℂ → ℂ}

/-- The reciprocal of a hedgehog point is never in the inverted complement. -/
theorem inv_notMem_invCompl {z : ℂ} (hz : z ∈ hedgehog b) (hne : z ≠ 0) :
    z⁻¹ ∉ invCompl b := by
  rintro (h0 | hnot)
  · exact hne (by simpa [inv_eq_zero] using h0)
  · exact hnot (by rwa [inv_inv])

/-- Hence `z · g(w) ≠ 1` for every hedgehog point `z` and every `w` in the disc — the fact that
kills the first Faber integral. -/
theorem mul_inv_sub_one_ne_zero (hbij : Set.BijOn f (invCompl b) (ball 0 1))
    {z : ℂ} (hz : z ∈ hedgehog b) {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) :
    z * DiscInverse.inv f (invCompl b) w - 1 ≠ 0 := by
  rcases eq_or_ne z 0 with rfl | hne
  · simp
  · intro hcon
    have h1 : z * DiscInverse.inv f (invCompl b) w = 1 := sub_eq_zero.mp hcon
    have h2 : DiscInverse.inv f (invCompl b) w = z⁻¹ := by
      field_simp
      linear_combination h1
    exact inv_notMem_invCompl hz hne (h2 ▸ DiscInverse.inv_mem hbij hw)

/-- The Faber data, assembled from a conformal map of **any** domain containing the origin.

The hedgehog plays no part: all that is used is that `f` maps some open, preconnected `U ∋ 0`
conformally onto the disc. Stating it this way is what later lets the argument run on the inverted
complement of a *containing* star, whose conformal map is explicit, instead of on the hedgehog's
own — for which only an existence theorem is available. -/
theorem setup_of (U : Set ℂ) (hUo : IsOpen U) (hUc : IsPreconnected U) (h0 : (0 : ℂ) ∈ U)
    (hfd : DifferentiableOn ℂ f U) (hbij : Set.BijOn f U (ball 0 1))
    (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) :
    Faber.Setup (DiscInverse.inv f U) (DiscInverse.normInv f U) where
  gd := DiscInverse.differentiableOn_inv hUo hUc hfd hbij h0 hd0
  Gd := DiscInverse.differentiableOn_normInv hUo hUc hfd hbij h0 hd0
  Gne := fun w hw => DiscInverse.normInv_ne_zero hUo hUc hfd hbij h0 hf0 hd0 hw
  gG := DiscInverse.inv_eq_mul_normInv hbij h0 hf0

/-- The Faber data, assembled from the Riemann map. -/
theorem setup (hUo : IsOpen (invCompl b)) (hUc : IsPreconnected (invCompl b))
    (hfd : DifferentiableOn ℂ f (invCompl b)) (hbij : Set.BijOn f (invCompl b) (ball 0 1))
    (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) :
    Faber.Setup (DiscInverse.inv f (invCompl b)) (DiscInverse.normInv f (invCompl b)) where
  gd := DiscInverse.differentiableOn_inv hUo hUc hfd hbij zero_mem_invCompl hd0
  Gd := DiscInverse.differentiableOn_normInv hUo hUc hfd hbij zero_mem_invCompl hd0
  Gne := fun w hw =>
    DiscInverse.normInv_ne_zero hUo hUc hfd hbij zero_mem_invCompl hf0 hd0 hw
  gG := DiscInverse.inv_eq_mul_normInv hbij zero_mem_invCompl hf0

/-- **Monic polynomials of every degree, uniformly small on the hedgehog.**

The constant `C` depends on `r` but not on `n`, so this says exactly
`limsup ‖p_n‖_K^{1/n} ≤ ‖deriv f 0‖ / r`. -/
theorem exists_monic_norm_le [Nonempty ι]
    (hUo : IsOpen (invCompl b)) (hUc : IsPreconnected (invCompl b))
    (hfd : DifferentiableOn ℂ f (invCompl b)) (hbij : Set.BijOn f (invCompl b) (ball 0 1))
    (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0)
    {r : ℝ} (hr : 0 < r) (hr1 : r < 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, ∃ p : Polynomial ℂ, p.Monic ∧ p.natDegree = n ∧
      ∀ z ∈ hedgehog b, ‖p.eval z‖ ≤ C * (‖deriv f 0‖ / r) ^ n := by
  classical
  set g := DiscInverse.inv f (invCompl b) with hg
  set G := DiscInverse.normInv f (invCompl b) with hG
  have hs : Faber.Setup g G := setup hUo hUc hfd hbij hf0 hd0
  have hsph : sphere (0 : ℂ) r ⊆ ball (0 : ℂ) 1 := Faber.sphere_subset hr1 hr.le
  -- the numerator bound on the circle
  obtain ⟨A, hA⟩ := (isCompact_sphere (0 : ℂ) r).exists_bound_of_continuousOn
    ((Faber.differentiableOn_fint hs 0).continuousOn.mono hsph)
  -- the uniform positive lower bound on `‖z·g w − 1‖`
  have hKcpt : IsCompact (hedgehog b) := isCompact_hedgehog b
  have hprod : IsCompact (hedgehog b ×ˢ sphere (0 : ℂ) r) :=
    hKcpt.prod (isCompact_sphere (0 : ℂ) r)
  have hrmem : (r : ℂ) ∈ sphere (0 : ℂ) r := by
    simp only [mem_sphere_iff_norm, sub_zero, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hr]
  have hne : (hedgehog b ×ˢ sphere (0 : ℂ) r).Nonempty :=
    ⟨((0 : ℂ), (r : ℂ)), zero_mem_hedgehog b, hrmem⟩
  have hcont : ContinuousOn (fun p : ℂ × ℂ => ‖p.1 * g p.2 - 1‖)
      (hedgehog b ×ˢ sphere (0 : ℂ) r) := by
    refine ContinuousOn.norm (ContinuousOn.sub ?_ continuousOn_const)
    exact continuousOn_fst.mul ((hs.gd.continuousOn.mono hsph).comp continuousOn_snd
      fun p hp => hp.2)
  obtain ⟨q, hqmem, hqmin⟩ := hprod.exists_isMinOn hne hcont
  set B : ℝ := ‖q.1 * g q.2 - 1‖ with hB
  have hB0 : 0 < B := by
    rw [hB, norm_pos_iff, sub_ne_zero]
    intro hcon
    exact mul_inv_sub_one_ne_zero hbij hqmem.1 (hsph hqmem.2) (by rw [hcon]; ring)
  have hBle : ∀ z ∈ hedgehog b, ∀ w ∈ sphere (0 : ℂ) r, B ≤ ‖z * g w - 1‖ := by
    intro z hz w hw
    exact hqmin (Set.mk_mem_prod hz hw)
  refine ⟨max (A / B) 1, lt_of_lt_of_le one_pos (le_max_right _ _),
    fun n => ⟨Faber.faberPoly g G n r, Faber.faberPoly_monic g G n r,
      Faber.faberPoly_natDegree g G n r, fun z hz => ?_⟩⟩
  · have hzw : ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0 := fun w hw =>
      mul_inv_sub_one_ne_zero hbij hz hw
    have hnorm := Faber.norm_faberPoly_eval_le hs hr hr1 n hzw hA (hBle z hz) hB0
    rw [DiscInverse.norm_normInv_zero hUo hUc hfd hbij zero_mem_invCompl hf0 hd0,
      inv_inv] at hnorm
    exact hnorm.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))

end LeanEval.FaberBound
