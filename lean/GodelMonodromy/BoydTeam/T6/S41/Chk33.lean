/- T6 (AI-only, unrefereed). Kernel checks for certificate #33 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl33 : RawL := ⟨2, 1, [(1, (2637, 1250)), (2, (2637, 1250)), (3, (61, 20000)), (4, (391, 50000)), (6, (61, 20000)), (8, (2679, 20000)), (9, (5029, 100000)), (12, (89447, 100000)), (15, (10311, 50000)), (16, (1519, 20000)), (18, (5029, 100000)), (20, (23713, 50000)), (21, (9631, 100000)), (28, (17749, 50000)), (30, (10311, 50000)), (32, (347, 100000)), (33, (2397, 100000)), (42, (9631, 100000)), (44, (443, 6250)), (52, (3389, 50000)), (66, (2397, 100000))], (-189373, 50000), (435469, 100000), (435463, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_33_0 : rangeOK (cfg0L rl33 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_33_1 : rangeOK (cfg0L rl33 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_33_2 : rangeOK (cfg0L rl33 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_33_3 : rangeOK (cfg0L rl33 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_33_4 : rangeOK (cfg0L rl33 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_33_5 : rangeOK (cfg0L rl33 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_33_6 : rangeOK (cfg0L rl33 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_33_7 : rangeOK (cfg0L rl33 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_33_8 : rangeOK (cfg0L rl33 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_33_9 : rangeOK (cfg0L rl33 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_33_10 : rangeOK (cfg0L rl33 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_33_11 : rangeOK (cfg0L rl33 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_33_12 : rangeOK (cfg0L rl33 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_33_13 : rangeOK (cfg0L rl33 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_33_14 : rangeOK (cfg0L rl33 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_33_15 : rangeOK (cfg0L rl33 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_33_16 : rangeOK (cfg0L rl33 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_33_17 : rangeOK (cfg0L rl33 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_33_18 : rangeOK (cfg0L rl33 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_33_19 : rangeOK (cfg0L rl33 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_33_20 : rangeOK (cfg0L rl33 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_33_21 : rangeOK (cfg0L rl33 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_33_22 : rangeOK (cfg0L rl33 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_33_23 : rangeOK (cfg0L rl33 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_33_24 : rangeOK (cfg0L rl33 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_33_25 : rangeOK (cfg0L rl33 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_33_26 : rangeOK (cfg0L rl33 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_33_27 : rangeOK (cfg0L rl33 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_33_28 : rangeOK (cfg0L rl33 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_33_29 : rangeOK (cfg0L rl33 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_33_30 : rangeOK (cfg0L rl33 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_33_31 : rangeOK (cfg0L rl33 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_33_0 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_33_1 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_33_2 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_33_3 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_33_4 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_33_5 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_33_6 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_33_7 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_33_8 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_33_9 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_33_10 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_33_11 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_33_12 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_33_13 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_33_14 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_33_15 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_33_16 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_33_17 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_33_18 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_33_19 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_33_20 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_33_21 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_33_22 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_33_23 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_33_24 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_33_25 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_33_26 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_33_27 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_33_28 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_33_29 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_33_30 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_33_31 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_33_32 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_33_33 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_33_34 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_33_35 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_33_36 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_33_37 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_33_38 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_33_39 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_33_40 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_33_41 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_33_42 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_33_43 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_33_44 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_33_45 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_33_46 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_33_47 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_33_48 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_33_49 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_33_50 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_33_51 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_33_52 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_33_53 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_33_54 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_33_55 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_33_56 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_33_57 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_33_58 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_33_59 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_33_60 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_33_61 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_33_62 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_33_63 : rangeOK (cfg1L rl33 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_33_0 : rangeOK (cfg2L rl33 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_33_1 : rangeOK (cfg2L rl33 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_33_2 : rangeOK (cfg2L rl33 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_33_3 : rangeOK (cfg2L rl33 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_33_4 : rangeOK (cfg2L rl33 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_33_5 : rangeOK (cfg2L rl33 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_33_6 : rangeOK (cfg2L rl33 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_33_7 : rangeOK (cfg2L rl33 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_33_8 : rangeOK (cfg2L rl33 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_33_9 : rangeOK (cfg2L rl33 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_33_10 : rangeOK (cfg2L rl33 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_33_11 : rangeOK (cfg2L rl33 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_33_12 : rangeOK (cfg2L rl33 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_33_13 : rangeOK (cfg2L rl33 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_33_14 : rangeOK (cfg2L rl33 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_33_15 : rangeOK (cfg2L rl33 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_33_16 : rangeOK (cfg2L rl33 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_33_17 : rangeOK (cfg2L rl33 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_33_18 : rangeOK (cfg2L rl33 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_33_19 : rangeOK (cfg2L rl33 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_33_20 : rangeOK (cfg2L rl33 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_33_21 : rangeOK (cfg2L rl33 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_33_22 : rangeOK (cfg2L rl33 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_33_23 : rangeOK (cfg2L rl33 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_33_24 : rangeOK (cfg2L rl33 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_33_25 : rangeOK (cfg2L rl33 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_33_26 : rangeOK (cfg2L rl33 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_33_27 : rangeOK (cfg2L rl33 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_33_28 : rangeOK (cfg2L rl33 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_33_29 : rangeOK (cfg2L rl33 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_33_30 : rangeOK (cfg2L rl33 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_33_31 : rangeOK (cfg2L rl33 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
