/- T6 (AI-only, unrefereed). Kernel checks for certificate #6 of `k2_31_41` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S31

open BoydTeam.T6 BoydTeam.T6.Raw

def rl6 : RawL := ⟨1, -1, [(1, (219, 4000)), (2, (93783, 100000)), (3, (41927, 100000)), (4, (1777, 50000)), (5, (19473, 100000)), (6, (2591, 100000)), (7, (859, 6250)), (8, (363, 50000)), (11, (87, 3125)), (12, (57, 3125)), (13, (783, 20000)), (16, (631, 50000)), (17, (1249, 100000)), (18, (4543, 100000)), (29, (89, 25000)), (30, (1883, 12500)), (42, (3621, 50000)), (50, (63, 100000)), (66, (2817, 100000)), (78, (817, 100000))], (-28487, 20000), (17453, 10000), (5454, 3125), (-136213, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_6_0 : rangeOK (cfg0L rl6 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_6_1 : rangeOK (cfg0L rl6 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_6_2 : rangeOK (cfg0L rl6 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_6_3 : rangeOK (cfg0L rl6 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_6_4 : rangeOK (cfg0L rl6 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_6_5 : rangeOK (cfg0L rl6 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_6_6 : rangeOK (cfg0L rl6 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_6_7 : rangeOK (cfg0L rl6 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_6_8 : rangeOK (cfg0L rl6 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_6_9 : rangeOK (cfg0L rl6 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_6_10 : rangeOK (cfg0L rl6 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_6_11 : rangeOK (cfg0L rl6 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_6_12 : rangeOK (cfg0L rl6 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_6_13 : rangeOK (cfg0L rl6 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_6_14 : rangeOK (cfg0L rl6 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_6_15 : rangeOK (cfg0L rl6 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_6_16 : rangeOK (cfg0L rl6 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_6_17 : rangeOK (cfg0L rl6 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_6_18 : rangeOK (cfg0L rl6 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_6_19 : rangeOK (cfg0L rl6 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_6_20 : rangeOK (cfg0L rl6 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_6_21 : rangeOK (cfg0L rl6 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_6_22 : rangeOK (cfg0L rl6 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_6_23 : rangeOK (cfg0L rl6 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_6_24 : rangeOK (cfg0L rl6 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_6_25 : rangeOK (cfg0L rl6 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_6_26 : rangeOK (cfg0L rl6 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_6_27 : rangeOK (cfg0L rl6 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_6_28 : rangeOK (cfg0L rl6 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_6_29 : rangeOK (cfg0L rl6 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_6_30 : rangeOK (cfg0L rl6 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_6_31 : rangeOK (cfg0L rl6 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_6_0 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_6_1 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_6_2 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_6_3 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_6_4 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_6_5 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_6_6 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_6_7 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_6_8 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_6_9 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_6_10 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_6_11 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_6_12 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_6_13 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_6_14 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_6_15 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_6_16 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_6_17 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_6_18 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_6_19 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_6_20 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_6_21 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_6_22 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_6_23 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_6_24 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_6_25 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_6_26 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_6_27 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_6_28 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_6_29 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_6_30 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_6_31 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_6_32 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_6_33 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_6_34 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_6_35 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_6_36 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_6_37 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_6_38 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_6_39 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_6_40 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_6_41 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_6_42 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_6_43 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_6_44 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_6_45 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_6_46 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_6_47 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_6_48 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_6_49 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_6_50 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_6_51 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_6_52 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_6_53 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_6_54 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_6_55 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_6_56 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_6_57 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_6_58 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_6_59 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_6_60 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_6_61 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_6_62 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_6_63 : rangeOK (cfg1L rl6 R1_31 kap_31_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_6_0 : rangeOK (cfg2L rl6 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_6_1 : rangeOK (cfg2L rl6 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_6_2 : rangeOK (cfg2L rl6 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_6_3 : rangeOK (cfg2L rl6 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_6_4 : rangeOK (cfg2L rl6 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_6_5 : rangeOK (cfg2L rl6 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_6_6 : rangeOK (cfg2L rl6 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_6_7 : rangeOK (cfg2L rl6 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_6_8 : rangeOK (cfg2L rl6 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_6_9 : rangeOK (cfg2L rl6 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_6_10 : rangeOK (cfg2L rl6 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_6_11 : rangeOK (cfg2L rl6 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_6_12 : rangeOK (cfg2L rl6 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_6_13 : rangeOK (cfg2L rl6 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_6_14 : rangeOK (cfg2L rl6 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_6_15 : rangeOK (cfg2L rl6 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_6_16 : rangeOK (cfg2L rl6 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_6_17 : rangeOK (cfg2L rl6 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_6_18 : rangeOK (cfg2L rl6 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_6_19 : rangeOK (cfg2L rl6 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_6_20 : rangeOK (cfg2L rl6 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_6_21 : rangeOK (cfg2L rl6 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_6_22 : rangeOK (cfg2L rl6 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_6_23 : rangeOK (cfg2L rl6 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_6_24 : rangeOK (cfg2L rl6 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_6_25 : rangeOK (cfg2L rl6 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_6_26 : rangeOK (cfg2L rl6 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_6_27 : rangeOK (cfg2L rl6 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_6_28 : rangeOK (cfg2L rl6 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_6_29 : rangeOK (cfg2L rl6 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_6_30 : rangeOK (cfg2L rl6 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_6_31 : rangeOK (cfg2L rl6 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S31
