/- T6 (AI-only, unrefereed). Kernel checks for certificate #27 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl27 : RawL := ⟨2, 1, [(1, (172491, 100000)), (2, (172491, 100000)), (4, (1041, 20000)), (5, (1317, 50000)), (8, (1583, 100000)), (9, (947, 10000)), (10, (1317, 50000)), (12, (36283, 50000)), (15, (31717, 100000)), (16, (3307, 100000)), (18, (947, 10000)), (20, (1177, 6250)), (21, (3957, 25000)), (24, (15299, 100000)), (28, (3767, 25000)), (30, (31717, 100000)), (33, (36, 625)), (36, (47, 25000)), (39, (81, 3125)), (42, (3957, 25000)), (44, (891, 25000)), (52, (7457, 100000)), (66, (36, 625)), (78, (81, 3125))], (-88289, 50000), (53843, 20000), (53843, 20000), (-329941, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_27_0 : rangeOK (cfg0L rl27 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_27_1 : rangeOK (cfg0L rl27 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_27_2 : rangeOK (cfg0L rl27 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_27_3 : rangeOK (cfg0L rl27 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_27_4 : rangeOK (cfg0L rl27 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_27_5 : rangeOK (cfg0L rl27 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_27_6 : rangeOK (cfg0L rl27 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_27_7 : rangeOK (cfg0L rl27 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_27_8 : rangeOK (cfg0L rl27 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_27_9 : rangeOK (cfg0L rl27 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_27_10 : rangeOK (cfg0L rl27 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_27_11 : rangeOK (cfg0L rl27 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_27_12 : rangeOK (cfg0L rl27 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_27_13 : rangeOK (cfg0L rl27 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_27_14 : rangeOK (cfg0L rl27 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_27_15 : rangeOK (cfg0L rl27 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_27_16 : rangeOK (cfg0L rl27 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_27_17 : rangeOK (cfg0L rl27 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_27_18 : rangeOK (cfg0L rl27 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_27_19 : rangeOK (cfg0L rl27 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_27_20 : rangeOK (cfg0L rl27 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_27_21 : rangeOK (cfg0L rl27 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_27_22 : rangeOK (cfg0L rl27 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_27_23 : rangeOK (cfg0L rl27 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_27_24 : rangeOK (cfg0L rl27 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_27_25 : rangeOK (cfg0L rl27 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_27_26 : rangeOK (cfg0L rl27 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_27_27 : rangeOK (cfg0L rl27 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_27_28 : rangeOK (cfg0L rl27 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_27_29 : rangeOK (cfg0L rl27 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_27_30 : rangeOK (cfg0L rl27 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_27_31 : rangeOK (cfg0L rl27 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_27_0 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_27_1 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_27_2 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_27_3 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_27_4 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_27_5 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_27_6 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_27_7 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_27_8 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_27_9 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_27_10 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_27_11 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_27_12 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_27_13 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_27_14 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_27_15 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_27_16 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_27_17 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_27_18 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_27_19 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_27_20 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_27_21 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_27_22 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_27_23 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_27_24 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_27_25 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_27_26 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_27_27 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_27_28 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_27_29 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_27_30 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_27_31 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_27_32 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_27_33 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_27_34 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_27_35 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_27_36 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_27_37 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_27_38 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_27_39 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_27_40 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_27_41 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_27_42 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_27_43 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_27_44 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_27_45 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_27_46 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_27_47 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_27_48 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_27_49 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_27_50 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_27_51 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_27_52 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_27_53 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_27_54 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_27_55 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_27_56 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_27_57 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_27_58 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_27_59 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_27_60 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_27_61 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_27_62 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_27_63 : rangeOK (cfg1L rl27 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_27_0 : rangeOK (cfg2L rl27 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_27_1 : rangeOK (cfg2L rl27 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_27_2 : rangeOK (cfg2L rl27 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_27_3 : rangeOK (cfg2L rl27 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_27_4 : rangeOK (cfg2L rl27 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_27_5 : rangeOK (cfg2L rl27 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_27_6 : rangeOK (cfg2L rl27 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_27_7 : rangeOK (cfg2L rl27 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_27_8 : rangeOK (cfg2L rl27 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_27_9 : rangeOK (cfg2L rl27 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_27_10 : rangeOK (cfg2L rl27 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_27_11 : rangeOK (cfg2L rl27 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_27_12 : rangeOK (cfg2L rl27 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_27_13 : rangeOK (cfg2L rl27 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_27_14 : rangeOK (cfg2L rl27 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_27_15 : rangeOK (cfg2L rl27 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_27_16 : rangeOK (cfg2L rl27 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_27_17 : rangeOK (cfg2L rl27 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_27_18 : rangeOK (cfg2L rl27 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_27_19 : rangeOK (cfg2L rl27 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_27_20 : rangeOK (cfg2L rl27 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_27_21 : rangeOK (cfg2L rl27 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_27_22 : rangeOK (cfg2L rl27 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_27_23 : rangeOK (cfg2L rl27 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_27_24 : rangeOK (cfg2L rl27 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_27_25 : rangeOK (cfg2L rl27 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_27_26 : rangeOK (cfg2L rl27 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_27_27 : rangeOK (cfg2L rl27 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_27_28 : rangeOK (cfg2L rl27 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_27_29 : rangeOK (cfg2L rl27 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_27_30 : rangeOK (cfg2L rl27 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_27_31 : rangeOK (cfg2L rl27 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
