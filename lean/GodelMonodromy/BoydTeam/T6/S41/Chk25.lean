/- T6 (AI-only, unrefereed). Kernel checks for certificate #25 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl25 : RawL := ⟨2, 1, [(1, (191303, 100000)), (2, (191303, 100000)), (3, (1407, 50000)), (4, (2553, 50000)), (6, (1407, 50000)), (8, (10007, 100000)), (9, (1883, 100000)), (12, (17929, 20000)), (15, (1349, 5000)), (16, (2443, 50000)), (18, (1883, 100000)), (20, (9789, 20000)), (21, (13799, 100000)), (28, (17743, 50000)), (30, (1349, 5000)), (33, (3893, 100000)), (42, (13799, 100000)), (44, (8193, 100000)), (52, (2307, 25000)), (66, (3893, 100000))], (-70801, 20000), (206421, 50000), (82567, 20000), (-139121, 25000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_25_0 : rangeOK (cfg0L rl25 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_25_1 : rangeOK (cfg0L rl25 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_25_2 : rangeOK (cfg0L rl25 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_25_3 : rangeOK (cfg0L rl25 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_25_4 : rangeOK (cfg0L rl25 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_25_5 : rangeOK (cfg0L rl25 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_25_6 : rangeOK (cfg0L rl25 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_25_7 : rangeOK (cfg0L rl25 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_25_8 : rangeOK (cfg0L rl25 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_25_9 : rangeOK (cfg0L rl25 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_25_10 : rangeOK (cfg0L rl25 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_25_11 : rangeOK (cfg0L rl25 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_25_12 : rangeOK (cfg0L rl25 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_25_13 : rangeOK (cfg0L rl25 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_25_14 : rangeOK (cfg0L rl25 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_25_15 : rangeOK (cfg0L rl25 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_25_16 : rangeOK (cfg0L rl25 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_25_17 : rangeOK (cfg0L rl25 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_25_18 : rangeOK (cfg0L rl25 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_25_19 : rangeOK (cfg0L rl25 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_25_20 : rangeOK (cfg0L rl25 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_25_21 : rangeOK (cfg0L rl25 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_25_22 : rangeOK (cfg0L rl25 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_25_23 : rangeOK (cfg0L rl25 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_25_24 : rangeOK (cfg0L rl25 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_25_25 : rangeOK (cfg0L rl25 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_25_26 : rangeOK (cfg0L rl25 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_25_27 : rangeOK (cfg0L rl25 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_25_28 : rangeOK (cfg0L rl25 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_25_29 : rangeOK (cfg0L rl25 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_25_30 : rangeOK (cfg0L rl25 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_25_31 : rangeOK (cfg0L rl25 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_25_0 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_25_1 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_25_2 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_25_3 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_25_4 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_25_5 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_25_6 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_25_7 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_25_8 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_25_9 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_25_10 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_25_11 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_25_12 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_25_13 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_25_14 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_25_15 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_25_16 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_25_17 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_25_18 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_25_19 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_25_20 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_25_21 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_25_22 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_25_23 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_25_24 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_25_25 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_25_26 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_25_27 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_25_28 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_25_29 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_25_30 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_25_31 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_25_32 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_25_33 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_25_34 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_25_35 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_25_36 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_25_37 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_25_38 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_25_39 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_25_40 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_25_41 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_25_42 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_25_43 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_25_44 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_25_45 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_25_46 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_25_47 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_25_48 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_25_49 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_25_50 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_25_51 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_25_52 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_25_53 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_25_54 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_25_55 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_25_56 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_25_57 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_25_58 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_25_59 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_25_60 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_25_61 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_25_62 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_25_63 : rangeOK (cfg1L rl25 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_25_0 : rangeOK (cfg2L rl25 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_25_1 : rangeOK (cfg2L rl25 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_25_2 : rangeOK (cfg2L rl25 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_25_3 : rangeOK (cfg2L rl25 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_25_4 : rangeOK (cfg2L rl25 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_25_5 : rangeOK (cfg2L rl25 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_25_6 : rangeOK (cfg2L rl25 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_25_7 : rangeOK (cfg2L rl25 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_25_8 : rangeOK (cfg2L rl25 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_25_9 : rangeOK (cfg2L rl25 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_25_10 : rangeOK (cfg2L rl25 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_25_11 : rangeOK (cfg2L rl25 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_25_12 : rangeOK (cfg2L rl25 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_25_13 : rangeOK (cfg2L rl25 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_25_14 : rangeOK (cfg2L rl25 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_25_15 : rangeOK (cfg2L rl25 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_25_16 : rangeOK (cfg2L rl25 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_25_17 : rangeOK (cfg2L rl25 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_25_18 : rangeOK (cfg2L rl25 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_25_19 : rangeOK (cfg2L rl25 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_25_20 : rangeOK (cfg2L rl25 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_25_21 : rangeOK (cfg2L rl25 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_25_22 : rangeOK (cfg2L rl25 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_25_23 : rangeOK (cfg2L rl25 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_25_24 : rangeOK (cfg2L rl25 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_25_25 : rangeOK (cfg2L rl25 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_25_26 : rangeOK (cfg2L rl25 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_25_27 : rangeOK (cfg2L rl25 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_25_28 : rangeOK (cfg2L rl25 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_25_29 : rangeOK (cfg2L rl25 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_25_30 : rangeOK (cfg2L rl25 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_25_31 : rangeOK (cfg2L rl25 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
