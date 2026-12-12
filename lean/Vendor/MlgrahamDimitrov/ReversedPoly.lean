-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/ReversedPoly.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.InvertedComplement

/-!
# The reversed polynomial on the inverted complement

The conformal-radius half of `d = R` compares a monic polynomial `p` with the Riemann map of the
hedgehog's inverted complement. In that coordinate the natural object is not `p` but its **reverse**

  `q(w) = wⁿ p(1/w)`,

which is again a polynomial, has `q(0) = 1` when `p` is monic, and — crucially — is **non-vanishing
on the whole inverted complement**: a zero of `q` at `w ≠ 0` is a zero of `p` at `w⁻¹`, and all of
`p`'s zeros lie inside the hedgehog.

That last property is what lets the maximum principle be applied to `q` and its relatives without
any zero-tracking, and Mathlib supplies both facts about `Polynomial.reverse` directly.
-/

open Polynomial LeanEval.Hedgehog LeanEval.InvertedComplement

namespace LeanEval.ReversedPoly

variable {ι : Type*} {b : ι → ℂ} {p : ℂ[X]}

/-- `q(w) = wⁿ p(1/w)`, i.e. `Polynomial.reverse p`. -/
theorem eval_reverse_mul {w : ℂ} (hw : w ≠ 0) (p : ℂ[X]) :
    (reverse p).eval w = w ^ p.natDegree * p.eval w⁻¹ := by
  haveI : Invertible w⁻¹ := invertibleOfNonzero (inv_ne_zero hw)
  have h := eval₂_reverse_mul_pow (RingHom.id ℂ) w⁻¹ p
  simp only [eval₂_eq_eval_map, Polynomial.map_id] at h
  rw [show (⅟(w⁻¹) : ℂ) = w from by simp [invOf_eq_inv]] at h
  have h2 : (eval w (reverse p) * w⁻¹ ^ p.natDegree) * w ^ p.natDegree
      = eval w⁻¹ p * w ^ p.natDegree := by rw [h]
  rw [mul_assoc, ← mul_pow, inv_mul_cancel₀ hw, one_pow, mul_one] at h2
  rw [h2, mul_comm]

/-- A monic polynomial's reverse has constant term `1`. -/
theorem eval_reverse_zero (hp : p.Monic) : (reverse p).eval 0 = 1 := by
  rw [← coeff_zero_eq_eval_zero, coeff_zero_reverse, hp.leadingCoeff]

/-- **The reverse is zero-free on the inverted complement.** -/
theorem eval_reverse_ne_zero (hp : p.Monic) (hroots : ∀ z : ℂ, p.eval z = 0 → z ∈ hedgehog b)
    {w : ℂ} (hw : w ∈ invCompl b) : (reverse p).eval w ≠ 0 := by
  rcases eq_or_ne w 0 with rfl | hw0
  · rw [eval_reverse_zero hp]; exact one_ne_zero
  · have hnot : w⁻¹ ∉ hedgehog b := hw.resolve_left hw0
    intro hzero
    haveI : Invertible w⁻¹ := invertibleOfNonzero (inv_ne_zero hw0)
    rw [eval_reverse_mul hw0 p, mul_eq_zero] at hzero
    rcases hzero with h | h
    · exact hw0 (pow_eq_zero_iff'.mp h).1
    · exact hnot (hroots _ h)

/-! ### Properties of the Riemann map needed by the maximum-principle step

The comparison function is `G(ω) = q(ω) · (f ω / ω)ⁿ`. Before it can be assembled one needs that
`f` vanishes **only** at `0` on the inverted complement, and that `|f| < 1` there — both immediate
from the Riemann map's bijectivity onto the open unit disc, and both consumed when showing `G` is
zero-free. -/

theorem riemann_map_ne_zero {f : ℂ → ℂ} {b : ι → ℂ}
    (hbij : Set.BijOn f (invCompl b) (Metric.ball 0 1)) (hf0 : f 0 = 0)
    {ω : ℂ} (hω : ω ∈ invCompl b) (hne : ω ≠ 0) : f ω ≠ 0 := by
  intro hzero
  exact hne (hbij.injOn hω zero_mem_invCompl (by rw [hzero, hf0]))

theorem riemann_map_norm_lt_one {f : ℂ → ℂ} {b : ι → ℂ}
    (hbij : Set.BijOn f (invCompl b) (Metric.ball 0 1))
    {ω : ℂ} (hω : ω ∈ invCompl b) : ‖f ω‖ < 1 := by
  have := hbij.mapsTo hω
  simpa [Metric.mem_ball, dist_zero_right] using this

end LeanEval.ReversedPoly
