/- T6 (AI-only, unrefereed). Kernel checks for certificate #28 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl28 : RawL := ⟨2, 1, [(1, (216033, 100000)), (2, (216033, 100000)), (8, (14269, 100000)), (9, (5977, 100000)), (12, (89961, 100000)), (15, (951, 5000)), (16, (7499, 100000)), (18, (5977, 100000)), (20, (939, 2000)), (21, (1031, 12500)), (24, (397, 100000)), (28, (4417, 12500)), (30, (951, 5000)), (32, (13, 10000)), (33, (231, 10000)), (42, (1031, 12500)), (44, (1769, 25000)), (52, (3279, 50000)), (66, (231, 10000))], (-385603, 100000), (27619, 6250), (55237, 12500), (-611927, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_28_0 : rangeOK (cfg0L rl28 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_28_1 : rangeOK (cfg0L rl28 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_28_2 : rangeOK (cfg0L rl28 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_28_3 : rangeOK (cfg0L rl28 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_28_4 : rangeOK (cfg0L rl28 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_28_5 : rangeOK (cfg0L rl28 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_28_6 : rangeOK (cfg0L rl28 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_28_7 : rangeOK (cfg0L rl28 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_28_8 : rangeOK (cfg0L rl28 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_28_9 : rangeOK (cfg0L rl28 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_28_10 : rangeOK (cfg0L rl28 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_28_11 : rangeOK (cfg0L rl28 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_28_12 : rangeOK (cfg0L rl28 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_28_13 : rangeOK (cfg0L rl28 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_28_14 : rangeOK (cfg0L rl28 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_28_15 : rangeOK (cfg0L rl28 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_28_16 : rangeOK (cfg0L rl28 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_28_17 : rangeOK (cfg0L rl28 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_28_18 : rangeOK (cfg0L rl28 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_28_19 : rangeOK (cfg0L rl28 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_28_20 : rangeOK (cfg0L rl28 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_28_21 : rangeOK (cfg0L rl28 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_28_22 : rangeOK (cfg0L rl28 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_28_23 : rangeOK (cfg0L rl28 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_28_24 : rangeOK (cfg0L rl28 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_28_25 : rangeOK (cfg0L rl28 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_28_26 : rangeOK (cfg0L rl28 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_28_27 : rangeOK (cfg0L rl28 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_28_28 : rangeOK (cfg0L rl28 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_28_29 : rangeOK (cfg0L rl28 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_28_30 : rangeOK (cfg0L rl28 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_28_31 : rangeOK (cfg0L rl28 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_28_0 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_28_1 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_28_2 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_28_3 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_28_4 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_28_5 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_28_6 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_28_7 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_28_8 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_28_9 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_28_10 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_28_11 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_28_12 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_28_13 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_28_14 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_28_15 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_28_16 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_28_17 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_28_18 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_28_19 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_28_20 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_28_21 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_28_22 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_28_23 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_28_24 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_28_25 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_28_26 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_28_27 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_28_28 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_28_29 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_28_30 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_28_31 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_28_32 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_28_33 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_28_34 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_28_35 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_28_36 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_28_37 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_28_38 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_28_39 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_28_40 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_28_41 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_28_42 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_28_43 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_28_44 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_28_45 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_28_46 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_28_47 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_28_48 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_28_49 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_28_50 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_28_51 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_28_52 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_28_53 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_28_54 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_28_55 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_28_56 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_28_57 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_28_58 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_28_59 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_28_60 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_28_61 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_28_62 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_28_63 : rangeOK (cfg1L rl28 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_28_0 : rangeOK (cfg2L rl28 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_28_1 : rangeOK (cfg2L rl28 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_28_2 : rangeOK (cfg2L rl28 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_28_3 : rangeOK (cfg2L rl28 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_28_4 : rangeOK (cfg2L rl28 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_28_5 : rangeOK (cfg2L rl28 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_28_6 : rangeOK (cfg2L rl28 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_28_7 : rangeOK (cfg2L rl28 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_28_8 : rangeOK (cfg2L rl28 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_28_9 : rangeOK (cfg2L rl28 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_28_10 : rangeOK (cfg2L rl28 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_28_11 : rangeOK (cfg2L rl28 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_28_12 : rangeOK (cfg2L rl28 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_28_13 : rangeOK (cfg2L rl28 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_28_14 : rangeOK (cfg2L rl28 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_28_15 : rangeOK (cfg2L rl28 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_28_16 : rangeOK (cfg2L rl28 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_28_17 : rangeOK (cfg2L rl28 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_28_18 : rangeOK (cfg2L rl28 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_28_19 : rangeOK (cfg2L rl28 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_28_20 : rangeOK (cfg2L rl28 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_28_21 : rangeOK (cfg2L rl28 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_28_22 : rangeOK (cfg2L rl28 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_28_23 : rangeOK (cfg2L rl28 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_28_24 : rangeOK (cfg2L rl28 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_28_25 : rangeOK (cfg2L rl28 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_28_26 : rangeOK (cfg2L rl28 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_28_27 : rangeOK (cfg2L rl28 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_28_28 : rangeOK (cfg2L rl28 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_28_29 : rangeOK (cfg2L rl28 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_28_30 : rangeOK (cfg2L rl28 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_28_31 : rangeOK (cfg2L rl28 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
