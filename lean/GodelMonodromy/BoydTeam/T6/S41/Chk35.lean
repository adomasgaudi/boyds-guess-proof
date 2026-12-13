/- T6 (AI-only, unrefereed). Kernel checks for certificate #35 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl35 : RawL := ⟨2, 1, [(1, (86679, 50000)), (2, (86679, 50000)), (4, (5337, 100000)), (5, (1263, 50000)), (8, (229, 12500)), (9, (1899, 20000)), (10, (1263, 50000)), (12, (72689, 100000)), (15, (15553, 50000)), (16, (3389, 100000)), (18, (1899, 20000)), (20, (4883, 25000)), (21, (3903, 25000)), (24, (15177, 100000)), (28, (7573, 50000)), (30, (15553, 50000)), (33, (2961, 50000)), (36, (31, 100000)), (39, (761, 25000)), (42, (3903, 25000)), (44, (119, 3125)), (52, (87, 1250)), (66, (2961, 50000)), (78, (761, 25000))], (-177833, 100000), (27007, 10000), (27007, 10000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_35_0 : rangeOK (cfg0L rl35 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_35_1 : rangeOK (cfg0L rl35 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_35_2 : rangeOK (cfg0L rl35 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_35_3 : rangeOK (cfg0L rl35 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_35_4 : rangeOK (cfg0L rl35 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_35_5 : rangeOK (cfg0L rl35 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_35_6 : rangeOK (cfg0L rl35 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_35_7 : rangeOK (cfg0L rl35 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_35_8 : rangeOK (cfg0L rl35 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_35_9 : rangeOK (cfg0L rl35 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_35_10 : rangeOK (cfg0L rl35 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_35_11 : rangeOK (cfg0L rl35 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_35_12 : rangeOK (cfg0L rl35 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_35_13 : rangeOK (cfg0L rl35 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_35_14 : rangeOK (cfg0L rl35 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_35_15 : rangeOK (cfg0L rl35 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_35_16 : rangeOK (cfg0L rl35 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_35_17 : rangeOK (cfg0L rl35 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_35_18 : rangeOK (cfg0L rl35 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_35_19 : rangeOK (cfg0L rl35 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_35_20 : rangeOK (cfg0L rl35 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_35_21 : rangeOK (cfg0L rl35 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_35_22 : rangeOK (cfg0L rl35 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_35_23 : rangeOK (cfg0L rl35 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_35_24 : rangeOK (cfg0L rl35 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_35_25 : rangeOK (cfg0L rl35 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_35_26 : rangeOK (cfg0L rl35 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_35_27 : rangeOK (cfg0L rl35 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_35_28 : rangeOK (cfg0L rl35 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_35_29 : rangeOK (cfg0L rl35 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_35_30 : rangeOK (cfg0L rl35 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_35_31 : rangeOK (cfg0L rl35 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_35_0 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_35_1 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_35_2 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_35_3 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_35_4 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_35_5 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_35_6 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_35_7 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_35_8 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_35_9 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_35_10 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_35_11 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_35_12 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_35_13 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_35_14 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_35_15 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_35_16 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_35_17 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_35_18 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_35_19 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_35_20 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_35_21 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_35_22 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_35_23 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_35_24 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_35_25 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_35_26 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_35_27 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_35_28 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_35_29 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_35_30 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_35_31 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_35_32 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_35_33 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_35_34 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_35_35 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_35_36 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_35_37 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_35_38 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_35_39 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_35_40 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_35_41 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_35_42 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_35_43 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_35_44 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_35_45 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_35_46 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_35_47 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_35_48 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_35_49 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_35_50 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_35_51 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_35_52 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_35_53 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_35_54 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_35_55 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_35_56 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_35_57 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_35_58 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_35_59 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_35_60 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_35_61 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_35_62 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_35_63 : rangeOK (cfg1L rl35 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_35_0 : rangeOK (cfg2L rl35 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_35_1 : rangeOK (cfg2L rl35 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_35_2 : rangeOK (cfg2L rl35 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_35_3 : rangeOK (cfg2L rl35 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_35_4 : rangeOK (cfg2L rl35 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_35_5 : rangeOK (cfg2L rl35 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_35_6 : rangeOK (cfg2L rl35 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_35_7 : rangeOK (cfg2L rl35 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_35_8 : rangeOK (cfg2L rl35 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_35_9 : rangeOK (cfg2L rl35 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_35_10 : rangeOK (cfg2L rl35 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_35_11 : rangeOK (cfg2L rl35 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_35_12 : rangeOK (cfg2L rl35 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_35_13 : rangeOK (cfg2L rl35 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_35_14 : rangeOK (cfg2L rl35 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_35_15 : rangeOK (cfg2L rl35 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_35_16 : rangeOK (cfg2L rl35 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_35_17 : rangeOK (cfg2L rl35 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_35_18 : rangeOK (cfg2L rl35 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_35_19 : rangeOK (cfg2L rl35 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_35_20 : rangeOK (cfg2L rl35 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_35_21 : rangeOK (cfg2L rl35 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_35_22 : rangeOK (cfg2L rl35 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_35_23 : rangeOK (cfg2L rl35 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_35_24 : rangeOK (cfg2L rl35 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_35_25 : rangeOK (cfg2L rl35 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_35_26 : rangeOK (cfg2L rl35 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_35_27 : rangeOK (cfg2L rl35 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_35_28 : rangeOK (cfg2L rl35 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_35_29 : rangeOK (cfg2L rl35 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_35_30 : rangeOK (cfg2L rl35 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_35_31 : rangeOK (cfg2L rl35 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
