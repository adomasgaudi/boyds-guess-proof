/- T6 (AI-only, unrefereed). Kernel checks for certificate #26 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl26 : RawL := ⟨2, 1, [(1, (99371, 50000)), (2, (99371, 50000)), (3, (201, 25000)), (4, (1129, 25000)), (6, (201, 25000)), (8, (7041, 100000)), (9, (8859, 100000)), (12, (10557, 12500)), (15, (13277, 50000)), (16, (3871, 100000)), (18, (8859, 100000)), (20, (341, 800)), (21, (13487, 100000)), (28, (27529, 100000)), (30, (13277, 50000)), (32, (2519, 100000)), (33, (3543, 100000)), (42, (13487, 100000)), (44, (2179, 100000)), (52, (4571, 100000)), (66, (3543, 100000)), (116, (1, 500))], (-29311, 10000), (90507, 25000), (90507, 25000), (-234719, 50000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_26_0 : rangeOK (cfg0L rl26 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_26_1 : rangeOK (cfg0L rl26 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_26_2 : rangeOK (cfg0L rl26 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_26_3 : rangeOK (cfg0L rl26 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_26_4 : rangeOK (cfg0L rl26 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_26_5 : rangeOK (cfg0L rl26 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_26_6 : rangeOK (cfg0L rl26 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_26_7 : rangeOK (cfg0L rl26 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_26_8 : rangeOK (cfg0L rl26 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_26_9 : rangeOK (cfg0L rl26 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_26_10 : rangeOK (cfg0L rl26 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_26_11 : rangeOK (cfg0L rl26 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_26_12 : rangeOK (cfg0L rl26 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_26_13 : rangeOK (cfg0L rl26 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_26_14 : rangeOK (cfg0L rl26 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_26_15 : rangeOK (cfg0L rl26 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_26_16 : rangeOK (cfg0L rl26 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_26_17 : rangeOK (cfg0L rl26 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_26_18 : rangeOK (cfg0L rl26 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_26_19 : rangeOK (cfg0L rl26 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_26_20 : rangeOK (cfg0L rl26 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_26_21 : rangeOK (cfg0L rl26 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_26_22 : rangeOK (cfg0L rl26 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_26_23 : rangeOK (cfg0L rl26 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_26_24 : rangeOK (cfg0L rl26 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_26_25 : rangeOK (cfg0L rl26 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_26_26 : rangeOK (cfg0L rl26 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_26_27 : rangeOK (cfg0L rl26 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_26_28 : rangeOK (cfg0L rl26 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_26_29 : rangeOK (cfg0L rl26 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_26_30 : rangeOK (cfg0L rl26 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_26_31 : rangeOK (cfg0L rl26 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_26_0 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_26_1 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_26_2 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_26_3 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_26_4 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_26_5 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_26_6 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_26_7 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_26_8 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_26_9 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_26_10 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_26_11 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_26_12 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_26_13 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_26_14 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_26_15 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_26_16 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_26_17 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_26_18 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_26_19 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_26_20 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_26_21 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_26_22 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_26_23 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_26_24 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_26_25 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_26_26 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_26_27 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_26_28 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_26_29 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_26_30 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_26_31 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_26_32 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_26_33 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_26_34 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_26_35 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_26_36 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_26_37 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_26_38 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_26_39 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_26_40 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_26_41 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_26_42 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_26_43 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_26_44 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_26_45 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_26_46 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_26_47 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_26_48 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_26_49 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_26_50 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_26_51 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_26_52 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_26_53 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_26_54 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_26_55 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_26_56 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_26_57 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_26_58 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_26_59 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_26_60 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_26_61 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_26_62 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_26_63 : rangeOK (cfg1L rl26 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_26_0 : rangeOK (cfg2L rl26 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_26_1 : rangeOK (cfg2L rl26 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_26_2 : rangeOK (cfg2L rl26 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_26_3 : rangeOK (cfg2L rl26 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_26_4 : rangeOK (cfg2L rl26 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_26_5 : rangeOK (cfg2L rl26 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_26_6 : rangeOK (cfg2L rl26 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_26_7 : rangeOK (cfg2L rl26 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_26_8 : rangeOK (cfg2L rl26 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_26_9 : rangeOK (cfg2L rl26 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_26_10 : rangeOK (cfg2L rl26 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_26_11 : rangeOK (cfg2L rl26 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_26_12 : rangeOK (cfg2L rl26 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_26_13 : rangeOK (cfg2L rl26 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_26_14 : rangeOK (cfg2L rl26 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_26_15 : rangeOK (cfg2L rl26 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_26_16 : rangeOK (cfg2L rl26 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_26_17 : rangeOK (cfg2L rl26 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_26_18 : rangeOK (cfg2L rl26 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_26_19 : rangeOK (cfg2L rl26 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_26_20 : rangeOK (cfg2L rl26 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_26_21 : rangeOK (cfg2L rl26 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_26_22 : rangeOK (cfg2L rl26 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_26_23 : rangeOK (cfg2L rl26 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_26_24 : rangeOK (cfg2L rl26 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_26_25 : rangeOK (cfg2L rl26 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_26_26 : rangeOK (cfg2L rl26 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_26_27 : rangeOK (cfg2L rl26 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_26_28 : rangeOK (cfg2L rl26 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_26_29 : rangeOK (cfg2L rl26 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_26_30 : rangeOK (cfg2L rl26 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_26_31 : rangeOK (cfg2L rl26 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
