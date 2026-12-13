/- T6 (AI-only, unrefereed). Kernel checks for certificate #29 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl29 : RawL := ⟨2, 1, [(1, (99843, 50000)), (2, (99843, 50000)), (3, (783, 50000)), (4, (527, 20000)), (6, (783, 50000)), (8, (11473, 100000)), (9, (427, 12500)), (12, (88651, 100000)), (15, (12081, 50000)), (16, (6213, 100000)), (18, (427, 12500)), (20, (24047, 50000)), (21, (11727, 100000)), (28, (4521, 12500)), (30, (12081, 50000)), (32, (41, 20000)), (33, (669, 20000)), (42, (11727, 100000)), (44, (381, 5000)), (52, (4169, 50000)), (66, (669, 20000))], (-73429, 20000), (106197, 25000), (424781, 100000), (-289971, 50000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_29_0 : rangeOK (cfg0L rl29 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_29_1 : rangeOK (cfg0L rl29 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_29_2 : rangeOK (cfg0L rl29 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_29_3 : rangeOK (cfg0L rl29 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_29_4 : rangeOK (cfg0L rl29 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_29_5 : rangeOK (cfg0L rl29 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_29_6 : rangeOK (cfg0L rl29 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_29_7 : rangeOK (cfg0L rl29 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_29_8 : rangeOK (cfg0L rl29 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_29_9 : rangeOK (cfg0L rl29 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_29_10 : rangeOK (cfg0L rl29 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_29_11 : rangeOK (cfg0L rl29 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_29_12 : rangeOK (cfg0L rl29 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_29_13 : rangeOK (cfg0L rl29 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_29_14 : rangeOK (cfg0L rl29 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_29_15 : rangeOK (cfg0L rl29 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_29_16 : rangeOK (cfg0L rl29 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_29_17 : rangeOK (cfg0L rl29 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_29_18 : rangeOK (cfg0L rl29 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_29_19 : rangeOK (cfg0L rl29 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_29_20 : rangeOK (cfg0L rl29 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_29_21 : rangeOK (cfg0L rl29 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_29_22 : rangeOK (cfg0L rl29 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_29_23 : rangeOK (cfg0L rl29 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_29_24 : rangeOK (cfg0L rl29 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_29_25 : rangeOK (cfg0L rl29 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_29_26 : rangeOK (cfg0L rl29 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_29_27 : rangeOK (cfg0L rl29 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_29_28 : rangeOK (cfg0L rl29 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_29_29 : rangeOK (cfg0L rl29 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_29_30 : rangeOK (cfg0L rl29 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_29_31 : rangeOK (cfg0L rl29 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_29_0 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_29_1 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_29_2 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_29_3 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_29_4 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_29_5 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_29_6 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_29_7 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_29_8 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_29_9 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_29_10 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_29_11 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_29_12 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_29_13 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_29_14 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_29_15 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_29_16 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_29_17 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_29_18 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_29_19 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_29_20 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_29_21 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_29_22 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_29_23 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_29_24 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_29_25 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_29_26 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_29_27 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_29_28 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_29_29 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_29_30 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_29_31 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_29_32 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_29_33 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_29_34 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_29_35 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_29_36 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_29_37 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_29_38 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_29_39 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_29_40 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_29_41 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_29_42 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_29_43 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_29_44 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_29_45 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_29_46 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_29_47 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_29_48 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_29_49 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_29_50 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_29_51 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_29_52 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_29_53 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_29_54 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_29_55 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_29_56 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_29_57 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_29_58 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_29_59 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_29_60 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_29_61 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_29_62 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_29_63 : rangeOK (cfg1L rl29 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_29_0 : rangeOK (cfg2L rl29 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_29_1 : rangeOK (cfg2L rl29 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_29_2 : rangeOK (cfg2L rl29 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_29_3 : rangeOK (cfg2L rl29 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_29_4 : rangeOK (cfg2L rl29 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_29_5 : rangeOK (cfg2L rl29 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_29_6 : rangeOK (cfg2L rl29 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_29_7 : rangeOK (cfg2L rl29 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_29_8 : rangeOK (cfg2L rl29 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_29_9 : rangeOK (cfg2L rl29 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_29_10 : rangeOK (cfg2L rl29 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_29_11 : rangeOK (cfg2L rl29 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_29_12 : rangeOK (cfg2L rl29 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_29_13 : rangeOK (cfg2L rl29 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_29_14 : rangeOK (cfg2L rl29 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_29_15 : rangeOK (cfg2L rl29 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_29_16 : rangeOK (cfg2L rl29 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_29_17 : rangeOK (cfg2L rl29 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_29_18 : rangeOK (cfg2L rl29 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_29_19 : rangeOK (cfg2L rl29 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_29_20 : rangeOK (cfg2L rl29 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_29_21 : rangeOK (cfg2L rl29 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_29_22 : rangeOK (cfg2L rl29 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_29_23 : rangeOK (cfg2L rl29 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_29_24 : rangeOK (cfg2L rl29 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_29_25 : rangeOK (cfg2L rl29 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_29_26 : rangeOK (cfg2L rl29 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_29_27 : rangeOK (cfg2L rl29 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_29_28 : rangeOK (cfg2L rl29 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_29_29 : rangeOK (cfg2L rl29 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_29_30 : rangeOK (cfg2L rl29 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_29_31 : rangeOK (cfg2L rl29 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
