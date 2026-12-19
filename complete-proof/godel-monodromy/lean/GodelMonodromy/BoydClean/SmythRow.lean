import GodelMonodromy.BoydClean.Rows.Smyth.Row
import GodelMonodromy.BoydClean.Rows.NonUnit

/-!
# Boyd's many-interior-roots row

The unit case is `smyth` followed by `row_many_inside`. The latter uses the
logarithmic form of the house bound below. Neither result needs a degree cutoff.
`kIn` counts the multiset of complex roots of norm strictly less than one.
-/

namespace BoydClean

open scoped Polynomial

/-- For a monic polynomial the Mahler measure is the product over exterior roots. -/
theorem exp_logMahler_eq_prod (P : ℤ[X]) :
    Real.exp (logMahler P) = ((outsideRoots P).map (fun β => ‖β‖)).prod := by
  have h := exp_neg_logMahler P
  rw [Real.exp_neg, Multiset.prod_map_inv] at h
  exact inv_injective h

/-- Smyth's bound for all admissible nonreciprocal polynomials, including nonunits. -/
theorem smythLowerBound (P : ℤ[X]) (hP : Admissible P) (hn : ¬ Reciprocal P) :
    plastic ≤ Real.exp (logMahler P) := by
  by_cases hu : IsUnit (P.coeff 0)
  · exact smyth ⟨hP, hu, hn⟩
  have hi : ((insideRoots P).map (fun β => ‖β‖)).prod ≤ 1 := by
    calc
      _ ≤ ((insideRoots P).map (fun _ => (1 : ℝ))).prod :=
        Multiset.prod_map_le_prod_map₀ _ _ (fun _ _ => norm_nonneg _)
          (fun _ h => (Multiset.mem_filter.mp h).2.le)
      _ = 1 := by simp [Multiset.map_const']
  calc
    plastic ≤ 2 := by linarith [plastic_lt]
    _ ≤ |(P.coeff 0 : ℝ)| := two_le_abs_of_not_isUnit hP.coeff0 hu
    _ ≤ Real.exp (logMahler P) := by
      rw [abs_coeff_zero_eq_prod hP.monic,
        rts_eq_inside_add_outside (noCircleRoot_of_not_reciprocal hP hn),
        Multiset.map_add, Multiset.prod_add, ← exp_logMahler_eq_prod]
      exact mul_le_of_le_one_left (Real.exp_pos _).le hi

/-- The multiplicity count gives the exponent d − k even at the boundary. -/
theorem mahlerHouseBound (P : ℤ[X]) (hP : Admissible P) :
    Real.exp (logMahler P) ≤ house P ^ (P.natDegree - kIn P) := by
  have h := Real.exp_le_exp.mpr (logMahler_le_mul_log_house hP)
  rw [← Nat.cast_sub (kIn_le hP.monic), Real.exp_nat_mul, Real.exp_log (house_pos hP)] at h
  exact h

/-- Theorem A for all eligible degrees, including 3k = d. -/
theorem smythRow (P : ℤ[X]) (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : 3 * kIn P ≥ P.natDegree) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · exact row_many_inside ⟨hP, hu, hn⟩ hk
  · exact row_nonunit hP hu

/-- The strict k > d/3 case, expressed without rounded division. -/
theorem smythRowStrict (P : ℤ[X]) (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : 3 * kIn P > P.natDegree) : BoydIneq plastic P :=
  smythRow P hP hn hk.le

#check @smyth
#check @row_many_inside
#check smythLowerBound
#check mahlerHouseBound
#check smythRow
#check smythRowStrict
#print axioms smyth
#print axioms row_many_inside
#print axioms smythLowerBound
#print axioms mahlerHouseBound
#print axioms smythRow
#print axioms smythRowStrict

end BoydClean
