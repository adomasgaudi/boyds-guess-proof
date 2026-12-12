-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/StarArms.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Mathlib
import Vendor.MlgrahamDimitrov.ExtRiemann
import Vendor.MlgrahamDimitrov.KonyaginLev

/-!
# The arms of the star, and Konyagin–Lev

On the unit circle `‖F(b)‖ = ∏ⱼ‖zⱼ + b⁻¹‖^{pⱼ}` — the elementary product, in the normalisation
`Σpⱼ = 2`. Konyagin–Lev, stated for weights summing to `n`, therefore says that some boundary point
has

  `‖F(b)‖ ≥ 4^{1/n}` ,

and every boundary point lies in the omitted set. So the star traced by `F` reaches out to at least
`4^{1/n}` in some direction, while the whole omitted set has transfinite diameter at most `1`.
-/

open Set Metric Complex
open scoped Topology

namespace LeanEval.StarArms

open LeanEval.CircleProduct LeanEval.Starlike LeanEval.ExtImage LeanEval.ExtRiemann

variable {n : ℕ} {zs : Fin n → ℂ} {p : Fin n → ℝ}

/-- On the circle, the modulus of the exterior map is the elementary product. -/
theorem norm_extC_boundary (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) {b : ℂ} (hb : ‖b‖ = 1) :
    ‖extC zs p b‖ = ∏ j, ‖zs j + b⁻¹‖ ^ p j := by
  rw [extC, norm_mul, hb, one_mul, norm_liftC hzs hp]

/-- Rescaling the weights: the `Σpⱼ = 2` product is the `Σpⱼ = n` product to the power `2/n`. -/
theorem prod_rescale {x : Fin n → ℝ} (hx : ∀ j, 0 ≤ x j) {c : ℝ} (hc : 0 < c) :
    (∏ j, x j ^ (c * p j)) = (∏ j, x j ^ p j) ^ c := by
  have hterm : ∀ j : Fin n, x j ^ (c * p j) = (x j ^ p j) ^ c := by
    intro j
    rw [mul_comm, Real.rpow_mul (hx j)]
  rw [Finset.prod_congr rfl fun j _ => hterm j]
  exact Real.finsetProd_rpow _ _ (fun j _ => Real.rpow_nonneg (hx j) _) c -- PORT: finset_sum/prod -> finsetSum/Prod (Mathlib rename)

/-- **Some arm of the star reaches `4^{1/n}`** — Konyagin–Lev in the `Σpⱼ = 2` normalisation. -/
theorem exists_boundary_ge (hn : 0 < n) (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j)
    (hsum : ∑ j, p j = 2) :
    ∃ b : ℂ, ‖b‖ = 1 ∧ (4 : ℝ) ^ ((1 : ℝ) / n) ≤ ‖extC zs p b‖ := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  set c : ℝ := (n : ℝ) / 2 with hc
  have hcpos : 0 < c := by rw [hc]; positivity
  set pk : Fin n → ℝ := fun j => c * p j with hpk
  have hpkpos : ∀ j, 0 < pk j := fun j => mul_pos hcpos (hp j)
  have hpksum : ∑ j, pk j = (n : ℝ) := by
    rw [hpk, ← Finset.mul_sum, hsum, hc]
    field_simp
  obtain ⟨z, hz1, hz2⟩ := LeanEval.KonyaginLev.konyagin_lev (zs := zs) (p := pk)
    hzs hpkpos hn (le_refl n) hpksum
  have hzne : z ≠ 0 := by
    intro h
    rw [h, norm_zero] at hz1
    norm_num at hz1
  refine ⟨z⁻¹, by rw [norm_inv, hz1, inv_one], ?_⟩
  have hinv : (z⁻¹)⁻¹ = z := inv_inv z
  rw [norm_extC_boundary hzs hp (by rw [norm_inv, hz1, inv_one]), hinv]
  -- rescale the exponents
  set A : ℝ := ∏ j, ‖zs j + z‖ ^ p j with hA
  have hA0 : 0 ≤ A := Finset.prod_nonneg fun j _ => Real.rpow_nonneg (norm_nonneg _) _
  have hrescale : (∏ j, ‖zs j + z‖ ^ pk j) = A ^ c :=
    prod_rescale (fun j => norm_nonneg _) hcpos
  rw [hrescale] at hz2
  -- `A^c ≥ 2` with `c = n/2` gives `A ≥ 4^{1/n}`
  have hApos : 0 < A := by
    rcases eq_or_lt_of_le hA0 with h | h
    · exfalso
      rw [← h] at hz2
      rw [Real.zero_rpow (ne_of_gt hcpos)] at hz2
      linarith
    · exact h
  have hkey : (4 : ℝ) ^ ((1 : ℝ) / n) ≤ A := by
    have h2 : (2 : ℝ) ^ ((1 : ℝ) / c) ≤ (A ^ c) ^ ((1 : ℝ) / c) :=
      Real.rpow_le_rpow (by norm_num) hz2 (by positivity)
    rw [← Real.rpow_mul hA0, mul_one_div, div_self (ne_of_gt hcpos), Real.rpow_one] at h2
    have hexp : (1 : ℝ) / c = 2 / n := by
      rw [hc]
      field_simp
    rw [hexp] at h2
    have h4 : (4 : ℝ) ^ ((1 : ℝ) / n) = (2 : ℝ) ^ ((2 : ℝ) / n) := by
      rw [show (4 : ℝ) = (2 : ℝ) ^ (2 : ℝ) by
        rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]; norm_num,
        ← Real.rpow_mul (by norm_num)]
      ring_nf
    rw [h4]
    exact h2
  exact hkey

/-- Every boundary point lies in the omitted set. -/
theorem boundary_subset_omitted (hzs : ∀ j, ‖zs j‖ = 1) (hp : ∀ j, 0 < p j) (hsum : ∑ j, p j = 2) :
    extC zs p '' sphere (0 : ℂ) 1 ⊆ omitted zs p := by
  rintro _ ⟨b, hb, rfl⟩
  have hb1 : ‖b‖ = 1 := by simpa [mem_sphere_iff_norm] using hb
  exact boundary_notMem_image hzs hp hsum hb1

end LeanEval.StarArms
