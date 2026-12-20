import Integrated29
import BelowCert29R01
import BelowCert29R02
import BelowCert29R03
import BelowCert29R04
import BelowCert29R05
import BelowCert29R06
import BelowCert29R07
import BelowCert29R08
import BelowCert29R09
import BelowCert29R10
import BelowCert29R11
import BelowCert29R12
import BelowCert29R13
import BelowCert29R14
import BelowCert29R15
import BelowCert29R16
import BelowCert29R17
import BelowCert29R18
import BelowCert29R19
import BelowCert29R20
import BelowCert29R21
import BelowCert29R22
import BelowCert29R23
import BelowCert29R24
import BelowCert29R25
import BelowCert29R26
import BelowCert29R27
import BelowCert29R28
import BelowCert29R29

namespace BoydClean
open scoped Polynomial
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem Below.verifiedRows29Kernel : Below.FrozenRowProofs29 where
  row := by
    intro i
    fin_cases i
    · exact BelowCert.row29_01_certificate
    · exact BelowCert.row29_02_certificate
    · exact BelowCert.row29_03_certificate
    · exact BelowCert.row29_04_certificate
    · exact BelowCert.row29_05_certificate
    · exact BelowCert.row29_06_certificate
    · exact BelowCert.row29_07_certificate
    · exact BelowCert.row29_08_certificate
    · exact BelowCert.row29_09_certificate
    · exact BelowCert.row29_10_certificate
    · exact BelowCert.row29_11_certificate
    · exact BelowCert.row29_12_certificate
    · exact BelowCert.row29_13_certificate
    · exact BelowCert.row29_14_certificate
    · exact BelowCert.row29_15_certificate
    · exact BelowCert.row29_16_certificate
    · exact BelowCert.row29_17_certificate
    · exact BelowCert.row29_18_certificate
    · exact BelowCert.row29_19_certificate
    · exact BelowCert.row29_20_certificate
    · exact BelowCert.row29_21_certificate
    · exact BelowCert.row29_22_certificate
    · exact BelowCert.row29_23_certificate
    · exact BelowCert.row29_24_certificate
    · exact BelowCert.row29_25_certificate
    · exact BelowCert.row29_26_certificate
    · exact BelowCert.row29_27_certificate
    · exact BelowCert.row29_28_certificate
    · exact BelowCert.row29_29_certificate

theorem boyd_nonreciprocal_units_29_kernel (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P :=
  boyd_nonreciprocal_units_29 Below.verifiedRows29Kernel P hP

end BoydClean

#print axioms BoydClean.Below.verifiedRows29Kernel
#print axioms BoydClean.boyd_nonreciprocal_units_29_kernel
#print axioms BoydClean.BelowCert.row29_01_certificate
#print axioms BoydClean.BelowCert.row29_02_certificate
#print axioms BoydClean.BelowCert.row29_03_certificate
#print axioms BoydClean.BelowCert.row29_04_certificate
#print axioms BoydClean.BelowCert.row29_05_certificate
#print axioms BoydClean.BelowCert.row29_06_certificate
#print axioms BoydClean.BelowCert.row29_07_certificate
#print axioms BoydClean.BelowCert.row29_08_certificate
#print axioms BoydClean.BelowCert.row29_09_certificate
#print axioms BoydClean.BelowCert.row29_10_certificate
#print axioms BoydClean.BelowCert.row29_11_certificate
#print axioms BoydClean.BelowCert.row29_12_certificate
#print axioms BoydClean.BelowCert.row29_13_certificate
#print axioms BoydClean.BelowCert.row29_14_certificate
#print axioms BoydClean.BelowCert.row29_15_certificate
#print axioms BoydClean.BelowCert.row29_16_certificate
#print axioms BoydClean.BelowCert.row29_17_certificate
#print axioms BoydClean.BelowCert.row29_18_certificate
#print axioms BoydClean.BelowCert.row29_19_certificate
#print axioms BoydClean.BelowCert.row29_20_certificate
#print axioms BoydClean.BelowCert.row29_21_certificate
#print axioms BoydClean.BelowCert.row29_22_certificate
#print axioms BoydClean.BelowCert.row29_23_certificate
#print axioms BoydClean.BelowCert.row29_24_certificate
#print axioms BoydClean.BelowCert.row29_25_certificate
#print axioms BoydClean.BelowCert.row29_26_certificate
#print axioms BoydClean.BelowCert.row29_27_certificate
#print axioms BoydClean.BelowCert.row29_28_certificate
#print axioms BoydClean.BelowCert.row29_29_certificate
