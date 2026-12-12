-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/DetDecay.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.Hadamard

/-!
# Determinant decay from geometric entries

The analytic half of Pólya's argument: once `K` carries monic polynomials of size `ρⁿ` with `ρ < 1`,
the Hankel-type determinants built from them have entries bounded by `C ρ^{i+j}`, and Hadamard's
inequality then forces

  `‖det M‖² ≤ (k C²)^k · ρ^{k(k-1)}`,

which tends to `0` far faster than any `A^k`. Against `IntegerHankel.recurrence_or_one_le_det`,
where the non-rational branch keeps `|det| ≥ 1`, that is the contradiction giving `d(K) ≥ 1`.

This file is pure linear algebra over Hadamard's inequality (`Hadamard`): no contour integrals
appear, because the geometric bound on the entries is taken as the hypothesis.
-/

open Matrix Finset

namespace LeanEval.DetDecay

/-- Row bound: a row with geometrically decaying entries has small squared norm. -/
theorem sum_sq_row_le {k : ℕ} (M : Matrix (Fin k) (Fin k) ℂ) {C ρ : ℝ}
    (hC : 0 ≤ C) (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1)
    (hM : ∀ i j, ‖M i j‖ ≤ C * ρ ^ ((i : ℕ) + (j : ℕ))) (i : Fin k) :
    ∑ j, ‖M i j‖ ^ 2 ≤ (k : ℝ) * C ^ 2 * ρ ^ (2 * (i : ℕ)) := by
  have hterm : ∀ j : Fin k, ‖M i j‖ ^ 2 ≤ C ^ 2 * ρ ^ (2 * (i : ℕ)) := by
    intro j
    have h1 : ‖M i j‖ ^ 2 ≤ (C * ρ ^ ((i : ℕ) + (j : ℕ))) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) (hM i j) 2
    refine h1.trans ?_
    have h2 : (C * ρ ^ ((i : ℕ) + (j : ℕ))) ^ 2
        = C ^ 2 * ρ ^ (2 * (i : ℕ)) * ρ ^ (2 * (j : ℕ)) := by
      rw [mul_pow, ← pow_mul]
      have he : ((i : ℕ) + (j : ℕ)) * 2 = 2 * (i : ℕ) + 2 * (j : ℕ) := by ring
      rw [he, pow_add, mul_assoc]
    rw [h2]
    have h3 : ρ ^ (2 * (j : ℕ)) ≤ 1 := pow_le_one₀ hρ0 hρ1
    calc C ^ 2 * ρ ^ (2 * (i : ℕ)) * ρ ^ (2 * (j : ℕ))
        ≤ C ^ 2 * ρ ^ (2 * (i : ℕ)) * 1 :=
          mul_le_mul_of_nonneg_left h3 (by positivity)
      _ = C ^ 2 * ρ ^ (2 * (i : ℕ)) := mul_one _
  calc ∑ j, ‖M i j‖ ^ 2 ≤ ∑ _j : Fin k, C ^ 2 * ρ ^ (2 * (i : ℕ)) :=
        Finset.sum_le_sum fun j _ => hterm j
    _ = (k : ℝ) * C ^ 2 * ρ ^ (2 * (i : ℕ)) := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        ring

/-- **Determinant decay.** Hadamard's inequality applied to geometrically decaying entries. -/
theorem norm_det_sq_le_of_geometric {k : ℕ} (M : Matrix (Fin k) (Fin k) ℂ) {C ρ : ℝ}
    (hC : 0 ≤ C) (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1)
    (hM : ∀ i j, ‖M i j‖ ≤ C * ρ ^ ((i : ℕ) + (j : ℕ))) :
    ‖M.det‖ ^ 2 ≤ ∏ i : Fin k, ((k : ℝ) * C ^ 2 * ρ ^ (2 * (i : ℕ))) := by
  refine (Submission.norm_det_sq_le_prod_sum_norm_sq M).trans ?_
  refine Finset.prod_le_prod₀ (fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _) ?_ -- PORT: prod_le_prod -> prod_le_prod₀ (Mathlib rename)
  exact fun i _ => sum_sq_row_le M hC hρ0 hρ1 hM i

/-- The bound in closed form: `(k C²)^k · ρ^{k(k−1)}`. The exponent `k(k−1)` is quadratic in `k`
while the prefactor is only exponential, so for `ρ < 1` this tends to `0` — the decay that
contradicts `|det| ≥ 1`. -/
theorem norm_det_sq_le_closed {k : ℕ} (M : Matrix (Fin k) (Fin k) ℂ) {C ρ : ℝ}
    (hC : 0 ≤ C) (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1)
    (hM : ∀ i j, ‖M i j‖ ≤ C * ρ ^ ((i : ℕ) + (j : ℕ))) :
    ‖M.det‖ ^ 2 ≤ ((k : ℝ) * C ^ 2) ^ k * ρ ^ (k * (k - 1)) := by
  refine (norm_det_sq_le_of_geometric M hC hρ0 hρ1 hM).trans (le_of_eq ?_)
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
    Finset.prod_pow_eq_pow_sum]
  congr 1
  have hsum : ∑ i : Fin k, 2 * (i : ℕ) = 2 * ∑ i : Fin k, (i : ℕ) := by
    rw [Finset.mul_sum]
  have hsum2 : (∑ i : Fin k, (i : ℕ)) * 2 = k * (k - 1) := by
    rw [Fin.sum_univ_eq_sum_range (fun i => i) k]
    exact Finset.sum_range_id_mul_two k
  rw [hsum, ← hsum2]
  ring

end LeanEval.DetDecay
