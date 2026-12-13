/- T6 (AI-only, unrefereed). Kernel checks for certificate #23 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl23 : RawL := ⟨1, -1, [(1, (1471, 25000)), (2, (87203, 100000)), (3, (33421, 100000)), (4, (381, 20000)), (5, (1523, 12500)), (7, (2289, 25000)), (8, (1837, 100000)), (10, (2427, 100000)), (11, (629, 25000)), (12, (3371, 50000)), (13, (919, 25000)), (14, (1053, 100000)), (15, (89, 50000)), (17, (1253, 100000)), (18, (5079, 100000)), (20, (653, 50000)), (24, (67, 100000)), (30, (7571, 50000)), (31, (71, 100000)), (42, (7647, 100000)), (52, (1, 25000)), (66, (4207, 100000)), (70, (381, 100000)), (78, (1307, 100000))], (-2942, 3125), (134609, 100000), (134609, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_23_0 : rangeOK (cfg0L rl23 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_23_1 : rangeOK (cfg0L rl23 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_23_2 : rangeOK (cfg0L rl23 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_23_3 : rangeOK (cfg0L rl23 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_23_4 : rangeOK (cfg0L rl23 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_23_5 : rangeOK (cfg0L rl23 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_23_6 : rangeOK (cfg0L rl23 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_23_7 : rangeOK (cfg0L rl23 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_23_8 : rangeOK (cfg0L rl23 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_23_9 : rangeOK (cfg0L rl23 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_23_10 : rangeOK (cfg0L rl23 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_23_11 : rangeOK (cfg0L rl23 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_23_12 : rangeOK (cfg0L rl23 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_23_13 : rangeOK (cfg0L rl23 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_23_14 : rangeOK (cfg0L rl23 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_23_15 : rangeOK (cfg0L rl23 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_23_16 : rangeOK (cfg0L rl23 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_23_17 : rangeOK (cfg0L rl23 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_23_18 : rangeOK (cfg0L rl23 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_23_19 : rangeOK (cfg0L rl23 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_23_20 : rangeOK (cfg0L rl23 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_23_21 : rangeOK (cfg0L rl23 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_23_22 : rangeOK (cfg0L rl23 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_23_23 : rangeOK (cfg0L rl23 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_23_24 : rangeOK (cfg0L rl23 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_23_25 : rangeOK (cfg0L rl23 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_23_26 : rangeOK (cfg0L rl23 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_23_27 : rangeOK (cfg0L rl23 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_23_28 : rangeOK (cfg0L rl23 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_23_29 : rangeOK (cfg0L rl23 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_23_30 : rangeOK (cfg0L rl23 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_23_31 : rangeOK (cfg0L rl23 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_23_0 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_23_1 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_23_2 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_23_3 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_23_4 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_23_5 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_23_6 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_23_7 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_23_8 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_23_9 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_23_10 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_23_11 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_23_12 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_23_13 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_23_14 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_23_15 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_23_16 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_23_17 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_23_18 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_23_19 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_23_20 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_23_21 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_23_22 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_23_23 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_23_24 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_23_25 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_23_26 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_23_27 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_23_28 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_23_29 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_23_30 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_23_31 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_23_32 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_23_33 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_23_34 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_23_35 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_23_36 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_23_37 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_23_38 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_23_39 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_23_40 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_23_41 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_23_42 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_23_43 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_23_44 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_23_45 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_23_46 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_23_47 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_23_48 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_23_49 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_23_50 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_23_51 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_23_52 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_23_53 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_23_54 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_23_55 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_23_56 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_23_57 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_23_58 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_23_59 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_23_60 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_23_61 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_23_62 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_23_63 : rangeOK (cfg1L rl23 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_23_0 : rangeOK (cfg2L rl23 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_23_1 : rangeOK (cfg2L rl23 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_23_2 : rangeOK (cfg2L rl23 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_23_3 : rangeOK (cfg2L rl23 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_23_4 : rangeOK (cfg2L rl23 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_23_5 : rangeOK (cfg2L rl23 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_23_6 : rangeOK (cfg2L rl23 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_23_7 : rangeOK (cfg2L rl23 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_23_8 : rangeOK (cfg2L rl23 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_23_9 : rangeOK (cfg2L rl23 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_23_10 : rangeOK (cfg2L rl23 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_23_11 : rangeOK (cfg2L rl23 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_23_12 : rangeOK (cfg2L rl23 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_23_13 : rangeOK (cfg2L rl23 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_23_14 : rangeOK (cfg2L rl23 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_23_15 : rangeOK (cfg2L rl23 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_23_16 : rangeOK (cfg2L rl23 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_23_17 : rangeOK (cfg2L rl23 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_23_18 : rangeOK (cfg2L rl23 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_23_19 : rangeOK (cfg2L rl23 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_23_20 : rangeOK (cfg2L rl23 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_23_21 : rangeOK (cfg2L rl23 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_23_22 : rangeOK (cfg2L rl23 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_23_23 : rangeOK (cfg2L rl23 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_23_24 : rangeOK (cfg2L rl23 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_23_25 : rangeOK (cfg2L rl23 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_23_26 : rangeOK (cfg2L rl23 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_23_27 : rangeOK (cfg2L rl23 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_23_28 : rangeOK (cfg2L rl23 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_23_29 : rangeOK (cfg2L rl23 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_23_30 : rangeOK (cfg2L rl23 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_23_31 : rangeOK (cfg2L rl23 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
