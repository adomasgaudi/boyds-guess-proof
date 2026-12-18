import GodelMonodromy.BoydClean.Schur.Mobius
import GodelMonodromy.BoydClean.Schur.Shift

namespace BoydClean

open PowerSeries Finset

noncomputable section

def schurStep (g : ℝ⟦X⟧) : ℝ⟦X⟧ := shift (mobius (coeff 0 g) g)

def schurSeq (g : ℝ⟦X⟧) : ℕ → ℝ⟦X⟧
  | 0 => g
  | k + 1 => schurStep (schurSeq g k)

def schurParam (g : ℝ⟦X⟧) (j : ℕ) : ℝ := coeff 0 (schurSeq g j)

def inverseSchurStep (γ : ℝ) (f : ℝ⟦X⟧) : ℝ⟦X⟧ := (C γ + X * f) * (1 + C γ * X * f)⁻¹

theorem schurParam_zero (g : ℝ⟦X⟧) : schurParam g 0 = coeff 0 g := rfl

theorem schurSeq_schurStep (g : ℝ⟦X⟧) (j : ℕ) : schurSeq (schurStep g) j = schurSeq g (j + 1) := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [schurSeq, ih]

theorem schurParam_schurStep (g : ℝ⟦X⟧) (j : ℕ) :
    schurParam (schurStep g) j = schurParam g (j + 1) := by
  simp only [schurParam, schurSeq_schurStep]

theorem schurStep_eq_zero_of_sq_eq_one {g : ℝ⟦X⟧} (h : (coeff 0 g) ^ 2 = 1) : schurStep g = 0 := by
  rw [schurStep, mobius_eq_zero_of_mul_coeff_zero_eq_one (by rw [← sq]; exact h), shift_zero]

theorem constantCoeff_inverseSchurStep_den (γ : ℝ) (f : ℝ⟦X⟧) :
    constantCoeff (1 + C γ * X * f) = 1 := by
  simp

theorem inverseSchurStep_mul_den (γ : ℝ) (f : ℝ⟦X⟧) :
    inverseSchurStep γ f * (1 + C γ * X * f) = C γ + X * f := by
  rw [inverseSchurStep, mul_assoc, PowerSeries.inv_mul_cancel _
    (by rw [constantCoeff_inverseSchurStep_den]; exact one_ne_zero), mul_one]

theorem coeff_zero_inverseSchurStep (γ : ℝ) (f : ℝ⟦X⟧) : coeff 0 (inverseSchurStep γ f) = γ := by
  rw [inverseSchurStep, coeff_zero_eq_constantCoeff_apply, map_mul, PowerSeries.constantCoeff_inv,
    constantCoeff_inverseSchurStep_den]
  simp

theorem schurStep_mul_den {g : ℝ⟦X⟧} (h : (coeff 0 g) ^ 2 ≠ 1) :
    g * (1 + C (coeff 0 g) * X * schurStep g) = C (coeff 0 g) + X * schurStep g := by
  have h1 : coeff 0 g * coeff 0 g ≠ 1 := by rw [← sq]; exact h
  have hX : X * schurStep g = mobius (coeff 0 g) g := X_mul_shift (coeff_zero_mobius_self g)
  have hm := mobius_mul_den h1
  rw [mul_assoc (C (coeff 0 g)), hX]
  linear_combination (-1 : ℝ⟦X⟧) * hm

theorem schurStep_eq_of_mul_den {g f : ℝ⟦X⟧} (h : (coeff 0 g) ^ 2 ≠ 1)
    (hrel : g * (1 + C (coeff 0 g) * X * f) = C (coeff 0 g) + X * f) : schurStep g = f := by
  have h1 : coeff 0 g * coeff 0 g ≠ 1 := by rw [← sq]; exact h
  have hXf : X * f = mobius (coeff 0 g) g := by
    have e : X * f * (1 - C (coeff 0 g) * g) = g - C (coeff 0 g) := by
      linear_combination (-1 : ℝ⟦X⟧) * hrel
    rw [mobius, ← e, mul_assoc, PowerSeries.mul_inv_cancel _ (mobius_den_ne_zero h1), mul_one]
  rw [schurStep, ← hXf, shift_X_mul]

theorem inverseSchurStep_schurStep {g : ℝ⟦X⟧} (h : (coeff 0 g) ^ 2 ≠ 1) :
    inverseSchurStep (coeff 0 g) (schurStep g) = g := by
  have hu : (1 + C (coeff 0 g) * X * schurStep g) * (1 + C (coeff 0 g) * X * schurStep g)⁻¹ = 1 :=
    PowerSeries.mul_inv_cancel _ (by rw [constantCoeff_inverseSchurStep_den]; exact one_ne_zero)
  rw [inverseSchurStep, ← schurStep_mul_den h, mul_assoc, hu, mul_one]

theorem schurStep_inverseSchurStep {γ : ℝ} (hγ : γ ^ 2 ≠ 1) (f : ℝ⟦X⟧) :
    schurStep (inverseSchurStep γ f) = f := by
  have h0 := coeff_zero_inverseSchurStep γ f
  apply schurStep_eq_of_mul_den (by rw [h0]; exact hγ)
  rw [h0]
  exact inverseSchurStep_mul_den γ f

theorem IsSchur.schurStep {g : ℝ⟦X⟧} (hg : IsSchur g) : IsSchur (schurStep g) := by
  rcases lt_or_eq_of_le hg.sq_coeff_zero_le_one with h | h
  · exact (hg.mobius_image h.le (by nlinarith)).shift_of_coeff_zero (coeff_zero_mobius_self g)
  · rw [schurStep_eq_zero_of_sq_eq_one h]; exact isSchur_zero

theorem IsSchur.inverseSchurStep {f : ℝ⟦X⟧} (hf : IsSchur f) {γ : ℝ} (hγ : γ ^ 2 ≤ 1) :
    IsSchur (inverseSchurStep γ f) := by
  have h := hf.X_mul.mobius_image (γ := -γ) (by nlinarith) (by rw [coeff_zero_X_mul]; simp)
  have e : mobius (-γ) (X * f) = BoydClean.inverseSchurStep γ f := by
    rw [mobius, BoydClean.inverseSchurStep, map_neg]; ring_nf
  rwa [e] at h

theorem IsSchur.schurSeq {g : ℝ⟦X⟧} (hg : IsSchur g) (j : ℕ) : IsSchur (schurSeq g j) := by
  induction j with
  | zero => exact hg
  | succ j ih => exact ih.schurStep

theorem IsSchur.abs_schurParam_le_one {g : ℝ⟦X⟧} (hg : IsSchur g) (j : ℕ) : |schurParam g j| ≤ 1 :=
  (hg.schurSeq j).abs_coeff_zero_le_one

theorem schurStep_neg (g : ℝ⟦X⟧) : schurStep (-g) = -schurStep g := by
  rw [schurStep, schurStep, map_neg, mobius_neg, shift_neg]

theorem schurSeq_neg (g : ℝ⟦X⟧) (j : ℕ) : schurSeq (-g) j = -schurSeq g j := by
  induction j with
  | zero => rfl
  | succ j ih => simp only [schurSeq, ih, schurStep_neg]

theorem schurParam_neg (g : ℝ⟦X⟧) (j : ℕ) : schurParam (-g) j = -schurParam g j := by
  simp only [schurParam, schurSeq_neg, map_neg]

end

end BoydClean
