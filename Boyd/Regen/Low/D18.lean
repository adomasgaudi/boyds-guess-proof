import Boyd.Regen.Low.Range

namespace BoydClean.LowTrace.Regen
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

theorem span18 : Covers 3 18 26 := lowCert% 3 18 26

end BoydClean.LowTrace.Regen
