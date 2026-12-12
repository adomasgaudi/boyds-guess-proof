-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/DiscInverse.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.HoloInverse

/-!
# The Riemann map's inverse, read on the unit disc

The Faber construction lives on the disc side. This file packages the inverse `g` of a Riemann map
`f : U → ball 0 1` fixing the origin, together with the **normalised** inverse

  `G := dslope g 0`,  so that  `g w = w · G w`  and  `G 0 = (deriv f 0)⁻¹`.

`G` is holomorphic and **zero-free** on the whole disc — for `w ≠ 0` because `g` is injective and
`g 0 = 0`, and at the origin because `deriv f 0 · deriv g 0 = 1`. Zero-freeness is what lets negative
powers of `G` appear in the Faber integrand.

`‖G 0‖⁻¹ = ‖deriv f 0‖` is the conformal radius, so `G 0` is the quantity the whole estimate is
aimed at.
-/

open Set Filter Metric Complex
open scoped Topology

namespace LeanEval.DiscInverse

variable {U : Set ℂ} {f : ℂ → ℂ}

/-- The inverse of the Riemann map. -/
noncomputable def inv (f : ℂ → ℂ) (U : Set ℂ) : ℂ → ℂ := Function.invFunOn f U

/-- The normalised inverse: `g w = w · G w`, with `G 0 = deriv g 0`. -/
noncomputable def normInv (f : ℂ → ℂ) (U : Set ℂ) : ℂ → ℂ := dslope (inv f U) 0

theorem inv_mem (hbij : BijOn f U (ball 0 1)) {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) :
    inv f U w ∈ U := hbij.surjOn.mapsTo_invFunOn hw

theorem f_inv (hbij : BijOn f U (ball 0 1)) {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) :
    f (inv f U w) = w := hbij.surjOn.rightInvOn_invFunOn hw

theorem inv_f (hbij : BijOn f U (ball 0 1)) {z : ℂ} (hz : z ∈ U) : inv f U (f z) = z :=
  hbij.injOn.leftInvOn_invFunOn hz

theorem inv_zero (hbij : BijOn f U (ball 0 1)) (h0 : (0 : ℂ) ∈ U) (hf0 : f 0 = 0) :
    inv f U 0 = 0 := by
  have := inv_f hbij h0
  rwa [hf0] at this

theorem inv_ne_zero (hbij : BijOn f U (ball 0 1)) (h0 : (0 : ℂ) ∈ U) (hf0 : f 0 = 0)
    {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) (hne : w ≠ 0) : inv f U w ≠ 0 := by
  intro hzero
  apply hne
  have : f (inv f U w) = f 0 := by rw [hzero]
  rw [f_inv hbij hw, hf0] at this
  exact this

theorem differentiableOn_inv (hUo : IsOpen U) (hUc : IsPreconnected U)
    (hf : DifferentiableOn ℂ f U) (hbij : BijOn f U (ball 0 1))
    (h0 : (0 : ℂ) ∈ U) (hd0 : deriv f 0 ≠ 0) :
    DifferentiableOn ℂ (inv f U) (ball (0 : ℂ) 1) :=
  LeanEval.HoloInverse.differentiableOn_invFunOn hUo hUc isOpen_ball hf hbij h0 hd0

/-- `g w = w · G w` — the defining property of the normalised inverse. -/
theorem inv_eq_mul_normInv (hbij : BijOn f U (ball 0 1)) (h0 : (0 : ℂ) ∈ U) (hf0 : f 0 = 0)
    (w : ℂ) : inv f U w = w * normInv f U w := by
  rcases eq_or_ne w 0 with rfl | hne
  · simp [inv_zero hbij h0 hf0]
  · have hd : normInv f U w = inv f U w / w := by
      rw [normInv, dslope_of_ne _ hne, slope_def_field, inv_zero hbij h0 hf0]
      simp
    rw [hd, mul_comm, div_mul_cancel₀ _ hne]

theorem differentiableOn_normInv (hUo : IsOpen U) (hUc : IsPreconnected U)
    (hf : DifferentiableOn ℂ f U) (hbij : BijOn f U (ball 0 1))
    (h0 : (0 : ℂ) ∈ U) (hd0 : deriv f 0 ≠ 0) :
    DifferentiableOn ℂ (normInv f U) (ball (0 : ℂ) 1) :=
  (Complex.differentiableOn_dslope (isOpen_ball.mem_nhds (mem_ball_self one_pos))).mpr
    (differentiableOn_inv hUo hUc hf hbij h0 hd0)

/-- **The chain rule at the origin**: `deriv f 0 · G 0 = 1`. -/
theorem deriv_mul_normInv_zero (hUo : IsOpen U) (hUc : IsPreconnected U)
    (hf : DifferentiableOn ℂ f U) (hbij : BijOn f U (ball 0 1))
    (h0 : (0 : ℂ) ∈ U) (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) :
    deriv f 0 * normInv f U 0 = 1 := by
  have hg0 : inv f U 0 = 0 := inv_zero hbij h0 hf0
  have hgd : DifferentiableOn ℂ (inv f U) (ball (0 : ℂ) 1) :=
    differentiableOn_inv hUo hUc hf hbij h0 hd0
  have hmem : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have h1 : HasDerivAt (inv f U) (deriv (inv f U) 0) 0 :=
    (hgd.differentiableAt (isOpen_ball.mem_nhds hmem)).hasDerivAt
  have h2 : HasDerivAt f (deriv f (inv f U 0)) (inv f U 0) := by
    rw [hg0]; exact (hf.differentiableAt (hUo.mem_nhds h0)).hasDerivAt
  have h3 := h2.comp 0 h1
  rw [hg0] at h3
  have heq : (fun y : ℂ => y) =ᶠ[𝓝 (0 : ℂ)] (f ∘ inv f U) := by
    filter_upwards [isOpen_ball.mem_nhds hmem] with y hy
    exact (f_inv hbij hy).symm
  have h5 : HasDerivAt (fun y : ℂ => y) (deriv f 0 * deriv (inv f U) 0) 0 :=
    h3.congr_of_eventuallyEq heq
  have := h5.unique (hasDerivAt_id (0 : ℂ))
  rw [normInv, dslope_same]
  exact this

/-- **`G` is zero-free on the disc.** -/
theorem normInv_ne_zero (hUo : IsOpen U) (hUc : IsPreconnected U)
    (hf : DifferentiableOn ℂ f U) (hbij : BijOn f U (ball 0 1))
    (h0 : (0 : ℂ) ∈ U) (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0)
    {w : ℂ} (hw : w ∈ ball (0 : ℂ) 1) : normInv f U w ≠ 0 := by
  rcases eq_or_ne w 0 with rfl | hne
  · intro hzero
    have := deriv_mul_normInv_zero hUo hUc hf hbij h0 hf0 hd0
    rw [hzero, mul_zero] at this
    exact zero_ne_one this
  · intro hzero
    have := inv_eq_mul_normInv hbij h0 hf0 w
    rw [hzero, mul_zero] at this
    exact inv_ne_zero hbij h0 hf0 hw hne this

/-- The conformal radius, read off `G 0`. -/
theorem norm_normInv_zero (hUo : IsOpen U) (hUc : IsPreconnected U)
    (hf : DifferentiableOn ℂ f U) (hbij : BijOn f U (ball 0 1))
    (h0 : (0 : ℂ) ∈ U) (hf0 : f 0 = 0) (hd0 : deriv f 0 ≠ 0) :
    ‖normInv f U 0‖ = ‖deriv f 0‖⁻¹ := by
  have h := deriv_mul_normInv_zero hUo hUc hf hbij h0 hf0 hd0
  have := congrArg norm h
  rw [norm_mul, norm_one] at this
  field_simp at this ⊢
  linarith [this]

end LeanEval.DiscInverse
