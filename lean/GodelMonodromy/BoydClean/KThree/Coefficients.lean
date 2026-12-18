import GodelMonodromy.BoydClean.Reduction.LowOrderCentre
import GodelMonodromy.BoydClean.Reduction.LemmaS0

namespace BoydClean.KThree
open PowerSeries Finset

/-- At the first asymmetric index, the normalized coefficient is an integer
plus a term controlled by the Euclidean norm of the logarithmic errors. -/
theorem first_three {g : ℝ⟦X⟧} {R z : ℝ} (a : ℕ → ℝ) {m : ℕ}
    (hR : 0 < R) (hc : 0 < coeff 0 g) (hm : 1 ≤ m) (hm3 : m ≤ 3)
    (hl : ∀ i : ℕ, 1 ≤ i → i ≤ m →
      logDerivCoeff g i = (i : ℝ) * R ^ i * ((if i = m then z else 0) - a i))
    (hs : ∑ i ∈ Icc 1 m, (a i)^2 ≤ 1 / 4) :
    (coeff m g / coeff 0 g / R ^ m - z)^2 ≤ ∑ i ∈ Icc 1 m, (a i)^2 := by
  obtain ⟨h1,h2,h3,_⟩ := firstLogDerivCoeffs hc.ne'
  have step (x y : ℝ) (hy : |y| ≤ x) (hx : 0 ≤ x)
      (hs : a m ^ 2 + x ≤ 1 / 4) :
      (y - a m)^2 ≤ a m ^ 2 + x := by
    have hu : 2 * |a m| + x ≤ 1 := by nlinarith [sq_abs (a m), sq_nonneg (|a m| - 1/2)]
    have hy' := (abs_le.mp hy)
    nlinarith [mul_le_mul_of_nonneg_right hu hx,
      (abs_le.mp (show |y * a m| ≤ x * |a m| by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_right hy (abs_nonneg _))).1,
      mul_nonneg (sub_nonneg.mpr hy'.2) (by linarith : 0 ≤ x + y)]
  interval_cases m
  · have l1 := hl 1 le_rfl le_rfl
    norm_num at l1 hs ⊢
    rw [h1] at l1
    have e : coeff 1 g / coeff 0 g / R - z = -a 1 := by
      rw [l1]; field_simp; ring
    rw [← coeff_zero_eq_constantCoeff_apply, e, neg_sq]
  · have l1 := hl 1 le_rfl (by decide)
    have l2 := hl 2 (by decide) le_rfl
    norm_num at l1 l2
    rw [l1] at h2
    rw [h1] at l1
    rw [h2] at l2
    have e : coeff 2 g / coeff 0 g / R ^ 2 - z = a 1 ^ 2 / 2 - a 2 := by
      rw [div_eq_iff hc.ne'] at l1 l2
      field_simp
      linear_combination l2 - R * a 1 * l1
    rw [show Icc 1 2 = ({1,2} : Finset ℕ) by decide] at hs ⊢
    simp only [sum_insert (by decide : (1 : ℕ) ∉ ({2} : Finset ℕ)), sum_singleton] at hs ⊢
    rw [e, add_comm]
    apply step _ _ _ (sq_nonneg _) (by linarith)
    rw [abs_of_nonneg (by positivity)]
    nlinarith [sq_nonneg (a 1)]
  · have l1 := hl 1 le_rfl (by decide)
    have l2 := hl 2 (by decide) (by decide)
    have l3 := hl 3 (by decide) le_rfl
    norm_num at l1 l2 l3
    rw [l1,l2] at h3
    rw [l1] at h2
    rw [h1] at l1
    rw [h2] at l2
    rw [h3] at l3
    have e : coeff 3 g / coeff 0 g / R ^ 3 - z =
        a 1 * a 2 - a 1 ^ 3 / 6 - a 3 := by
      rw [div_eq_iff hc.ne'] at l1 l2 l3
      field_simp
      linear_combination 2 * l3 - R * a 1 * l2 + (R^2 * a 1 ^ 2 - 4 * R^2 * a 2) * l1
    rw [show Icc 1 3 = ({1,2,3} : Finset ℕ) by decide] at hs ⊢
    norm_num at hs ⊢
    rw [← coeff_zero_eq_constantCoeff_apply, e, ← add_assoc, add_comm]
    apply step _ _ _ (by positivity) (by linarith)
    have ha : |a 1| ≤ 1 := by
      nlinarith [sq_abs (a 1), sq_nonneg (a 2), sq_nonneg (a 3)]
    apply abs_le.mpr
    constructor <;> nlinarith [sq_nonneg (a 1 - a 2), sq_nonneg (a 1 + a 2),
      mul_le_mul_of_nonneg_right (abs_le.mp ha).2 (sq_nonneg (a 1)),
      mul_le_mul_of_nonneg_right (abs_le.mp ha).1 (sq_nonneg (a 1))]

end BoydClean.KThree