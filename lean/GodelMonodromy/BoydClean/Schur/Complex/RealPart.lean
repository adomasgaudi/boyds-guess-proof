import GodelMonodromy.BoydClean.Schur.Complex.BlaschkeFactor

namespace BoydClean

open PowerSeries Finset

noncomputable section

def rePart (f : ℂ⟦X⟧) : ℝ⟦X⟧ := PowerSeries.mk fun n => (coeff n f).re

theorem coeff_rePart (f : ℂ⟦X⟧) (n : ℕ) : coeff n (rePart f) = (coeff n f).re := by
  simp [rePart, coeff_mk]

theorem coeff_rePart_mul_real (f : ℂ⟦X⟧) (p : ℝ⟦X⟧) (n : ℕ) :
    coeff n (rePart f * p) = (coeff n (f * PowerSeries.map Complex.ofRealHom p)).re := by
  rw [coeff_mul, coeff_mul, Complex.re_sum]
  apply sum_congr rfl
  intro x _
  simp [coeff_rePart, coeff_map, Complex.mul_re]

theorem IsSchurC.isSchur_rePart {f : ℂ⟦X⟧} (hf : IsSchurC f) : IsSchur (rePart f) := by
  intro N p
  have h := hf N (PowerSeries.map Complex.ofRealHom p)
  calc ∑ j ∈ range N, (coeff j (rePart f * p)) ^ 2
      ≤ ∑ j ∈ range N, ‖coeff j (f * PowerSeries.map Complex.ofRealHom p)‖ ^ 2 := by
        apply sum_le_sum
        intro j _
        rw [coeff_rePart_mul_real, Complex.sq_norm]
        have := Complex.re_sq_le_normSq (coeff j (f * PowerSeries.map Complex.ofRealHom p))
        nlinarith
    _ ≤ ∑ j ∈ range N, ‖coeff j (PowerSeries.map Complex.ofRealHom p)‖ ^ 2 := h
    _ = ∑ j ∈ range N, (coeff j p) ^ 2 := by
        apply sum_congr rfl
        intro j _
        simp [coeff_map, Complex.norm_real, sq_abs]

theorem rePart_map_int_mul (A : ℤ⟦X⟧) (f : ℂ⟦X⟧) :
    rePart (PowerSeries.map (Int.castRingHom ℂ) A * f) =
      PowerSeries.map (Int.castRingHom ℝ) A * rePart f := by
  ext n
  rw [coeff_rePart, coeff_mul, coeff_mul, Complex.re_sum]
  apply sum_congr rfl
  intro x _
  simp [coeff_rePart, coeff_map, Complex.mul_re]

end

end BoydClean
