/-
T6 (AI-only, unrefereed, 12 Dec 2026).  Kernel check of condition (C1) of the certificate in
`CertK2D22Data.lean`, split into 8 declarations of 8 cells each (the kernel's cache is per declaration; one
declaration for all 64 cells grew past 5 GB of memory).  Each cell is bisected up to 14 times.
Proof = the Lean kernel evaluating the program (`decide +kernel`; no `native_decide`, no extra axiom).
-/
import GodelMonodromy.BoydTeam.T6.CertK2D22Data

namespace BoydTeam.T6.K2D22

open BoydTeam.T6

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem check1_0 : rangeOK cfg1 14 6 0 8 = true := by decide +kernel
theorem check1_1 : rangeOK cfg1 14 6 8 8 = true := by decide +kernel
theorem check1_2 : rangeOK cfg1 14 6 16 8 = true := by decide +kernel
theorem check1_3 : rangeOK cfg1 14 6 24 8 = true := by decide +kernel
theorem check1_4 : rangeOK cfg1 14 6 32 8 = true := by decide +kernel
theorem check1_5 : rangeOK cfg1 14 6 40 8 = true := by decide +kernel
theorem check1_6 : rangeOK cfg1 14 6 48 8 = true := by decide +kernel
theorem check1_7 : rangeOK cfg1 14 6 56 8 = true := by decide +kernel

end BoydTeam.T6.K2D22
