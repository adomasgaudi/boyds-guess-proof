import Integrated29
import BC29cR01
import BC29cR02
import BC29cR03
import BC29cR04
import BC29cR05
import BC29cR06
import BC29cR07
import BC29cR08
import BC29cR09
import BC29cR10
import BC29cR11
import BC29cR12
import BC29cR13
import BC29cR14
import BC29cR15
import BC29cR16
import BC29cR17
import BC29cR18
import BC29cR19
import BC29cR20
import BC29cR21
import BC29cR22
import BC29cR23
import BC29cR24
import BC29cR25
import BC29cR26
import BC29cR27
import BC29cR28
import BC29cR29
namespace BoydClean
open scoped Polynomial
theorem Below.verifiedRows29c : Below.FrozenRowProofs29 where
  row := by
    intro i
    fin_cases i
    · exact BelowCert29c.row01_certificate
    · exact BelowCert29c.row02_certificate
    · exact BelowCert29c.row03_certificate
    · exact BelowCert29c.row04_certificate
    · exact BelowCert29c.row05_certificate
    · exact BelowCert29c.row06_certificate
    · exact BelowCert29c.row07_certificate
    · exact BelowCert29c.row08_certificate
    · exact BelowCert29c.row09_certificate
    · exact BelowCert29c.row10_certificate
    · exact BelowCert29c.row11_certificate
    · exact BelowCert29c.row12_certificate
    · exact BelowCert29c.row13_certificate
    · exact BelowCert29c.row14_certificate
    · exact BelowCert29c.row15_certificate
    · exact BelowCert29c.row16_certificate
    · exact BelowCert29c.row17_certificate
    · exact BelowCert29c.row18_certificate
    · exact BelowCert29c.row19_certificate
    · exact BelowCert29c.row20_certificate
    · exact BelowCert29c.row21_certificate
    · exact BelowCert29c.row22_certificate
    · exact BelowCert29c.row23_certificate
    · exact BelowCert29c.row24_certificate
    · exact BelowCert29c.row25_certificate
    · exact BelowCert29c.row26_certificate
    · exact BelowCert29c.row27_certificate
    · exact BelowCert29c.row28_certificate
    · exact BelowCert29c.row29_certificate
theorem boyd_nonreciprocal_units_29c_native (P : ℤ[X]) (hP : NonReciprocalUnit P) :
    BoydIneq plastic P :=
  boyd_nonreciprocal_units_29 Below.verifiedRows29c P hP
end BoydClean
#print axioms BoydClean.boyd_nonreciprocal_units_29c_native
