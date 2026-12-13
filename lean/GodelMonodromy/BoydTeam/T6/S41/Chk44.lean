/- T6 (AI-only, unrefereed). Kernel checks for certificate #44 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl44 : RawL := ⟨2, -1, [(3, (89863, 100000)), (4, (43623, 20000)), (5, (45367, 100000)), (6, (89863, 100000)), (7, (6957, 20000)), (8, (15083, 100000)), (9, (127, 25000)), (10, (45367, 100000)), (11, (157, 2000)), (13, (1513, 25000)), (14, (6957, 20000)), (16, (181, 2000)), (18, (127, 25000)), (22, (157, 2000)), (24, (1, 1000)), (26, (1513, 25000)), (36, (7523, 100000)), (60, (19663, 100000)), (84, (4669, 50000))], (-385849, 100000), (221141, 50000), (442277, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_44_0 : rangeOK (cfg0L rl44 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_44_1 : rangeOK (cfg0L rl44 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_44_2 : rangeOK (cfg0L rl44 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_44_3 : rangeOK (cfg0L rl44 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_44_4 : rangeOK (cfg0L rl44 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_44_5 : rangeOK (cfg0L rl44 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_44_6 : rangeOK (cfg0L rl44 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_44_7 : rangeOK (cfg0L rl44 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_44_8 : rangeOK (cfg0L rl44 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_44_9 : rangeOK (cfg0L rl44 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_44_10 : rangeOK (cfg0L rl44 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_44_11 : rangeOK (cfg0L rl44 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_44_12 : rangeOK (cfg0L rl44 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_44_13 : rangeOK (cfg0L rl44 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_44_14 : rangeOK (cfg0L rl44 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_44_15 : rangeOK (cfg0L rl44 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_44_16 : rangeOK (cfg0L rl44 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_44_17 : rangeOK (cfg0L rl44 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_44_18 : rangeOK (cfg0L rl44 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_44_19 : rangeOK (cfg0L rl44 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_44_20 : rangeOK (cfg0L rl44 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_44_21 : rangeOK (cfg0L rl44 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_44_22 : rangeOK (cfg0L rl44 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_44_23 : rangeOK (cfg0L rl44 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_44_24 : rangeOK (cfg0L rl44 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_44_25 : rangeOK (cfg0L rl44 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_44_26 : rangeOK (cfg0L rl44 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_44_27 : rangeOK (cfg0L rl44 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_44_28 : rangeOK (cfg0L rl44 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_44_29 : rangeOK (cfg0L rl44 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_44_30 : rangeOK (cfg0L rl44 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_44_31 : rangeOK (cfg0L rl44 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_44_0 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_44_1 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_44_2 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_44_3 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_44_4 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_44_5 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_44_6 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_44_7 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_44_8 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_44_9 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_44_10 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_44_11 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_44_12 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_44_13 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_44_14 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_44_15 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_44_16 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_44_17 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_44_18 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_44_19 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_44_20 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_44_21 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_44_22 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_44_23 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_44_24 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_44_25 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_44_26 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_44_27 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_44_28 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_44_29 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_44_30 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_44_31 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_44_32 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_44_33 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_44_34 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_44_35 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_44_36 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_44_37 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_44_38 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_44_39 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_44_40 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_44_41 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_44_42 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_44_43 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_44_44 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_44_45 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_44_46 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_44_47 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_44_48 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_44_49 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_44_50 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_44_51 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_44_52 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_44_53 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_44_54 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_44_55 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_44_56 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_44_57 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_44_58 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_44_59 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_44_60 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_44_61 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_44_62 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_44_63 : rangeOK (cfg1L rl44 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_44_0 : rangeOK (cfg2L rl44 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_44_1 : rangeOK (cfg2L rl44 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_44_2 : rangeOK (cfg2L rl44 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_44_3 : rangeOK (cfg2L rl44 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_44_4 : rangeOK (cfg2L rl44 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_44_5 : rangeOK (cfg2L rl44 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_44_6 : rangeOK (cfg2L rl44 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_44_7 : rangeOK (cfg2L rl44 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_44_8 : rangeOK (cfg2L rl44 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_44_9 : rangeOK (cfg2L rl44 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_44_10 : rangeOK (cfg2L rl44 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_44_11 : rangeOK (cfg2L rl44 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_44_12 : rangeOK (cfg2L rl44 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_44_13 : rangeOK (cfg2L rl44 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_44_14 : rangeOK (cfg2L rl44 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_44_15 : rangeOK (cfg2L rl44 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_44_16 : rangeOK (cfg2L rl44 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_44_17 : rangeOK (cfg2L rl44 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_44_18 : rangeOK (cfg2L rl44 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_44_19 : rangeOK (cfg2L rl44 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_44_20 : rangeOK (cfg2L rl44 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_44_21 : rangeOK (cfg2L rl44 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_44_22 : rangeOK (cfg2L rl44 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_44_23 : rangeOK (cfg2L rl44 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_44_24 : rangeOK (cfg2L rl44 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_44_25 : rangeOK (cfg2L rl44 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_44_26 : rangeOK (cfg2L rl44 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_44_27 : rangeOK (cfg2L rl44 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_44_28 : rangeOK (cfg2L rl44 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_44_29 : rangeOK (cfg2L rl44 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_44_30 : rangeOK (cfg2L rl44 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_44_31 : rangeOK (cfg2L rl44 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
