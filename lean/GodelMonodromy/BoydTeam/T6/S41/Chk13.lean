/- T6 (AI-only, unrefereed). Kernel checks for certificate #13 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl13 : RawL := ⟨1, -1, [(1, (4099, 100000)), (2, (9209, 10000)), (3, (21571, 50000)), (4, (5179, 100000)), (5, (2543, 10000)), (6, (2209, 50000)), (7, (8289, 50000)), (8, (311, 50000)), (10, (1399, 100000)), (11, (6939, 100000)), (12, (783, 50000)), (13, (2717, 50000)), (17, (833, 50000)), (18, (1259, 100000)), (30, (15151, 100000)), (42, (3769, 50000)), (50, (101, 25000)), (66, (3341, 100000)), (78, (1167, 100000))], (-184897, 100000), (41607, 20000), (41607, 20000), (-176277, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_13_0 : rangeOK (cfg0L rl13 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_13_1 : rangeOK (cfg0L rl13 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_13_2 : rangeOK (cfg0L rl13 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_13_3 : rangeOK (cfg0L rl13 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_13_4 : rangeOK (cfg0L rl13 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_13_5 : rangeOK (cfg0L rl13 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_13_6 : rangeOK (cfg0L rl13 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_13_7 : rangeOK (cfg0L rl13 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_13_8 : rangeOK (cfg0L rl13 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_13_9 : rangeOK (cfg0L rl13 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_13_10 : rangeOK (cfg0L rl13 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_13_11 : rangeOK (cfg0L rl13 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_13_12 : rangeOK (cfg0L rl13 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_13_13 : rangeOK (cfg0L rl13 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_13_14 : rangeOK (cfg0L rl13 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_13_15 : rangeOK (cfg0L rl13 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_13_16 : rangeOK (cfg0L rl13 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_13_17 : rangeOK (cfg0L rl13 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_13_18 : rangeOK (cfg0L rl13 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_13_19 : rangeOK (cfg0L rl13 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_13_20 : rangeOK (cfg0L rl13 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_13_21 : rangeOK (cfg0L rl13 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_13_22 : rangeOK (cfg0L rl13 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_13_23 : rangeOK (cfg0L rl13 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_13_24 : rangeOK (cfg0L rl13 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_13_25 : rangeOK (cfg0L rl13 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_13_26 : rangeOK (cfg0L rl13 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_13_27 : rangeOK (cfg0L rl13 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_13_28 : rangeOK (cfg0L rl13 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_13_29 : rangeOK (cfg0L rl13 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_13_30 : rangeOK (cfg0L rl13 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_13_31 : rangeOK (cfg0L rl13 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_13_0 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_13_1 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_13_2 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_13_3 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_13_4 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_13_5 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_13_6 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_13_7 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_13_8 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_13_9 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_13_10 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_13_11 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_13_12 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_13_13 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_13_14 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_13_15 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_13_16 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_13_17 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_13_18 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_13_19 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_13_20 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_13_21 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_13_22 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_13_23 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_13_24 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_13_25 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_13_26 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_13_27 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_13_28 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_13_29 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_13_30 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_13_31 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_13_32 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_13_33 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_13_34 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_13_35 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_13_36 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_13_37 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_13_38 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_13_39 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_13_40 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_13_41 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_13_42 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_13_43 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_13_44 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_13_45 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_13_46 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_13_47 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_13_48 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_13_49 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_13_50 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_13_51 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_13_52 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_13_53 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_13_54 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_13_55 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_13_56 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_13_57 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_13_58 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_13_59 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_13_60 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_13_61 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_13_62 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_13_63 : rangeOK (cfg1L rl13 R1_41 kap_41_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_13_0 : rangeOK (cfg2L rl13 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_13_1 : rangeOK (cfg2L rl13 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_13_2 : rangeOK (cfg2L rl13 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_13_3 : rangeOK (cfg2L rl13 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_13_4 : rangeOK (cfg2L rl13 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_13_5 : rangeOK (cfg2L rl13 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_13_6 : rangeOK (cfg2L rl13 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_13_7 : rangeOK (cfg2L rl13 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_13_8 : rangeOK (cfg2L rl13 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_13_9 : rangeOK (cfg2L rl13 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_13_10 : rangeOK (cfg2L rl13 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_13_11 : rangeOK (cfg2L rl13 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_13_12 : rangeOK (cfg2L rl13 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_13_13 : rangeOK (cfg2L rl13 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_13_14 : rangeOK (cfg2L rl13 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_13_15 : rangeOK (cfg2L rl13 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_13_16 : rangeOK (cfg2L rl13 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_13_17 : rangeOK (cfg2L rl13 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_13_18 : rangeOK (cfg2L rl13 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_13_19 : rangeOK (cfg2L rl13 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_13_20 : rangeOK (cfg2L rl13 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_13_21 : rangeOK (cfg2L rl13 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_13_22 : rangeOK (cfg2L rl13 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_13_23 : rangeOK (cfg2L rl13 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_13_24 : rangeOK (cfg2L rl13 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_13_25 : rangeOK (cfg2L rl13 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_13_26 : rangeOK (cfg2L rl13 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_13_27 : rangeOK (cfg2L rl13 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_13_28 : rangeOK (cfg2L rl13 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_13_29 : rangeOK (cfg2L rl13 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_13_30 : rangeOK (cfg2L rl13 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_13_31 : rangeOK (cfg2L rl13 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
