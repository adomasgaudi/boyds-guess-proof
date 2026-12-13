/- T6 (AI-only, unrefereed). Kernel checks for certificate #38 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl38 : RawL := ⟨2, -1, [(1, (169, 4000)), (2, (169, 4000)), (3, (80593, 100000)), (4, (48319, 25000)), (5, (7527, 20000)), (6, (80593, 100000)), (7, (182, 625)), (8, (773, 12500)), (10, (7527, 20000)), (11, (5019, 100000)), (13, (6449, 100000)), (14, (182, 625)), (16, (3879, 100000)), (22, (5019, 100000)), (26, (6449, 100000)), (29, (57, 50000)), (32, (297, 50000)), (36, (2667, 25000)), (58, (57, 50000)), (60, (31421, 100000)), (84, (7107, 50000))], (-58023, 20000), (179883, 50000), (4497, 1250), (-469849, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_38_0 : rangeOK (cfg0L rl38 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_38_1 : rangeOK (cfg0L rl38 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_38_2 : rangeOK (cfg0L rl38 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_38_3 : rangeOK (cfg0L rl38 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_38_4 : rangeOK (cfg0L rl38 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_38_5 : rangeOK (cfg0L rl38 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_38_6 : rangeOK (cfg0L rl38 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_38_7 : rangeOK (cfg0L rl38 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_38_8 : rangeOK (cfg0L rl38 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_38_9 : rangeOK (cfg0L rl38 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_38_10 : rangeOK (cfg0L rl38 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_38_11 : rangeOK (cfg0L rl38 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_38_12 : rangeOK (cfg0L rl38 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_38_13 : rangeOK (cfg0L rl38 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_38_14 : rangeOK (cfg0L rl38 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_38_15 : rangeOK (cfg0L rl38 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_38_16 : rangeOK (cfg0L rl38 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_38_17 : rangeOK (cfg0L rl38 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_38_18 : rangeOK (cfg0L rl38 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_38_19 : rangeOK (cfg0L rl38 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_38_20 : rangeOK (cfg0L rl38 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_38_21 : rangeOK (cfg0L rl38 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_38_22 : rangeOK (cfg0L rl38 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_38_23 : rangeOK (cfg0L rl38 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_38_24 : rangeOK (cfg0L rl38 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_38_25 : rangeOK (cfg0L rl38 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_38_26 : rangeOK (cfg0L rl38 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_38_27 : rangeOK (cfg0L rl38 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_38_28 : rangeOK (cfg0L rl38 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_38_29 : rangeOK (cfg0L rl38 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_38_30 : rangeOK (cfg0L rl38 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_38_31 : rangeOK (cfg0L rl38 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_38_0 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_38_1 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_38_2 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_38_3 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_38_4 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_38_5 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_38_6 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_38_7 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_38_8 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_38_9 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_38_10 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_38_11 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_38_12 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_38_13 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_38_14 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_38_15 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_38_16 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_38_17 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_38_18 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_38_19 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_38_20 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_38_21 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_38_22 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_38_23 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_38_24 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_38_25 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_38_26 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_38_27 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_38_28 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_38_29 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_38_30 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_38_31 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_38_32 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_38_33 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_38_34 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_38_35 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_38_36 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_38_37 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_38_38 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_38_39 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_38_40 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_38_41 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_38_42 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_38_43 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_38_44 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_38_45 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_38_46 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_38_47 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_38_48 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_38_49 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_38_50 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_38_51 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_38_52 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_38_53 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_38_54 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_38_55 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_38_56 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_38_57 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_38_58 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_38_59 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_38_60 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_38_61 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_38_62 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_38_63 : rangeOK (cfg1L rl38 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_38_0 : rangeOK (cfg2L rl38 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_38_1 : rangeOK (cfg2L rl38 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_38_2 : rangeOK (cfg2L rl38 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_38_3 : rangeOK (cfg2L rl38 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_38_4 : rangeOK (cfg2L rl38 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_38_5 : rangeOK (cfg2L rl38 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_38_6 : rangeOK (cfg2L rl38 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_38_7 : rangeOK (cfg2L rl38 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_38_8 : rangeOK (cfg2L rl38 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_38_9 : rangeOK (cfg2L rl38 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_38_10 : rangeOK (cfg2L rl38 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_38_11 : rangeOK (cfg2L rl38 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_38_12 : rangeOK (cfg2L rl38 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_38_13 : rangeOK (cfg2L rl38 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_38_14 : rangeOK (cfg2L rl38 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_38_15 : rangeOK (cfg2L rl38 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_38_16 : rangeOK (cfg2L rl38 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_38_17 : rangeOK (cfg2L rl38 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_38_18 : rangeOK (cfg2L rl38 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_38_19 : rangeOK (cfg2L rl38 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_38_20 : rangeOK (cfg2L rl38 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_38_21 : rangeOK (cfg2L rl38 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_38_22 : rangeOK (cfg2L rl38 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_38_23 : rangeOK (cfg2L rl38 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_38_24 : rangeOK (cfg2L rl38 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_38_25 : rangeOK (cfg2L rl38 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_38_26 : rangeOK (cfg2L rl38 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_38_27 : rangeOK (cfg2L rl38 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_38_28 : rangeOK (cfg2L rl38 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_38_29 : rangeOK (cfg2L rl38 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_38_30 : rangeOK (cfg2L rl38 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_38_31 : rangeOK (cfg2L rl38 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
