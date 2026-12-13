/- T6 (AI-only, unrefereed). Kernel checks for certificate #32 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl32 : RawL := ⟨2, 1, [(1, (216753, 100000)), (2, (216753, 100000)), (8, (14307, 100000)), (9, (192, 3125)), (12, (90049, 100000)), (15, (2357, 12500)), (16, (931, 12500)), (18, (192, 3125)), (20, (46881, 100000)), (21, (8071, 100000)), (24, (189, 50000)), (28, (1769, 5000)), (30, (2357, 12500)), (33, (2311, 100000)), (36, (29, 100000)), (42, (8071, 100000)), (44, (218, 3125)), (52, (259, 4000)), (66, (2311, 100000))], (-48207, 12500), (220979, 50000), (441947, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_32_0 : rangeOK (cfg0L rl32 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_32_1 : rangeOK (cfg0L rl32 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_32_2 : rangeOK (cfg0L rl32 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_32_3 : rangeOK (cfg0L rl32 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_32_4 : rangeOK (cfg0L rl32 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_32_5 : rangeOK (cfg0L rl32 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_32_6 : rangeOK (cfg0L rl32 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_32_7 : rangeOK (cfg0L rl32 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_32_8 : rangeOK (cfg0L rl32 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_32_9 : rangeOK (cfg0L rl32 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_32_10 : rangeOK (cfg0L rl32 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_32_11 : rangeOK (cfg0L rl32 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_32_12 : rangeOK (cfg0L rl32 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_32_13 : rangeOK (cfg0L rl32 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_32_14 : rangeOK (cfg0L rl32 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_32_15 : rangeOK (cfg0L rl32 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_32_16 : rangeOK (cfg0L rl32 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_32_17 : rangeOK (cfg0L rl32 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_32_18 : rangeOK (cfg0L rl32 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_32_19 : rangeOK (cfg0L rl32 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_32_20 : rangeOK (cfg0L rl32 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_32_21 : rangeOK (cfg0L rl32 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_32_22 : rangeOK (cfg0L rl32 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_32_23 : rangeOK (cfg0L rl32 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_32_24 : rangeOK (cfg0L rl32 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_32_25 : rangeOK (cfg0L rl32 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_32_26 : rangeOK (cfg0L rl32 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_32_27 : rangeOK (cfg0L rl32 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_32_28 : rangeOK (cfg0L rl32 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_32_29 : rangeOK (cfg0L rl32 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_32_30 : rangeOK (cfg0L rl32 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_32_31 : rangeOK (cfg0L rl32 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_32_0 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_32_1 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_32_2 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_32_3 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_32_4 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_32_5 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_32_6 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_32_7 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_32_8 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_32_9 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_32_10 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_32_11 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_32_12 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_32_13 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_32_14 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_32_15 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_32_16 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_32_17 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_32_18 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_32_19 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_32_20 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_32_21 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_32_22 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_32_23 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_32_24 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_32_25 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_32_26 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_32_27 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_32_28 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_32_29 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_32_30 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_32_31 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_32_32 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_32_33 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_32_34 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_32_35 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_32_36 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_32_37 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_32_38 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_32_39 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_32_40 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_32_41 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_32_42 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_32_43 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_32_44 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_32_45 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_32_46 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_32_47 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_32_48 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_32_49 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_32_50 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_32_51 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_32_52 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_32_53 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_32_54 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_32_55 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_32_56 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_32_57 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_32_58 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_32_59 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_32_60 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_32_61 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_32_62 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_32_63 : rangeOK (cfg1L rl32 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_32_0 : rangeOK (cfg2L rl32 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_32_1 : rangeOK (cfg2L rl32 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_32_2 : rangeOK (cfg2L rl32 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_32_3 : rangeOK (cfg2L rl32 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_32_4 : rangeOK (cfg2L rl32 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_32_5 : rangeOK (cfg2L rl32 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_32_6 : rangeOK (cfg2L rl32 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_32_7 : rangeOK (cfg2L rl32 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_32_8 : rangeOK (cfg2L rl32 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_32_9 : rangeOK (cfg2L rl32 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_32_10 : rangeOK (cfg2L rl32 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_32_11 : rangeOK (cfg2L rl32 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_32_12 : rangeOK (cfg2L rl32 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_32_13 : rangeOK (cfg2L rl32 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_32_14 : rangeOK (cfg2L rl32 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_32_15 : rangeOK (cfg2L rl32 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_32_16 : rangeOK (cfg2L rl32 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_32_17 : rangeOK (cfg2L rl32 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_32_18 : rangeOK (cfg2L rl32 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_32_19 : rangeOK (cfg2L rl32 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_32_20 : rangeOK (cfg2L rl32 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_32_21 : rangeOK (cfg2L rl32 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_32_22 : rangeOK (cfg2L rl32 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_32_23 : rangeOK (cfg2L rl32 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_32_24 : rangeOK (cfg2L rl32 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_32_25 : rangeOK (cfg2L rl32 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_32_26 : rangeOK (cfg2L rl32 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_32_27 : rangeOK (cfg2L rl32 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_32_28 : rangeOK (cfg2L rl32 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_32_29 : rangeOK (cfg2L rl32 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_32_30 : rangeOK (cfg2L rl32 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_32_31 : rangeOK (cfg2L rl32 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
