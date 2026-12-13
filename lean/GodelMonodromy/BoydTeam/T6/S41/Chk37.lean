/- T6 (AI-only, unrefereed). Kernel checks for certificate #37 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl37 : RawL := ⟨2, -1, [(1, (4769, 100000)), (2, (4769, 100000)), (3, (22223, 25000)), (4, (3913, 2000)), (5, (11213, 25000)), (6, (22223, 25000)), (7, (7191, 20000)), (8, (5959, 50000)), (10, (11213, 25000)), (11, (2587, 25000)), (12, (1081, 50000)), (13, (871, 10000)), (14, (7191, 20000)), (16, (41, 500)), (22, (2587, 25000)), (26, (871, 10000)), (36, (3653, 100000)), (60, (28053, 100000)), (84, (3639, 25000))], (-359937, 100000), (418449, 100000), (418443, 100000), (-569273, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_37_0 : rangeOK (cfg0L rl37 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_37_1 : rangeOK (cfg0L rl37 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_37_2 : rangeOK (cfg0L rl37 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_37_3 : rangeOK (cfg0L rl37 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_37_4 : rangeOK (cfg0L rl37 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_37_5 : rangeOK (cfg0L rl37 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_37_6 : rangeOK (cfg0L rl37 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_37_7 : rangeOK (cfg0L rl37 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_37_8 : rangeOK (cfg0L rl37 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_37_9 : rangeOK (cfg0L rl37 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_37_10 : rangeOK (cfg0L rl37 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_37_11 : rangeOK (cfg0L rl37 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_37_12 : rangeOK (cfg0L rl37 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_37_13 : rangeOK (cfg0L rl37 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_37_14 : rangeOK (cfg0L rl37 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_37_15 : rangeOK (cfg0L rl37 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_37_16 : rangeOK (cfg0L rl37 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_37_17 : rangeOK (cfg0L rl37 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_37_18 : rangeOK (cfg0L rl37 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_37_19 : rangeOK (cfg0L rl37 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_37_20 : rangeOK (cfg0L rl37 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_37_21 : rangeOK (cfg0L rl37 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_37_22 : rangeOK (cfg0L rl37 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_37_23 : rangeOK (cfg0L rl37 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_37_24 : rangeOK (cfg0L rl37 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_37_25 : rangeOK (cfg0L rl37 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_37_26 : rangeOK (cfg0L rl37 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_37_27 : rangeOK (cfg0L rl37 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_37_28 : rangeOK (cfg0L rl37 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_37_29 : rangeOK (cfg0L rl37 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_37_30 : rangeOK (cfg0L rl37 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_37_31 : rangeOK (cfg0L rl37 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_37_0 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_37_1 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_37_2 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_37_3 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_37_4 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_37_5 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_37_6 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_37_7 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_37_8 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_37_9 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_37_10 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_37_11 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_37_12 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_37_13 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_37_14 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_37_15 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_37_16 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_37_17 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_37_18 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_37_19 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_37_20 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_37_21 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_37_22 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_37_23 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_37_24 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_37_25 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_37_26 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_37_27 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_37_28 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_37_29 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_37_30 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_37_31 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_37_32 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_37_33 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_37_34 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_37_35 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_37_36 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_37_37 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_37_38 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_37_39 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_37_40 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_37_41 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_37_42 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_37_43 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_37_44 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_37_45 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_37_46 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_37_47 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_37_48 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_37_49 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_37_50 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_37_51 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_37_52 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_37_53 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_37_54 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_37_55 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_37_56 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_37_57 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_37_58 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_37_59 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_37_60 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_37_61 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_37_62 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_37_63 : rangeOK (cfg1L rl37 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_37_0 : rangeOK (cfg2L rl37 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_37_1 : rangeOK (cfg2L rl37 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_37_2 : rangeOK (cfg2L rl37 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_37_3 : rangeOK (cfg2L rl37 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_37_4 : rangeOK (cfg2L rl37 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_37_5 : rangeOK (cfg2L rl37 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_37_6 : rangeOK (cfg2L rl37 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_37_7 : rangeOK (cfg2L rl37 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_37_8 : rangeOK (cfg2L rl37 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_37_9 : rangeOK (cfg2L rl37 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_37_10 : rangeOK (cfg2L rl37 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_37_11 : rangeOK (cfg2L rl37 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_37_12 : rangeOK (cfg2L rl37 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_37_13 : rangeOK (cfg2L rl37 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_37_14 : rangeOK (cfg2L rl37 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_37_15 : rangeOK (cfg2L rl37 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_37_16 : rangeOK (cfg2L rl37 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_37_17 : rangeOK (cfg2L rl37 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_37_18 : rangeOK (cfg2L rl37 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_37_19 : rangeOK (cfg2L rl37 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_37_20 : rangeOK (cfg2L rl37 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_37_21 : rangeOK (cfg2L rl37 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_37_22 : rangeOK (cfg2L rl37 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_37_23 : rangeOK (cfg2L rl37 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_37_24 : rangeOK (cfg2L rl37 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_37_25 : rangeOK (cfg2L rl37 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_37_26 : rangeOK (cfg2L rl37 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_37_27 : rangeOK (cfg2L rl37 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_37_28 : rangeOK (cfg2L rl37 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_37_29 : rangeOK (cfg2L rl37 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_37_30 : rangeOK (cfg2L rl37 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_37_31 : rangeOK (cfg2L rl37 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
