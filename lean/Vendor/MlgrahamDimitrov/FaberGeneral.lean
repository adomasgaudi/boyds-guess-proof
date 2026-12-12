-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/FaberGeneral.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Faber
import Vendor.MlgrahamDimitrov.DiscInverse

/-!
# Faber's estimate for an arbitrary compact set

`FaberBound` states the Faber estimate for a hedgehog, because that is the set the Pólya chain
consumes. The proof never uses the hedgehog's shape: only that it is compact, and that a point of it
has its reciprocal outside the inverted complement — which is the *definition* of the inverted
complement.

This file restates it for an arbitrary compact `K`, so that it can be applied to the **omitted set**
of the exterior map, which is where the Konyagin–Lev route produces its Riemann map.
-/

open Set Metric Complex
open scoped Topology

namespace LeanEval.FaberGeneral

open LeanEval.DiscInverse LeanEval.Faber

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- The inverted complement of an arbitrary set. -/
noncomputable def invComplOf (K : Set ℂ) : Set ℂ := {w : ℂ | w = 0 ∨ w⁻¹ ∉ K} -- PORT: marked noncomputable pre-emptively (Hedgehog.hedgehog needed it on 4.36)

@[simp] theorem zero_mem_invComplOf : (0 : ℂ) ∈ invComplOf K := Or.inl rfl

/-- The reciprocal of a point of `K` is never in the inverted complement. -/
theorem inv_notMem_invComplOf {z : ℂ} (hz : z ∈ K) (hne : z ≠ 0) : z⁻¹ ∉ invComplOf K := by
  rintro (h0 | hnot)
  · exact hne (by simpa [inv_eq_zero] using h0)
  · exact hnot (by rwa [inv_inv])

/-- Hence `z · g(w) ≠ 1` for every `z ∈ K` and every `w` in the disc. -/
theorem mul_inv_sub_one_ne_zero (hbij : Set.BijOn f (invComplOf K) (ball 0 1))
    {z : ℂ} (hz : z ∈ K) {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) :
    z * DiscInverse.inv f (invComplOf K) w - 1 ≠ 0 := by
  rcases eq_or_ne z 0 with rfl | hne
  · simp
  · intro hcon
    have h1 : z * DiscInverse.inv f (invComplOf K) w = 1 := sub_eq_zero.mp hcon
    have h2 : DiscInverse.inv f (invComplOf K) w = z⁻¹ := by
      field_simp
      linear_combination h1
    exact inv_notMem_invComplOf hz hne (h2 ▸ DiscInverse.inv_mem hbij hw)

/-- The Faber data, assembled from the Riemann map. -/
theorem setup (hUo : IsOpen (invComplOf K)) (hUc : IsPreconnected (invComplOf K))
    (hfd : DifferentiableOn ℂ f (invComplOf K))
    (hbij : Set.BijOn f (invComplOf K) (ball 0 1)) (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) :
    Faber.Setup (DiscInverse.inv f (invComplOf K)) (DiscInverse.normInv f (invComplOf K)) where
  gd := DiscInverse.differentiableOn_inv hUo hUc hfd hbij zero_mem_invComplOf hd0
  Gd := DiscInverse.differentiableOn_normInv hUo hUc hfd hbij zero_mem_invComplOf hd0
  Gne := fun w hw =>
    DiscInverse.normInv_ne_zero hUo hUc hfd hbij zero_mem_invComplOf hf0 hd0 hw
  gG := DiscInverse.inv_eq_mul_normInv hbij zero_mem_invComplOf hf0

/-- **Monic polynomials of every degree, uniformly small on `K`.** -/
theorem exists_monic_norm_le (hKcpt : IsCompact K) (hKne : K.Nonempty)
    (hUo : IsOpen (invComplOf K)) (hUc : IsPreconnected (invComplOf K))
    (hfd : DifferentiableOn ℂ f (invComplOf K))
    (hbij : Set.BijOn f (invComplOf K) (ball 0 1)) (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0)
    {r : ℝ} (hr : 0 < r) (hr1 : r < 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, ∃ q : Polynomial ℂ, q.Monic ∧ q.natDegree = n ∧
      ∀ z ∈ K, ‖q.eval z‖ ≤ C * (‖deriv f 0‖ / r) ^ n := by
  classical
  set g := DiscInverse.inv f (invComplOf K) with hg
  set G := DiscInverse.normInv f (invComplOf K) with hG
  have hs : Faber.Setup g G := setup hUo hUc hfd hbij hf0 hd0
  have hsph : sphere (0 : ℂ) r ⊆ ball (0 : ℂ) 1 := Faber.sphere_subset hr1 hr.le
  obtain ⟨A, hA⟩ := (isCompact_sphere (0 : ℂ) r).exists_bound_of_continuousOn
    ((Faber.differentiableOn_fint hs 0).continuousOn.mono hsph)
  have hprod : IsCompact (K ×ˢ sphere (0 : ℂ) r) := hKcpt.prod (isCompact_sphere (0 : ℂ) r)
  have hrmem : (r : ℂ) ∈ sphere (0 : ℂ) r := by
    simp only [mem_sphere_iff_norm, sub_zero, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos hr]
  obtain ⟨z₀, hz₀⟩ := hKne
  have hne : (K ×ˢ sphere (0 : ℂ) r).Nonempty := ⟨(z₀, (r : ℂ)), hz₀, hrmem⟩
  have hcont : ContinuousOn (fun q : ℂ × ℂ => ‖q.1 * g q.2 - 1‖) (K ×ˢ sphere (0 : ℂ) r) := by
    refine ContinuousOn.norm (ContinuousOn.sub ?_ continuousOn_const)
    exact continuousOn_fst.mul ((hs.gd.continuousOn.mono hsph).comp continuousOn_snd
      fun q hq => hq.2)
  obtain ⟨q, hqmem, hqmin⟩ := hprod.exists_isMinOn hne hcont
  set B : ℝ := ‖q.1 * g q.2 - 1‖ with hB
  have hB0 : 0 < B := by
    rw [hB, norm_pos_iff, sub_ne_zero]
    intro hcon
    exact mul_inv_sub_one_ne_zero hbij hqmem.1 (hsph hqmem.2) (by rw [hcon]; ring)
  have hBle : ∀ z ∈ K, ∀ w ∈ sphere (0 : ℂ) r, B ≤ ‖z * g w - 1‖ := by
    intro z hz w hw
    exact hqmin (Set.mk_mem_prod hz hw)
  refine ⟨max (A / B) 1, lt_of_lt_of_le one_pos (le_max_right _ _),
    fun m => ⟨Faber.faberPoly g G m r, Faber.faberPoly_monic g G m r,
      Faber.faberPoly_natDegree g G m r, fun z hz => ?_⟩⟩
  have hzw : ∀ w ∈ ball (0 : ℂ) 1, z * g w - 1 ≠ 0 := fun w hw =>
    mul_inv_sub_one_ne_zero hbij hz hw
  have hnorm := Faber.norm_faberPoly_eval_le hs hr hr1 m hzw hA (hBle z hz) hB0
  rw [DiscInverse.norm_normInv_zero hUo hUc hfd hbij zero_mem_invComplOf hf0 hd0,
    inv_inv] at hnorm
  exact hnorm.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity))

end LeanEval.FaberGeneral
