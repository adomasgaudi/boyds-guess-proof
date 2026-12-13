/- T6 (AI-only, unrefereed). Kernel checks for certificate #14 of `k2_31_41` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S31

open BoydTeam.T6 BoydTeam.T6.Raw

def rl14 : RawL := ⟨2, -1, [(1, (463, 25000)), (2, (463, 25000)), (3, (9229, 10000)), (4, (110347, 50000)), (5, (39117, 100000)), (6, (9229, 10000)), (7, (21931, 100000)), (8, (2309, 25000)), (10, (39117, 100000)), (11, (1349, 100000)), (13, (1251, 100000)), (14, (21931, 100000)), (16, (859, 25000)), (22, (1349, 100000)), (26, (1251, 100000)), (36, (5783, 50000)), (60, (6001, 25000)), (84, (10003, 100000))], (-293639, 100000), (183797, 50000), (367589, 100000), (-474729, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_14_0 : rangeOK (cfg0L rl14 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_14_1 : rangeOK (cfg0L rl14 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_14_2 : rangeOK (cfg0L rl14 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_14_3 : rangeOK (cfg0L rl14 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_14_4 : rangeOK (cfg0L rl14 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_14_5 : rangeOK (cfg0L rl14 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_14_6 : rangeOK (cfg0L rl14 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_14_7 : rangeOK (cfg0L rl14 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_14_8 : rangeOK (cfg0L rl14 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_14_9 : rangeOK (cfg0L rl14 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_14_10 : rangeOK (cfg0L rl14 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_14_11 : rangeOK (cfg0L rl14 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_14_12 : rangeOK (cfg0L rl14 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_14_13 : rangeOK (cfg0L rl14 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_14_14 : rangeOK (cfg0L rl14 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_14_15 : rangeOK (cfg0L rl14 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_14_16 : rangeOK (cfg0L rl14 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_14_17 : rangeOK (cfg0L rl14 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_14_18 : rangeOK (cfg0L rl14 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_14_19 : rangeOK (cfg0L rl14 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_14_20 : rangeOK (cfg0L rl14 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_14_21 : rangeOK (cfg0L rl14 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_14_22 : rangeOK (cfg0L rl14 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_14_23 : rangeOK (cfg0L rl14 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_14_24 : rangeOK (cfg0L rl14 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_14_25 : rangeOK (cfg0L rl14 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_14_26 : rangeOK (cfg0L rl14 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_14_27 : rangeOK (cfg0L rl14 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_14_28 : rangeOK (cfg0L rl14 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_14_29 : rangeOK (cfg0L rl14 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_14_30 : rangeOK (cfg0L rl14 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_14_31 : rangeOK (cfg0L rl14 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_14_0 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_14_1 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_14_2 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_14_3 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_14_4 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_14_5 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_14_6 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_14_7 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_14_8 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_14_9 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_14_10 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_14_11 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_14_12 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_14_13 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_14_14 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_14_15 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_14_16 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_14_17 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_14_18 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_14_19 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_14_20 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_14_21 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_14_22 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_14_23 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_14_24 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_14_25 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_14_26 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_14_27 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_14_28 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_14_29 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_14_30 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_14_31 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_14_32 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_14_33 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_14_34 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_14_35 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_14_36 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_14_37 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_14_38 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_14_39 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_14_40 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_14_41 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_14_42 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_14_43 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_14_44 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_14_45 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_14_46 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_14_47 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_14_48 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_14_49 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_14_50 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_14_51 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_14_52 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_14_53 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_14_54 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_14_55 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_14_56 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_14_57 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_14_58 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_14_59 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_14_60 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_14_61 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_14_62 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_14_63 : rangeOK (cfg1L rl14 R1_31 kap_31_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_14_0 : rangeOK (cfg2L rl14 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_14_1 : rangeOK (cfg2L rl14 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_14_2 : rangeOK (cfg2L rl14 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_14_3 : rangeOK (cfg2L rl14 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_14_4 : rangeOK (cfg2L rl14 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_14_5 : rangeOK (cfg2L rl14 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_14_6 : rangeOK (cfg2L rl14 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_14_7 : rangeOK (cfg2L rl14 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_14_8 : rangeOK (cfg2L rl14 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_14_9 : rangeOK (cfg2L rl14 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_14_10 : rangeOK (cfg2L rl14 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_14_11 : rangeOK (cfg2L rl14 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_14_12 : rangeOK (cfg2L rl14 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_14_13 : rangeOK (cfg2L rl14 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_14_14 : rangeOK (cfg2L rl14 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_14_15 : rangeOK (cfg2L rl14 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_14_16 : rangeOK (cfg2L rl14 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_14_17 : rangeOK (cfg2L rl14 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_14_18 : rangeOK (cfg2L rl14 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_14_19 : rangeOK (cfg2L rl14 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_14_20 : rangeOK (cfg2L rl14 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_14_21 : rangeOK (cfg2L rl14 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_14_22 : rangeOK (cfg2L rl14 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_14_23 : rangeOK (cfg2L rl14 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_14_24 : rangeOK (cfg2L rl14 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_14_25 : rangeOK (cfg2L rl14 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_14_26 : rangeOK (cfg2L rl14 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_14_27 : rangeOK (cfg2L rl14 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_14_28 : rangeOK (cfg2L rl14 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_14_29 : rangeOK (cfg2L rl14 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_14_30 : rangeOK (cfg2L rl14 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_14_31 : rangeOK (cfg2L rl14 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S31
