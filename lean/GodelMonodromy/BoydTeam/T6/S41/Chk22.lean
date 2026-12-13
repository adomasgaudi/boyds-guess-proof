/- T6 (AI-only, unrefereed). Kernel checks for certificate #22 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl22 : RawL := ⟨1, -1, [(1, (4667, 100000)), (2, (96407, 100000)), (3, (8519, 20000)), (4, (2509, 50000)), (5, (5069, 20000)), (6, (21, 500)), (7, (1037, 6250)), (8, (241, 25000)), (10, (1063, 50000)), (11, (1087, 20000)), (12, (17, 12500)), (13, (4193, 100000)), (17, (409, 25000)), (18, (567, 25000)), (24, (133, 100000)), (30, (4113, 25000)), (42, (7467, 100000)), (50, (39, 6250)), (66, (1321, 50000)), (70, (7, 4000)), (78, (293, 100000))], (-178003, 100000), (100979, 50000), (40391, 20000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_22_0 : rangeOK (cfg0L rl22 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_22_1 : rangeOK (cfg0L rl22 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_22_2 : rangeOK (cfg0L rl22 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_22_3 : rangeOK (cfg0L rl22 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_22_4 : rangeOK (cfg0L rl22 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_22_5 : rangeOK (cfg0L rl22 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_22_6 : rangeOK (cfg0L rl22 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_22_7 : rangeOK (cfg0L rl22 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_22_8 : rangeOK (cfg0L rl22 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_22_9 : rangeOK (cfg0L rl22 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_22_10 : rangeOK (cfg0L rl22 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_22_11 : rangeOK (cfg0L rl22 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_22_12 : rangeOK (cfg0L rl22 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_22_13 : rangeOK (cfg0L rl22 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_22_14 : rangeOK (cfg0L rl22 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_22_15 : rangeOK (cfg0L rl22 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_22_16 : rangeOK (cfg0L rl22 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_22_17 : rangeOK (cfg0L rl22 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_22_18 : rangeOK (cfg0L rl22 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_22_19 : rangeOK (cfg0L rl22 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_22_20 : rangeOK (cfg0L rl22 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_22_21 : rangeOK (cfg0L rl22 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_22_22 : rangeOK (cfg0L rl22 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_22_23 : rangeOK (cfg0L rl22 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_22_24 : rangeOK (cfg0L rl22 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_22_25 : rangeOK (cfg0L rl22 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_22_26 : rangeOK (cfg0L rl22 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_22_27 : rangeOK (cfg0L rl22 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_22_28 : rangeOK (cfg0L rl22 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_22_29 : rangeOK (cfg0L rl22 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_22_30 : rangeOK (cfg0L rl22 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_22_31 : rangeOK (cfg0L rl22 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_22_0 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_22_1 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_22_2 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_22_3 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_22_4 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_22_5 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_22_6 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_22_7 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_22_8 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_22_9 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_22_10 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_22_11 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_22_12 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_22_13 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_22_14 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_22_15 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_22_16 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_22_17 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_22_18 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_22_19 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_22_20 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_22_21 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_22_22 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_22_23 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_22_24 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_22_25 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_22_26 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_22_27 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_22_28 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_22_29 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_22_30 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_22_31 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_22_32 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_22_33 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_22_34 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_22_35 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_22_36 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_22_37 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_22_38 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_22_39 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_22_40 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_22_41 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_22_42 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_22_43 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_22_44 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_22_45 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_22_46 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_22_47 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_22_48 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_22_49 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_22_50 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_22_51 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_22_52 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_22_53 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_22_54 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_22_55 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_22_56 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_22_57 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_22_58 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_22_59 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_22_60 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_22_61 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_22_62 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_22_63 : rangeOK (cfg1L rl22 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_22_0 : rangeOK (cfg2L rl22 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_22_1 : rangeOK (cfg2L rl22 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_22_2 : rangeOK (cfg2L rl22 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_22_3 : rangeOK (cfg2L rl22 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_22_4 : rangeOK (cfg2L rl22 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_22_5 : rangeOK (cfg2L rl22 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_22_6 : rangeOK (cfg2L rl22 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_22_7 : rangeOK (cfg2L rl22 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_22_8 : rangeOK (cfg2L rl22 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_22_9 : rangeOK (cfg2L rl22 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_22_10 : rangeOK (cfg2L rl22 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_22_11 : rangeOK (cfg2L rl22 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_22_12 : rangeOK (cfg2L rl22 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_22_13 : rangeOK (cfg2L rl22 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_22_14 : rangeOK (cfg2L rl22 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_22_15 : rangeOK (cfg2L rl22 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_22_16 : rangeOK (cfg2L rl22 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_22_17 : rangeOK (cfg2L rl22 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_22_18 : rangeOK (cfg2L rl22 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_22_19 : rangeOK (cfg2L rl22 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_22_20 : rangeOK (cfg2L rl22 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_22_21 : rangeOK (cfg2L rl22 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_22_22 : rangeOK (cfg2L rl22 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_22_23 : rangeOK (cfg2L rl22 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_22_24 : rangeOK (cfg2L rl22 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_22_25 : rangeOK (cfg2L rl22 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_22_26 : rangeOK (cfg2L rl22 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_22_27 : rangeOK (cfg2L rl22 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_22_28 : rangeOK (cfg2L rl22 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_22_29 : rangeOK (cfg2L rl22 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_22_30 : rangeOK (cfg2L rl22 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_22_31 : rangeOK (cfg2L rl22 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
