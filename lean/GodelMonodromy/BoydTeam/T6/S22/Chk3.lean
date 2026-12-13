/- T6 (AI-only, unrefereed). Kernel checks for certificate #3 of `k2_22_24` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S22

open BoydTeam.T6 BoydTeam.T6.Raw

def rl3 : RawL := ⟨1, 1, [(1, (43589, 50000)), (2, (4697, 100000)), (3, (337, 25000)), (4, (299, 20000)), (5, (821, 50000)), (6, (35837, 100000)), (8, (657, 25000)), (9, (5481, 100000)), (10, (4563, 50000)), (12, (4447, 50000)), (14, (299, 4000)), (15, (1713, 12500)), (18, (23, 25000)), (20, (1903, 100000)), (21, (3847, 50000)), (22, (279, 20000)), (26, (112, 3125)), (33, (301, 10000)), (39, (539, 50000)), (62, (9, 20000)), (77, (53, 100000))], (-4849, 6250), (31767, 25000), (31767, 25000), (-47493, 50000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_3_0 : rangeOK (cfg0L rl3 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_3_1 : rangeOK (cfg0L rl3 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_3_2 : rangeOK (cfg0L rl3 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_3_3 : rangeOK (cfg0L rl3 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_3_4 : rangeOK (cfg0L rl3 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_3_5 : rangeOK (cfg0L rl3 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_3_6 : rangeOK (cfg0L rl3 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_3_7 : rangeOK (cfg0L rl3 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_3_8 : rangeOK (cfg0L rl3 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_3_9 : rangeOK (cfg0L rl3 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_3_10 : rangeOK (cfg0L rl3 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_3_11 : rangeOK (cfg0L rl3 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_3_12 : rangeOK (cfg0L rl3 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_3_13 : rangeOK (cfg0L rl3 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_3_14 : rangeOK (cfg0L rl3 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_3_15 : rangeOK (cfg0L rl3 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_3_16 : rangeOK (cfg0L rl3 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_3_17 : rangeOK (cfg0L rl3 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_3_18 : rangeOK (cfg0L rl3 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_3_19 : rangeOK (cfg0L rl3 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_3_20 : rangeOK (cfg0L rl3 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_3_21 : rangeOK (cfg0L rl3 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_3_22 : rangeOK (cfg0L rl3 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_3_23 : rangeOK (cfg0L rl3 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_3_24 : rangeOK (cfg0L rl3 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_3_25 : rangeOK (cfg0L rl3 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_3_26 : rangeOK (cfg0L rl3 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_3_27 : rangeOK (cfg0L rl3 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_3_28 : rangeOK (cfg0L rl3 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_3_29 : rangeOK (cfg0L rl3 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_3_30 : rangeOK (cfg0L rl3 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_3_31 : rangeOK (cfg0L rl3 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_3_0 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_3_1 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_3_2 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_3_3 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_3_4 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_3_5 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_3_6 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_3_7 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_3_8 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_3_9 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_3_10 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_3_11 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_3_12 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_3_13 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_3_14 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_3_15 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_3_16 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_3_17 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_3_18 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_3_19 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_3_20 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_3_21 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_3_22 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_3_23 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_3_24 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_3_25 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_3_26 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_3_27 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_3_28 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_3_29 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_3_30 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_3_31 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_3_32 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_3_33 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_3_34 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_3_35 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_3_36 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_3_37 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_3_38 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_3_39 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_3_40 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_3_41 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_3_42 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_3_43 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_3_44 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_3_45 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_3_46 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_3_47 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_3_48 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_3_49 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_3_50 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_3_51 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_3_52 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_3_53 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_3_54 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_3_55 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_3_56 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_3_57 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_3_58 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_3_59 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_3_60 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_3_61 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_3_62 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_3_63 : rangeOK (cfg1L rl3 R1_22 kap_22_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_3_0 : rangeOK (cfg2L rl3 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_3_1 : rangeOK (cfg2L rl3 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_3_2 : rangeOK (cfg2L rl3 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_3_3 : rangeOK (cfg2L rl3 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_3_4 : rangeOK (cfg2L rl3 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_3_5 : rangeOK (cfg2L rl3 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_3_6 : rangeOK (cfg2L rl3 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_3_7 : rangeOK (cfg2L rl3 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_3_8 : rangeOK (cfg2L rl3 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_3_9 : rangeOK (cfg2L rl3 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_3_10 : rangeOK (cfg2L rl3 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_3_11 : rangeOK (cfg2L rl3 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_3_12 : rangeOK (cfg2L rl3 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_3_13 : rangeOK (cfg2L rl3 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_3_14 : rangeOK (cfg2L rl3 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_3_15 : rangeOK (cfg2L rl3 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_3_16 : rangeOK (cfg2L rl3 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_3_17 : rangeOK (cfg2L rl3 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_3_18 : rangeOK (cfg2L rl3 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_3_19 : rangeOK (cfg2L rl3 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_3_20 : rangeOK (cfg2L rl3 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_3_21 : rangeOK (cfg2L rl3 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_3_22 : rangeOK (cfg2L rl3 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_3_23 : rangeOK (cfg2L rl3 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_3_24 : rangeOK (cfg2L rl3 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_3_25 : rangeOK (cfg2L rl3 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_3_26 : rangeOK (cfg2L rl3 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_3_27 : rangeOK (cfg2L rl3 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_3_28 : rangeOK (cfg2L rl3 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_3_29 : rangeOK (cfg2L rl3 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_3_30 : rangeOK (cfg2L rl3 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_3_31 : rangeOK (cfg2L rl3 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S22
