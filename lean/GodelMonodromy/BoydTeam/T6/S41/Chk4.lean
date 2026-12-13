/- T6 (AI-only, unrefereed). Kernel checks for certificate #4 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl4 : RawL := ⟨1, 1, [(1, (92471, 100000)), (2, (1319, 100000)), (3, (797, 20000)), (4, (5419, 100000)), (5, (353, 25000)), (6, (42421, 100000)), (8, (97, 12500)), (9, (247, 12500)), (10, (12439, 50000)), (12, (851, 50000)), (14, (3293, 20000)), (15, (15253, 100000)), (16, (377, 100000)), (18, (107, 50000)), (21, (1711, 25000)), (22, (6863, 100000)), (25, (133, 100000)), (26, (5563, 100000)), (33, (1557, 50000)), (34, (1727, 100000)), (39, (847, 100000))], (-2439, 1250), (217481, 100000), (217481, 100000), (-24247, 12500)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_4_0 : rangeOK (cfg0L rl4 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_4_1 : rangeOK (cfg0L rl4 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_4_2 : rangeOK (cfg0L rl4 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_4_3 : rangeOK (cfg0L rl4 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_4_4 : rangeOK (cfg0L rl4 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_4_5 : rangeOK (cfg0L rl4 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_4_6 : rangeOK (cfg0L rl4 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_4_7 : rangeOK (cfg0L rl4 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_4_8 : rangeOK (cfg0L rl4 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_4_9 : rangeOK (cfg0L rl4 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_4_10 : rangeOK (cfg0L rl4 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_4_11 : rangeOK (cfg0L rl4 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_4_12 : rangeOK (cfg0L rl4 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_4_13 : rangeOK (cfg0L rl4 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_4_14 : rangeOK (cfg0L rl4 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_4_15 : rangeOK (cfg0L rl4 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_4_16 : rangeOK (cfg0L rl4 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_4_17 : rangeOK (cfg0L rl4 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_4_18 : rangeOK (cfg0L rl4 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_4_19 : rangeOK (cfg0L rl4 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_4_20 : rangeOK (cfg0L rl4 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_4_21 : rangeOK (cfg0L rl4 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_4_22 : rangeOK (cfg0L rl4 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_4_23 : rangeOK (cfg0L rl4 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_4_24 : rangeOK (cfg0L rl4 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_4_25 : rangeOK (cfg0L rl4 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_4_26 : rangeOK (cfg0L rl4 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_4_27 : rangeOK (cfg0L rl4 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_4_28 : rangeOK (cfg0L rl4 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_4_29 : rangeOK (cfg0L rl4 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_4_30 : rangeOK (cfg0L rl4 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_4_31 : rangeOK (cfg0L rl4 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_4_0 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_4_1 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_4_2 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_4_3 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_4_4 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_4_5 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_4_6 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_4_7 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_4_8 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_4_9 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_4_10 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_4_11 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_4_12 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_4_13 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_4_14 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_4_15 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_4_16 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_4_17 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_4_18 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_4_19 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_4_20 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_4_21 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_4_22 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_4_23 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_4_24 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_4_25 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_4_26 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_4_27 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_4_28 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_4_29 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_4_30 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_4_31 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_4_32 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_4_33 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_4_34 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_4_35 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_4_36 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_4_37 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_4_38 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_4_39 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_4_40 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_4_41 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_4_42 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_4_43 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_4_44 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_4_45 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_4_46 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_4_47 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_4_48 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_4_49 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_4_50 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_4_51 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_4_52 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_4_53 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_4_54 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_4_55 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_4_56 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_4_57 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_4_58 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_4_59 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_4_60 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_4_61 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_4_62 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_4_63 : rangeOK (cfg1L rl4 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_4_0 : rangeOK (cfg2L rl4 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_4_1 : rangeOK (cfg2L rl4 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_4_2 : rangeOK (cfg2L rl4 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_4_3 : rangeOK (cfg2L rl4 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_4_4 : rangeOK (cfg2L rl4 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_4_5 : rangeOK (cfg2L rl4 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_4_6 : rangeOK (cfg2L rl4 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_4_7 : rangeOK (cfg2L rl4 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_4_8 : rangeOK (cfg2L rl4 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_4_9 : rangeOK (cfg2L rl4 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_4_10 : rangeOK (cfg2L rl4 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_4_11 : rangeOK (cfg2L rl4 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_4_12 : rangeOK (cfg2L rl4 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_4_13 : rangeOK (cfg2L rl4 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_4_14 : rangeOK (cfg2L rl4 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_4_15 : rangeOK (cfg2L rl4 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_4_16 : rangeOK (cfg2L rl4 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_4_17 : rangeOK (cfg2L rl4 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_4_18 : rangeOK (cfg2L rl4 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_4_19 : rangeOK (cfg2L rl4 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_4_20 : rangeOK (cfg2L rl4 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_4_21 : rangeOK (cfg2L rl4 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_4_22 : rangeOK (cfg2L rl4 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_4_23 : rangeOK (cfg2L rl4 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_4_24 : rangeOK (cfg2L rl4 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_4_25 : rangeOK (cfg2L rl4 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_4_26 : rangeOK (cfg2L rl4 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_4_27 : rangeOK (cfg2L rl4 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_4_28 : rangeOK (cfg2L rl4 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_4_29 : rangeOK (cfg2L rl4 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_4_30 : rangeOK (cfg2L rl4 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_4_31 : rangeOK (cfg2L rl4 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
