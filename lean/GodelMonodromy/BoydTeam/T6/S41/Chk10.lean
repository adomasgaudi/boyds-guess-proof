/- T6 (AI-only, unrefereed). Kernel checks for certificate #10 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl10 : RawL := ⟨1, 1, [(1, (47779, 50000)), (2, (951, 20000)), (3, (2201, 50000)), (4, (2411, 50000)), (5, (27, 1250)), (6, (5233, 12500)), (8, (731, 100000)), (9, (2339, 100000)), (10, (5099, 20000)), (14, (16761, 100000)), (15, (8469, 50000)), (21, (3767, 50000)), (22, (2749, 50000)), (24, (1, 6250)), (25, (437, 100000)), (26, (139, 3125)), (33, (547, 20000)), (34, (1867, 100000)), (35, (1, 625)), (39, (17, 6250)), (55, (1, 4000)), (57, (6, 3125))], (-88937, 50000), (201843, 100000), (201839, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_10_0 : rangeOK (cfg0L rl10 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_10_1 : rangeOK (cfg0L rl10 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_10_2 : rangeOK (cfg0L rl10 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_10_3 : rangeOK (cfg0L rl10 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_10_4 : rangeOK (cfg0L rl10 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_10_5 : rangeOK (cfg0L rl10 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_10_6 : rangeOK (cfg0L rl10 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_10_7 : rangeOK (cfg0L rl10 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_10_8 : rangeOK (cfg0L rl10 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_10_9 : rangeOK (cfg0L rl10 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_10_10 : rangeOK (cfg0L rl10 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_10_11 : rangeOK (cfg0L rl10 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_10_12 : rangeOK (cfg0L rl10 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_10_13 : rangeOK (cfg0L rl10 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_10_14 : rangeOK (cfg0L rl10 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_10_15 : rangeOK (cfg0L rl10 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_10_16 : rangeOK (cfg0L rl10 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_10_17 : rangeOK (cfg0L rl10 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_10_18 : rangeOK (cfg0L rl10 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_10_19 : rangeOK (cfg0L rl10 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_10_20 : rangeOK (cfg0L rl10 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_10_21 : rangeOK (cfg0L rl10 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_10_22 : rangeOK (cfg0L rl10 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_10_23 : rangeOK (cfg0L rl10 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_10_24 : rangeOK (cfg0L rl10 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_10_25 : rangeOK (cfg0L rl10 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_10_26 : rangeOK (cfg0L rl10 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_10_27 : rangeOK (cfg0L rl10 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_10_28 : rangeOK (cfg0L rl10 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_10_29 : rangeOK (cfg0L rl10 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_10_30 : rangeOK (cfg0L rl10 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_10_31 : rangeOK (cfg0L rl10 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_10_0 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_10_1 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_10_2 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_10_3 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_10_4 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_10_5 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_10_6 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_10_7 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_10_8 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_10_9 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_10_10 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_10_11 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_10_12 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_10_13 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_10_14 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_10_15 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_10_16 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_10_17 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_10_18 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_10_19 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_10_20 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_10_21 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_10_22 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_10_23 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_10_24 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_10_25 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_10_26 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_10_27 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_10_28 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_10_29 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_10_30 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_10_31 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_10_32 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_10_33 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_10_34 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_10_35 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_10_36 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_10_37 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_10_38 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_10_39 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_10_40 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_10_41 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_10_42 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_10_43 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_10_44 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_10_45 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_10_46 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_10_47 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_10_48 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_10_49 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_10_50 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_10_51 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_10_52 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_10_53 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_10_54 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_10_55 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_10_56 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_10_57 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_10_58 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_10_59 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_10_60 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_10_61 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_10_62 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_10_63 : rangeOK (cfg1L rl10 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_10_0 : rangeOK (cfg2L rl10 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_10_1 : rangeOK (cfg2L rl10 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_10_2 : rangeOK (cfg2L rl10 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_10_3 : rangeOK (cfg2L rl10 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_10_4 : rangeOK (cfg2L rl10 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_10_5 : rangeOK (cfg2L rl10 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_10_6 : rangeOK (cfg2L rl10 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_10_7 : rangeOK (cfg2L rl10 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_10_8 : rangeOK (cfg2L rl10 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_10_9 : rangeOK (cfg2L rl10 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_10_10 : rangeOK (cfg2L rl10 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_10_11 : rangeOK (cfg2L rl10 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_10_12 : rangeOK (cfg2L rl10 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_10_13 : rangeOK (cfg2L rl10 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_10_14 : rangeOK (cfg2L rl10 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_10_15 : rangeOK (cfg2L rl10 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_10_16 : rangeOK (cfg2L rl10 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_10_17 : rangeOK (cfg2L rl10 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_10_18 : rangeOK (cfg2L rl10 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_10_19 : rangeOK (cfg2L rl10 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_10_20 : rangeOK (cfg2L rl10 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_10_21 : rangeOK (cfg2L rl10 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_10_22 : rangeOK (cfg2L rl10 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_10_23 : rangeOK (cfg2L rl10 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_10_24 : rangeOK (cfg2L rl10 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_10_25 : rangeOK (cfg2L rl10 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_10_26 : rangeOK (cfg2L rl10 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_10_27 : rangeOK (cfg2L rl10 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_10_28 : rangeOK (cfg2L rl10 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_10_29 : rangeOK (cfg2L rl10 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_10_30 : rangeOK (cfg2L rl10 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_10_31 : rangeOK (cfg2L rl10 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
