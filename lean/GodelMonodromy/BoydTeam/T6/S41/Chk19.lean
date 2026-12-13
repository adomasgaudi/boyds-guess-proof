/- T6 (AI-only, unrefereed). Kernel checks for certificate #19 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl19 : RawL := ⟨1, -1, [(1, (1537, 25000)), (2, (10951, 12500)), (3, (8341, 25000)), (4, (407, 20000)), (5, (6039, 50000)), (7, (9269, 100000)), (8, (919, 50000)), (10, (2489, 100000)), (11, (2521, 100000)), (12, (343, 5000)), (13, (479, 12500)), (14, (161, 12500)), (15, (27, 25000)), (17, (1207, 100000)), (18, (207, 4000)), (20, (1403, 100000)), (24, (31, 100000)), (30, (2983, 20000)), (31, (9, 12500)), (42, (7719, 100000)), (52, (1, 25000)), (66, (4141, 100000)), (70, (481, 100000)), (78, (1279, 100000))], (-93839, 100000), (33599, 25000), (33599, 25000), (-100371, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_19_0 : rangeOK (cfg0L rl19 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_19_1 : rangeOK (cfg0L rl19 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_19_2 : rangeOK (cfg0L rl19 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_19_3 : rangeOK (cfg0L rl19 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_19_4 : rangeOK (cfg0L rl19 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_19_5 : rangeOK (cfg0L rl19 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_19_6 : rangeOK (cfg0L rl19 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_19_7 : rangeOK (cfg0L rl19 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_19_8 : rangeOK (cfg0L rl19 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_19_9 : rangeOK (cfg0L rl19 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_19_10 : rangeOK (cfg0L rl19 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_19_11 : rangeOK (cfg0L rl19 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_19_12 : rangeOK (cfg0L rl19 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_19_13 : rangeOK (cfg0L rl19 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_19_14 : rangeOK (cfg0L rl19 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_19_15 : rangeOK (cfg0L rl19 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_19_16 : rangeOK (cfg0L rl19 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_19_17 : rangeOK (cfg0L rl19 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_19_18 : rangeOK (cfg0L rl19 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_19_19 : rangeOK (cfg0L rl19 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_19_20 : rangeOK (cfg0L rl19 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_19_21 : rangeOK (cfg0L rl19 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_19_22 : rangeOK (cfg0L rl19 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_19_23 : rangeOK (cfg0L rl19 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_19_24 : rangeOK (cfg0L rl19 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_19_25 : rangeOK (cfg0L rl19 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_19_26 : rangeOK (cfg0L rl19 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_19_27 : rangeOK (cfg0L rl19 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_19_28 : rangeOK (cfg0L rl19 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_19_29 : rangeOK (cfg0L rl19 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_19_30 : rangeOK (cfg0L rl19 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_19_31 : rangeOK (cfg0L rl19 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_19_0 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_19_1 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_19_2 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_19_3 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_19_4 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_19_5 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_19_6 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_19_7 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_19_8 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_19_9 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_19_10 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_19_11 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_19_12 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_19_13 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_19_14 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_19_15 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_19_16 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_19_17 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_19_18 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_19_19 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_19_20 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_19_21 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_19_22 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_19_23 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_19_24 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_19_25 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_19_26 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_19_27 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_19_28 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_19_29 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_19_30 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_19_31 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_19_32 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_19_33 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_19_34 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_19_35 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_19_36 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_19_37 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_19_38 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_19_39 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_19_40 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_19_41 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_19_42 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_19_43 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_19_44 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_19_45 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_19_46 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_19_47 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_19_48 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_19_49 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_19_50 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_19_51 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_19_52 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_19_53 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_19_54 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_19_55 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_19_56 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_19_57 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_19_58 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_19_59 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_19_60 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_19_61 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_19_62 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_19_63 : rangeOK (cfg1L rl19 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_19_0 : rangeOK (cfg2L rl19 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_19_1 : rangeOK (cfg2L rl19 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_19_2 : rangeOK (cfg2L rl19 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_19_3 : rangeOK (cfg2L rl19 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_19_4 : rangeOK (cfg2L rl19 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_19_5 : rangeOK (cfg2L rl19 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_19_6 : rangeOK (cfg2L rl19 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_19_7 : rangeOK (cfg2L rl19 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_19_8 : rangeOK (cfg2L rl19 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_19_9 : rangeOK (cfg2L rl19 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_19_10 : rangeOK (cfg2L rl19 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_19_11 : rangeOK (cfg2L rl19 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_19_12 : rangeOK (cfg2L rl19 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_19_13 : rangeOK (cfg2L rl19 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_19_14 : rangeOK (cfg2L rl19 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_19_15 : rangeOK (cfg2L rl19 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_19_16 : rangeOK (cfg2L rl19 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_19_17 : rangeOK (cfg2L rl19 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_19_18 : rangeOK (cfg2L rl19 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_19_19 : rangeOK (cfg2L rl19 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_19_20 : rangeOK (cfg2L rl19 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_19_21 : rangeOK (cfg2L rl19 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_19_22 : rangeOK (cfg2L rl19 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_19_23 : rangeOK (cfg2L rl19 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_19_24 : rangeOK (cfg2L rl19 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_19_25 : rangeOK (cfg2L rl19 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_19_26 : rangeOK (cfg2L rl19 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_19_27 : rangeOK (cfg2L rl19 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_19_28 : rangeOK (cfg2L rl19 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_19_29 : rangeOK (cfg2L rl19 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_19_30 : rangeOK (cfg2L rl19 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_19_31 : rangeOK (cfg2L rl19 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
