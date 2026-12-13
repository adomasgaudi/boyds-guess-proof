/- T6 (AI-only, unrefereed). Kernel checks for certificate #16 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl16 : RawL := ⟨1, -1, [(1, (1319, 100000)), (2, (92471, 100000)), (3, (42421, 100000)), (4, (5419, 100000)), (5, (12439, 50000)), (6, (797, 20000)), (7, (3293, 20000)), (8, (97, 12500)), (9, (107, 50000)), (10, (353, 25000)), (11, (6863, 100000)), (12, (851, 50000)), (13, (5563, 100000)), (16, (377, 100000)), (17, (1727, 100000)), (18, (247, 12500)), (30, (15253, 100000)), (42, (1711, 25000)), (50, (133, 100000)), (66, (1557, 50000)), (78, (847, 100000))], (-2439, 1250), (217481, 100000), (217481, 100000), (-24247, 12500)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_16_0 : rangeOK (cfg0L rl16 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_16_1 : rangeOK (cfg0L rl16 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_16_2 : rangeOK (cfg0L rl16 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_16_3 : rangeOK (cfg0L rl16 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_16_4 : rangeOK (cfg0L rl16 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_16_5 : rangeOK (cfg0L rl16 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_16_6 : rangeOK (cfg0L rl16 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_16_7 : rangeOK (cfg0L rl16 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_16_8 : rangeOK (cfg0L rl16 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_16_9 : rangeOK (cfg0L rl16 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_16_10 : rangeOK (cfg0L rl16 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_16_11 : rangeOK (cfg0L rl16 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_16_12 : rangeOK (cfg0L rl16 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_16_13 : rangeOK (cfg0L rl16 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_16_14 : rangeOK (cfg0L rl16 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_16_15 : rangeOK (cfg0L rl16 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_16_16 : rangeOK (cfg0L rl16 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_16_17 : rangeOK (cfg0L rl16 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_16_18 : rangeOK (cfg0L rl16 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_16_19 : rangeOK (cfg0L rl16 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_16_20 : rangeOK (cfg0L rl16 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_16_21 : rangeOK (cfg0L rl16 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_16_22 : rangeOK (cfg0L rl16 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_16_23 : rangeOK (cfg0L rl16 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_16_24 : rangeOK (cfg0L rl16 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_16_25 : rangeOK (cfg0L rl16 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_16_26 : rangeOK (cfg0L rl16 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_16_27 : rangeOK (cfg0L rl16 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_16_28 : rangeOK (cfg0L rl16 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_16_29 : rangeOK (cfg0L rl16 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_16_30 : rangeOK (cfg0L rl16 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_16_31 : rangeOK (cfg0L rl16 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_16_0 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_16_1 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_16_2 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_16_3 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_16_4 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_16_5 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_16_6 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_16_7 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_16_8 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_16_9 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_16_10 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_16_11 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_16_12 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_16_13 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_16_14 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_16_15 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_16_16 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_16_17 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_16_18 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_16_19 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_16_20 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_16_21 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_16_22 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_16_23 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_16_24 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_16_25 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_16_26 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_16_27 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_16_28 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_16_29 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_16_30 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_16_31 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_16_32 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_16_33 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_16_34 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_16_35 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_16_36 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_16_37 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_16_38 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_16_39 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_16_40 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_16_41 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_16_42 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_16_43 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_16_44 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_16_45 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_16_46 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_16_47 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_16_48 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_16_49 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_16_50 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_16_51 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_16_52 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_16_53 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_16_54 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_16_55 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_16_56 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_16_57 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_16_58 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_16_59 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_16_60 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_16_61 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_16_62 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_16_63 : rangeOK (cfg1L rl16 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_16_0 : rangeOK (cfg2L rl16 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_16_1 : rangeOK (cfg2L rl16 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_16_2 : rangeOK (cfg2L rl16 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_16_3 : rangeOK (cfg2L rl16 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_16_4 : rangeOK (cfg2L rl16 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_16_5 : rangeOK (cfg2L rl16 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_16_6 : rangeOK (cfg2L rl16 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_16_7 : rangeOK (cfg2L rl16 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_16_8 : rangeOK (cfg2L rl16 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_16_9 : rangeOK (cfg2L rl16 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_16_10 : rangeOK (cfg2L rl16 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_16_11 : rangeOK (cfg2L rl16 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_16_12 : rangeOK (cfg2L rl16 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_16_13 : rangeOK (cfg2L rl16 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_16_14 : rangeOK (cfg2L rl16 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_16_15 : rangeOK (cfg2L rl16 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_16_16 : rangeOK (cfg2L rl16 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_16_17 : rangeOK (cfg2L rl16 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_16_18 : rangeOK (cfg2L rl16 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_16_19 : rangeOK (cfg2L rl16 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_16_20 : rangeOK (cfg2L rl16 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_16_21 : rangeOK (cfg2L rl16 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_16_22 : rangeOK (cfg2L rl16 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_16_23 : rangeOK (cfg2L rl16 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_16_24 : rangeOK (cfg2L rl16 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_16_25 : rangeOK (cfg2L rl16 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_16_26 : rangeOK (cfg2L rl16 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_16_27 : rangeOK (cfg2L rl16 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_16_28 : rangeOK (cfg2L rl16 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_16_29 : rangeOK (cfg2L rl16 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_16_30 : rangeOK (cfg2L rl16 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_16_31 : rangeOK (cfg2L rl16 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
