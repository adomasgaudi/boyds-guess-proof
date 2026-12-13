import GodelMonodromy.BoydClean.Schur.Algorithm

namespace BoydClean

open PowerSeries Finset

noncomputable section

theorem schurStep_sub_dvd {g g' : ℝ⟦X⟧} {N : ℕ} (hN : 1 ≤ N) (hd : (X : ℝ⟦X⟧) ^ N ∣ g - g') :
    (X : ℝ⟦X⟧) ^ (N - 1) ∣ schurStep g - schurStep g' := by
  have hX1 : (X : ℝ⟦X⟧) ∣ g - g' := (dvd_pow_self _ (by omega)).trans hd
  have hg : coeff 0 g = coeff 0 g' := by
    have := X_dvd_iff.mp hX1
    rw [map_sub, sub_eq_zero, ← coeff_zero_eq_constantCoeff_apply,
      ← coeff_zero_eq_constantCoeff_apply] at this
    exact this
  by_cases h2 : (coeff 0 g) ^ 2 = 1
  · rw [schurStep_eq_zero_of_sq_eq_one h2, schurStep_eq_zero_of_sq_eq_one (hg ▸ h2), sub_self]
    exact dvd_zero _
  · have h2' : (coeff 0 g') ^ 2 ≠ 1 := hg ▸ h2
    have m1 := mobius_mul_den (γ := coeff 0 g) (g := g) (by rw [← sq]; exact h2)
    have m2 := mobius_mul_den (γ := coeff 0 g) (g := g') (by rw [hg, ← sq]; exact h2')
    have x1 : X * schurStep g = mobius (coeff 0 g) g := X_mul_shift (coeff_zero_mobius_self g)
    have x2 : X * schurStep g' = mobius (coeff 0 g) g' := by
      rw [hg]; exact X_mul_shift (coeff_zero_mobius_self g')
    have key :
        X * (schurStep g - schurStep g') * (1 - C (coeff 0 g) * g') * (1 - C (coeff 0 g) * g) =
          C (1 - (coeff 0 g) ^ 2) * (g - g') := by
      rw [map_sub, map_one, map_pow]
      linear_combination (1 - C (coeff 0 g) * g') * (1 - C (coeff 0 g) * g) * x1
        - (1 - C (coeff 0 g) * g') * (1 - C (coeff 0 g) * g) * x2
        + (1 - C (coeff 0 g) * g') * m1 - (1 - C (coeff 0 g) * g) * m2
    have hu : IsUnit ((1 - C (coeff 0 g) * g') * (1 - C (coeff 0 g) * g)) := by
      have hne : 1 - coeff 0 g * coeff 0 g ≠ 0 := by rw [← sq]; exact sub_ne_zero.mpr (Ne.symm h2)
      rw [isUnit_iff_constantCoeff, map_mul, constantCoeff_mobius_den, constantCoeff_mobius_den,
        ← hg]
      exact isUnit_iff_ne_zero.mpr (mul_ne_zero hne hne)
    have h3 : (X : ℝ⟦X⟧) ^ N ∣ X * (schurStep g - schurStep g') := by
      rw [← hu.dvd_mul_right, ← mul_assoc, key]
      exact Dvd.dvd.mul_left hd _
    rw [show N = (N - 1) + 1 by omega, pow_succ'] at h3
    exact (mul_dvd_mul_iff_left X_ne_zero).mp h3

theorem schurParam_eq_of_dvd {g g' : ℝ⟦X⟧} {N : ℕ} (hd : (X : ℝ⟦X⟧) ^ N ∣ g - g') {j : ℕ}
    (hj : j < N) : schurParam g j = schurParam g' j := by
  have hseq : ∀ i, i ≤ N → (X : ℝ⟦X⟧) ^ (N - i) ∣ schurSeq g i - schurSeq g' i := by
    intro i
    induction i with
    | zero => intro _; exact hd
    | succ i ih =>
      intro hi
      rw [show N - (i + 1) = (N - i) - 1 by omega]
      exact schurStep_sub_dvd (by omega) (ih (by omega))
  have hX : (X : ℝ⟦X⟧) ∣ schurSeq g j - schurSeq g' j :=
    (dvd_pow_self _ (by omega)).trans (hseq j hj.le)
  have := X_dvd_iff.mp hX
  rw [map_sub, sub_eq_zero] at this
  simpa [schurParam, coeff_zero_eq_constantCoeff_apply] using this

theorem schurParam_eq_of_coeff_eq {g g' : ℝ⟦X⟧} {N : ℕ} (h : ∀ n < N, coeff n g = coeff n g')
    {j : ℕ} (hj : j < N) : schurParam g j = schurParam g' j :=
  schurParam_eq_of_dvd (X_pow_dvd_iff.mpr (fun n hn => by rw [map_sub, h n hn, sub_self])) hj

end

end BoydClean
