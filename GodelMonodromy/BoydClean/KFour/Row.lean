import GodelMonodromy.BoydClean.KFive.Unified.Rows
import GodelMonodromy.BoydClean.KFour.Interval
import GodelMonodromy.BoydClean.KFour.Middle.Result
import GodelMonodromy.BoydClean.KFour.Twelve.Result

namespace BoydClean
open scoped Polynomial

/-- At the fourth asymmetric index the finite certificates cover 13 through 47.
The many-interior-roots estimate covers the lower end and the two Schur tests
apply from degree 48. -/
theorem boyd_index_le_four {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P ≤ 4) : BoydIneq plastic P := by
  by_cases h3 : firstIndex P ≤ 3
  · exact Fifteen.index_le_three hP h3
  have h4 : firstIndex P = 4 := by omega
  by_cases hd : P.natDegree ≤ 12
  · have hk := (index_bound hP).1
    exact row_many_inside hP (by omega)
  by_cases hs : P.natDegree ≤ 31
  · exact boyd_index_four_small hP h4 (by omega) hs
  by_cases hm' : P.natDegree ≤ 43
  · exact boyd_index_four_middle hP h4 (by omega) hm'
  by_cases hi : P.natDegree ≤ 47
  · exact boyd_index_four_44_47 hP h4 (by omega) hi
  exact boyd_index_four_twelve hP h4 (by omega)

/-- Boyd's inequality in every degree for exactly four roots inside the unit disc,
counted with multiplicity. -/
theorem boyd_k_four {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : kIn P = 4) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP,hu,hn⟩
    exact boyd_index_le_four H ((index_bound H).1.trans_eq hk)
  exact row_nonunit hP hu

end BoydClean
