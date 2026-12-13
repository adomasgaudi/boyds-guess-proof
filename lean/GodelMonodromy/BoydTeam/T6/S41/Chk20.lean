/- T6 (AI-only, unrefereed). Kernel checks for certificate #20 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl20 : RawL := ⟨1, -1, [(1, (287, 20000)), (2, (93701, 100000)), (3, (863, 2000)), (4, (5669, 100000)), (5, (1249, 5000)), (6, (2033, 50000)), (7, (16377, 100000)), (8, (93, 10000)), (9, (309, 100000)), (10, (343, 25000)), (11, (339, 5000)), (12, (181, 10000)), (13, (2617, 50000)), (16, (91, 20000)), (17, (1527, 100000)), (18, (2199, 100000)), (30, (3689, 25000)), (42, (1667, 25000)), (50, (87, 100000)), (66, (2987, 100000)), (78, (917, 100000))], (-97583, 50000), (8701, 4000), (8701, 4000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_20_0 : rangeOK (cfg0L rl20 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_20_1 : rangeOK (cfg0L rl20 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_20_2 : rangeOK (cfg0L rl20 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_20_3 : rangeOK (cfg0L rl20 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_20_4 : rangeOK (cfg0L rl20 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_20_5 : rangeOK (cfg0L rl20 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_20_6 : rangeOK (cfg0L rl20 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_20_7 : rangeOK (cfg0L rl20 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_20_8 : rangeOK (cfg0L rl20 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_20_9 : rangeOK (cfg0L rl20 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_20_10 : rangeOK (cfg0L rl20 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_20_11 : rangeOK (cfg0L rl20 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_20_12 : rangeOK (cfg0L rl20 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_20_13 : rangeOK (cfg0L rl20 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_20_14 : rangeOK (cfg0L rl20 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_20_15 : rangeOK (cfg0L rl20 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_20_16 : rangeOK (cfg0L rl20 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_20_17 : rangeOK (cfg0L rl20 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_20_18 : rangeOK (cfg0L rl20 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_20_19 : rangeOK (cfg0L rl20 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_20_20 : rangeOK (cfg0L rl20 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_20_21 : rangeOK (cfg0L rl20 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_20_22 : rangeOK (cfg0L rl20 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_20_23 : rangeOK (cfg0L rl20 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_20_24 : rangeOK (cfg0L rl20 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_20_25 : rangeOK (cfg0L rl20 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_20_26 : rangeOK (cfg0L rl20 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_20_27 : rangeOK (cfg0L rl20 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_20_28 : rangeOK (cfg0L rl20 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_20_29 : rangeOK (cfg0L rl20 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_20_30 : rangeOK (cfg0L rl20 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_20_31 : rangeOK (cfg0L rl20 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_20_0 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_20_1 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_20_2 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_20_3 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_20_4 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_20_5 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_20_6 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_20_7 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_20_8 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_20_9 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_20_10 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_20_11 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_20_12 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_20_13 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_20_14 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_20_15 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_20_16 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_20_17 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_20_18 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_20_19 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_20_20 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_20_21 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_20_22 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_20_23 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_20_24 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_20_25 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_20_26 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_20_27 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_20_28 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_20_29 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_20_30 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_20_31 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_20_32 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_20_33 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_20_34 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_20_35 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_20_36 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_20_37 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_20_38 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_20_39 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_20_40 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_20_41 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_20_42 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_20_43 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_20_44 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_20_45 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_20_46 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_20_47 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_20_48 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_20_49 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_20_50 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_20_51 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_20_52 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_20_53 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_20_54 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_20_55 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_20_56 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_20_57 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_20_58 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_20_59 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_20_60 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_20_61 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_20_62 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_20_63 : rangeOK (cfg1L rl20 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_20_0 : rangeOK (cfg2L rl20 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_20_1 : rangeOK (cfg2L rl20 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_20_2 : rangeOK (cfg2L rl20 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_20_3 : rangeOK (cfg2L rl20 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_20_4 : rangeOK (cfg2L rl20 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_20_5 : rangeOK (cfg2L rl20 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_20_6 : rangeOK (cfg2L rl20 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_20_7 : rangeOK (cfg2L rl20 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_20_8 : rangeOK (cfg2L rl20 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_20_9 : rangeOK (cfg2L rl20 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_20_10 : rangeOK (cfg2L rl20 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_20_11 : rangeOK (cfg2L rl20 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_20_12 : rangeOK (cfg2L rl20 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_20_13 : rangeOK (cfg2L rl20 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_20_14 : rangeOK (cfg2L rl20 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_20_15 : rangeOK (cfg2L rl20 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_20_16 : rangeOK (cfg2L rl20 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_20_17 : rangeOK (cfg2L rl20 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_20_18 : rangeOK (cfg2L rl20 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_20_19 : rangeOK (cfg2L rl20 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_20_20 : rangeOK (cfg2L rl20 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_20_21 : rangeOK (cfg2L rl20 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_20_22 : rangeOK (cfg2L rl20 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_20_23 : rangeOK (cfg2L rl20 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_20_24 : rangeOK (cfg2L rl20 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_20_25 : rangeOK (cfg2L rl20 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_20_26 : rangeOK (cfg2L rl20 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_20_27 : rangeOK (cfg2L rl20 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_20_28 : rangeOK (cfg2L rl20 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_20_29 : rangeOK (cfg2L rl20 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_20_30 : rangeOK (cfg2L rl20 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_20_31 : rangeOK (cfg2L rl20 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
