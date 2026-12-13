/- T6 (AI-only, unrefereed). Kernel checks for certificate #0 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl0 : RawL := ⟨1, 1, [(1, (91691, 100000)), (2, (629, 50000)), (3, (1971, 50000)), (4, (5299, 100000)), (5, (373, 25000)), (6, (20927, 50000)), (8, (22, 3125)), (9, (897, 50000)), (10, (24719, 100000)), (12, (833, 50000)), (14, (8239, 50000)), (15, (15687, 100000)), (16, (277, 100000)), (18, (69, 50000)), (21, (349, 5000)), (22, (3509, 50000)), (25, (167, 100000)), (26, (5807, 100000)), (33, (311, 10000)), (34, (3, 160)), (39, (167, 20000))], (-48771, 25000), (217453, 100000), (217447, 100000), (-194539, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_0_0 : rangeOK (cfg0L rl0 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_0_1 : rangeOK (cfg0L rl0 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_0_2 : rangeOK (cfg0L rl0 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_0_3 : rangeOK (cfg0L rl0 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_0_4 : rangeOK (cfg0L rl0 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_0_5 : rangeOK (cfg0L rl0 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_0_6 : rangeOK (cfg0L rl0 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_0_7 : rangeOK (cfg0L rl0 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_0_8 : rangeOK (cfg0L rl0 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_0_9 : rangeOK (cfg0L rl0 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_0_10 : rangeOK (cfg0L rl0 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_0_11 : rangeOK (cfg0L rl0 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_0_12 : rangeOK (cfg0L rl0 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_0_13 : rangeOK (cfg0L rl0 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_0_14 : rangeOK (cfg0L rl0 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_0_15 : rangeOK (cfg0L rl0 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_0_16 : rangeOK (cfg0L rl0 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_0_17 : rangeOK (cfg0L rl0 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_0_18 : rangeOK (cfg0L rl0 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_0_19 : rangeOK (cfg0L rl0 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_0_20 : rangeOK (cfg0L rl0 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_0_21 : rangeOK (cfg0L rl0 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_0_22 : rangeOK (cfg0L rl0 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_0_23 : rangeOK (cfg0L rl0 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_0_24 : rangeOK (cfg0L rl0 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_0_25 : rangeOK (cfg0L rl0 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_0_26 : rangeOK (cfg0L rl0 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_0_27 : rangeOK (cfg0L rl0 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_0_28 : rangeOK (cfg0L rl0 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_0_29 : rangeOK (cfg0L rl0 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_0_30 : rangeOK (cfg0L rl0 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_0_31 : rangeOK (cfg0L rl0 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_0_0 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_0_1 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_0_2 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_0_3 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_0_4 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_0_5 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_0_6 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_0_7 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_0_8 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_0_9 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_0_10 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_0_11 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_0_12 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_0_13 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_0_14 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_0_15 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_0_16 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_0_17 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_0_18 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_0_19 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_0_20 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_0_21 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_0_22 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_0_23 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_0_24 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_0_25 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_0_26 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_0_27 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_0_28 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_0_29 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_0_30 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_0_31 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_0_32 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_0_33 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_0_34 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_0_35 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_0_36 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_0_37 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_0_38 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_0_39 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_0_40 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_0_41 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_0_42 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_0_43 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_0_44 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_0_45 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_0_46 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_0_47 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_0_48 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_0_49 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_0_50 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_0_51 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_0_52 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_0_53 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_0_54 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_0_55 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_0_56 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_0_57 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_0_58 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_0_59 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_0_60 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_0_61 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_0_62 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_0_63 : rangeOK (cfg1L rl0 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_0_0 : rangeOK (cfg2L rl0 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_0_1 : rangeOK (cfg2L rl0 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_0_2 : rangeOK (cfg2L rl0 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_0_3 : rangeOK (cfg2L rl0 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_0_4 : rangeOK (cfg2L rl0 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_0_5 : rangeOK (cfg2L rl0 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_0_6 : rangeOK (cfg2L rl0 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_0_7 : rangeOK (cfg2L rl0 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_0_8 : rangeOK (cfg2L rl0 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_0_9 : rangeOK (cfg2L rl0 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_0_10 : rangeOK (cfg2L rl0 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_0_11 : rangeOK (cfg2L rl0 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_0_12 : rangeOK (cfg2L rl0 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_0_13 : rangeOK (cfg2L rl0 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_0_14 : rangeOK (cfg2L rl0 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_0_15 : rangeOK (cfg2L rl0 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_0_16 : rangeOK (cfg2L rl0 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_0_17 : rangeOK (cfg2L rl0 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_0_18 : rangeOK (cfg2L rl0 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_0_19 : rangeOK (cfg2L rl0 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_0_20 : rangeOK (cfg2L rl0 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_0_21 : rangeOK (cfg2L rl0 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_0_22 : rangeOK (cfg2L rl0 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_0_23 : rangeOK (cfg2L rl0 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_0_24 : rangeOK (cfg2L rl0 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_0_25 : rangeOK (cfg2L rl0 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_0_26 : rangeOK (cfg2L rl0 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_0_27 : rangeOK (cfg2L rl0 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_0_28 : rangeOK (cfg2L rl0 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_0_29 : rangeOK (cfg2L rl0 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_0_30 : rangeOK (cfg2L rl0 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_0_31 : rangeOK (cfg2L rl0 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
