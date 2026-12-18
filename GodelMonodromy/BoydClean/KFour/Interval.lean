import GodelMonodromy.BoydClean.KFour.Small
import GodelMonodromy.BoydClean.KFour.Table44
import GodelMonodromy.BoydClean.KFour.Table45
import GodelMonodromy.BoydClean.KFour.Table46
import GodelMonodromy.BoydClean.KFour.Table47

namespace BoydClean
open scoped Polynomial
open LowTrace.Four

theorem boyd_index_four_44_47 {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4) (hl : 44 ≤ P.natDegree) (hu : P.natDegree ≤ 47) :
    BoydIneq plastic P := by
  apply LowTrace.Four.of_certified hP hm
  by_cases h44 : P.natDegree = 44
  · rw [h44]; exact cert44
  by_cases h45 : P.natDegree = 45
  · rw [h45]; exact cert45
  by_cases h46 : P.natDegree = 46
  · rw [h46]; exact cert46
  have he : P.natDegree = 47 := by omega
  rw [he]; exact cert47

end BoydClean
