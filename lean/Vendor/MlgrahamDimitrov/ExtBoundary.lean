-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ExtBoundary.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Starlike
import Vendor.MlgrahamDimitrov.CircleBoundary

/-!
# The boundary values of the exterior map: the image of an arc is a segment

Eremenko's observation, in the form the bridge consumes:

> `arg F` is **constant** on each arc of the unit circle between consecutive `zⱼ`, so `F` maps the
> arc onto a straight segment from the origin; the segments' directions are the spike directions,
> and the jump of `arg F` at `zⱼ` — the angle between adjacent spikes — is `2πrⱼ = πpⱼ`.

The proof is one line of arithmetic once the tree's boundary machinery is in place. On `|z| = 1`,

  `F(e^{iθ}) = e^{iθ}·L(e^{−iθ}) = bMod ψ p (−θ) · exp(i·(θ + bArg ψ p (−θ)))` ,

and `bArg` is affine with slope `(Σpⱼ)/2 = 1` on any arc avoiding the antipodes, so

  `θ + bArg ψ p (−θ) = θ + (−θ) − S = −S`

is constant: **the `+θ` from the `z` factor cancels the slope of the argument exactly.** The
cancellation is `Σ pⱼ = 2` again — the same normalisation that makes `F` starlike.
-/

open Set Metric Complex Finset Real

namespace LeanEval.ExtBoundary

open LeanEval.Starlike LeanEval.CircleBoundary LeanEval.CircleProduct

variable {n : ℕ} {zs : Fin n → ℂ} {ψ p : Fin n → ℝ}

theorem lift_at_boundary (hzs : ∀ j, zs j = Complex.exp ((ψ j : ℂ) * Complex.I))
    {θ : ℝ} (hpos : ∀ j, 0 < Real.cos (red (-θ - ψ j) / 2)) :
    CircleProduct.lift zs p (Complex.exp ((-θ : ℝ) * Complex.I))
      = ((bMod ψ p (-θ) : ℝ) : ℂ) * Complex.exp (((bArg ψ p (-θ) : ℝ) : ℂ) * Complex.I) := by
  rw [← lift_boundary ψ p hpos, CircleProduct.lift]
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  congr 2
  rw [hzs j, div_eq_mul_inv, ← Complex.exp_neg, ← Complex.exp_add]
  congr 1
  push_cast
  ring

/-- **The image of an arc is a segment.** On any arc avoiding the antipodes, `F` has constant
argument; the modulus is the elementary product. -/
theorem ext_boundary (hzs : ∀ j, zs j = Complex.exp ((ψ j : ℂ) * Complex.I))
    (hsum : ∑ j, p j = 2) {θ : ℝ} (hpos : ∀ j, 0 < Real.cos (red (-θ - ψ j) / 2))
    (k : Fin n → ℤ) (hk : ∀ j, -θ - ψ j - (k j : ℝ) * (2 * π) ∈ Ioc (-π) π) :
    ext zs p (Complex.exp ((θ : ℂ) * Complex.I))
      = ((bMod ψ p (-θ) : ℝ) : ℂ)
        * Complex.exp (((-(∑ j, p j * (ψ j + (k j : ℝ) * (2 * π))) / 2 : ℝ) : ℂ) * Complex.I) := by
  have hinv : (Complex.exp ((θ : ℂ) * Complex.I))⁻¹ = Complex.exp ((-θ : ℝ) * Complex.I) := by
    rw [← Complex.exp_neg]
    congr 1
    push_cast
    ring
  have harg : θ + bArg ψ p (-θ) = -(∑ j, p j * (ψ j + (k j : ℝ) * (2 * π))) / 2 := by
    rw [bArg_affine ψ p k hk, hsum]
    ring
  rw [Starlike.ext, hinv, lift_at_boundary hzs hpos]
  rw [show (Complex.exp ((θ : ℂ) * Complex.I) * (((bMod ψ p (-θ) : ℝ) : ℂ)
        * Complex.exp (((bArg ψ p (-θ) : ℝ) : ℂ) * Complex.I)))
      = ((bMod ψ p (-θ) : ℝ) : ℂ)
        * (Complex.exp ((θ : ℂ) * Complex.I) * Complex.exp (((bArg ψ p (-θ) : ℝ) : ℂ)
          * Complex.I)) from by ring]
  rw [← Complex.exp_add]
  congr 2
  rw [← harg]
  push_cast
  ring

/-- The modulus on the boundary is the weighted product — the quantity Konyagin–Lev bounds. -/
theorem norm_ext_boundary (hzs : ∀ j, zs j = Complex.exp ((ψ j : ℂ) * Complex.I))
    {θ : ℝ} (hpos : ∀ j, 0 < Real.cos (red (-θ - ψ j) / 2)) :
    ‖Starlike.ext zs p (Complex.exp ((θ : ℂ) * Complex.I))‖ = bMod ψ p (-θ) := by
  have hinv : (Complex.exp ((θ : ℂ) * Complex.I))⁻¹ = Complex.exp ((-θ : ℝ) * Complex.I) := by
    rw [← Complex.exp_neg]
    congr 1
    push_cast
    ring
  rw [Starlike.ext, hinv, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul, CircleProduct.lift,
    Complex.norm_exp, Complex.re_sum]
  have hterm : ∀ j : Fin n, ((p j : ℂ)
      * Complex.log (1 + Complex.exp (((-θ : ℝ) : ℂ) * Complex.I) / zs j)).re
      = p j * Real.log (2 * |Real.cos (red (-θ - ψ j) / 2)|) := by
    intro j
    have hq : (1 : ℂ) + Complex.exp (((-θ : ℝ) : ℂ) * Complex.I) / zs j
        = 1 + Complex.exp (((-θ - ψ j : ℝ) : ℂ) * Complex.I) := by
      rw [hzs j, div_eq_mul_inv, ← Complex.exp_neg, ← Complex.exp_add]
      congr 2
      push_cast
      ring
    rw [hq]
    simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero,
      Complex.log_re]
    rw [norm_one_add_exp_boundary]
  rw [Finset.sum_congr rfl fun j _ => hterm j, Real.exp_sum, bMod]
  refine Finset.prod_congr rfl fun j _ => ?_
  have hp' : 0 < 2 * |Real.cos (red (-θ - ψ j) / 2)| := by
    have h := hpos j
    rw [abs_of_pos h]
    linarith
  rw [show (2 * |Real.cos ((-θ - ψ j) / 2)|) = 2 * |Real.cos (red (-θ - ψ j) / 2)| from by
    rw [abs_cos_red_half]]
  rw [Real.rpow_def_of_pos hp']
  ring_nf

/-! ### The jump, and the total turn

Crossing `zⱼ` changes exactly one reduction offset, by one. The direction of the segment therefore
jumps by `π pⱼ = 2π rⱼ` — Eremenko's "the angles between the segments are `2πpⱼ/n`" — and the jumps
sum to `π·Σpⱼ = 2π`, one full turn. Both are arithmetic on the constant produced by `ext_boundary`.
-/

/-- The constant direction attached to an arc with reduction offsets `k`. -/
noncomputable def spikeArg (ψ p : Fin n → ℝ) (k : Fin n → ℤ) : ℝ :=
  -(∑ j, p j * (ψ j + (k j : ℝ) * (2 * π))) / 2

theorem ext_boundary' (hzs : ∀ j, zs j = Complex.exp ((ψ j : ℂ) * Complex.I))
    (hsum : ∑ j, p j = 2) {θ : ℝ} (hpos : ∀ j, 0 < Real.cos (red (-θ - ψ j) / 2))
    (k : Fin n → ℤ) (hk : ∀ j, -θ - ψ j - (k j : ℝ) * (2 * π) ∈ Ioc (-π) π) :
    Starlike.ext zs p (Complex.exp ((θ : ℂ) * Complex.I))
      = ((bMod ψ p (-θ) : ℝ) : ℂ) * Complex.exp (((spikeArg ψ p k : ℝ) : ℂ) * Complex.I) :=
  ext_boundary hzs hsum hpos k hk

/-- **The jump at a spike is `π pⱼ`.** -/
theorem spikeArg_jump (ψ p : Fin n → ℝ) (k k' : Fin n → ℤ) (j₀ : Fin n)
    (hagree : ∀ j, j ≠ j₀ → k' j = k j) (hj : k' j₀ = k j₀ - 1) :
    spikeArg ψ p k' - spikeArg ψ p k = π * p j₀ := by
  classical
  have hdiff : (∑ j, p j * (ψ j + (k' j : ℝ) * (2 * π)))
      - (∑ j, p j * (ψ j + (k j : ℝ) * (2 * π)))
      = ∑ j, (p j * ((k' j : ℝ) - (k j : ℝ)) * (2 * π)) := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  have hterm : ∀ j ∈ Finset.univ, j ≠ j₀ → p j * ((k' j : ℝ) - (k j : ℝ)) * (2 * π) = 0 := by
    intro j _ hne
    rw [hagree j hne]
    ring
  have hsum' : (∑ j, (p j * ((k' j : ℝ) - (k j : ℝ)) * (2 * π)))
      = p j₀ * ((k' j₀ : ℝ) - (k j₀ : ℝ)) * (2 * π) :=
    Finset.sum_eq_single j₀ hterm (fun h => absurd (Finset.mem_univ j₀) h)
  have hj' : ((k' j₀ : ℝ) - (k j₀ : ℝ)) = -1 := by
    rw [hj]
    push_cast
    ring
  rw [spikeArg, spikeArg]
  have hval : p j₀ * ((k' j₀ : ℝ) - (k j₀ : ℝ)) * (2 * π) = -(p j₀ * (2 * π)) := by
    linear_combination (p j₀ * (2 * π)) * hj'
  have hchain : (∑ j, p j * (ψ j + (k' j : ℝ) * (2 * π)))
      = (∑ j, p j * (ψ j + (k j : ℝ) * (2 * π))) - p j₀ * (2 * π) := by
    have h := hdiff.trans (hsum'.trans hval)
    linarith [h]
  rw [hchain]
  ring

/-- The jumps sum to one full turn. -/
theorem sum_jumps (p : Fin n → ℝ) (hsum : ∑ j, p j = 2) : ∑ j, π * p j = 2 * π := by
  rw [← Finset.mul_sum, hsum]
  ring

end LeanEval.ExtBoundary
