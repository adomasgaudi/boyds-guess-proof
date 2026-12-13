/- T6 (AI-only, unrefereed). Kernel checks for certificate #46 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl46 : RawL := ⟨2, -1, [(1, (6373, 100000)), (2, (6373, 100000)), (3, (93671, 100000)), (4, (49917, 25000)), (5, (45827, 100000)), (6, (93671, 100000)), (7, (1002, 3125)), (8, (2233, 20000)), (10, (45827, 100000)), (11, (9131, 100000)), (12, (123, 3125)), (13, (1197, 20000)), (14, (1002, 3125)), (16, (403, 6250)), (22, (9131, 100000)), (26, (1197, 20000)), (32, (173, 50000)), (36, (519, 10000)), (60, (14079, 50000)), (84, (15191, 100000))], (-343303, 100000), (201929, 50000), (403851, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_46_0 : rangeOK (cfg0L rl46 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_46_1 : rangeOK (cfg0L rl46 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_46_2 : rangeOK (cfg0L rl46 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_46_3 : rangeOK (cfg0L rl46 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_46_4 : rangeOK (cfg0L rl46 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_46_5 : rangeOK (cfg0L rl46 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_46_6 : rangeOK (cfg0L rl46 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_46_7 : rangeOK (cfg0L rl46 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_46_8 : rangeOK (cfg0L rl46 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_46_9 : rangeOK (cfg0L rl46 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_46_10 : rangeOK (cfg0L rl46 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_46_11 : rangeOK (cfg0L rl46 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_46_12 : rangeOK (cfg0L rl46 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_46_13 : rangeOK (cfg0L rl46 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_46_14 : rangeOK (cfg0L rl46 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_46_15 : rangeOK (cfg0L rl46 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_46_16 : rangeOK (cfg0L rl46 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_46_17 : rangeOK (cfg0L rl46 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_46_18 : rangeOK (cfg0L rl46 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_46_19 : rangeOK (cfg0L rl46 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_46_20 : rangeOK (cfg0L rl46 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_46_21 : rangeOK (cfg0L rl46 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_46_22 : rangeOK (cfg0L rl46 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_46_23 : rangeOK (cfg0L rl46 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_46_24 : rangeOK (cfg0L rl46 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_46_25 : rangeOK (cfg0L rl46 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_46_26 : rangeOK (cfg0L rl46 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_46_27 : rangeOK (cfg0L rl46 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_46_28 : rangeOK (cfg0L rl46 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_46_29 : rangeOK (cfg0L rl46 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_46_30 : rangeOK (cfg0L rl46 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_46_31 : rangeOK (cfg0L rl46 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_46_0 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_46_1 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_46_2 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_46_3 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_46_4 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_46_5 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_46_6 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_46_7 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_46_8 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_46_9 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_46_10 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_46_11 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_46_12 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_46_13 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_46_14 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_46_15 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_46_16 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_46_17 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_46_18 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_46_19 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_46_20 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_46_21 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_46_22 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_46_23 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_46_24 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_46_25 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_46_26 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_46_27 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_46_28 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_46_29 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_46_30 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_46_31 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_46_32 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_46_33 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_46_34 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_46_35 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_46_36 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_46_37 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_46_38 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_46_39 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_46_40 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_46_41 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_46_42 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_46_43 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_46_44 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_46_45 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_46_46 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_46_47 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_46_48 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_46_49 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_46_50 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_46_51 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_46_52 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_46_53 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_46_54 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_46_55 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_46_56 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_46_57 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_46_58 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_46_59 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_46_60 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_46_61 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_46_62 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_46_63 : rangeOK (cfg1L rl46 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_46_0 : rangeOK (cfg2L rl46 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_46_1 : rangeOK (cfg2L rl46 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_46_2 : rangeOK (cfg2L rl46 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_46_3 : rangeOK (cfg2L rl46 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_46_4 : rangeOK (cfg2L rl46 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_46_5 : rangeOK (cfg2L rl46 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_46_6 : rangeOK (cfg2L rl46 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_46_7 : rangeOK (cfg2L rl46 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_46_8 : rangeOK (cfg2L rl46 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_46_9 : rangeOK (cfg2L rl46 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_46_10 : rangeOK (cfg2L rl46 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_46_11 : rangeOK (cfg2L rl46 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_46_12 : rangeOK (cfg2L rl46 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_46_13 : rangeOK (cfg2L rl46 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_46_14 : rangeOK (cfg2L rl46 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_46_15 : rangeOK (cfg2L rl46 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_46_16 : rangeOK (cfg2L rl46 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_46_17 : rangeOK (cfg2L rl46 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_46_18 : rangeOK (cfg2L rl46 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_46_19 : rangeOK (cfg2L rl46 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_46_20 : rangeOK (cfg2L rl46 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_46_21 : rangeOK (cfg2L rl46 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_46_22 : rangeOK (cfg2L rl46 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_46_23 : rangeOK (cfg2L rl46 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_46_24 : rangeOK (cfg2L rl46 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_46_25 : rangeOK (cfg2L rl46 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_46_26 : rangeOK (cfg2L rl46 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_46_27 : rangeOK (cfg2L rl46 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_46_28 : rangeOK (cfg2L rl46 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_46_29 : rangeOK (cfg2L rl46 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_46_30 : rangeOK (cfg2L rl46 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_46_31 : rangeOK (cfg2L rl46 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
