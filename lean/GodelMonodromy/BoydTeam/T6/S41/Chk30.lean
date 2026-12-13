/- T6 (AI-only, unrefereed). Kernel checks for certificate #30 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl30 : RawL := ⟨2, 1, [(1, (98039, 50000)), (2, (98039, 50000)), (3, (2597, 50000)), (4, (6657, 100000)), (6, (2597, 50000)), (8, (1873, 20000)), (9, (5339, 100000)), (12, (9339, 10000)), (15, (2761, 10000)), (16, (119, 6250)), (18, (5339, 100000)), (20, (49861, 100000)), (21, (6529, 50000)), (28, (31197, 100000)), (30, (2761, 10000)), (32, (803, 50000)), (33, (1113, 25000)), (39, (13, 2000)), (42, (6529, 50000)), (44, (863, 12500)), (52, (6059, 100000)), (66, (1113, 25000)), (78, (13, 2000))], (-166807, 50000), (395381, 100000), (395377, 100000), (-3258, 625)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_30_0 : rangeOK (cfg0L rl30 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_30_1 : rangeOK (cfg0L rl30 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_30_2 : rangeOK (cfg0L rl30 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_30_3 : rangeOK (cfg0L rl30 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_30_4 : rangeOK (cfg0L rl30 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_30_5 : rangeOK (cfg0L rl30 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_30_6 : rangeOK (cfg0L rl30 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_30_7 : rangeOK (cfg0L rl30 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_30_8 : rangeOK (cfg0L rl30 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_30_9 : rangeOK (cfg0L rl30 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_30_10 : rangeOK (cfg0L rl30 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_30_11 : rangeOK (cfg0L rl30 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_30_12 : rangeOK (cfg0L rl30 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_30_13 : rangeOK (cfg0L rl30 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_30_14 : rangeOK (cfg0L rl30 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_30_15 : rangeOK (cfg0L rl30 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_30_16 : rangeOK (cfg0L rl30 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_30_17 : rangeOK (cfg0L rl30 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_30_18 : rangeOK (cfg0L rl30 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_30_19 : rangeOK (cfg0L rl30 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_30_20 : rangeOK (cfg0L rl30 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_30_21 : rangeOK (cfg0L rl30 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_30_22 : rangeOK (cfg0L rl30 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_30_23 : rangeOK (cfg0L rl30 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_30_24 : rangeOK (cfg0L rl30 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_30_25 : rangeOK (cfg0L rl30 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_30_26 : rangeOK (cfg0L rl30 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_30_27 : rangeOK (cfg0L rl30 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_30_28 : rangeOK (cfg0L rl30 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_30_29 : rangeOK (cfg0L rl30 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_30_30 : rangeOK (cfg0L rl30 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_30_31 : rangeOK (cfg0L rl30 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_30_0 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_30_1 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_30_2 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_30_3 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_30_4 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_30_5 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_30_6 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_30_7 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_30_8 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_30_9 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_30_10 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_30_11 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_30_12 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_30_13 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_30_14 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_30_15 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_30_16 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_30_17 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_30_18 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_30_19 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_30_20 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_30_21 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_30_22 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_30_23 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_30_24 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_30_25 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_30_26 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_30_27 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_30_28 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_30_29 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_30_30 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_30_31 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_30_32 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_30_33 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_30_34 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_30_35 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_30_36 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_30_37 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_30_38 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_30_39 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_30_40 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_30_41 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_30_42 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_30_43 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_30_44 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_30_45 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_30_46 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_30_47 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_30_48 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_30_49 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_30_50 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_30_51 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_30_52 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_30_53 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_30_54 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_30_55 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_30_56 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_30_57 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_30_58 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_30_59 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_30_60 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_30_61 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_30_62 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_30_63 : rangeOK (cfg1L rl30 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_30_0 : rangeOK (cfg2L rl30 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_30_1 : rangeOK (cfg2L rl30 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_30_2 : rangeOK (cfg2L rl30 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_30_3 : rangeOK (cfg2L rl30 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_30_4 : rangeOK (cfg2L rl30 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_30_5 : rangeOK (cfg2L rl30 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_30_6 : rangeOK (cfg2L rl30 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_30_7 : rangeOK (cfg2L rl30 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_30_8 : rangeOK (cfg2L rl30 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_30_9 : rangeOK (cfg2L rl30 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_30_10 : rangeOK (cfg2L rl30 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_30_11 : rangeOK (cfg2L rl30 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_30_12 : rangeOK (cfg2L rl30 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_30_13 : rangeOK (cfg2L rl30 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_30_14 : rangeOK (cfg2L rl30 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_30_15 : rangeOK (cfg2L rl30 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_30_16 : rangeOK (cfg2L rl30 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_30_17 : rangeOK (cfg2L rl30 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_30_18 : rangeOK (cfg2L rl30 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_30_19 : rangeOK (cfg2L rl30 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_30_20 : rangeOK (cfg2L rl30 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_30_21 : rangeOK (cfg2L rl30 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_30_22 : rangeOK (cfg2L rl30 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_30_23 : rangeOK (cfg2L rl30 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_30_24 : rangeOK (cfg2L rl30 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_30_25 : rangeOK (cfg2L rl30 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_30_26 : rangeOK (cfg2L rl30 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_30_27 : rangeOK (cfg2L rl30 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_30_28 : rangeOK (cfg2L rl30 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_30_29 : rangeOK (cfg2L rl30 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_30_30 : rangeOK (cfg2L rl30 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_30_31 : rangeOK (cfg2L rl30 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
