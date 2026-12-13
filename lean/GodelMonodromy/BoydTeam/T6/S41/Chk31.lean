/- T6 (AI-only, unrefereed). Kernel checks for certificate #31 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl31 : RawL := ⟨2, 1, [(1, (34571, 20000)), (2, (34571, 20000)), (4, (5309, 100000)), (5, (2547, 100000)), (8, (881, 50000)), (9, (1889, 20000)), (10, (2547, 100000)), (12, (72733, 100000)), (15, (1959, 6250)), (16, (337, 10000)), (18, (1889, 20000)), (20, (19347, 100000)), (21, (15791, 100000)), (24, (15203, 100000)), (28, (601, 4000)), (30, (1959, 6250)), (33, (36, 625)), (36, (47, 50000)), (39, (597, 20000)), (42, (15791, 100000)), (44, (1913, 50000)), (52, (7163, 100000)), (66, (36, 625)), (78, (597, 20000))], (-88809, 50000), (10797, 4000), (10797, 4000), (-330503, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_31_0 : rangeOK (cfg0L rl31 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_31_1 : rangeOK (cfg0L rl31 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_31_2 : rangeOK (cfg0L rl31 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_31_3 : rangeOK (cfg0L rl31 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_31_4 : rangeOK (cfg0L rl31 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_31_5 : rangeOK (cfg0L rl31 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_31_6 : rangeOK (cfg0L rl31 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_31_7 : rangeOK (cfg0L rl31 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_31_8 : rangeOK (cfg0L rl31 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_31_9 : rangeOK (cfg0L rl31 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_31_10 : rangeOK (cfg0L rl31 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_31_11 : rangeOK (cfg0L rl31 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_31_12 : rangeOK (cfg0L rl31 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_31_13 : rangeOK (cfg0L rl31 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_31_14 : rangeOK (cfg0L rl31 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_31_15 : rangeOK (cfg0L rl31 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_31_16 : rangeOK (cfg0L rl31 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_31_17 : rangeOK (cfg0L rl31 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_31_18 : rangeOK (cfg0L rl31 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_31_19 : rangeOK (cfg0L rl31 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_31_20 : rangeOK (cfg0L rl31 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_31_21 : rangeOK (cfg0L rl31 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_31_22 : rangeOK (cfg0L rl31 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_31_23 : rangeOK (cfg0L rl31 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_31_24 : rangeOK (cfg0L rl31 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_31_25 : rangeOK (cfg0L rl31 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_31_26 : rangeOK (cfg0L rl31 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_31_27 : rangeOK (cfg0L rl31 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_31_28 : rangeOK (cfg0L rl31 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_31_29 : rangeOK (cfg0L rl31 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_31_30 : rangeOK (cfg0L rl31 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_31_31 : rangeOK (cfg0L rl31 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_31_0 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_31_1 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_31_2 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_31_3 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_31_4 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_31_5 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_31_6 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_31_7 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_31_8 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_31_9 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_31_10 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_31_11 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_31_12 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_31_13 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_31_14 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_31_15 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_31_16 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_31_17 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_31_18 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_31_19 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_31_20 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_31_21 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_31_22 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_31_23 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_31_24 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_31_25 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_31_26 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_31_27 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_31_28 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_31_29 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_31_30 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_31_31 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_31_32 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_31_33 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_31_34 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_31_35 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_31_36 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_31_37 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_31_38 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_31_39 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_31_40 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_31_41 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_31_42 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_31_43 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_31_44 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_31_45 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_31_46 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_31_47 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_31_48 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_31_49 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_31_50 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_31_51 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_31_52 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_31_53 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_31_54 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_31_55 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_31_56 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_31_57 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_31_58 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_31_59 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_31_60 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_31_61 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_31_62 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_31_63 : rangeOK (cfg1L rl31 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_31_0 : rangeOK (cfg2L rl31 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_31_1 : rangeOK (cfg2L rl31 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_31_2 : rangeOK (cfg2L rl31 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_31_3 : rangeOK (cfg2L rl31 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_31_4 : rangeOK (cfg2L rl31 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_31_5 : rangeOK (cfg2L rl31 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_31_6 : rangeOK (cfg2L rl31 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_31_7 : rangeOK (cfg2L rl31 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_31_8 : rangeOK (cfg2L rl31 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_31_9 : rangeOK (cfg2L rl31 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_31_10 : rangeOK (cfg2L rl31 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_31_11 : rangeOK (cfg2L rl31 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_31_12 : rangeOK (cfg2L rl31 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_31_13 : rangeOK (cfg2L rl31 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_31_14 : rangeOK (cfg2L rl31 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_31_15 : rangeOK (cfg2L rl31 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_31_16 : rangeOK (cfg2L rl31 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_31_17 : rangeOK (cfg2L rl31 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_31_18 : rangeOK (cfg2L rl31 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_31_19 : rangeOK (cfg2L rl31 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_31_20 : rangeOK (cfg2L rl31 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_31_21 : rangeOK (cfg2L rl31 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_31_22 : rangeOK (cfg2L rl31 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_31_23 : rangeOK (cfg2L rl31 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_31_24 : rangeOK (cfg2L rl31 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_31_25 : rangeOK (cfg2L rl31 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_31_26 : rangeOK (cfg2L rl31 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_31_27 : rangeOK (cfg2L rl31 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_31_28 : rangeOK (cfg2L rl31 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_31_29 : rangeOK (cfg2L rl31 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_31_30 : rangeOK (cfg2L rl31 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_31_31 : rangeOK (cfg2L rl31 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
