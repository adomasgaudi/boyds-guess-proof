import NineRemainingFactors
import CircleRow1
import CircleRow2
import CircleRow3
import CircleRow4

namespace BoydClean

open scoped Polynomial

namespace Nine

theorem logCircleCertificates : LogCircleCertificates
  | .one => row1_log_caps
  | .two => row2_log_caps
  | .three => Circle34.row3_caps
  | .four => Circle34.row4_caps

/-- The strict house bound for nonreciprocal units, including degree `9 * kIn P`. -/
theorem house_pow_gt_of_nine_unconditional {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hd : 9 * kIn P ≤ P.natDegree) :
    Real.exp (421807 / 1000000) < house P ^ P.natDegree :=
  (house_pow_gt_of_nine hP hd logCircleCertificates remainingFactorCertificates).2

end Nine

/-- Boyd's inequality for admissible nonreciprocal polynomials of degree at least nine
times the number of roots strictly inside the unit circle, counted with multiplicity. -/
theorem row_nine {P : ℤ[X]} (hP : Admissible P) (hn : ¬ Reciprocal P)
    (hd : 9 * kIn P ≤ P.natDegree) : BoydIneq plastic P :=
  Nine.row_nine_degree_of_factors hP hn hd
    (Nine.circles_of_log_caps Nine.logCircleCertificates)
    (Nine.high_factors_of_remaining Nine.remainingFactorCertificates)

end BoydClean
