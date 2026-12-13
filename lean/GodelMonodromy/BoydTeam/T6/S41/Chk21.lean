/- T6 (AI-only, unrefereed). Kernel checks for certificate #21 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl21 : RawL := ⟨1, -1, [(1, (1627, 100000)), (2, (93231, 100000)), (3, (42921, 100000)), (4, (5629, 100000)), (5, (24897, 100000)), (6, (127, 3125)), (7, (8221, 50000)), (8, (171, 20000)), (9, (181, 50000)), (10, (1401, 100000)), (11, (687, 10000)), (12, (1811, 100000)), (13, (5501, 100000)), (16, (419, 100000)), (17, (167, 10000)), (18, (89, 4000)), (30, (7501, 50000)), (42, (1673, 25000)), (50, (121, 100000)), (66, (121, 4000)), (78, (429, 50000))], (-97557, 50000), (108737, 50000), (21747, 10000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_21_0 : rangeOK (cfg0L rl21 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_21_1 : rangeOK (cfg0L rl21 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_21_2 : rangeOK (cfg0L rl21 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_21_3 : rangeOK (cfg0L rl21 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_21_4 : rangeOK (cfg0L rl21 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_21_5 : rangeOK (cfg0L rl21 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_21_6 : rangeOK (cfg0L rl21 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_21_7 : rangeOK (cfg0L rl21 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_21_8 : rangeOK (cfg0L rl21 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_21_9 : rangeOK (cfg0L rl21 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_21_10 : rangeOK (cfg0L rl21 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_21_11 : rangeOK (cfg0L rl21 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_21_12 : rangeOK (cfg0L rl21 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_21_13 : rangeOK (cfg0L rl21 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_21_14 : rangeOK (cfg0L rl21 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_21_15 : rangeOK (cfg0L rl21 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_21_16 : rangeOK (cfg0L rl21 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_21_17 : rangeOK (cfg0L rl21 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_21_18 : rangeOK (cfg0L rl21 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_21_19 : rangeOK (cfg0L rl21 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_21_20 : rangeOK (cfg0L rl21 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_21_21 : rangeOK (cfg0L rl21 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_21_22 : rangeOK (cfg0L rl21 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_21_23 : rangeOK (cfg0L rl21 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_21_24 : rangeOK (cfg0L rl21 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_21_25 : rangeOK (cfg0L rl21 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_21_26 : rangeOK (cfg0L rl21 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_21_27 : rangeOK (cfg0L rl21 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_21_28 : rangeOK (cfg0L rl21 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_21_29 : rangeOK (cfg0L rl21 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_21_30 : rangeOK (cfg0L rl21 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_21_31 : rangeOK (cfg0L rl21 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_21_0 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_21_1 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_21_2 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_21_3 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_21_4 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_21_5 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_21_6 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_21_7 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_21_8 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_21_9 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_21_10 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_21_11 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_21_12 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_21_13 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_21_14 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_21_15 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_21_16 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_21_17 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_21_18 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_21_19 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_21_20 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_21_21 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_21_22 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_21_23 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_21_24 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_21_25 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_21_26 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_21_27 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_21_28 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_21_29 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_21_30 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_21_31 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_21_32 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_21_33 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_21_34 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_21_35 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_21_36 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_21_37 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_21_38 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_21_39 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_21_40 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_21_41 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_21_42 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_21_43 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_21_44 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_21_45 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_21_46 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_21_47 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_21_48 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_21_49 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_21_50 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_21_51 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_21_52 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_21_53 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_21_54 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_21_55 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_21_56 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_21_57 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_21_58 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_21_59 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_21_60 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_21_61 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_21_62 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_21_63 : rangeOK (cfg1L rl21 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_21_0 : rangeOK (cfg2L rl21 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_21_1 : rangeOK (cfg2L rl21 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_21_2 : rangeOK (cfg2L rl21 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_21_3 : rangeOK (cfg2L rl21 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_21_4 : rangeOK (cfg2L rl21 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_21_5 : rangeOK (cfg2L rl21 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_21_6 : rangeOK (cfg2L rl21 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_21_7 : rangeOK (cfg2L rl21 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_21_8 : rangeOK (cfg2L rl21 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_21_9 : rangeOK (cfg2L rl21 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_21_10 : rangeOK (cfg2L rl21 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_21_11 : rangeOK (cfg2L rl21 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_21_12 : rangeOK (cfg2L rl21 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_21_13 : rangeOK (cfg2L rl21 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_21_14 : rangeOK (cfg2L rl21 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_21_15 : rangeOK (cfg2L rl21 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_21_16 : rangeOK (cfg2L rl21 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_21_17 : rangeOK (cfg2L rl21 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_21_18 : rangeOK (cfg2L rl21 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_21_19 : rangeOK (cfg2L rl21 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_21_20 : rangeOK (cfg2L rl21 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_21_21 : rangeOK (cfg2L rl21 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_21_22 : rangeOK (cfg2L rl21 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_21_23 : rangeOK (cfg2L rl21 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_21_24 : rangeOK (cfg2L rl21 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_21_25 : rangeOK (cfg2L rl21 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_21_26 : rangeOK (cfg2L rl21 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_21_27 : rangeOK (cfg2L rl21 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_21_28 : rangeOK (cfg2L rl21 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_21_29 : rangeOK (cfg2L rl21 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_21_30 : rangeOK (cfg2L rl21 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_21_31 : rangeOK (cfg2L rl21 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
