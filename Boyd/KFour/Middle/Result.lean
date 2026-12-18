import Boyd.KFour.Small
import Boyd.KFour.Middle.Table32
import Boyd.KFour.Middle.Table33
import Boyd.KFour.Middle.Table34
import Boyd.KFour.Middle.Table35
import Boyd.KFour.Middle.Table36
import Boyd.KFour.Middle.Table37
import Boyd.KFour.Middle.Table38
import Boyd.KFour.Middle.Table39
import Boyd.KFour.Middle.Table40
import Boyd.KFour.Middle.Table41
import Boyd.KFour.Middle.Table42
import Boyd.KFour.Middle.Table43

namespace BoydClean
open scoped Polynomial
open LowTrace.Four

/-- The fourth asymmetric coefficient suffices for degrees 32 through 43. -/
theorem boyd_index_four_middle {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4) (hl : 32 ≤ P.natDegree) (hu : P.natDegree ≤ 43) :
    BoydIneq plastic P := by
  by_cases h42 : P.natDegree = 42
  · apply LowTrace.Four.of_certified hP hm
    rw [h42]; exact cert42
  apply of_certified16 hP hm
  by_cases h32 : P.natDegree = 32
  · rw [h32]; exact cert32
  by_cases h33 : P.natDegree = 33
  · rw [h33]; exact cert33
  by_cases h34 : P.natDegree = 34
  · rw [h34]; exact cert34
  by_cases h35 : P.natDegree = 35
  · rw [h35]; exact cert35
  by_cases h36 : P.natDegree = 36
  · rw [h36]; exact cert36
  by_cases h37 : P.natDegree = 37
  · rw [h37]; exact cert37
  by_cases h38 : P.natDegree = 38
  · rw [h38]; exact cert38
  by_cases h39 : P.natDegree = 39
  · rw [h39]; exact cert39
  by_cases h40 : P.natDegree = 40
  · rw [h40]; exact cert40
  by_cases h41 : P.natDegree = 41
  · rw [h41]; exact cert41
  have h43 : P.natDegree = 43 := by omega
  rw [h43]; exact cert43

end BoydClean
