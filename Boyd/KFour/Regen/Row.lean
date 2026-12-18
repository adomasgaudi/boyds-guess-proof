import Boyd.Regen.Low
import Boyd.KFour.Regen.Twelve
import Boyd.KFour.Regen.D18
import Boyd.KFour.Regen.D23
import Boyd.KFour.Regen.D28
import Boyd.KFour.Regen.D33
import Boyd.KFour.Regen.D38
import Boyd.KFour.Regen.D43

namespace BoydClean.Regen
open LowTrace.Regen.Fourth

theorem finite_four : Covers 13 48 :=
  join first (join span18 (join span23 (join span28 (join span33 (join span38 span43)))))

open scoped Polynomial

/-- At the fourth asymmetric index the finite certificates cover 13 through 47.
The many-interior-roots estimate covers the lower end and the two Schur tests
apply from degree 48. -/
theorem boyd_index_le_four {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P ≤ 4) : BoydIneq plastic P := by
  by_cases h3 : firstIndex P ≤ 3
  · exact LowTrace.Regen.index_le_three hP h3
  have h4 : firstIndex P = 4 := by omega
  by_cases hd : P.natDegree ≤ 12
  · have hk := (index_bound hP).1
    exact row_many_inside hP (by omega)
  by_cases ht : 48 ≤ P.natDegree
  · exact boyd_index_four_twelve hP h4 ht
  exact LowTrace.Four.of_certified16 hP h4 (finite_four _ (by omega) (by omega))

/-- Boyd's inequality in every degree for exactly four roots inside the unit disc,
counted with multiplicity. -/
theorem boyd_k_four {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : kIn P = 4) : BoydIneq plastic P := by
  by_cases hu : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP,hu,hn⟩
    exact boyd_index_le_four H ((index_bound H).1.trans_eq hk)
  exact row_nonunit hP hu

end BoydClean.Regen
