import Boyd.Regen.Low.Range

namespace BoydClean.LowTrace.Regen
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

theorem span10 : Covers 3 10 18 := lowCert% 3 10 18

end BoydClean.LowTrace.Regen
