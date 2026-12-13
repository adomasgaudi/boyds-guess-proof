import GodelMonodromy.BoydClean.Schur.Contraction
import Mathlib.Tactic.LinearCombination

namespace BoydClean

open PowerSeries Finset

noncomputable section

def mobius (γ : ℝ) (g : ℝ⟦X⟧) : ℝ⟦X⟧ := (g - C γ) * (1 - C γ * g)⁻¹

theorem mobius_sq_identity (a b γ : ℝ) :
    (a - γ * b) ^ 2 - (b - γ * a) ^ 2 = (1 - γ ^ 2) * (a ^ 2 - b ^ 2) := by ring

theorem constantCoeff_mobius_den (γ : ℝ) (g : ℝ⟦X⟧) :
    constantCoeff (1 - C γ * g) = 1 - γ * coeff 0 g := by
  rw [map_sub, map_one, map_mul, constantCoeff_C, ← coeff_zero_eq_constantCoeff_apply]

theorem mobius_den_ne_zero {γ : ℝ} {g : ℝ⟦X⟧} (h : γ * coeff 0 g ≠ 1) :
    constantCoeff (1 - C γ * g) ≠ 0 := by
  rw [constantCoeff_mobius_den]; intro h'; apply h; linarith

theorem mobius_mul_den {γ : ℝ} {g : ℝ⟦X⟧} (h : γ * coeff 0 g ≠ 1) :
    mobius γ g * (1 - C γ * g) = g - C γ := by
  rw [mobius, mul_assoc, PowerSeries.inv_mul_cancel _ (mobius_den_ne_zero h), mul_one]

theorem mobius_eq_zero_of_mul_coeff_zero_eq_one {γ : ℝ} {g : ℝ⟦X⟧} (h : γ * coeff 0 g = 1) :
    mobius γ g = 0 := by
  rw [mobius, PowerSeries.inv_eq_zero.mpr (by rw [constantCoeff_mobius_den, h, sub_self]), mul_zero]

theorem coeff_zero_mobius_self (g : ℝ⟦X⟧) : coeff 0 (mobius (coeff 0 g) g) = 0 := by
  rw [mobius, coeff_zero_eq_constantCoeff_apply, map_mul, map_sub, constantCoeff_C,
    ← coeff_zero_eq_constantCoeff_apply, sub_self, zero_mul]

theorem mobius_neg (γ : ℝ) (g : ℝ⟦X⟧) : mobius (-γ) (-g) = -mobius γ g := by
  rw [mobius, mobius, map_neg]
  ring_nf

theorem IsSchur.mobius_image {g : ℝ⟦X⟧} (hg : IsSchur g) {γ : ℝ} (hγ : γ ^ 2 ≤ 1)
    (h0 : γ * coeff 0 g ≠ 1) : IsSchur (mobius γ g) := by
  intro N p
  set D : ℝ⟦X⟧ := 1 - C γ * g with hD
  have hD0 : constantCoeff D ≠ 0 := mobius_den_ne_zero h0
  obtain ⟨w, hw⟩ : ∃ w, w = D⁻¹ * p := ⟨_, rfl⟩
  have hDw : D * w = p := by rw [hw, ← mul_assoc, PowerSeries.mul_inv_cancel _ hD0, one_mul]
  have hy : mobius γ g * p = g * w - C γ * w := by
    rw [← hDw, ← mul_assoc, mobius_mul_den h0]; ring
  have hp : p = w - C γ * (g * w) := by rw [← hDw, hD]; ring
  have key : ∀ j, (coeff j p) ^ 2 - (coeff j (mobius γ g * p)) ^ 2 =
      (1 - γ ^ 2) * ((coeff j w) ^ 2 - (coeff j (g * w)) ^ 2) := by
    intro j
    rw [hy]
    conv_lhs => rw [hp]
    simp only [map_sub, coeff_C_mul]
    exact mobius_sq_identity _ _ _
  have hsum : ∑ j ∈ range N, ((coeff j p) ^ 2 - (coeff j (mobius γ g * p)) ^ 2) =
      (1 - γ ^ 2) * (∑ j ∈ range N, (coeff j w) ^ 2 - ∑ j ∈ range N, (coeff j (g * w)) ^ 2) := by
    rw [sum_congr rfl (fun j _ => key j), ← mul_sum, sum_sub_distrib]
  have h1 : 0 ≤ (1 - γ ^ 2) *
      (∑ j ∈ range N, (coeff j w) ^ 2 - ∑ j ∈ range N, (coeff j (g * w)) ^ 2) :=
    mul_nonneg (by linarith) (by linarith [hg N w])
  rw [← hsum, sum_sub_distrib] at h1
  linarith

end

end BoydClean
