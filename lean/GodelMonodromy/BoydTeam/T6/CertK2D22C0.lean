/-
T6 (AI-only, unrefereed, 12 Dec 2026).  Kernel check of condition (C0) of the certificate in
`CertK2D22Data.lean`: 64 cells of the half circle, each bisected up to 14 times.  The proof is the Lean
kernel evaluating the program (`decide +kernel`; no `native_decide`, no extra axiom).
-/
import GodelMonodromy.BoydTeam.T6.CertK2D22Data

namespace BoydTeam.T6.K2D22

open BoydTeam.T6

set_option maxRecDepth 100000 in
theorem check0 : rangeOK cfg0 14 6 0 64 = true := by decide +kernel

end BoydTeam.T6.K2D22
