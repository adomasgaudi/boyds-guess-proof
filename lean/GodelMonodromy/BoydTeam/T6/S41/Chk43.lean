/- T6 (AI-only, unrefereed). Kernel checks for certificate #43 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl43 : RawL := ⟨2, -1, [(1, (2617, 50000)), (2, (2617, 50000)), (3, (71441, 100000)), (4, (186897, 100000)), (5, (3227, 25000)), (6, (71441, 100000)), (7, (6787, 50000)), (8, (629, 50000)), (9, (571, 25000)), (10, (3227, 25000)), (11, (2607, 100000)), (13, (2447, 50000)), (14, (6787, 50000)), (16, (7207, 100000)), (18, (571, 25000)), (20, (1041, 25000)), (22, (2607, 100000)), (24, (6691, 50000)), (26, (2447, 50000)), (29, (7, 100000)), (36, (1971, 12500)), (58, (7, 100000)), (60, (16231, 50000)), (84, (7953, 50000))], (-331, 200), (32819, 12500), (32819, 12500), (-12947, 4000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_43_0 : rangeOK (cfg0L rl43 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_43_1 : rangeOK (cfg0L rl43 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_43_2 : rangeOK (cfg0L rl43 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_43_3 : rangeOK (cfg0L rl43 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_43_4 : rangeOK (cfg0L rl43 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_43_5 : rangeOK (cfg0L rl43 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_43_6 : rangeOK (cfg0L rl43 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_43_7 : rangeOK (cfg0L rl43 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_43_8 : rangeOK (cfg0L rl43 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_43_9 : rangeOK (cfg0L rl43 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_43_10 : rangeOK (cfg0L rl43 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_43_11 : rangeOK (cfg0L rl43 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_43_12 : rangeOK (cfg0L rl43 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_43_13 : rangeOK (cfg0L rl43 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_43_14 : rangeOK (cfg0L rl43 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_43_15 : rangeOK (cfg0L rl43 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_43_16 : rangeOK (cfg0L rl43 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_43_17 : rangeOK (cfg0L rl43 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_43_18 : rangeOK (cfg0L rl43 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_43_19 : rangeOK (cfg0L rl43 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_43_20 : rangeOK (cfg0L rl43 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_43_21 : rangeOK (cfg0L rl43 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_43_22 : rangeOK (cfg0L rl43 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_43_23 : rangeOK (cfg0L rl43 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_43_24 : rangeOK (cfg0L rl43 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_43_25 : rangeOK (cfg0L rl43 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_43_26 : rangeOK (cfg0L rl43 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_43_27 : rangeOK (cfg0L rl43 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_43_28 : rangeOK (cfg0L rl43 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_43_29 : rangeOK (cfg0L rl43 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_43_30 : rangeOK (cfg0L rl43 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_43_31 : rangeOK (cfg0L rl43 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_43_0 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_43_1 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_43_2 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_43_3 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_43_4 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_43_5 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_43_6 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_43_7 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_43_8 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_43_9 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_43_10 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_43_11 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_43_12 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_43_13 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_43_14 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_43_15 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_43_16 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_43_17 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_43_18 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_43_19 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_43_20 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_43_21 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_43_22 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_43_23 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_43_24 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_43_25 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_43_26 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_43_27 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_43_28 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_43_29 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_43_30 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_43_31 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_43_32 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_43_33 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_43_34 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_43_35 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_43_36 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_43_37 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_43_38 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_43_39 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_43_40 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_43_41 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_43_42 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_43_43 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_43_44 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_43_45 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_43_46 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_43_47 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_43_48 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_43_49 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_43_50 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_43_51 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_43_52 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_43_53 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_43_54 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_43_55 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_43_56 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_43_57 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_43_58 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_43_59 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_43_60 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_43_61 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_43_62 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_43_63 : rangeOK (cfg1L rl43 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_43_0 : rangeOK (cfg2L rl43 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_43_1 : rangeOK (cfg2L rl43 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_43_2 : rangeOK (cfg2L rl43 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_43_3 : rangeOK (cfg2L rl43 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_43_4 : rangeOK (cfg2L rl43 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_43_5 : rangeOK (cfg2L rl43 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_43_6 : rangeOK (cfg2L rl43 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_43_7 : rangeOK (cfg2L rl43 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_43_8 : rangeOK (cfg2L rl43 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_43_9 : rangeOK (cfg2L rl43 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_43_10 : rangeOK (cfg2L rl43 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_43_11 : rangeOK (cfg2L rl43 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_43_12 : rangeOK (cfg2L rl43 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_43_13 : rangeOK (cfg2L rl43 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_43_14 : rangeOK (cfg2L rl43 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_43_15 : rangeOK (cfg2L rl43 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_43_16 : rangeOK (cfg2L rl43 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_43_17 : rangeOK (cfg2L rl43 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_43_18 : rangeOK (cfg2L rl43 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_43_19 : rangeOK (cfg2L rl43 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_43_20 : rangeOK (cfg2L rl43 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_43_21 : rangeOK (cfg2L rl43 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_43_22 : rangeOK (cfg2L rl43 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_43_23 : rangeOK (cfg2L rl43 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_43_24 : rangeOK (cfg2L rl43 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_43_25 : rangeOK (cfg2L rl43 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_43_26 : rangeOK (cfg2L rl43 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_43_27 : rangeOK (cfg2L rl43 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_43_28 : rangeOK (cfg2L rl43 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_43_29 : rangeOK (cfg2L rl43 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_43_30 : rangeOK (cfg2L rl43 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_43_31 : rangeOK (cfg2L rl43 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
