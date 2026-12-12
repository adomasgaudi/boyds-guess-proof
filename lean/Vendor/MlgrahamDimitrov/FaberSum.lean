-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/FaberSum.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib

/-!
# The Faber sum collapses

The Faber estimate rests on one exact algebraic identity: the `n+1` coefficient integrands, weighted
by powers of `z`, sum to a **closed form** with a single simple factor `z·g(w) − 1` in the
denominator. That closed form splits into a piece whose integrand is analytic on the whole disc
(hence integrates to zero) and a piece carrying the factor `w^{−n−1}`, which is where the `r^{−n}`
in the final bound comes from.

This file is the identity, stated pointwise in `ℂ` with no analysis in it. Writing `Gw` for
`G w`, `gpw` for `g' w` and `v = z·w·Gw = z·g(w)`:

  `∑_{j≤n} (gpw/Gw)·(z·Gw)^j · w^{−(n−j+1)} = (gpw/Gw)·w^{−(n+1)}·(v^{n+1} − 1)/(v − 1)`.
-/

open Finset

namespace LeanEval.FaberSum

/-- Splitting a power against the top power: for `j ≤ n`, `w^j / w^{n+1} = 1 / w^{n−j+1}`. -/
theorem pow_mul_inv_pow (w : ℂ) (hw : w ≠ 0) {n j : ℕ} (hj : j ≤ n) :
    w ^ j * (w ^ (n + 1))⁻¹ = (w ^ (n - j + 1))⁻¹ := by
  have h : w ^ (n - j + 1) * w ^ j = w ^ (n + 1) := by
    rw [← pow_add]
    congr 1
    omega
  rw [← h, mul_inv]
  field_simp

/-- **The Faber sum, in closed form.** -/
theorem sum_faber (n : ℕ) {z w Gw gpw : ℂ} (hw : w ≠ 0) (hG : Gw ≠ 0)
    (hv : z * (w * Gw) ≠ 1) :
    ∑ j ∈ range (n + 1), gpw / Gw * (z * Gw) ^ j * (w ^ (n - j + 1))⁻¹
      = gpw / Gw * (w ^ (n + 1))⁻¹
          * ((z * (w * Gw)) ^ (n + 1) - 1) / (z * (w * Gw) - 1) := by
  have hv1 : z * (w * Gw) - 1 ≠ 0 := sub_ne_zero.mpr hv
  have hstep : ∀ j ∈ range (n + 1),
      gpw / Gw * (z * Gw) ^ j * (w ^ (n - j + 1))⁻¹
        = gpw / Gw * (w ^ (n + 1))⁻¹ * (z * (w * Gw)) ^ j := by
    intro j hj
    have hjn : j ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hj)
    rw [← pow_mul_inv_pow w hw hjn]
    have hsplit : (z * (w * Gw)) ^ j = (z * Gw) ^ j * w ^ j := by ring
    rw [hsplit]
    ring
  rw [sum_congr rfl hstep, ← mul_sum, geom_sum_eq hv (n + 1)]
  field_simp

/-- The closed form, split into the piece that will integrate to zero and the piece that carries
`w^{−n−1}`. -/
theorem faber_split (n : ℕ) {z w Gw gpw : ℂ} (hw : w ≠ 0) (hG : Gw ≠ 0)
    (hv : z * (w * Gw) ≠ 1) :
    ∑ j ∈ range (n + 1), gpw / Gw * (z * Gw) ^ j * (w ^ (n - j + 1))⁻¹
      = z ^ (n + 1) * (gpw * Gw ^ n) / (z * (w * Gw) - 1)
        - gpw / Gw * (w ^ (n + 1))⁻¹ / (z * (w * Gw) - 1) := by
  have hv1 : z * (w * Gw) - 1 ≠ 0 := sub_ne_zero.mpr hv
  rw [sum_faber n hw hG hv]
  have hpow : (z * (w * Gw)) ^ (n + 1) = z ^ (n + 1) * w ^ (n + 1) * Gw ^ (n + 1) := by ring
  rw [hpow]
  field_simp
  ring

end LeanEval.FaberSum
