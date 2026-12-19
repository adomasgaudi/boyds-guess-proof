import GodelMonodromy.BoydClean.Schur.Contraction
import Mathlib.RingTheory.PowerSeries.Trunc

namespace BoydClean

open PowerSeries Finset

noncomputable section

def shift (g : ℝ⟦X⟧) : ℝ⟦X⟧ := PowerSeries.mk fun j => coeff (j + 1) g

theorem X_mul_shift {g : ℝ⟦X⟧} (h0 : coeff 0 g = 0) : X * shift g = g := by
  ext j
  rcases j with _ | j
  · simp [h0]
  · rw [coeff_succ_X_mul, shift, coeff_mk]

theorem shift_X_mul (f : ℝ⟦X⟧) : shift (X * f) = f := by
  ext j; rw [shift, coeff_mk, coeff_succ_X_mul]

theorem shift_zero : shift 0 = 0 := by
  ext j; simp [shift]

theorem shift_neg (g : ℝ⟦X⟧) : shift (-g) = -shift g := by
  ext j; simp [shift]

theorem IsSchur.shift_of_coeff_zero {g : ℝ⟦X⟧} (hg : IsSchur g) (h0 : coeff 0 g = 0) :
    IsSchur (shift g) := by
  intro N p
  set q : ℝ⟦X⟧ := ((trunc N p : Polynomial ℝ) : ℝ⟦X⟧) with hq
  have hqc : ∀ j, coeff j q = if j < N then coeff j p else 0 := by
    intro j; rw [hq, Polynomial.coeff_coe, coeff_trunc]
  have hlow : ∀ j < N, coeff j (shift g * p) = coeff j (shift g * q) := by
    intro j hj
    rw [coeff_mul, coeff_mul]
    apply sum_congr rfl
    intro x hx
    have hx2 : x.2 < N := by have := mem_antidiagonal.mp hx; omega
    simp only [hqc, hx2, ↓reduceIte]
  have hsh : ∀ j, coeff j (shift g * q) = coeff (j + 1) (g * q) := by
    intro j
    conv_rhs => rw [← X_mul_shift h0, mul_assoc, coeff_succ_X_mul]
  have h := hg (N + 1) q
  rw [sum_range_succ' (fun j => (coeff j (g * q)) ^ 2)] at h
  rw [sum_range_succ (fun j => (coeff j q) ^ 2), hqc N] at h
  simp only [lt_irrefl, ↓reduceIte] at h
  have e1 : ∑ j ∈ range N, (coeff j (shift g * p)) ^ 2 =
      ∑ j ∈ range N, (coeff (j + 1) (g * q)) ^ 2 := by
    apply sum_congr rfl; intro j hj; rw [hlow j (mem_range.mp hj), hsh]
  have e2 : ∑ j ∈ range N, (coeff j q) ^ 2 = ∑ j ∈ range N, (coeff j p) ^ 2 := by
    apply sum_congr rfl; intro j hj; simp only [hqc, mem_range.mp hj, ↓reduceIte]
  rw [e1, ← e2]
  nlinarith [sq_nonneg (coeff 0 (g * q))]

end

end BoydClean
