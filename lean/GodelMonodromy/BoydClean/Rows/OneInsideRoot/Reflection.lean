import GodelMonodromy.BoydClean.Schur.Algorithm

namespace BoydClean

open PowerSeries Finset

noncomputable section

def reflectZ : ℝ⟦X⟧ →+* ℝ⟦X⟧ := rescale (-1 : ℝ)

theorem coeff_reflectZ (g : ℝ⟦X⟧) (n : ℕ) : coeff n (reflectZ g) = (-1) ^ n * coeff n g := by
  rw [reflectZ, coeff_rescale]

theorem reflectZ_X : reflectZ (X : ℝ⟦X⟧) = -X := by
  ext n; rw [coeff_reflectZ, map_neg, coeff_X]; split_ifs with h <;> simp [h]

theorem reflectZ_C (c : ℝ) : reflectZ (C c) = C c := by
  ext n; rw [coeff_reflectZ, coeff_C]; split_ifs with h <;> simp [h]

theorem isSchur_reflectZ {g : ℝ⟦X⟧} (hg : IsSchur g) : IsSchur (reflectZ g) := by
  intro N p
  have h := hg N (reflectZ p)
  have e : ∀ q : ℝ⟦X⟧, ∀ j, (coeff j (reflectZ q)) ^ 2 = (coeff j q) ^ 2 := by
    intro q j
    rw [coeff_reflectZ, mul_pow, ← pow_mul, mul_comm j 2, pow_mul]
    norm_num
  have hinv : reflectZ (reflectZ p) = p := by
    ext n; rw [coeff_reflectZ, coeff_reflectZ, ← mul_assoc, ← mul_pow]; norm_num
  calc ∑ j ∈ range N, (coeff j (reflectZ g * p)) ^ 2
      = ∑ j ∈ range N, (coeff j (g * reflectZ p)) ^ 2 := by
        apply sum_congr rfl
        intro j _
        have hm : reflectZ (g * reflectZ p) = reflectZ g * p := by
          rw [map_mul, hinv]
        rw [← e (g * reflectZ p) j, hm]
    _ ≤ ∑ j ∈ range N, (coeff j (reflectZ p)) ^ 2 := h
    _ = ∑ j ∈ range N, (coeff j p) ^ 2 := sum_congr rfl fun j _ => e p j

theorem schurStep_reflectZ (g : ℝ⟦X⟧) : schurStep (reflectZ g) = -reflectZ (schurStep g) := by
  have h0 : coeff 0 (reflectZ g) = coeff 0 g := by rw [coeff_reflectZ]; simp
  by_cases h : (coeff 0 g) ^ 2 = 1
  · rw [schurStep_eq_zero_of_sq_eq_one (by rw [h0]; exact h), schurStep_eq_zero_of_sq_eq_one h]
    simp
  · apply schurStep_eq_of_mul_den (by rw [h0]; exact h)
    have e := congrArg reflectZ (schurStep_mul_den h)
    rw [h0]
    simp only [map_mul, map_add, map_one, reflectZ_X, reflectZ_C] at e
    linear_combination e

theorem schurParam_reflectZ (g : ℝ⟦X⟧) (j : ℕ) :
    schurParam (reflectZ g) j = (-1) ^ j * schurParam g j := by
  have hseq : ∀ j, schurSeq (reflectZ g) j = C ((-1 : ℝ) ^ j) * reflectZ (schurSeq g j) := by
    intro j
    induction j with
    | zero => simp [schurSeq]
    | succ j ih =>
      rw [schurSeq, schurSeq, ih]
      rcases neg_one_pow_eq_or ℝ j with h | h <;> rw [h]
      · simp [schurStep_reflectZ, pow_succ, h]
      · simp [schurStep_neg, schurStep_reflectZ, pow_succ, h]
  rw [schurParam, hseq, coeff_C_mul, coeff_reflectZ, schurParam]
  simp

theorem sq_schurParam_reflectZ (g : ℝ⟦X⟧) (j : ℕ) :
    schurParam (reflectZ g) j ^ 2 = schurParam g j ^ 2 := by
  rw [schurParam_reflectZ, mul_pow, ← pow_mul, mul_comm j 2, pow_mul]
  norm_num

end

end BoydClean
