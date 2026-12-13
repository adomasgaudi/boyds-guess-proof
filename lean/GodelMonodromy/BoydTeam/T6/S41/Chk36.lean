/- T6 (AI-only, unrefereed). Kernel checks for certificate #36 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl36 : RawL := ⟨2, -1, [(1, (17, 100000)), (2, (17, 100000)), (3, (44117, 50000)), (4, (211241, 100000)), (5, (44791, 100000)), (6, (44117, 50000)), (7, (36143, 100000)), (8, (14257, 100000)), (9, (141, 50000)), (10, (44791, 100000)), (11, (1837, 20000)), (13, (6933, 100000)), (14, (36143, 100000)), (16, (4359, 50000)), (18, (141, 50000)), (22, (1837, 20000)), (24, (229, 100000)), (26, (6933, 100000)), (32, (47, 50000)), (36, (173, 2500)), (60, (5507, 25000)), (84, (9939, 100000))], (-385361, 100000), (110453, 25000), (441803, 100000), (-122931, 20000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_36_0 : rangeOK (cfg0L rl36 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_36_1 : rangeOK (cfg0L rl36 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_36_2 : rangeOK (cfg0L rl36 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_36_3 : rangeOK (cfg0L rl36 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_36_4 : rangeOK (cfg0L rl36 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_36_5 : rangeOK (cfg0L rl36 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_36_6 : rangeOK (cfg0L rl36 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_36_7 : rangeOK (cfg0L rl36 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_36_8 : rangeOK (cfg0L rl36 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_36_9 : rangeOK (cfg0L rl36 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_36_10 : rangeOK (cfg0L rl36 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_36_11 : rangeOK (cfg0L rl36 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_36_12 : rangeOK (cfg0L rl36 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_36_13 : rangeOK (cfg0L rl36 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_36_14 : rangeOK (cfg0L rl36 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_36_15 : rangeOK (cfg0L rl36 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_36_16 : rangeOK (cfg0L rl36 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_36_17 : rangeOK (cfg0L rl36 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_36_18 : rangeOK (cfg0L rl36 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_36_19 : rangeOK (cfg0L rl36 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_36_20 : rangeOK (cfg0L rl36 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_36_21 : rangeOK (cfg0L rl36 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_36_22 : rangeOK (cfg0L rl36 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_36_23 : rangeOK (cfg0L rl36 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_36_24 : rangeOK (cfg0L rl36 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_36_25 : rangeOK (cfg0L rl36 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_36_26 : rangeOK (cfg0L rl36 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_36_27 : rangeOK (cfg0L rl36 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_36_28 : rangeOK (cfg0L rl36 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_36_29 : rangeOK (cfg0L rl36 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_36_30 : rangeOK (cfg0L rl36 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_36_31 : rangeOK (cfg0L rl36 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_36_0 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_36_1 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_36_2 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_36_3 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_36_4 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_36_5 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_36_6 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_36_7 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_36_8 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_36_9 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_36_10 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_36_11 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_36_12 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_36_13 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_36_14 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_36_15 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_36_16 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_36_17 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_36_18 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_36_19 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_36_20 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_36_21 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_36_22 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_36_23 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_36_24 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_36_25 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_36_26 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_36_27 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_36_28 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_36_29 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_36_30 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_36_31 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_36_32 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_36_33 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_36_34 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_36_35 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_36_36 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_36_37 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_36_38 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_36_39 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_36_40 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_36_41 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_36_42 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_36_43 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_36_44 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_36_45 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_36_46 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_36_47 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_36_48 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_36_49 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_36_50 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_36_51 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_36_52 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_36_53 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_36_54 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_36_55 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_36_56 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_36_57 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_36_58 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_36_59 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_36_60 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_36_61 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_36_62 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_36_63 : rangeOK (cfg1L rl36 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_36_0 : rangeOK (cfg2L rl36 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_36_1 : rangeOK (cfg2L rl36 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_36_2 : rangeOK (cfg2L rl36 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_36_3 : rangeOK (cfg2L rl36 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_36_4 : rangeOK (cfg2L rl36 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_36_5 : rangeOK (cfg2L rl36 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_36_6 : rangeOK (cfg2L rl36 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_36_7 : rangeOK (cfg2L rl36 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_36_8 : rangeOK (cfg2L rl36 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_36_9 : rangeOK (cfg2L rl36 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_36_10 : rangeOK (cfg2L rl36 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_36_11 : rangeOK (cfg2L rl36 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_36_12 : rangeOK (cfg2L rl36 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_36_13 : rangeOK (cfg2L rl36 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_36_14 : rangeOK (cfg2L rl36 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_36_15 : rangeOK (cfg2L rl36 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_36_16 : rangeOK (cfg2L rl36 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_36_17 : rangeOK (cfg2L rl36 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_36_18 : rangeOK (cfg2L rl36 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_36_19 : rangeOK (cfg2L rl36 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_36_20 : rangeOK (cfg2L rl36 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_36_21 : rangeOK (cfg2L rl36 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_36_22 : rangeOK (cfg2L rl36 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_36_23 : rangeOK (cfg2L rl36 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_36_24 : rangeOK (cfg2L rl36 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_36_25 : rangeOK (cfg2L rl36 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_36_26 : rangeOK (cfg2L rl36 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_36_27 : rangeOK (cfg2L rl36 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_36_28 : rangeOK (cfg2L rl36 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_36_29 : rangeOK (cfg2L rl36 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_36_30 : rangeOK (cfg2L rl36 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_36_31 : rangeOK (cfg2L rl36 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
