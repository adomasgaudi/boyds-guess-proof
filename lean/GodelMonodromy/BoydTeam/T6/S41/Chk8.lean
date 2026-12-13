/- T6 (AI-only, unrefereed). Kernel checks for certificate #8 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl8 : RawL := ⟨1, 1, [(1, (93701, 100000)), (2, (287, 20000)), (3, (2033, 50000)), (4, (5669, 100000)), (5, (343, 25000)), (6, (863, 2000)), (8, (93, 10000)), (9, (2199, 100000)), (10, (1249, 5000)), (12, (181, 10000)), (14, (16377, 100000)), (15, (3689, 25000)), (16, (91, 20000)), (18, (309, 100000)), (21, (1667, 25000)), (22, (339, 5000)), (25, (87, 100000)), (26, (2617, 50000)), (33, (2987, 100000)), (34, (1527, 100000)), (39, (917, 100000))], (-97583, 50000), (8701, 4000), (8701, 4000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_8_0 : rangeOK (cfg0L rl8 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_8_1 : rangeOK (cfg0L rl8 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_8_2 : rangeOK (cfg0L rl8 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_8_3 : rangeOK (cfg0L rl8 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_8_4 : rangeOK (cfg0L rl8 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_8_5 : rangeOK (cfg0L rl8 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_8_6 : rangeOK (cfg0L rl8 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_8_7 : rangeOK (cfg0L rl8 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_8_8 : rangeOK (cfg0L rl8 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_8_9 : rangeOK (cfg0L rl8 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_8_10 : rangeOK (cfg0L rl8 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_8_11 : rangeOK (cfg0L rl8 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_8_12 : rangeOK (cfg0L rl8 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_8_13 : rangeOK (cfg0L rl8 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_8_14 : rangeOK (cfg0L rl8 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_8_15 : rangeOK (cfg0L rl8 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_8_16 : rangeOK (cfg0L rl8 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_8_17 : rangeOK (cfg0L rl8 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_8_18 : rangeOK (cfg0L rl8 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_8_19 : rangeOK (cfg0L rl8 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_8_20 : rangeOK (cfg0L rl8 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_8_21 : rangeOK (cfg0L rl8 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_8_22 : rangeOK (cfg0L rl8 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_8_23 : rangeOK (cfg0L rl8 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_8_24 : rangeOK (cfg0L rl8 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_8_25 : rangeOK (cfg0L rl8 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_8_26 : rangeOK (cfg0L rl8 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_8_27 : rangeOK (cfg0L rl8 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_8_28 : rangeOK (cfg0L rl8 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_8_29 : rangeOK (cfg0L rl8 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_8_30 : rangeOK (cfg0L rl8 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_8_31 : rangeOK (cfg0L rl8 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_8_0 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_8_1 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_8_2 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_8_3 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_8_4 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_8_5 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_8_6 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_8_7 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_8_8 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_8_9 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_8_10 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_8_11 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_8_12 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_8_13 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_8_14 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_8_15 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_8_16 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_8_17 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_8_18 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_8_19 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_8_20 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_8_21 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_8_22 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_8_23 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_8_24 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_8_25 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_8_26 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_8_27 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_8_28 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_8_29 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_8_30 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_8_31 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_8_32 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_8_33 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_8_34 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_8_35 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_8_36 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_8_37 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_8_38 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_8_39 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_8_40 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_8_41 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_8_42 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_8_43 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_8_44 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_8_45 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_8_46 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_8_47 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_8_48 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_8_49 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_8_50 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_8_51 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_8_52 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_8_53 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_8_54 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_8_55 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_8_56 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_8_57 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_8_58 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_8_59 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_8_60 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_8_61 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_8_62 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_8_63 : rangeOK (cfg1L rl8 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_8_0 : rangeOK (cfg2L rl8 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_8_1 : rangeOK (cfg2L rl8 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_8_2 : rangeOK (cfg2L rl8 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_8_3 : rangeOK (cfg2L rl8 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_8_4 : rangeOK (cfg2L rl8 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_8_5 : rangeOK (cfg2L rl8 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_8_6 : rangeOK (cfg2L rl8 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_8_7 : rangeOK (cfg2L rl8 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_8_8 : rangeOK (cfg2L rl8 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_8_9 : rangeOK (cfg2L rl8 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_8_10 : rangeOK (cfg2L rl8 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_8_11 : rangeOK (cfg2L rl8 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_8_12 : rangeOK (cfg2L rl8 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_8_13 : rangeOK (cfg2L rl8 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_8_14 : rangeOK (cfg2L rl8 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_8_15 : rangeOK (cfg2L rl8 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_8_16 : rangeOK (cfg2L rl8 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_8_17 : rangeOK (cfg2L rl8 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_8_18 : rangeOK (cfg2L rl8 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_8_19 : rangeOK (cfg2L rl8 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_8_20 : rangeOK (cfg2L rl8 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_8_21 : rangeOK (cfg2L rl8 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_8_22 : rangeOK (cfg2L rl8 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_8_23 : rangeOK (cfg2L rl8 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_8_24 : rangeOK (cfg2L rl8 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_8_25 : rangeOK (cfg2L rl8 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_8_26 : rangeOK (cfg2L rl8 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_8_27 : rangeOK (cfg2L rl8 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_8_28 : rangeOK (cfg2L rl8 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_8_29 : rangeOK (cfg2L rl8 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_8_30 : rangeOK (cfg2L rl8 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_8_31 : rangeOK (cfg2L rl8 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
