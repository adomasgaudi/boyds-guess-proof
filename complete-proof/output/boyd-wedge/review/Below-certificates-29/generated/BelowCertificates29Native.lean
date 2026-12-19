import Integrated29
import BelowCert29R01Native
import BelowCert29R02Native
import BelowCert29R03Native
import BelowCert29R04Native
import BelowCert29R05Native
import BelowCert29R06Native
import BelowCert29R07Native
import BelowCert29R08Native
import BelowCert29R09Native
import BelowCert29R10Native
import BelowCert29R11Native
import BelowCert29R12Native
import BelowCert29R13Native
import BelowCert29R14Native
import BelowCert29R15Native
import BelowCert29R16Native
import BelowCert29R17Native
import BelowCert29R18Native
import BelowCert29R19Native
import BelowCert29R20Native
import BelowCert29R21Native
import BelowCert29R22Native
import BelowCert29R23Native
import BelowCert29R24Native
import BelowCert29R25Native
import BelowCert29R26Native
import BelowCert29R27Native
import BelowCert29R28Native
import BelowCert29R29Native

namespace BoydClean
open scoped Polynomial
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem Below.verifiedRows29Native : Below.FrozenRowProofs29 where
  row := by
    intro i
    fin_cases i
    · exact BelowCert.row29_01_certificate_native
    · exact BelowCert.row29_02_certificate_native
    · exact BelowCert.row29_03_certificate_native
    · exact BelowCert.row29_04_certificate_native
    · exact BelowCert.row29_05_certificate_native
    · exact BelowCert.row29_06_certificate_native
    · exact BelowCert.row29_07_certificate_native
    · exact BelowCert.row29_08_certificate_native
    · exact BelowCert.row29_09_certificate_native
    · exact BelowCert.row29_10_certificate_native
    · exact BelowCert.row29_11_certificate_native
    · exact BelowCert.row29_12_certificate_native
    · exact BelowCert.row29_13_certificate_native
    · exact BelowCert.row29_14_certificate_native
    · exact BelowCert.row29_15_certificate_native
    · exact BelowCert.row29_16_certificate_native
    · exact BelowCert.row29_17_certificate_native
    · exact BelowCert.row29_18_certificate_native
    · exact BelowCert.row29_19_certificate_native
    · exact BelowCert.row29_20_certificate_native
    · exact BelowCert.row29_21_certificate_native
    · exact BelowCert.row29_22_certificate_native
    · exact BelowCert.row29_23_certificate_native
    · exact BelowCert.row29_24_certificate_native
    · exact BelowCert.row29_25_certificate_native
    · exact BelowCert.row29_26_certificate_native
    · exact BelowCert.row29_27_certificate_native
    · exact BelowCert.row29_28_certificate_native
    · exact BelowCert.row29_29_certificate_native

theorem boyd_nonreciprocal_units_29_native (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P :=
  boyd_nonreciprocal_units_29 Below.verifiedRows29Native P hP

end BoydClean

#print axioms BoydClean.Below.verifiedRows29Native
#print axioms BoydClean.boyd_nonreciprocal_units_29_native
