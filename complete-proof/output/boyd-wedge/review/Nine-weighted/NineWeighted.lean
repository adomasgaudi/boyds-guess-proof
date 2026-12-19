import GodelMonodromy.BoydClean.Schur.LogDerivCoeff
import GodelMonodromy.BoydClean.Schur.Contraction
import Mathlib.Algebra.BigOperators.Module

namespace NineWeighted

open Finset PowerSeries

noncomputable section

/-- The normalized index; the finite sums below start at index one. -/
def x (m j : ℕ) : ℝ := (j : ℝ) / m

private theorem x_pos {m j : ℕ} (hj : j ∈ Ico 1 m) : 0 < x m j := by
  obtain ⟨hl, hr⟩ := mem_Ico.mp hj
  unfold x
  exact div_pos (by exact_mod_cast (show 0 < j by omega))
    (by exact_mod_cast (show 0 < m by omega))

private theorem x_le_one {m j : ℕ} (hj : j ∈ Ico 1 m) : x m j ≤ 1 := by
  have hm : (0 : ℝ) < m := by exact_mod_cast (show 0 < m by have := mem_Ico.mp hj; omega)
  exact (div_le_one hm).2 (by exact_mod_cast (mem_Ico.mp hj).2.le)

private theorem reflect_mem {m i : ℕ} (hi : i ∈ Ico 1 m) : m - i ∈ Ico 1 m := by
  have := mem_Ico.mp hi
  exact mem_Ico.mpr ⟨by omega, by omega⟩

private theorem x_reflect {m i : ℕ} (hi : i ∈ Ico 1 m) : x m (m - i) = 1 - x m i := by
  have hm : (m : ℝ) ≠ 0 := by
    exact_mod_cast (show m ≠ 0 by have := mem_Ico.mp hi; omega)
  rw [x, x, Nat.cast_sub (mem_Ico.mp hi).2.le, sub_div, div_self hm]

private theorem sum_reflect (m : ℕ) (f : ℕ → ℝ) :
    (∑ i ∈ Ico 1 m, f (m - i)) = ∑ i ∈ Ico 1 m, f i := by
  refine sum_bij (fun i _ => m - i) (fun _ hi => reflect_mem hi) ?_ ?_ (fun _ _ => rfl)
  · intro i hi j hj hij
    have := mem_Ico.mp hi
    have := mem_Ico.mp hj
    omega
  · intro j hj
    have := mem_Ico.mp hj
    exact ⟨m - j, reflect_mem hj, by omega⟩

/-- The error series has zero constant coefficient. A finite coefficient norm
only uses the prefix in question, so no truncation of the input is needed. -/
def errorSeries (h : ℕ → ℝ) : ℝ⟦X⟧ := PowerSeries.mk (fun j => if j = 0 then 0 else h j)

private theorem sum_range_eq_sum_Ico_of_zero {f : ℕ → ℝ} (hf : f 0 = 0)
    {n : ℕ} (hn : 1 ≤ n) : (∑ j ∈ range n, f j) = ∑ j ∈ Ico 1 n, f j := by
  rw [sum_range_eq_add_Ico _ hn]
  simp [hf]

/-- Equation (4) follows from the Schur contraction and the coefficient recurrence
below the first mismatch. Here the prefix ends just before N. -/
theorem prefix_contraction {m : ℕ} {g : ℝ⟦X⟧} {h : ℕ → ℝ}
    (hg : BoydClean.IsSchur g)
    (hrec : ∀ j ∈ Ico 1 m, coeff j (g * errorSeries h) = -(x m j * coeff j g)) :
    ∀ N ≤ m, (∑ j ∈ Ico 1 N, x m j ^ 2 * coeff j g ^ 2) ≤ ∑ j ∈ Ico 1 N, h j ^ 2 := by
  intro N hN
  rcases Nat.eq_zero_or_pos N with rfl | hNpos
  · simp
  have h0 : coeff 0 (errorSeries h) = 0 := by simp [errorSeries, coeff_mk]
  have hprod0 : coeff 0 (g * errorSeries h) = 0 := by
    simp only [coeff_zero_eq_constantCoeff_apply] at h0 ⊢
    rw [map_mul, h0, mul_zero]
  have hnorm := hg N (errorSeries h)
  rw [sum_range_eq_sum_Ico_of_zero (by simp [hprod0]) hNpos,
    sum_range_eq_sum_Ico_of_zero (by simp [h0]) hNpos] at hnorm
  calc
    (∑ j ∈ Ico 1 N, x m j ^ 2 * coeff j g ^ 2)
        = ∑ j ∈ Ico 1 N, coeff j (g * errorSeries h) ^ 2 := by
          apply sum_congr rfl
          intro j hj
          rw [hrec j (mem_Ico.mpr ⟨(mem_Ico.mp hj).1, (mem_Ico.mp hj).2.trans_le hN⟩)]
          ring
    _ ≤ ∑ j ∈ Ico 1 N, coeff j (errorSeries h) ^ 2 := hnorm
    _ = ∑ j ∈ Ico 1 N, h j ^ 2 := by
          apply sum_congr rfl
          intro j hj
          have hj0 : j ≠ 0 := by have := (mem_Ico.mp hj).1; omega
          simp [errorSeries, coeff_mk, hj0]

/-- Below the mismatch, the logarithmic derivative is −m times the error.
This supplies the coefficient recurrence required by equation (4). -/
theorem prefix_contraction_of_logDeriv {m : ℕ} {g : ℝ⟦X⟧} {h : ℕ → ℝ}
    (hg : BoydClean.IsSchur g) (hg0 : constantCoeff g ≠ 0)
    (hlog : ∀ j ∈ Ico 1 m, BoydClean.logDerivCoeff g j = -(m : ℝ) * h j) :
    ∀ N ≤ m, (∑ j ∈ Ico 1 N, x m j ^ 2 * coeff j g ^ 2) ≤ ∑ j ∈ Ico 1 N, h j ^ 2 := by
  apply prefix_contraction hg
  intro n hn
  have hD : BoydClean.eulerDeriv g = (BoydClean.eulerDeriv g * g⁻¹) * g := by
    rw [mul_assoc, PowerSeries.inv_mul_cancel _ hg0, mul_one]
  have hcoeff : coeff n ((BoydClean.eulerDeriv g * g⁻¹) * g) =
      -(m : ℝ) * coeff n (errorSeries h * g) := by
    rw [coeff_mul, coeff_mul, Finset.mul_sum]
    apply sum_congr rfl
    rintro ⟨i, j⟩ hij
    have hij' := Finset.mem_antidiagonal.mp hij
    change BoydClean.logDerivCoeff g i * coeff j g =
      -(m : ℝ) * (coeff i (errorSeries h) * coeff j g)
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · simp [BoydClean.logDerivCoeff_zero, errorSeries, coeff_mk]
    · have him : i ∈ Ico 1 m := mem_Ico.mpr ⟨hi, by have := (mem_Ico.mp hn).2; omega⟩
      rw [hlog i him, errorSeries, coeff_mk, ite_eq_right hi.ne']
      ring
  rw [← hD, BoydClean.coeff_eulerDeriv, mul_comm (errorSeries h) g] at hcoeff
  have hm : (m : ℝ) ≠ 0 := by
    exact_mod_cast (show m ≠ 0 by have := mem_Ico.mp hn; omega)
  unfold x
  field_simp [hm]
  linarith only [hcoeff]

/-- Abel summation preserves prefix domination for nonnegative decreasing weights. -/
theorem weighted_prefix_le {m : ℕ} {a b w : ℕ → ℝ}
    (hprefix : ∀ N ≤ m, (∑ j ∈ Ico 1 N, a j) ≤ ∑ j ∈ Ico 1 N, b j)
    (hpos : ∀ j ∈ Ico 1 m, 0 ≤ w j)
    (hanti : AntitoneOn w (Set.Ico 1 m)) :
    (∑ j ∈ Ico 1 m, w j * a j) ≤ ∑ j ∈ Ico 1 m, w j * b j := by
  by_cases hm : 1 < m
  swap
  · simp [Ico_eq_empty_of_le (show m ≤ 1 by omega)]
  let d (j : ℕ) : ℝ := if j = 0 then 0 else b j - a j
  have hd (N : ℕ) (hN₁ : 1 ≤ N) (hN₂ : N ≤ m) : 0 ≤ ∑ j ∈ range N, d j := by
    rw [sum_range_eq_sum_Ico_of_zero (by simp [d]) hN₁]
    have hsum : (∑ j ∈ Ico 1 N, d j) = ∑ j ∈ Ico 1 N, (b j - a j) := by
      apply sum_congr rfl
      intro j hj
      have hj0 : j ≠ 0 := by have := (mem_Ico.mp hj).1; omega
      simp [d, hj0]
    rw [hsum, sum_sub_distrib]
    exact sub_nonneg.mpr (hprefix N hN₂)
  have hweighted : 0 ≤ ∑ j ∈ Ico 1 m, w j * d j := by
    have hparts := sum_Ico_by_parts (m := 1) (n := m) w d hm
    simp only [smul_eq_mul, sum_range_one, show d 0 = 0 by simp [d], mul_zero, sub_zero] at hparts
    rw [hparts]
    refine sub_nonneg.mpr (le_trans (sum_nonpos ?_) (mul_nonneg ?_ (hd m hm.le le_rfl)))
    · intro j hj
      have hj' := mem_Ico.mp hj
      refine mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (hanti ?_ ?_ (by omega))) (hd _ (by omega) (by omega))
      · exact ⟨hj'.1, by omega⟩
      · exact ⟨by omega, by omega⟩
    · exact hpos _ (mem_Ico.mpr ⟨by omega, by omega⟩)
  have hsplit : (∑ j ∈ Ico 1 m, w j * d j) =
      ∑ j ∈ Ico 1 m, (w j * b j - w j * a j) := by
    apply sum_congr rfl
    intro j hj
    have hj0 : j ≠ 0 := by have := (mem_Ico.mp hj).1; omega
    simp [d, hj0, mul_sub]
  rw [hsplit, sum_sub_distrib] at hweighted
  exact sub_nonneg.mp hweighted

/-- Equation (5), using the ratio t(x)/x³ as the Abel weight. -/
theorem weighted_contraction {m : ℕ} {b h : ℕ → ℝ} {t : ℝ → ℝ}
    (hprefix : ∀ N ≤ m, (∑ j ∈ Ico 1 N, x m j ^ 2 * b j ^ 2) ≤ ∑ j ∈ Ico 1 N, h j ^ 2)
    (htpos : ∀ z, 0 < z → 0 ≤ t z / z ^ 3)
    (htanti : AntitoneOn (fun z => t z / z ^ 3) (Set.Ioc 0 1)) :
    (∑ j ∈ Ico 1 m, t (x m j) / x m j * b j ^ 2) ≤
      ∑ j ∈ Ico 1 m, t (x m j) / x m j ^ 3 * h j ^ 2 := by
  have hw := weighted_prefix_le (w := fun j => t (x m j) / x m j ^ 3) hprefix
    (fun j hj => htpos _ (x_pos hj)) (by
      intro i hi j hj hij
      have hi' : i ∈ Ico 1 m := mem_Ico.mpr hi
      have hj' : j ∈ Ico 1 m := mem_Ico.mpr hj
      exact htanti ⟨x_pos hi', x_le_one hi'⟩ ⟨x_pos hj', x_le_one hj'⟩
        (div_le_div_of_nonneg_right (by exact_mod_cast hij) (Nat.cast_nonneg m)))
  calc
    (∑ j ∈ Ico 1 m, t (x m j) / x m j * b j ^ 2)
        = ∑ j ∈ Ico 1 m, t (x m j) / x m j ^ 3 * (x m j ^ 2 * b j ^ 2) := by
          apply sum_congr rfl
          intro j hj
          field_simp [(x_pos hj).ne']
    _ ≤ ∑ j ∈ Ico 1 m, t (x m j) / x m j ^ 3 * h j ^ 2 := hw

private theorem young {A : ℝ} (hA : 0 < A) (a b : ℝ) :
    2 * |a * b| ≤ A * b ^ 2 + a ^ 2 / A := by
  have hy : 2 * |a * b| - A * b ^ 2 ≤ a ^ 2 / A := by
    apply (le_div_iff₀ hA).2
    rw [abs_mul]
    have h := sq_nonneg (A * |b| - |a|)
    rw [sub_sq, mul_pow, sq_abs, sq_abs] at h
    linarith only [h]
  linarith only [hy]

/-- Equation (6), by Young's inequality, reindexing b by i ↦ m-i, and (5). -/
theorem weighted_error {m : ℕ} {b h : ℕ → ℝ} {t : ℝ → ℝ} {q : ℝ}
    (hweighted : (∑ j ∈ Ico 1 m, t (x m j) / x m j * b j ^ 2) ≤
      ∑ j ∈ Ico 1 m, t (x m j) / x m j ^ 3 * h j ^ 2)
    (hApos : ∀ z, 0 < z → 0 < 1 + t z / z)
    (hcomplement : ∀ z y, 0 ≤ z → 0 < y → y = 1 - z →
      z ^ 3 / (1 + t y / y) = min (z ^ 3) q) :
    (∑ i ∈ Ico 1 m, |h i * b (m - i)|) - (∑ j ∈ Ico 1 m, b j ^ 2) / 2 ≤
      (∑ i ∈ Ico 1 m, (t (x m i) + min (x m i ^ 3) q) * (h i ^ 2 / x m i ^ 3)) / 2 := by
  let A (j : ℕ) := 1 + t (x m j) / x m j
  have hsum := sum_le_sum (s := Ico 1 m) fun i hi =>
    young (hApos _ (x_pos (reflect_mem hi))) (h i) (b (m - i))
  change (∑ i ∈ Ico 1 m, 2 * |h i * b (m - i)|) ≤
    ∑ i ∈ Ico 1 m, (A (m - i) * b (m - i) ^ 2 + h i ^ 2 / A (m - i)) at hsum
  rw [← mul_sum, sum_add_distrib, sum_reflect m (fun j => A j * b j ^ 2)] at hsum
  have hA_sum : (∑ j ∈ Ico 1 m, A j * b j ^ 2) =
      (∑ j ∈ Ico 1 m, b j ^ 2) + ∑ j ∈ Ico 1 m, t (x m j) / x m j * b j ^ 2 := by
    simp only [A, add_mul, one_mul, sum_add_distrib]
  have hA_div : (∑ i ∈ Ico 1 m, h i ^ 2 / A (m - i)) =
      ∑ i ∈ Ico 1 m, min (x m i ^ 3) q * (h i ^ 2 / x m i ^ 3) := by
    apply sum_congr rfl
    intro i hi
    rw [← hcomplement _ _ (x_pos hi).le (x_pos (reflect_mem hi)) (x_reflect hi)]
    change h i ^ 2 / A (m - i) = x m i ^ 3 / A (m - i) * (h i ^ 2 / x m i ^ 3)
    field_simp [(x_pos hi).ne', (hApos _ (x_pos (reflect_mem hi))).ne']
  have ht_split : (∑ i ∈ Ico 1 m, (t (x m i) + min (x m i ^ 3) q) * (h i ^ 2 / x m i ^ 3)) =
      (∑ i ∈ Ico 1 m, t (x m i) / x m i ^ 3 * h i ^ 2) +
      ∑ i ∈ Ico 1 m, min (x m i ^ 3) q * (h i ^ 2 / x m i ^ 3) := by
    simp_rw [add_mul, sum_add_distrib, div_mul_eq_mul_div, mul_div_assoc]
  rw [hA_sum, hA_div] at hsum
  rw [ht_split]
  linarith only [hsum, hweighted]

/-- The capped form of (6), ready for the energy bound through index m-1. -/
theorem weighted_error_cap {m : ℕ} {b h : ℕ → ℝ} {t : ℝ → ℝ} {q : ℝ}
    (hprefix : ∀ N ≤ m, (∑ j ∈ Ico 1 N, x m j ^ 2 * b j ^ 2) ≤ ∑ j ∈ Ico 1 N, h j ^ 2)
    (htpos : ∀ z, 0 < z → 0 ≤ t z / z ^ 3)
    (htanti : AntitoneOn (fun z => t z / z ^ 3) (Set.Ioc 0 1))
    (hApos : ∀ z, 0 < z → 0 < 1 + t z / z)
    (hcomplement : ∀ z y, 0 ≤ z → 0 < y → y = 1 - z →
      z ^ 3 / (1 + t y / y) = min (z ^ 3) q)
    (hcap : ∀ z, 0 ≤ z → z ≤ 1 → t z + min (z ^ 3) q ≤ q) :
    (∑ i ∈ Ico 1 m, |h i * b (m - i)|) - (∑ j ∈ Ico 1 m, b j ^ 2) / 2 ≤
      (q / 2) * ∑ i ∈ Ico 1 m, h i ^ 2 / x m i ^ 3 := by
  refine (weighted_error (weighted_contraction hprefix htpos htanti) hApos hcomplement).trans ?_
  have hsum : (∑ i ∈ Ico 1 m, (t (x m i) + min (x m i ^ 3) q) * (h i ^ 2 / x m i ^ 3)) ≤
      ∑ i ∈ Ico 1 m, q * (h i ^ 2 / x m i ^ 3) := by
    apply sum_le_sum
    intro i hi
    have hx := x_pos hi
    exact mul_le_mul_of_nonneg_right (hcap _ hx.le (x_le_one hi)) (by positivity)
  rw [← mul_sum] at hsum
  linarith only [hsum]

#print axioms prefix_contraction
#print axioms prefix_contraction_of_logDeriv
#print axioms weighted_prefix_le
#print axioms weighted_contraction
#print axioms weighted_error
#print axioms weighted_error_cap

end

end NineWeighted
