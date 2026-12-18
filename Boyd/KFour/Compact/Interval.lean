import Boyd.KFour.Compact.Small
import Boyd.KFour.Compact.Table44
import Boyd.KFour.Compact.Table45
import Boyd.KFour.Compact.Table46
import Boyd.KFour.Compact.Table47

namespace BoydClean.Compact
open scoped Polynomial
open LowTrace.Four
open LowTrace.Four.Compact

theorem boyd_index_four_44_47 {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4) (hl : 44 ≤ P.natDegree) (hu : P.natDegree ≤ 47) :
    BoydIneq plastic P := by
  apply LowTrace.Four.of_certified16 hP hm
  by_cases h44 : P.natDegree = 44
  · rw [h44]; exact cert44
  by_cases h45 : P.natDegree = 45
  · rw [h45]; exact cert45
  by_cases h46 : P.natDegree = 46
  · rw [h46]; exact cert46
  have he : P.natDegree = 47 := by omega
  rw [he]; exact cert47

end BoydClean.Compact
