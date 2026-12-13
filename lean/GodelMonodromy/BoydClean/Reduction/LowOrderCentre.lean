import GodelMonodromy.BoydClean.Schur.Affine

namespace BoydClean

open PowerSeries Finset

noncomputable section

theorem logDerivCoeff_one_eq {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) :
    logDerivCoeff g 1 = coeff 1 g / coeff 0 g := by
  have h := coeff_succ_eq_sum_logDerivCoeff hg 0
  have hg0 : coeff 0 g ≠ 0 := by rwa [coeff_zero_eq_constantCoeff_apply]
  simp only [Nat.cast_zero, zero_add, one_mul, range_one, sum_singleton, Nat.sub_zero] at h
  field_simp
  linarith

theorem logDerivCoeff_two_eq {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) :
    logDerivCoeff g 2 = (2 * coeff 2 g - coeff 1 g ^ 2 / coeff 0 g) / coeff 0 g := by
  have h := coeff_succ_eq_sum_logDerivCoeff hg 1
  have hg0 : coeff 0 g ≠ 0 := by rwa [coeff_zero_eq_constantCoeff_apply]
  rw [sum_range_succ, sum_range_one, logDerivCoeff_one_eq hg] at h
  norm_num at h
  rw [← coeff_zero_eq_constantCoeff_apply] at h
  have h' : logDerivCoeff g 2 * coeff 0 g = 2 * coeff 2 g - coeff 1 g / coeff 0 g * coeff 1 g := by
    linarith
  rw [eq_div_iff hg0, h']
  ring

theorem logDerivCoeff_inv {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) (n : ℕ) :
    logDerivCoeff g⁻¹ n = -logDerivCoeff g n := by
  have hinv : constantCoeff g⁻¹ ≠ 0 := by
    rw [PowerSeries.constantCoeff_inv]; exact inv_ne_zero hg
  have h := logDerivCoeff_mul hg hinv n
  rw [PowerSeries.mul_inv_cancel _ hg, ← map_one C, logDerivCoeff_C] at h
  linarith

theorem logDerivCoeff_linear_two {u v : ℝ} (hu : u ≠ 0) :
    logDerivCoeff (C u + C v * X) 2 = -(v / u) ^ 2 := by
  rw [logDerivCoeff_two_eq (by simpa using hu)]
  simp [coeff_X, coeff_C]
  ring

theorem centreSeries_one (γ : ℕ → ℝ) : centreSeries γ 1 = C (γ 0) := by
  simp [centreSeries, schurOfParams, inverseSchurStep]

theorem logDerivCentre_one (γ : ℕ → ℝ) : logDerivCentre γ 1 = 0 := by
  rw [logDerivCentre, centreSeries_one, logDerivCoeff_C]

theorem centreSeries_two (γ : ℕ → ℝ) :
    centreSeries γ 2 = (C (γ 0) + C (γ 1) * X) * (C 1 + C (γ 0 * γ 1) * X)⁻¹ := by
  simp only [centreSeries, schurOfParams, inverseSchurStep, mul_zero, add_zero, inv_one, mul_one,
    zero_add, map_mul, map_one]
  congr 1
  · ring
  · congr 1; ring

theorem logDerivCentre_two (γ : ℕ → ℝ) (h0 : γ 0 ≠ 0) :
    logDerivCentre γ 2 = -γ 1 ^ 2 * (1 / γ 0 ^ 2 - γ 0 ^ 2) := by
  have hden : constantCoeff (C 1 + C (γ 0 * γ 1) * X : ℝ⟦X⟧) ≠ 0 := by simp
  have hnum : constantCoeff (C (γ 0) + C (γ 1) * X : ℝ⟦X⟧) ≠ 0 := by simpa using h0
  rw [logDerivCentre, centreSeries_two, logDerivCoeff_mul hnum
      (by rw [PowerSeries.constantCoeff_inv]; exact inv_ne_zero hden),
    logDerivCoeff_inv hden, logDerivCoeff_linear_two h0, logDerivCoeff_linear_two one_ne_zero]
  field_simp
  ring

theorem coeff_succ_inverseSchurStep (γ : ℝ) (f : ℝ⟦X⟧) (n : ℕ) :
    coeff (n + 1) (inverseSchurStep γ f) =
      coeff n f - γ * ∑ i ∈ range (n + 1), coeff i (inverseSchurStep γ f) * coeff (n - i) f := by
  have h := congrArg (coeff (n + 1)) (inverseSchurStep_mul_den γ f)
  have e1 : inverseSchurStep γ f * (1 + C γ * X * f) =
      inverseSchurStep γ f + C γ * (X * (inverseSchurStep γ f * f)) := by ring
  rw [e1, map_add, coeff_C_mul, coeff_succ_X_mul, coeff_mul, map_add, coeff_C, coeff_succ_X_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h
  simp only [Nat.add_one_ne_zero, ↓reduceIte, zero_add] at h
  linarith

theorem firstCoeffs_inverseSchurStep (γ : ℝ) (f : ℝ⟦X⟧) :
    coeff 1 (inverseSchurStep γ f) = coeff 0 f - γ * (γ * coeff 0 f) ∧
    coeff 2 (inverseSchurStep γ f) = coeff 1 f - γ * (γ * coeff 1 f +
      coeff 1 (inverseSchurStep γ f) * coeff 0 f) ∧
    coeff 3 (inverseSchurStep γ f) = coeff 2 f - γ * (γ * coeff 2 f +
      coeff 1 (inverseSchurStep γ f) * coeff 1 f + coeff 2 (inverseSchurStep γ f) * coeff 0 f) ∧
    coeff 4 (inverseSchurStep γ f) = coeff 3 f - γ * (γ * coeff 3 f +
      coeff 1 (inverseSchurStep γ f) * coeff 2 f + coeff 2 (inverseSchurStep γ f) * coeff 1 f +
      coeff 3 (inverseSchurStep γ f) * coeff 0 f) ∧
    coeff 5 (inverseSchurStep γ f) = coeff 4 f - γ * (γ * coeff 4 f +
      coeff 1 (inverseSchurStep γ f) * coeff 3 f + coeff 2 (inverseSchurStep γ f) * coeff 2 f +
      coeff 3 (inverseSchurStep γ f) * coeff 1 f + coeff 4 (inverseSchurStep γ f) * coeff 0 f) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [coeff_succ_inverseSchurStep] <;>
    simp [sum_range_succ, coeff_zero_inverseSchurStep]

theorem logDerivCoeff_succ_eq_div {g : ℝ⟦X⟧} (hg : coeff 0 g ≠ 0) (n : ℕ) :
    logDerivCoeff g (n + 1) = (((n : ℝ) + 1) * coeff (n + 1) g -
      ∑ i ∈ range n, logDerivCoeff g (i + 1) * coeff (n - i) g) / coeff 0 g := by
  have h := coeff_succ_eq_sum_logDerivCoeff (by rwa [← coeff_zero_eq_constantCoeff_apply]) n
  rw [sum_range_succ, Nat.sub_self] at h
  rw [eq_div_iff hg]
  linarith

theorem firstLogDerivCoeffs {g : ℝ⟦X⟧} (hg : coeff 0 g ≠ 0) :
    logDerivCoeff g 1 = coeff 1 g / coeff 0 g ∧
    logDerivCoeff g 2 = (2 * coeff 2 g - logDerivCoeff g 1 * coeff 1 g) / coeff 0 g ∧
    logDerivCoeff g 3 = (3 * coeff 3 g - logDerivCoeff g 1 * coeff 2 g -
      logDerivCoeff g 2 * coeff 1 g) / coeff 0 g ∧
    logDerivCoeff g 4 = (4 * coeff 4 g - logDerivCoeff g 1 * coeff 3 g -
      logDerivCoeff g 2 * coeff 2 g - logDerivCoeff g 3 * coeff 1 g) / coeff 0 g ∧
    logDerivCoeff g 5 = (5 * coeff 5 g - logDerivCoeff g 1 * coeff 4 g -
      logDerivCoeff g 2 * coeff 3 g - logDerivCoeff g 3 * coeff 2 g -
      logDerivCoeff g 4 * coeff 1 g) / coeff 0 g := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [logDerivCoeff_succ_eq_div hg] <;>
    norm_num [sum_range_succ] <;> ring

theorem centreSeries_succ (γ : ℕ → ℝ) (m : ℕ) :
    centreSeries γ (m + 1) = inverseSchurStep (γ 0) (centreSeries (fun j => γ (j + 1)) m) := rfl

end

end BoydClean
