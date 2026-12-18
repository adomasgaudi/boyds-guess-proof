import Boyd.Regen.Low.Range

namespace BoydClean.LowTrace.Regen
set_option maxHeartbeats 8000000
set_option maxRecDepth 8192

theorem span40 : Covers 3 40 45 := lowCert% 3 40 45

end BoydClean.LowTrace.Regen
