import Boyd.Cert.Nine.CircleRow1
import Boyd.Cert.Nine.CircleRow2
import Boyd.Cert.Nine.CircleRow3
import Boyd.Cert.Nine.CircleRow4
import Boyd.Nine.Factors

open AnalyticTools CertCheck

namespace BoydClean.Nine

open scoped Polynomial

theorem logCircleCertificates : LogCircleCertificates
  | .one => row1_log_caps
  | .two => row2_log_caps
  | .three => Circle34.row3_caps
  | .four => Circle34.row4_caps

end BoydClean.Nine
