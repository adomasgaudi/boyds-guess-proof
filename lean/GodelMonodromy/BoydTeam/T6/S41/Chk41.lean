/- T6 (AI-only, unrefereed). Kernel checks for certificate #41 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl41 : RawL := ⟨2, -1, [(1, (2287, 100000)), (2, (2287, 100000)), (3, (87119, 100000)), (4, (197883, 100000)), (5, (22391, 50000)), (6, (87119, 100000)), (7, (4561, 12500)), (8, (6071, 50000)), (10, (22391, 50000)), (11, (10423, 100000)), (12, (137, 10000)), (13, (4291, 50000)), (14, (4561, 12500)), (16, (8141, 100000)), (22, (10423, 100000)), (26, (4291, 50000)), (36, (2399, 50000)), (60, (26779, 100000)), (84, (13477, 100000))], (-37, 10), (106897, 25000), (213789, 50000), (-73539, 12500)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_41_0 : rangeOK (cfg0L rl41 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_41_1 : rangeOK (cfg0L rl41 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_41_2 : rangeOK (cfg0L rl41 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_41_3 : rangeOK (cfg0L rl41 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_41_4 : rangeOK (cfg0L rl41 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_41_5 : rangeOK (cfg0L rl41 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_41_6 : rangeOK (cfg0L rl41 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_41_7 : rangeOK (cfg0L rl41 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_41_8 : rangeOK (cfg0L rl41 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_41_9 : rangeOK (cfg0L rl41 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_41_10 : rangeOK (cfg0L rl41 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_41_11 : rangeOK (cfg0L rl41 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_41_12 : rangeOK (cfg0L rl41 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_41_13 : rangeOK (cfg0L rl41 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_41_14 : rangeOK (cfg0L rl41 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_41_15 : rangeOK (cfg0L rl41 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_41_16 : rangeOK (cfg0L rl41 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_41_17 : rangeOK (cfg0L rl41 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_41_18 : rangeOK (cfg0L rl41 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_41_19 : rangeOK (cfg0L rl41 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_41_20 : rangeOK (cfg0L rl41 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_41_21 : rangeOK (cfg0L rl41 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_41_22 : rangeOK (cfg0L rl41 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_41_23 : rangeOK (cfg0L rl41 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_41_24 : rangeOK (cfg0L rl41 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_41_25 : rangeOK (cfg0L rl41 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_41_26 : rangeOK (cfg0L rl41 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_41_27 : rangeOK (cfg0L rl41 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_41_28 : rangeOK (cfg0L rl41 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_41_29 : rangeOK (cfg0L rl41 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_41_30 : rangeOK (cfg0L rl41 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_41_31 : rangeOK (cfg0L rl41 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_41_0 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_41_1 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_41_2 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_41_3 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_41_4 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_41_5 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_41_6 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_41_7 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_41_8 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_41_9 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_41_10 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_41_11 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_41_12 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_41_13 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_41_14 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_41_15 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_41_16 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_41_17 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_41_18 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_41_19 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_41_20 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_41_21 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_41_22 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_41_23 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_41_24 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_41_25 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_41_26 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_41_27 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_41_28 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_41_29 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_41_30 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_41_31 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_41_32 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_41_33 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_41_34 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_41_35 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_41_36 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_41_37 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_41_38 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_41_39 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_41_40 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_41_41 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_41_42 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_41_43 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_41_44 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_41_45 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_41_46 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_41_47 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_41_48 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_41_49 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_41_50 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_41_51 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_41_52 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_41_53 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_41_54 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_41_55 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_41_56 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_41_57 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_41_58 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_41_59 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_41_60 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_41_61 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_41_62 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_41_63 : rangeOK (cfg1L rl41 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_41_0 : rangeOK (cfg2L rl41 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_41_1 : rangeOK (cfg2L rl41 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_41_2 : rangeOK (cfg2L rl41 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_41_3 : rangeOK (cfg2L rl41 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_41_4 : rangeOK (cfg2L rl41 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_41_5 : rangeOK (cfg2L rl41 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_41_6 : rangeOK (cfg2L rl41 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_41_7 : rangeOK (cfg2L rl41 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_41_8 : rangeOK (cfg2L rl41 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_41_9 : rangeOK (cfg2L rl41 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_41_10 : rangeOK (cfg2L rl41 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_41_11 : rangeOK (cfg2L rl41 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_41_12 : rangeOK (cfg2L rl41 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_41_13 : rangeOK (cfg2L rl41 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_41_14 : rangeOK (cfg2L rl41 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_41_15 : rangeOK (cfg2L rl41 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_41_16 : rangeOK (cfg2L rl41 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_41_17 : rangeOK (cfg2L rl41 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_41_18 : rangeOK (cfg2L rl41 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_41_19 : rangeOK (cfg2L rl41 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_41_20 : rangeOK (cfg2L rl41 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_41_21 : rangeOK (cfg2L rl41 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_41_22 : rangeOK (cfg2L rl41 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_41_23 : rangeOK (cfg2L rl41 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_41_24 : rangeOK (cfg2L rl41 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_41_25 : rangeOK (cfg2L rl41 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_41_26 : rangeOK (cfg2L rl41 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_41_27 : rangeOK (cfg2L rl41 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_41_28 : rangeOK (cfg2L rl41 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_41_29 : rangeOK (cfg2L rl41 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_41_30 : rangeOK (cfg2L rl41 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_41_31 : rangeOK (cfg2L rl41 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
