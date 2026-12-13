import GodelMonodromy.BoydClean.Schur.Contraction
import GodelMonodromy.BoydClean.Schur.LogDerivCoeff
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

namespace BoydClean

open PowerSeries Finset

noncomputable section

def expMajorant (B : ℕ → ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => (∑ i : Fin (n + 1), B (i + 1) * expMajorant B (n - i)) / (n + 1)
decreasing_by omega

def crudeRemainder (B : ℕ → ℝ) (m : ℕ) : ℝ :=
  ∑ i ∈ range (m - 1), B (i + 1) * expMajorant B (m - 1 - i)

theorem expMajorant_succ (B : ℕ → ℝ) (n : ℕ) :
    expMajorant B (n + 1) = (∑ i ∈ range (n + 1), B (i + 1) * expMajorant B (n - i)) / (n + 1) := by
  rw [expMajorant, Fin.sum_univ_eq_sum_range (fun i => B (i + 1) * expMajorant B (n - i))]

theorem expMajorant_nonneg (B : ℕ → ℝ) {m : ℕ} (hB : ∀ n, 1 ≤ n → n < m → 0 ≤ B n) :
    ∀ n, n < m → 0 ≤ expMajorant B n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    rcases n with _ | n
    · simp [expMajorant]
    · rw [expMajorant_succ]
      refine div_nonneg (sum_nonneg fun i hi => ?_) (by positivity)
      rw [mem_range] at hi
      exact mul_nonneg (hB _ (by omega) (by omega)) (ih _ (by omega) (by omega))

theorem abs_logDerivCoeff_le_crude {g : ℝ⟦X⟧} (hg : IsSchur g) {x : ℝ}
    (h0 : coeff 0 g = Real.exp (-x)) {m : ℕ} (hm : 1 ≤ m) (B : ℕ → ℝ)
    (hB : ∀ n, 1 ≤ n → n < m → |logDerivCoeff g n| ≤ B n) :
    |logDerivCoeff g m| ≤ 2 * m * Real.sinh x + crudeRemainder B m := by
  set c := coeff 0 g
  have hc : 0 < c := by rw [h0]; exact Real.exp_pos _
  have hg0 : constantCoeff g ≠ 0 := by rw [← coeff_zero_eq_constantCoeff_apply]; exact hc.ne'
  have hB0 : ∀ n, 1 ≤ n → n < m → 0 ≤ B n := fun n h1 h2 => (abs_nonneg _).trans (hB n h1 h2)
  have hep := expMajorant_nonneg B hB0
  have he : ∀ n, n < m → |coeff n g / c| ≤ expMajorant B n := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro hn
      rcases n with _ | n
      · rw [div_self hc.ne']; simp [expMajorant]
      · have hl := coeff_succ_eq_sum_logDerivCoeff hg0 n
        have hl' : coeff (n + 1) g / c =
            (∑ i ∈ range (n + 1), logDerivCoeff g (i + 1) * (coeff (n - i) g / c)) / (n + 1) := by
          rw [eq_div_iff (by positivity)]
          simp_rw [← mul_div_assoc]
          rw [← Finset.sum_div, ← hl]
          field_simp
        rw [hl', expMajorant_succ, abs_div, abs_of_pos (by positivity : (0 : ℝ) < n + 1)]
        apply div_le_div_of_nonneg_right _ (by positivity)
        refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i hi => ?_)
        rw [mem_range] at hi
        rw [abs_mul]
        exact mul_le_mul (hB _ (by omega) (by omega)) (ih _ (by omega) (by omega)) (abs_nonneg _)
          (hB0 _ (by omega) (by omega))
  have hsinh : (1 - c ^ 2) / c = 2 * Real.sinh x := by
    rw [Real.sinh_eq, show c = Real.exp (-x) from h0, Real.exp_neg]
    field_simp
  have hem : |coeff m g / c| ≤ 2 * Real.sinh x := by
    rw [abs_div, abs_of_pos hc, ← hsinh]
    exact div_le_div_of_nonneg_right (hg.abs_coeff_le_one_sub_sq hm) hc.le
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  have hl := coeff_succ_eq_sum_logDerivCoeff hg0 k
  rw [sum_range_succ, Nat.sub_self] at hl
  have hIm : logDerivCoeff g (k + 1) = ((k : ℝ) + 1) * (coeff (k + 1) g / c)
      - ∑ i ∈ range k, logDerivCoeff g (i + 1) * (coeff (k - i) g / c) := by
    simp_rw [← mul_div_assoc]
    rw [← Finset.sum_div, ← sub_div, eq_div_iff hc.ne']
    linear_combination -hl
  have hsum : |∑ i ∈ range k, logDerivCoeff g (i + 1) * (coeff (k - i) g / c)| ≤
      crudeRemainder B (k + 1) := by
    rw [crudeRemainder, Nat.add_sub_cancel]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i hi => ?_)
    rw [mem_range] at hi
    rw [abs_mul]
    exact mul_le_mul (hB _ (by omega) (by omega)) (he _ (by omega)) (abs_nonneg _)
      (hB0 _ (by omega) (by omega))
  rw [hIm]
  have hk : (0 : ℝ) ≤ (k : ℝ) + 1 := by positivity
  calc |((k : ℝ) + 1) * (coeff (k + 1) g / c) -
        ∑ i ∈ range k, logDerivCoeff g (i + 1) * (coeff (k - i) g / c)|
      ≤ |((k : ℝ) + 1) * (coeff (k + 1) g / c)| +
        |∑ i ∈ range k, logDerivCoeff g (i + 1) * (coeff (k - i) g / c)| := abs_sub _ _
    _ ≤ ((k : ℝ) + 1) * (2 * Real.sinh x) + crudeRemainder B (k + 1) := by
        rw [abs_mul, abs_of_nonneg hk]
        exact add_le_add (mul_le_mul_of_nonneg_left hem hk) hsum
    _ = 2 * ((k + 1 : ℕ) : ℝ) * Real.sinh x + crudeRemainder B (k + 1) := by push_cast; ring

end

end BoydClean
