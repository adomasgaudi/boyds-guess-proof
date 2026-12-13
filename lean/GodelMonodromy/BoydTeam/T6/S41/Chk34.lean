/- T6 (AI-only, unrefereed). Kernel checks for certificate #34 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl34 : RawL := ⟨2, 1, [(1, (39091, 20000)), (2, (39091, 20000)), (3, (1233, 25000)), (4, (1261, 20000)), (6, (1233, 25000)), (8, (2379, 25000)), (9, (37, 800)), (12, (23411, 25000)), (15, (27741, 100000)), (16, (1313, 50000)), (18, (37, 800)), (20, (247, 500)), (21, (2711, 20000)), (28, (6247, 20000)), (30, (27741, 100000)), (32, (297, 20000)), (33, (4059, 100000)), (39, (433, 100000)), (42, (2711, 20000)), (44, (7137, 100000)), (52, (1263, 20000)), (66, (4059, 100000)), (78, (433, 100000))], (-42023, 12500), (198773, 50000), (198771, 50000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_34_0 : rangeOK (cfg0L rl34 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_34_1 : rangeOK (cfg0L rl34 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_34_2 : rangeOK (cfg0L rl34 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_34_3 : rangeOK (cfg0L rl34 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_34_4 : rangeOK (cfg0L rl34 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_34_5 : rangeOK (cfg0L rl34 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_34_6 : rangeOK (cfg0L rl34 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_34_7 : rangeOK (cfg0L rl34 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_34_8 : rangeOK (cfg0L rl34 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_34_9 : rangeOK (cfg0L rl34 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_34_10 : rangeOK (cfg0L rl34 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_34_11 : rangeOK (cfg0L rl34 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_34_12 : rangeOK (cfg0L rl34 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_34_13 : rangeOK (cfg0L rl34 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_34_14 : rangeOK (cfg0L rl34 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_34_15 : rangeOK (cfg0L rl34 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_34_16 : rangeOK (cfg0L rl34 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_34_17 : rangeOK (cfg0L rl34 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_34_18 : rangeOK (cfg0L rl34 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_34_19 : rangeOK (cfg0L rl34 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_34_20 : rangeOK (cfg0L rl34 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_34_21 : rangeOK (cfg0L rl34 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_34_22 : rangeOK (cfg0L rl34 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_34_23 : rangeOK (cfg0L rl34 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_34_24 : rangeOK (cfg0L rl34 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_34_25 : rangeOK (cfg0L rl34 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_34_26 : rangeOK (cfg0L rl34 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_34_27 : rangeOK (cfg0L rl34 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_34_28 : rangeOK (cfg0L rl34 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_34_29 : rangeOK (cfg0L rl34 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_34_30 : rangeOK (cfg0L rl34 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_34_31 : rangeOK (cfg0L rl34 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_34_0 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_34_1 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_34_2 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_34_3 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_34_4 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_34_5 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_34_6 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_34_7 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_34_8 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_34_9 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_34_10 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_34_11 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_34_12 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_34_13 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_34_14 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_34_15 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_34_16 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_34_17 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_34_18 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_34_19 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_34_20 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_34_21 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_34_22 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_34_23 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_34_24 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_34_25 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_34_26 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_34_27 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_34_28 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_34_29 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_34_30 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_34_31 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_34_32 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_34_33 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_34_34 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_34_35 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_34_36 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_34_37 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_34_38 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_34_39 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_34_40 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_34_41 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_34_42 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_34_43 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_34_44 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_34_45 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_34_46 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_34_47 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_34_48 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_34_49 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_34_50 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_34_51 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_34_52 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_34_53 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_34_54 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_34_55 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_34_56 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_34_57 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_34_58 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_34_59 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_34_60 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_34_61 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_34_62 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_34_63 : rangeOK (cfg1L rl34 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_34_0 : rangeOK (cfg2L rl34 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_34_1 : rangeOK (cfg2L rl34 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_34_2 : rangeOK (cfg2L rl34 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_34_3 : rangeOK (cfg2L rl34 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_34_4 : rangeOK (cfg2L rl34 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_34_5 : rangeOK (cfg2L rl34 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_34_6 : rangeOK (cfg2L rl34 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_34_7 : rangeOK (cfg2L rl34 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_34_8 : rangeOK (cfg2L rl34 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_34_9 : rangeOK (cfg2L rl34 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_34_10 : rangeOK (cfg2L rl34 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_34_11 : rangeOK (cfg2L rl34 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_34_12 : rangeOK (cfg2L rl34 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_34_13 : rangeOK (cfg2L rl34 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_34_14 : rangeOK (cfg2L rl34 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_34_15 : rangeOK (cfg2L rl34 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_34_16 : rangeOK (cfg2L rl34 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_34_17 : rangeOK (cfg2L rl34 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_34_18 : rangeOK (cfg2L rl34 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_34_19 : rangeOK (cfg2L rl34 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_34_20 : rangeOK (cfg2L rl34 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_34_21 : rangeOK (cfg2L rl34 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_34_22 : rangeOK (cfg2L rl34 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_34_23 : rangeOK (cfg2L rl34 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_34_24 : rangeOK (cfg2L rl34 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_34_25 : rangeOK (cfg2L rl34 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_34_26 : rangeOK (cfg2L rl34 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_34_27 : rangeOK (cfg2L rl34 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_34_28 : rangeOK (cfg2L rl34 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_34_29 : rangeOK (cfg2L rl34 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_34_30 : rangeOK (cfg2L rl34 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_34_31 : rangeOK (cfg2L rl34 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
