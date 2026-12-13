import GodelMonodromy.BoydClean.Basic.Hyperbolic

namespace BoydClean

theorem sinh_div_self_le_sinh_div_self {y₁ y₂ : ℝ} (h1 : 0 < y₁) (h12 : y₁ ≤ y₂) :
    Real.sinh y₁ / y₁ ≤ Real.sinh y₂ / y₂ := by
  have hmono : MonotoneOn (fun y : ℝ => Real.sinh y / y) (Set.Ioi 0) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ioi 0)
      (f' := fun y => (Real.cosh y * y - Real.sinh y * 1) / y ^ 2)
    · intro y hy
      exact (Real.continuous_sinh.continuousAt.div continuousAt_id (ne_of_gt hy)).continuousWithinAt
    · intro y hy
      rw [interior_Ioi] at hy
      exact ((Real.hasDerivAt_sinh y).div (hasDerivAt_id y) (ne_of_gt hy)).hasDerivWithinAt
    · intro y hy
      rw [interior_Ioi] at hy
      apply div_nonneg _ (sq_nonneg _)
      have := monotoneOn_mul_cosh_sub_sinh (Set.mem_Ici.mpr le_rfl)
        (Set.mem_Ici.mpr (le_of_lt hy)) (le_of_lt hy)
      simp only [zero_mul, Real.cosh_zero, Real.sinh_zero, sub_zero] at this
      linarith
  exact hmono h1 (lt_of_lt_of_le h1 h12) h12

theorem one_le_sinh_div_self {y : ℝ} (hy : 0 < y) : 1 ≤ Real.sinh y / y := by
  rw [le_div_iff₀ hy, one_mul]; exact Real.self_le_sinh_iff.mpr hy.le

end BoydClean
