/- T6 (AI-only, unrefereed). Kernel checks for certificate #17 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl17 : RawL := ⟨1, -1, [(1, (4101, 100000)), (2, (92431, 100000)), (3, (5407, 12500)), (4, (5241, 100000)), (5, (25503, 100000)), (6, (1113, 25000)), (7, (1033, 6250)), (8, (627, 100000)), (10, (361, 25000)), (11, (6963, 100000)), (12, (203, 12500)), (13, (2673, 50000)), (17, (197, 12500)), (18, (1301, 100000)), (30, (15089, 100000)), (42, (3729, 50000)), (50, (89, 25000)), (66, (333, 10000)), (78, (147, 12500))], (-184913, 100000), (13003, 6250), (41609, 20000), (-88083, 50000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_17_0 : rangeOK (cfg0L rl17 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_17_1 : rangeOK (cfg0L rl17 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_17_2 : rangeOK (cfg0L rl17 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_17_3 : rangeOK (cfg0L rl17 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_17_4 : rangeOK (cfg0L rl17 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_17_5 : rangeOK (cfg0L rl17 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_17_6 : rangeOK (cfg0L rl17 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_17_7 : rangeOK (cfg0L rl17 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_17_8 : rangeOK (cfg0L rl17 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_17_9 : rangeOK (cfg0L rl17 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_17_10 : rangeOK (cfg0L rl17 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_17_11 : rangeOK (cfg0L rl17 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_17_12 : rangeOK (cfg0L rl17 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_17_13 : rangeOK (cfg0L rl17 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_17_14 : rangeOK (cfg0L rl17 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_17_15 : rangeOK (cfg0L rl17 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_17_16 : rangeOK (cfg0L rl17 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_17_17 : rangeOK (cfg0L rl17 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_17_18 : rangeOK (cfg0L rl17 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_17_19 : rangeOK (cfg0L rl17 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_17_20 : rangeOK (cfg0L rl17 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_17_21 : rangeOK (cfg0L rl17 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_17_22 : rangeOK (cfg0L rl17 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_17_23 : rangeOK (cfg0L rl17 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_17_24 : rangeOK (cfg0L rl17 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_17_25 : rangeOK (cfg0L rl17 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_17_26 : rangeOK (cfg0L rl17 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_17_27 : rangeOK (cfg0L rl17 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_17_28 : rangeOK (cfg0L rl17 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_17_29 : rangeOK (cfg0L rl17 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_17_30 : rangeOK (cfg0L rl17 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_17_31 : rangeOK (cfg0L rl17 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_17_0 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_17_1 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_17_2 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_17_3 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_17_4 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_17_5 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_17_6 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_17_7 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_17_8 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_17_9 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_17_10 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_17_11 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_17_12 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_17_13 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_17_14 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_17_15 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_17_16 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_17_17 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_17_18 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_17_19 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_17_20 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_17_21 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_17_22 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_17_23 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_17_24 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_17_25 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_17_26 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_17_27 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_17_28 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_17_29 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_17_30 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_17_31 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_17_32 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_17_33 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_17_34 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_17_35 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_17_36 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_17_37 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_17_38 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_17_39 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_17_40 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_17_41 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_17_42 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_17_43 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_17_44 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_17_45 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_17_46 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_17_47 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_17_48 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_17_49 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_17_50 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_17_51 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_17_52 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_17_53 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_17_54 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_17_55 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_17_56 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_17_57 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_17_58 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_17_59 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_17_60 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_17_61 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_17_62 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_17_63 : rangeOK (cfg1L rl17 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_17_0 : rangeOK (cfg2L rl17 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_17_1 : rangeOK (cfg2L rl17 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_17_2 : rangeOK (cfg2L rl17 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_17_3 : rangeOK (cfg2L rl17 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_17_4 : rangeOK (cfg2L rl17 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_17_5 : rangeOK (cfg2L rl17 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_17_6 : rangeOK (cfg2L rl17 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_17_7 : rangeOK (cfg2L rl17 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_17_8 : rangeOK (cfg2L rl17 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_17_9 : rangeOK (cfg2L rl17 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_17_10 : rangeOK (cfg2L rl17 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_17_11 : rangeOK (cfg2L rl17 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_17_12 : rangeOK (cfg2L rl17 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_17_13 : rangeOK (cfg2L rl17 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_17_14 : rangeOK (cfg2L rl17 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_17_15 : rangeOK (cfg2L rl17 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_17_16 : rangeOK (cfg2L rl17 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_17_17 : rangeOK (cfg2L rl17 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_17_18 : rangeOK (cfg2L rl17 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_17_19 : rangeOK (cfg2L rl17 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_17_20 : rangeOK (cfg2L rl17 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_17_21 : rangeOK (cfg2L rl17 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_17_22 : rangeOK (cfg2L rl17 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_17_23 : rangeOK (cfg2L rl17 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_17_24 : rangeOK (cfg2L rl17 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_17_25 : rangeOK (cfg2L rl17 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_17_26 : rangeOK (cfg2L rl17 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_17_27 : rangeOK (cfg2L rl17 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_17_28 : rangeOK (cfg2L rl17 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_17_29 : rangeOK (cfg2L rl17 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_17_30 : rangeOK (cfg2L rl17 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_17_31 : rangeOK (cfg2L rl17 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
