import Mathlib

namespace GodelMonodromy.SchinzelZassenhaus

open Polynomial

theorem he_product_ineq (n : ℕ) (hn : 1 ≤ n) (z : Fin n → ℂ) (hz : Function.Injective z)
    (hz1 : ∀ j k, z j * (starRingEnd ℂ) (z k) ≠ 1) :
    ∏ j, ∏ k, ‖1 - z j * (starRingEnd ℂ) (z k)‖ ≤ ∏ j, |1 - ‖z j‖ ^ (2 * n)| := by
  sorry

theorem house_ge_of_not_reciprocal {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_recip : (minpoly ℤ α).reverse ≠ minpoly ℤ α)
    (α_not_antirecip : (minpoly ℤ α).reverse ≠ -minpoly ℤ α) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  sorry

theorem house_ge_of_not_unit {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_unit : ¬ IsUnit ((minpoly ℤ α).coeff 0)) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  sorry

theorem house_ge_doubled {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_rootOfUnity : ¬ IsOfFinOrder α) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  sorry

end GodelMonodromy.SchinzelZassenhaus
