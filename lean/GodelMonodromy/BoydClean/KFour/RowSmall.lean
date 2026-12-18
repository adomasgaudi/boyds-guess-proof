import GodelMonodromy.BoydClean.KFour.Small
import GodelMonodromy.BoydClean.KThree.Row

namespace BoydClean
open scoped Polynomial

/-- Boyd's inequality in degrees 13 through 31 with four interior roots. -/
theorem boyd_k_four_small {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hk : kIn P = 4) (hl : 13 ≤ P.natDegree) (hu : P.natDegree ≤ 31) :
    BoydIneq plastic P := by
  by_cases h : IsUnit (P.coeff 0)
  · have H : NonReciprocalUnit P := ⟨hP,h,hn⟩
    have hm := (index_bound H).1.trans_eq hk
    by_cases h3 : firstIndex P ≤ 3
    · exact boyd_index_le_three H h3
    exact boyd_index_four_small H (by omega) hl hu
  · exact row_nonunit hP h

end BoydClean
