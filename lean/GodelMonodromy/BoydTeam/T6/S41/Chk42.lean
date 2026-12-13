/- T6 (AI-only, unrefereed). Kernel checks for certificate #42 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl42 : RawL := ⟨2, -1, [(1, (63, 1000)), (2, (63, 1000)), (3, (3791, 4000)), (4, (201541, 100000)), (5, (43607, 100000)), (6, (3791, 4000)), (7, (7609, 25000)), (8, (314, 3125)), (10, (43607, 100000)), (11, (9773, 100000)), (12, (5271, 100000)), (13, (4949, 100000)), (14, (7609, 25000)), (16, (3469, 100000)), (22, (9773, 100000)), (26, (4949, 100000)), (32, (69, 50000)), (36, (4273, 50000)), (60, (30267, 100000)), (84, (13757, 100000))], (-13349, 4000), (395767, 100000), (197881, 50000), (-523793, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_42_0 : rangeOK (cfg0L rl42 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_42_1 : rangeOK (cfg0L rl42 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_42_2 : rangeOK (cfg0L rl42 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_42_3 : rangeOK (cfg0L rl42 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_42_4 : rangeOK (cfg0L rl42 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_42_5 : rangeOK (cfg0L rl42 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_42_6 : rangeOK (cfg0L rl42 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_42_7 : rangeOK (cfg0L rl42 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_42_8 : rangeOK (cfg0L rl42 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_42_9 : rangeOK (cfg0L rl42 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_42_10 : rangeOK (cfg0L rl42 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_42_11 : rangeOK (cfg0L rl42 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_42_12 : rangeOK (cfg0L rl42 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_42_13 : rangeOK (cfg0L rl42 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_42_14 : rangeOK (cfg0L rl42 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_42_15 : rangeOK (cfg0L rl42 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_42_16 : rangeOK (cfg0L rl42 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_42_17 : rangeOK (cfg0L rl42 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_42_18 : rangeOK (cfg0L rl42 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_42_19 : rangeOK (cfg0L rl42 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_42_20 : rangeOK (cfg0L rl42 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_42_21 : rangeOK (cfg0L rl42 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_42_22 : rangeOK (cfg0L rl42 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_42_23 : rangeOK (cfg0L rl42 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_42_24 : rangeOK (cfg0L rl42 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_42_25 : rangeOK (cfg0L rl42 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_42_26 : rangeOK (cfg0L rl42 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_42_27 : rangeOK (cfg0L rl42 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_42_28 : rangeOK (cfg0L rl42 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_42_29 : rangeOK (cfg0L rl42 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_42_30 : rangeOK (cfg0L rl42 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_42_31 : rangeOK (cfg0L rl42 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_42_0 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_42_1 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_42_2 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_42_3 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_42_4 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_42_5 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_42_6 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_42_7 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_42_8 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_42_9 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_42_10 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_42_11 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_42_12 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_42_13 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_42_14 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_42_15 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_42_16 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_42_17 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_42_18 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_42_19 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_42_20 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_42_21 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_42_22 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_42_23 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_42_24 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_42_25 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_42_26 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_42_27 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_42_28 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_42_29 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_42_30 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_42_31 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_42_32 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_42_33 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_42_34 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_42_35 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_42_36 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_42_37 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_42_38 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_42_39 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_42_40 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_42_41 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_42_42 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_42_43 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_42_44 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_42_45 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_42_46 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_42_47 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_42_48 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_42_49 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_42_50 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_42_51 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_42_52 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_42_53 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_42_54 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_42_55 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_42_56 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_42_57 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_42_58 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_42_59 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_42_60 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_42_61 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_42_62 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_42_63 : rangeOK (cfg1L rl42 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_42_0 : rangeOK (cfg2L rl42 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_42_1 : rangeOK (cfg2L rl42 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_42_2 : rangeOK (cfg2L rl42 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_42_3 : rangeOK (cfg2L rl42 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_42_4 : rangeOK (cfg2L rl42 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_42_5 : rangeOK (cfg2L rl42 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_42_6 : rangeOK (cfg2L rl42 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_42_7 : rangeOK (cfg2L rl42 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_42_8 : rangeOK (cfg2L rl42 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_42_9 : rangeOK (cfg2L rl42 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_42_10 : rangeOK (cfg2L rl42 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_42_11 : rangeOK (cfg2L rl42 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_42_12 : rangeOK (cfg2L rl42 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_42_13 : rangeOK (cfg2L rl42 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_42_14 : rangeOK (cfg2L rl42 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_42_15 : rangeOK (cfg2L rl42 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_42_16 : rangeOK (cfg2L rl42 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_42_17 : rangeOK (cfg2L rl42 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_42_18 : rangeOK (cfg2L rl42 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_42_19 : rangeOK (cfg2L rl42 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_42_20 : rangeOK (cfg2L rl42 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_42_21 : rangeOK (cfg2L rl42 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_42_22 : rangeOK (cfg2L rl42 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_42_23 : rangeOK (cfg2L rl42 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_42_24 : rangeOK (cfg2L rl42 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_42_25 : rangeOK (cfg2L rl42 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_42_26 : rangeOK (cfg2L rl42 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_42_27 : rangeOK (cfg2L rl42 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_42_28 : rangeOK (cfg2L rl42 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_42_29 : rangeOK (cfg2L rl42 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_42_30 : rangeOK (cfg2L rl42 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_42_31 : rangeOK (cfg2L rl42 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
