import GodelMonodromy.BoydClean.Basic.EulerDeriv
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

namespace BoydClean

open PowerSeries Finset

noncomputable section

def logDerivCoeff (g : ℝ⟦X⟧) (n : ℕ) : ℝ := coeff n (eulerDeriv g * g⁻¹)

theorem logDerivCoeff_zero (g : ℝ⟦X⟧) : logDerivCoeff g 0 = 0 := by
  rw [logDerivCoeff, coeff_zero_eq_constantCoeff_apply, map_mul, constantCoeff_eulerDeriv, zero_mul]

theorem logDerivCoeff_mul {g h : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) (hh : constantCoeff h ≠ 0)
    (n : ℕ) :
    logDerivCoeff (g * h) n = logDerivCoeff g n + logDerivCoeff h n := by
  unfold logDerivCoeff
  rw [← map_add, eulerDeriv_mul, PowerSeries.mul_inv_rev]
  congr 1
  have e1 : g * g⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hg
  have e2 : h * h⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hh
  calc (eulerDeriv g * h + g * eulerDeriv h) * (h⁻¹ * g⁻¹)
      = eulerDeriv g * g⁻¹ * (h * h⁻¹) + eulerDeriv h * h⁻¹ * (g * g⁻¹) := by ring
    _ = _ := by rw [e1, e2, mul_one, mul_one]

theorem logDerivCoeff_C {c : ℝ} (n : ℕ) : logDerivCoeff (C c) n = 0 := by
  rw [logDerivCoeff, eulerDeriv_C, zero_mul, map_zero]

theorem logDerivCoeff_C_mul {c : ℝ} (hc : c ≠ 0) {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) (n : ℕ) :
    logDerivCoeff (C c * g) n = logDerivCoeff g n := by
  rw [logDerivCoeff_mul (by simpa using hc) hg, logDerivCoeff_C, zero_add]

theorem logDerivCoeff_neg {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) (n : ℕ) :
    logDerivCoeff (-g) n = logDerivCoeff g n := by
  rw [show -g = C (-1) * g by simp, logDerivCoeff_C_mul (by norm_num) hg]

theorem coeff_succ_eq_sum_logDerivCoeff {g : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0) (n : ℕ) :
    ((n : ℝ) + 1) * coeff (n + 1) g =
      ∑ i ∈ range (n + 1), logDerivCoeff g (i + 1) * coeff (n - i) g := by
  have hD : eulerDeriv g = (eulerDeriv g * g⁻¹) * g := by
    rw [mul_assoc, PowerSeries.inv_mul_cancel _ hg, mul_one]
  have e := congrArg (coeff (n + 1)) hD
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ'] at e
  have hL0 : coeff 0 (eulerDeriv g * g⁻¹) = 0 := logDerivCoeff_zero g
  rw [hL0, zero_mul, add_zero, coeff_eulerDeriv] at e
  push_cast at e
  rw [e]
  apply sum_congr rfl
  intro i _
  rfl

private theorem logDerivCoeff_add_X_pow_mul {g w : ℝ⟦X⟧} {m : ℕ} (hm : 1 ≤ m)
    (hg : constantCoeff g ≠ 0) :
    (∀ n < m, logDerivCoeff (g + X ^ m * w) n = logDerivCoeff g n) ∧
      logDerivCoeff (g + X ^ m * w) m =
        logDerivCoeff g m + m * constantCoeff w / constantCoeff g := by
  set g' := g + X ^ m * w with hg'
  have hXm : constantCoeff (X ^ m * w : ℝ⟦X⟧) = 0 := by
    rw [map_mul, map_pow, constantCoeff_X, zero_pow (by omega), zero_mul]
  have hg'0 : constantCoeff g' = constantCoeff g := by rw [hg', map_add, hXm, add_zero]
  have hg'ne : constantCoeff g' ≠ 0 := by rw [hg'0]; exact hg
  set F : ℝ⟦X⟧ := (C (m : ℝ) * w * g + eulerDeriv w * g - eulerDeriv g * w) * (g⁻¹ * g'⁻¹) with hF
  have e1 : g * g⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hg
  have e2 : g' * g'⁻¹ = 1 := PowerSeries.mul_inv_cancel _ hg'ne
  have hdiff : eulerDeriv g' * g'⁻¹ = eulerDeriv g * g⁻¹ + X ^ m * F := by
    have hz : eulerDeriv g' = eulerDeriv g + C (m : ℝ) * X ^ m * w + X ^ m * eulerDeriv w := by
      rw [hg', eulerDeriv_add, eulerDeriv_mul, eulerDeriv_X_pow]; ring
    rw [hF, hz]
    linear_combination
      (-((eulerDeriv g + C (m : ℝ) * X ^ m * w + X ^ m * eulerDeriv w) * g'⁻¹)) * e1
      + (eulerDeriv g * g⁻¹) * e2 - (eulerDeriv g * g⁻¹ * g'⁻¹) * hg'
  have hF0 : constantCoeff F = m * constantCoeff w / constantCoeff g := by
    rw [hF, map_mul, map_sub, map_add, map_mul, map_mul, map_mul, map_mul, constantCoeff_eulerDeriv,
      constantCoeff_eulerDeriv, map_mul, PowerSeries.constantCoeff_inv,
        PowerSeries.constantCoeff_inv, hg'0,
      constantCoeff_C]
    field_simp
    ring
  refine ⟨fun n hn => ?_, ?_⟩
  · rw [logDerivCoeff, logDerivCoeff, hdiff, map_add, coeff_X_pow_mul']
    simp only [show ¬ m ≤ n by omega, ↓reduceIte, add_zero]
  · rw [logDerivCoeff, logDerivCoeff, hdiff, map_add, coeff_X_pow_mul']
    simp only [le_refl, ↓reduceIte, Nat.sub_self, coeff_zero_eq_constantCoeff_apply, hF0]

theorem logDerivCoeff_add_X_pow_mul_of_lt {g w : ℝ⟦X⟧} {m n : ℕ} (hm : 1 ≤ m)
    (hg : constantCoeff g ≠ 0) (hn : n < m) : logDerivCoeff (g + X ^ m * w) n = logDerivCoeff g n :=
  (logDerivCoeff_add_X_pow_mul hm hg).1 n hn

theorem logDerivCoeff_add_X_pow_mul_self {g w : ℝ⟦X⟧} {m : ℕ} (hm : 1 ≤ m)
    (hg : constantCoeff g ≠ 0) :
    logDerivCoeff (g + X ^ m * w) m =
      logDerivCoeff g m + m * constantCoeff w / constantCoeff g :=
  (logDerivCoeff_add_X_pow_mul hm hg).2

theorem eq_of_logDerivCoeff_eq {g h : ℝ⟦X⟧} (hg : constantCoeff g ≠ 0)
    (h0 : constantCoeff g = constantCoeff h)
    (hl : ∀ n, 1 ≤ n → logDerivCoeff g n = logDerivCoeff h n) : g = h := by
  have hh : constantCoeff h ≠ 0 := h0 ▸ hg
  ext n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases n with _ | k
    · simpa using h0
    · have eg := coeff_succ_eq_sum_logDerivCoeff hg k
      have eh := coeff_succ_eq_sum_logDerivCoeff hh k
      have hsum : ∑ i ∈ range (k + 1), logDerivCoeff g (i + 1) * coeff (k - i) g =
          ∑ i ∈ range (k + 1), logDerivCoeff h (i + 1) * coeff (k - i) h := by
        apply sum_congr rfl
        intro i _
        rw [hl (i + 1) (by omega), ih (k - i) (by omega)]
      have hk : ((k : ℝ) + 1) ≠ 0 := by positivity
      exact mul_left_cancel₀ hk (eg.trans (hsum.trans eh.symm))

end

end BoydClean
