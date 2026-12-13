/- T6 (AI-only, unrefereed). Kernel checks for certificate #18 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl18 : RawL := ⟨1, -1, [(1, (243, 5000)), (2, (18873, 20000)), (3, (8669, 20000)), (4, (4891, 100000)), (5, (757, 3125)), (6, (101, 2000)), (7, (1577, 10000)), (8, (963, 100000)), (10, (901, 50000)), (11, (2763, 50000)), (12, (171, 20000)), (13, (4573, 100000)), (17, (963, 50000)), (18, (451, 20000)), (24, (831, 100000)), (30, (522, 3125)), (42, (7909, 100000)), (50, (119, 12500)), (56, (147, 100000)), (66, (1461, 50000)), (70, (127, 50000)), (78, (11, 2000))], (-8723, 5000), (19899, 10000), (99493, 50000), (-20563, 12500)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_18_0 : rangeOK (cfg0L rl18 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_18_1 : rangeOK (cfg0L rl18 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_18_2 : rangeOK (cfg0L rl18 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_18_3 : rangeOK (cfg0L rl18 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_18_4 : rangeOK (cfg0L rl18 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_18_5 : rangeOK (cfg0L rl18 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_18_6 : rangeOK (cfg0L rl18 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_18_7 : rangeOK (cfg0L rl18 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_18_8 : rangeOK (cfg0L rl18 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_18_9 : rangeOK (cfg0L rl18 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_18_10 : rangeOK (cfg0L rl18 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_18_11 : rangeOK (cfg0L rl18 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_18_12 : rangeOK (cfg0L rl18 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_18_13 : rangeOK (cfg0L rl18 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_18_14 : rangeOK (cfg0L rl18 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_18_15 : rangeOK (cfg0L rl18 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_18_16 : rangeOK (cfg0L rl18 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_18_17 : rangeOK (cfg0L rl18 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_18_18 : rangeOK (cfg0L rl18 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_18_19 : rangeOK (cfg0L rl18 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_18_20 : rangeOK (cfg0L rl18 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_18_21 : rangeOK (cfg0L rl18 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_18_22 : rangeOK (cfg0L rl18 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_18_23 : rangeOK (cfg0L rl18 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_18_24 : rangeOK (cfg0L rl18 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_18_25 : rangeOK (cfg0L rl18 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_18_26 : rangeOK (cfg0L rl18 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_18_27 : rangeOK (cfg0L rl18 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_18_28 : rangeOK (cfg0L rl18 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_18_29 : rangeOK (cfg0L rl18 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_18_30 : rangeOK (cfg0L rl18 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_18_31 : rangeOK (cfg0L rl18 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_18_0 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_18_1 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_18_2 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_18_3 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_18_4 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_18_5 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_18_6 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_18_7 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_18_8 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_18_9 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_18_10 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_18_11 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_18_12 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_18_13 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_18_14 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_18_15 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_18_16 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_18_17 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_18_18 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_18_19 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_18_20 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_18_21 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_18_22 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_18_23 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_18_24 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_18_25 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_18_26 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_18_27 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_18_28 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_18_29 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_18_30 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_18_31 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_18_32 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_18_33 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_18_34 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_18_35 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_18_36 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_18_37 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_18_38 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_18_39 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_18_40 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_18_41 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_18_42 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_18_43 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_18_44 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_18_45 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_18_46 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_18_47 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_18_48 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_18_49 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_18_50 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_18_51 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_18_52 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_18_53 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_18_54 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_18_55 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_18_56 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_18_57 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_18_58 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_18_59 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_18_60 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_18_61 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_18_62 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_18_63 : rangeOK (cfg1L rl18 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_18_0 : rangeOK (cfg2L rl18 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_18_1 : rangeOK (cfg2L rl18 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_18_2 : rangeOK (cfg2L rl18 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_18_3 : rangeOK (cfg2L rl18 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_18_4 : rangeOK (cfg2L rl18 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_18_5 : rangeOK (cfg2L rl18 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_18_6 : rangeOK (cfg2L rl18 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_18_7 : rangeOK (cfg2L rl18 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_18_8 : rangeOK (cfg2L rl18 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_18_9 : rangeOK (cfg2L rl18 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_18_10 : rangeOK (cfg2L rl18 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_18_11 : rangeOK (cfg2L rl18 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_18_12 : rangeOK (cfg2L rl18 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_18_13 : rangeOK (cfg2L rl18 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_18_14 : rangeOK (cfg2L rl18 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_18_15 : rangeOK (cfg2L rl18 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_18_16 : rangeOK (cfg2L rl18 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_18_17 : rangeOK (cfg2L rl18 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_18_18 : rangeOK (cfg2L rl18 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_18_19 : rangeOK (cfg2L rl18 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_18_20 : rangeOK (cfg2L rl18 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_18_21 : rangeOK (cfg2L rl18 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_18_22 : rangeOK (cfg2L rl18 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_18_23 : rangeOK (cfg2L rl18 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_18_24 : rangeOK (cfg2L rl18 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_18_25 : rangeOK (cfg2L rl18 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_18_26 : rangeOK (cfg2L rl18 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_18_27 : rangeOK (cfg2L rl18 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_18_28 : rangeOK (cfg2L rl18 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_18_29 : rangeOK (cfg2L rl18 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_18_30 : rangeOK (cfg2L rl18 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_18_31 : rangeOK (cfg2L rl18 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
