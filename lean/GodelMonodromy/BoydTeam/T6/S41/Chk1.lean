/- T6 (AI-only, unrefereed). Kernel checks for certificate #1 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl1 : RawL := ⟨1, 1, [(1, (91817, 100000)), (2, (3811, 100000)), (3, (17, 400)), (4, (2533, 50000)), (5, (1393, 100000)), (6, (43131, 100000)), (8, (609, 100000)), (9, (1319, 100000)), (10, (25551, 100000)), (12, (291, 20000)), (14, (3347, 20000)), (15, (3739, 25000)), (21, (236, 3125)), (22, (817, 12500)), (25, (19, 5000)), (26, (2699, 50000)), (33, (3373, 100000)), (34, (1659, 100000)), (39, (109, 10000)), (55, (51, 25000)), (57, (39, 100000))], (-92457, 50000), (41609, 20000), (52011, 25000), (-176211, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_1_0 : rangeOK (cfg0L rl1 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_1_1 : rangeOK (cfg0L rl1 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_1_2 : rangeOK (cfg0L rl1 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_1_3 : rangeOK (cfg0L rl1 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_1_4 : rangeOK (cfg0L rl1 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_1_5 : rangeOK (cfg0L rl1 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_1_6 : rangeOK (cfg0L rl1 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_1_7 : rangeOK (cfg0L rl1 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_1_8 : rangeOK (cfg0L rl1 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_1_9 : rangeOK (cfg0L rl1 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_1_10 : rangeOK (cfg0L rl1 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_1_11 : rangeOK (cfg0L rl1 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_1_12 : rangeOK (cfg0L rl1 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_1_13 : rangeOK (cfg0L rl1 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_1_14 : rangeOK (cfg0L rl1 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_1_15 : rangeOK (cfg0L rl1 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_1_16 : rangeOK (cfg0L rl1 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_1_17 : rangeOK (cfg0L rl1 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_1_18 : rangeOK (cfg0L rl1 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_1_19 : rangeOK (cfg0L rl1 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_1_20 : rangeOK (cfg0L rl1 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_1_21 : rangeOK (cfg0L rl1 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_1_22 : rangeOK (cfg0L rl1 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_1_23 : rangeOK (cfg0L rl1 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_1_24 : rangeOK (cfg0L rl1 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_1_25 : rangeOK (cfg0L rl1 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_1_26 : rangeOK (cfg0L rl1 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_1_27 : rangeOK (cfg0L rl1 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_1_28 : rangeOK (cfg0L rl1 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_1_29 : rangeOK (cfg0L rl1 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_1_30 : rangeOK (cfg0L rl1 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_1_31 : rangeOK (cfg0L rl1 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_1_0 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_1_1 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_1_2 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_1_3 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_1_4 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_1_5 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_1_6 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_1_7 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_1_8 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_1_9 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_1_10 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_1_11 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_1_12 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_1_13 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_1_14 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_1_15 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_1_16 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_1_17 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_1_18 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_1_19 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_1_20 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_1_21 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_1_22 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_1_23 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_1_24 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_1_25 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_1_26 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_1_27 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_1_28 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_1_29 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_1_30 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_1_31 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_1_32 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_1_33 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_1_34 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_1_35 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_1_36 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_1_37 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_1_38 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_1_39 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_1_40 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_1_41 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_1_42 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_1_43 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_1_44 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_1_45 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_1_46 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_1_47 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_1_48 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_1_49 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_1_50 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_1_51 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_1_52 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_1_53 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_1_54 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_1_55 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_1_56 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_1_57 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_1_58 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_1_59 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_1_60 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_1_61 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_1_62 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_1_63 : rangeOK (cfg1L rl1 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_1_0 : rangeOK (cfg2L rl1 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_1_1 : rangeOK (cfg2L rl1 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_1_2 : rangeOK (cfg2L rl1 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_1_3 : rangeOK (cfg2L rl1 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_1_4 : rangeOK (cfg2L rl1 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_1_5 : rangeOK (cfg2L rl1 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_1_6 : rangeOK (cfg2L rl1 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_1_7 : rangeOK (cfg2L rl1 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_1_8 : rangeOK (cfg2L rl1 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_1_9 : rangeOK (cfg2L rl1 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_1_10 : rangeOK (cfg2L rl1 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_1_11 : rangeOK (cfg2L rl1 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_1_12 : rangeOK (cfg2L rl1 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_1_13 : rangeOK (cfg2L rl1 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_1_14 : rangeOK (cfg2L rl1 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_1_15 : rangeOK (cfg2L rl1 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_1_16 : rangeOK (cfg2L rl1 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_1_17 : rangeOK (cfg2L rl1 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_1_18 : rangeOK (cfg2L rl1 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_1_19 : rangeOK (cfg2L rl1 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_1_20 : rangeOK (cfg2L rl1 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_1_21 : rangeOK (cfg2L rl1 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_1_22 : rangeOK (cfg2L rl1 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_1_23 : rangeOK (cfg2L rl1 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_1_24 : rangeOK (cfg2L rl1 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_1_25 : rangeOK (cfg2L rl1 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_1_26 : rangeOK (cfg2L rl1 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_1_27 : rangeOK (cfg2L rl1 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_1_28 : rangeOK (cfg2L rl1 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_1_29 : rangeOK (cfg2L rl1 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_1_30 : rangeOK (cfg2L rl1 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_1_31 : rangeOK (cfg2L rl1 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
