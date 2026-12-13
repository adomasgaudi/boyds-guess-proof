/- T6 (AI-only, unrefereed). Kernel checks for certificate #9 of `k2_31_41` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S31

open BoydTeam.T6 BoydTeam.T6.Raw

def rl9 : RawL := ⟨2, 1, [(1, (224437, 100000)), (2, (224437, 100000)), (3, (169, 25000)), (4, (443, 20000)), (6, (169, 25000)), (8, (15141, 100000)), (9, (1131, 20000)), (12, (3933, 4000)), (15, (18117, 100000)), (16, (7611, 100000)), (18, (1131, 20000)), (20, (11993, 25000)), (21, (877, 10000)), (28, (29449, 100000)), (30, (18117, 100000)), (33, (1223, 100000)), (42, (877, 10000)), (44, (7219, 100000)), (52, (2651, 100000)), (66, (1223, 100000))], (-182577, 50000), (107267, 25000), (429063, 100000), (-580149, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_9_0 : rangeOK (cfg0L rl9 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_9_1 : rangeOK (cfg0L rl9 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_9_2 : rangeOK (cfg0L rl9 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_9_3 : rangeOK (cfg0L rl9 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_9_4 : rangeOK (cfg0L rl9 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_9_5 : rangeOK (cfg0L rl9 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_9_6 : rangeOK (cfg0L rl9 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_9_7 : rangeOK (cfg0L rl9 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_9_8 : rangeOK (cfg0L rl9 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_9_9 : rangeOK (cfg0L rl9 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_9_10 : rangeOK (cfg0L rl9 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_9_11 : rangeOK (cfg0L rl9 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_9_12 : rangeOK (cfg0L rl9 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_9_13 : rangeOK (cfg0L rl9 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_9_14 : rangeOK (cfg0L rl9 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_9_15 : rangeOK (cfg0L rl9 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_9_16 : rangeOK (cfg0L rl9 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_9_17 : rangeOK (cfg0L rl9 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_9_18 : rangeOK (cfg0L rl9 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_9_19 : rangeOK (cfg0L rl9 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_9_20 : rangeOK (cfg0L rl9 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_9_21 : rangeOK (cfg0L rl9 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_9_22 : rangeOK (cfg0L rl9 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_9_23 : rangeOK (cfg0L rl9 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_9_24 : rangeOK (cfg0L rl9 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_9_25 : rangeOK (cfg0L rl9 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_9_26 : rangeOK (cfg0L rl9 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_9_27 : rangeOK (cfg0L rl9 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_9_28 : rangeOK (cfg0L rl9 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_9_29 : rangeOK (cfg0L rl9 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_9_30 : rangeOK (cfg0L rl9 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_9_31 : rangeOK (cfg0L rl9 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_9_0 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_9_1 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_9_2 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_9_3 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_9_4 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_9_5 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_9_6 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_9_7 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_9_8 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_9_9 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_9_10 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_9_11 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_9_12 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_9_13 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_9_14 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_9_15 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_9_16 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_9_17 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_9_18 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_9_19 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_9_20 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_9_21 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_9_22 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_9_23 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_9_24 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_9_25 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_9_26 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_9_27 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_9_28 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_9_29 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_9_30 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_9_31 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_9_32 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_9_33 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_9_34 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_9_35 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_9_36 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_9_37 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_9_38 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_9_39 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_9_40 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_9_41 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_9_42 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_9_43 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_9_44 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_9_45 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_9_46 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_9_47 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_9_48 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_9_49 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_9_50 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_9_51 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_9_52 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_9_53 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_9_54 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_9_55 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_9_56 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_9_57 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_9_58 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_9_59 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_9_60 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_9_61 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_9_62 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_9_63 : rangeOK (cfg1L rl9 R1_31 kap_31_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_9_0 : rangeOK (cfg2L rl9 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_9_1 : rangeOK (cfg2L rl9 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_9_2 : rangeOK (cfg2L rl9 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_9_3 : rangeOK (cfg2L rl9 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_9_4 : rangeOK (cfg2L rl9 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_9_5 : rangeOK (cfg2L rl9 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_9_6 : rangeOK (cfg2L rl9 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_9_7 : rangeOK (cfg2L rl9 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_9_8 : rangeOK (cfg2L rl9 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_9_9 : rangeOK (cfg2L rl9 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_9_10 : rangeOK (cfg2L rl9 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_9_11 : rangeOK (cfg2L rl9 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_9_12 : rangeOK (cfg2L rl9 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_9_13 : rangeOK (cfg2L rl9 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_9_14 : rangeOK (cfg2L rl9 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_9_15 : rangeOK (cfg2L rl9 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_9_16 : rangeOK (cfg2L rl9 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_9_17 : rangeOK (cfg2L rl9 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_9_18 : rangeOK (cfg2L rl9 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_9_19 : rangeOK (cfg2L rl9 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_9_20 : rangeOK (cfg2L rl9 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_9_21 : rangeOK (cfg2L rl9 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_9_22 : rangeOK (cfg2L rl9 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_9_23 : rangeOK (cfg2L rl9 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_9_24 : rangeOK (cfg2L rl9 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_9_25 : rangeOK (cfg2L rl9 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_9_26 : rangeOK (cfg2L rl9 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_9_27 : rangeOK (cfg2L rl9 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_9_28 : rangeOK (cfg2L rl9 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_9_29 : rangeOK (cfg2L rl9 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_9_30 : rangeOK (cfg2L rl9 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_9_31 : rangeOK (cfg2L rl9 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S31
