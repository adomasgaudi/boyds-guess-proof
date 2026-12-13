/- T6 (AI-only, unrefereed). Kernel checks for certificate #12 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl12 : RawL := ⟨1, -1, [(1, (629, 50000)), (2, (91691, 100000)), (3, (20927, 50000)), (4, (5299, 100000)), (5, (24719, 100000)), (6, (1971, 50000)), (7, (8239, 50000)), (8, (22, 3125)), (9, (69, 50000)), (10, (373, 25000)), (11, (3509, 50000)), (12, (833, 50000)), (13, (5807, 100000)), (16, (277, 100000)), (17, (3, 160)), (18, (897, 50000)), (30, (15687, 100000)), (42, (349, 5000)), (50, (167, 100000)), (66, (311, 10000)), (78, (167, 20000))], (-48771, 25000), (217453, 100000), (217447, 100000), (-194539, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_12_0 : rangeOK (cfg0L rl12 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_12_1 : rangeOK (cfg0L rl12 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_12_2 : rangeOK (cfg0L rl12 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_12_3 : rangeOK (cfg0L rl12 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_12_4 : rangeOK (cfg0L rl12 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_12_5 : rangeOK (cfg0L rl12 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_12_6 : rangeOK (cfg0L rl12 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_12_7 : rangeOK (cfg0L rl12 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_12_8 : rangeOK (cfg0L rl12 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_12_9 : rangeOK (cfg0L rl12 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_12_10 : rangeOK (cfg0L rl12 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_12_11 : rangeOK (cfg0L rl12 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_12_12 : rangeOK (cfg0L rl12 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_12_13 : rangeOK (cfg0L rl12 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_12_14 : rangeOK (cfg0L rl12 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_12_15 : rangeOK (cfg0L rl12 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_12_16 : rangeOK (cfg0L rl12 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_12_17 : rangeOK (cfg0L rl12 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_12_18 : rangeOK (cfg0L rl12 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_12_19 : rangeOK (cfg0L rl12 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_12_20 : rangeOK (cfg0L rl12 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_12_21 : rangeOK (cfg0L rl12 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_12_22 : rangeOK (cfg0L rl12 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_12_23 : rangeOK (cfg0L rl12 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_12_24 : rangeOK (cfg0L rl12 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_12_25 : rangeOK (cfg0L rl12 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_12_26 : rangeOK (cfg0L rl12 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_12_27 : rangeOK (cfg0L rl12 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_12_28 : rangeOK (cfg0L rl12 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_12_29 : rangeOK (cfg0L rl12 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_12_30 : rangeOK (cfg0L rl12 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_12_31 : rangeOK (cfg0L rl12 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_12_0 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_12_1 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_12_2 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_12_3 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_12_4 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_12_5 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_12_6 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_12_7 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_12_8 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_12_9 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_12_10 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_12_11 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_12_12 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_12_13 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_12_14 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_12_15 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_12_16 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_12_17 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_12_18 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_12_19 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_12_20 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_12_21 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_12_22 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_12_23 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_12_24 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_12_25 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_12_26 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_12_27 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_12_28 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_12_29 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_12_30 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_12_31 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_12_32 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_12_33 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_12_34 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_12_35 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_12_36 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_12_37 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_12_38 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_12_39 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_12_40 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_12_41 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_12_42 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_12_43 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_12_44 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_12_45 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_12_46 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_12_47 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_12_48 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_12_49 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_12_50 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_12_51 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_12_52 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_12_53 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_12_54 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_12_55 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_12_56 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_12_57 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_12_58 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_12_59 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_12_60 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_12_61 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_12_62 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_12_63 : rangeOK (cfg1L rl12 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_12_0 : rangeOK (cfg2L rl12 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_12_1 : rangeOK (cfg2L rl12 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_12_2 : rangeOK (cfg2L rl12 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_12_3 : rangeOK (cfg2L rl12 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_12_4 : rangeOK (cfg2L rl12 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_12_5 : rangeOK (cfg2L rl12 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_12_6 : rangeOK (cfg2L rl12 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_12_7 : rangeOK (cfg2L rl12 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_12_8 : rangeOK (cfg2L rl12 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_12_9 : rangeOK (cfg2L rl12 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_12_10 : rangeOK (cfg2L rl12 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_12_11 : rangeOK (cfg2L rl12 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_12_12 : rangeOK (cfg2L rl12 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_12_13 : rangeOK (cfg2L rl12 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_12_14 : rangeOK (cfg2L rl12 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_12_15 : rangeOK (cfg2L rl12 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_12_16 : rangeOK (cfg2L rl12 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_12_17 : rangeOK (cfg2L rl12 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_12_18 : rangeOK (cfg2L rl12 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_12_19 : rangeOK (cfg2L rl12 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_12_20 : rangeOK (cfg2L rl12 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_12_21 : rangeOK (cfg2L rl12 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_12_22 : rangeOK (cfg2L rl12 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_12_23 : rangeOK (cfg2L rl12 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_12_24 : rangeOK (cfg2L rl12 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_12_25 : rangeOK (cfg2L rl12 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_12_26 : rangeOK (cfg2L rl12 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_12_27 : rangeOK (cfg2L rl12 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_12_28 : rangeOK (cfg2L rl12 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_12_29 : rangeOK (cfg2L rl12 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_12_30 : rangeOK (cfg2L rl12 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_12_31 : rangeOK (cfg2L rl12 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
