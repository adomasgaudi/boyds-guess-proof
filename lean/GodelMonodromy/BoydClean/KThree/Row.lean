import GodelMonodromy.BoydClean.KThree.Tail
import GodelMonodromy.BoydClean.LowTrace.Three

namespace BoydClean
open scoped Polynomial

/-- All degrees when one of the first three coefficients witnesses
nonreciprocity. The analytic tail begins at degrees 31, 61 and 91. -/
theorem boyd_index_le_three {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P ≤ 3) : BoydIneq plastic P := by
  by_cases hd : P.natDegree ≤ 3 * firstIndex P
  · exact row_many_inside hP (hd.trans (Nat.mul_le_mul_left 3 (index_bound hP).1))
  by_cases ht : 91 * firstIndex P ≤ 3 * P.natDegree
  · exact boyd_first_three hP hm ht
  exact LowTrace.boyd hP hm (by omega) (by omega)

/-- Boyd's inequality with exactly three interior roots, counted with
multiplicity. The degree and the constant coefficient are unrestricted. -/
theorem boyd_k_three {P : ℤ[X]} (hP : Admissible P) (hrec : ¬ Reciprocal P)
    (hk : kIn P = 3) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP, hu, hrec⟩
    exact boyd_index_le_three H ((index_bound H).1.trans_eq hk)
  · exact row_nonunit hP hu

end BoydClean