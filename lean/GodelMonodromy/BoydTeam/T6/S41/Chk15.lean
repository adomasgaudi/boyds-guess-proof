/- T6 (AI-only, unrefereed). Kernel checks for certificate #15 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl15 : RawL := ⟨1, -1, [(1, (79, 1250)), (2, (2732, 3125)), (3, (16609, 50000)), (4, (203, 10000)), (5, (12003, 100000)), (7, (93, 1000)), (8, (373, 20000)), (10, (1211, 50000)), (11, (2557, 100000)), (12, (6891, 100000)), (13, (1947, 50000)), (14, (1241, 100000)), (15, (41, 50000)), (17, (621, 50000)), (18, (5203, 100000)), (20, (751, 50000)), (30, (1851, 12500)), (31, (9, 10000)), (42, (7717, 100000)), (52, (1, 20000)), (66, (2049, 50000)), (70, (109, 25000)), (78, (161, 12500))], (-1863, 2000), (133931, 100000), (133931, 100000), (-19987, 20000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_15_0 : rangeOK (cfg0L rl15 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_15_1 : rangeOK (cfg0L rl15 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_15_2 : rangeOK (cfg0L rl15 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_15_3 : rangeOK (cfg0L rl15 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_15_4 : rangeOK (cfg0L rl15 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_15_5 : rangeOK (cfg0L rl15 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_15_6 : rangeOK (cfg0L rl15 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_15_7 : rangeOK (cfg0L rl15 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_15_8 : rangeOK (cfg0L rl15 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_15_9 : rangeOK (cfg0L rl15 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_15_10 : rangeOK (cfg0L rl15 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_15_11 : rangeOK (cfg0L rl15 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_15_12 : rangeOK (cfg0L rl15 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_15_13 : rangeOK (cfg0L rl15 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_15_14 : rangeOK (cfg0L rl15 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_15_15 : rangeOK (cfg0L rl15 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_15_16 : rangeOK (cfg0L rl15 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_15_17 : rangeOK (cfg0L rl15 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_15_18 : rangeOK (cfg0L rl15 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_15_19 : rangeOK (cfg0L rl15 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_15_20 : rangeOK (cfg0L rl15 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_15_21 : rangeOK (cfg0L rl15 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_15_22 : rangeOK (cfg0L rl15 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_15_23 : rangeOK (cfg0L rl15 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_15_24 : rangeOK (cfg0L rl15 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_15_25 : rangeOK (cfg0L rl15 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_15_26 : rangeOK (cfg0L rl15 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_15_27 : rangeOK (cfg0L rl15 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_15_28 : rangeOK (cfg0L rl15 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_15_29 : rangeOK (cfg0L rl15 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_15_30 : rangeOK (cfg0L rl15 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_15_31 : rangeOK (cfg0L rl15 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_15_0 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_15_1 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_15_2 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_15_3 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_15_4 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_15_5 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_15_6 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_15_7 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_15_8 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_15_9 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_15_10 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_15_11 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_15_12 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_15_13 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_15_14 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_15_15 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_15_16 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_15_17 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_15_18 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_15_19 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_15_20 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_15_21 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_15_22 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_15_23 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_15_24 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_15_25 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_15_26 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_15_27 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_15_28 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_15_29 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_15_30 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_15_31 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_15_32 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_15_33 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_15_34 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_15_35 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_15_36 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_15_37 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_15_38 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_15_39 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_15_40 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_15_41 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_15_42 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_15_43 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_15_44 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_15_45 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_15_46 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_15_47 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_15_48 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_15_49 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_15_50 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_15_51 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_15_52 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_15_53 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_15_54 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_15_55 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_15_56 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_15_57 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_15_58 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_15_59 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_15_60 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_15_61 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_15_62 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_15_63 : rangeOK (cfg1L rl15 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_15_0 : rangeOK (cfg2L rl15 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_15_1 : rangeOK (cfg2L rl15 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_15_2 : rangeOK (cfg2L rl15 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_15_3 : rangeOK (cfg2L rl15 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_15_4 : rangeOK (cfg2L rl15 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_15_5 : rangeOK (cfg2L rl15 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_15_6 : rangeOK (cfg2L rl15 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_15_7 : rangeOK (cfg2L rl15 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_15_8 : rangeOK (cfg2L rl15 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_15_9 : rangeOK (cfg2L rl15 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_15_10 : rangeOK (cfg2L rl15 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_15_11 : rangeOK (cfg2L rl15 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_15_12 : rangeOK (cfg2L rl15 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_15_13 : rangeOK (cfg2L rl15 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_15_14 : rangeOK (cfg2L rl15 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_15_15 : rangeOK (cfg2L rl15 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_15_16 : rangeOK (cfg2L rl15 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_15_17 : rangeOK (cfg2L rl15 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_15_18 : rangeOK (cfg2L rl15 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_15_19 : rangeOK (cfg2L rl15 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_15_20 : rangeOK (cfg2L rl15 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_15_21 : rangeOK (cfg2L rl15 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_15_22 : rangeOK (cfg2L rl15 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_15_23 : rangeOK (cfg2L rl15 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_15_24 : rangeOK (cfg2L rl15 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_15_25 : rangeOK (cfg2L rl15 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_15_26 : rangeOK (cfg2L rl15 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_15_27 : rangeOK (cfg2L rl15 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_15_28 : rangeOK (cfg2L rl15 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_15_29 : rangeOK (cfg2L rl15 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_15_30 : rangeOK (cfg2L rl15 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_15_31 : rangeOK (cfg2L rl15 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
