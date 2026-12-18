import Boyd.KThree.World
import Boyd.KFour.Compact.Table13
import Boyd.KFour.Compact.Table14
import Boyd.KFour.Compact.Table15
import Boyd.KFour.Compact.Table16
import Boyd.KFour.Compact.Table17
import Boyd.KFour.Compact.Table18
import Boyd.KFour.Compact.Table19
import Boyd.KFour.Compact.Table20
import Boyd.KFour.Compact.Table21
import Boyd.KFour.Compact.Table22
import Boyd.KFour.Compact.Table23
import Boyd.KFour.Compact.Table24
import Boyd.KFour.Compact.Table25
import Boyd.KFour.Compact.Table26
import Boyd.KFour.Compact.Table27
import Boyd.KFour.Compact.Table28
import Boyd.KFour.Compact.Table29
import Boyd.KFour.Compact.Table30
import Boyd.KFour.Compact.Table31

namespace BoydClean.Compact
open scoped Polynomial

open LowTrace.Four
open LowTrace.Four.Compact

/-- The fourth asymmetric coefficient suffices throughout the small interval,
regardless of the number of roots in the open unit disc. -/
theorem boyd_index_four_small {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hm : firstIndex P = 4) (hl : 13 ≤ P.natDegree) (hu : P.natDegree ≤ 31) :
    BoydIneq plastic P := by
  apply LowTrace.Four.of_certified16 hP hm
  by_cases h13 : P.natDegree = 13
  · rw [h13]; exact cert13
  by_cases h14 : P.natDegree = 14
  · rw [h14]; exact cert14
  by_cases h15 : P.natDegree = 15
  · rw [h15]; exact cert15
  by_cases h16 : P.natDegree = 16
  · rw [h16]; exact cert16
  by_cases h17 : P.natDegree = 17
  · rw [h17]; exact cert17
  by_cases h18 : P.natDegree = 18
  · rw [h18]; exact cert18
  by_cases h19 : P.natDegree = 19
  · rw [h19]; exact cert19
  by_cases h20 : P.natDegree = 20
  · rw [h20]; exact cert20
  by_cases h21 : P.natDegree = 21
  · rw [h21]; exact cert21
  by_cases h22 : P.natDegree = 22
  · rw [h22]; exact cert22
  by_cases h23 : P.natDegree = 23
  · rw [h23]; exact cert23
  by_cases h24 : P.natDegree = 24
  · rw [h24]; exact cert24
  by_cases h25 : P.natDegree = 25
  · rw [h25]; exact cert25
  by_cases h26 : P.natDegree = 26
  · rw [h26]; exact cert26
  by_cases h27 : P.natDegree = 27
  · rw [h27]; exact cert27
  by_cases h28 : P.natDegree = 28
  · rw [h28]; exact cert28
  by_cases h29 : P.natDegree = 29
  · rw [h29]; exact cert29
  by_cases h30 : P.natDegree = 30
  · rw [h30]; exact cert30
  have he : P.natDegree = 31 := by omega
  rw [he]; exact cert31

end BoydClean.Compact
