/- T6 (AI-only, unrefereed). Kernel checks for certificate #47 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl47 : RawL := ⟨2, -1, [(1, (168, 3125)), (2, (168, 3125)), (3, (18399, 25000)), (4, (190751, 100000)), (5, (7773, 50000)), (6, (18399, 25000)), (7, (6217, 50000)), (8, (71, 3125)), (9, (2921, 100000)), (10, (7773, 50000)), (11, (2677, 100000)), (13, (4561, 100000)), (14, (6217, 50000)), (16, (597, 10000)), (18, (2921, 100000)), (20, (2571, 50000)), (22, (2677, 100000)), (24, (2561, 20000)), (26, (4561, 100000)), (36, (693, 4000)), (48, (23, 5000)), (60, (6593, 20000)), (84, (15697, 100000))], (-8737, 5000), (268947, 100000), (268947, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_47_0 : rangeOK (cfg0L rl47 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_47_1 : rangeOK (cfg0L rl47 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_47_2 : rangeOK (cfg0L rl47 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_47_3 : rangeOK (cfg0L rl47 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_47_4 : rangeOK (cfg0L rl47 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_47_5 : rangeOK (cfg0L rl47 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_47_6 : rangeOK (cfg0L rl47 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_47_7 : rangeOK (cfg0L rl47 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_47_8 : rangeOK (cfg0L rl47 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_47_9 : rangeOK (cfg0L rl47 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_47_10 : rangeOK (cfg0L rl47 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_47_11 : rangeOK (cfg0L rl47 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_47_12 : rangeOK (cfg0L rl47 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_47_13 : rangeOK (cfg0L rl47 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_47_14 : rangeOK (cfg0L rl47 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_47_15 : rangeOK (cfg0L rl47 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_47_16 : rangeOK (cfg0L rl47 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_47_17 : rangeOK (cfg0L rl47 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_47_18 : rangeOK (cfg0L rl47 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_47_19 : rangeOK (cfg0L rl47 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_47_20 : rangeOK (cfg0L rl47 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_47_21 : rangeOK (cfg0L rl47 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_47_22 : rangeOK (cfg0L rl47 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_47_23 : rangeOK (cfg0L rl47 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_47_24 : rangeOK (cfg0L rl47 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_47_25 : rangeOK (cfg0L rl47 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_47_26 : rangeOK (cfg0L rl47 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_47_27 : rangeOK (cfg0L rl47 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_47_28 : rangeOK (cfg0L rl47 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_47_29 : rangeOK (cfg0L rl47 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_47_30 : rangeOK (cfg0L rl47 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_47_31 : rangeOK (cfg0L rl47 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_47_0 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_47_1 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_47_2 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_47_3 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_47_4 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_47_5 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_47_6 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_47_7 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_47_8 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_47_9 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_47_10 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_47_11 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_47_12 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_47_13 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_47_14 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_47_15 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_47_16 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_47_17 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_47_18 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_47_19 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_47_20 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_47_21 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_47_22 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_47_23 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_47_24 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_47_25 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_47_26 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_47_27 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_47_28 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_47_29 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_47_30 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_47_31 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_47_32 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_47_33 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_47_34 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_47_35 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_47_36 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_47_37 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_47_38 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_47_39 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_47_40 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_47_41 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_47_42 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_47_43 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_47_44 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_47_45 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_47_46 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_47_47 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_47_48 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_47_49 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_47_50 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_47_51 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_47_52 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_47_53 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_47_54 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_47_55 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_47_56 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_47_57 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_47_58 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_47_59 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_47_60 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_47_61 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_47_62 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_47_63 : rangeOK (cfg1L rl47 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_47_0 : rangeOK (cfg2L rl47 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_47_1 : rangeOK (cfg2L rl47 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_47_2 : rangeOK (cfg2L rl47 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_47_3 : rangeOK (cfg2L rl47 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_47_4 : rangeOK (cfg2L rl47 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_47_5 : rangeOK (cfg2L rl47 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_47_6 : rangeOK (cfg2L rl47 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_47_7 : rangeOK (cfg2L rl47 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_47_8 : rangeOK (cfg2L rl47 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_47_9 : rangeOK (cfg2L rl47 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_47_10 : rangeOK (cfg2L rl47 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_47_11 : rangeOK (cfg2L rl47 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_47_12 : rangeOK (cfg2L rl47 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_47_13 : rangeOK (cfg2L rl47 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_47_14 : rangeOK (cfg2L rl47 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_47_15 : rangeOK (cfg2L rl47 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_47_16 : rangeOK (cfg2L rl47 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_47_17 : rangeOK (cfg2L rl47 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_47_18 : rangeOK (cfg2L rl47 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_47_19 : rangeOK (cfg2L rl47 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_47_20 : rangeOK (cfg2L rl47 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_47_21 : rangeOK (cfg2L rl47 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_47_22 : rangeOK (cfg2L rl47 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_47_23 : rangeOK (cfg2L rl47 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_47_24 : rangeOK (cfg2L rl47 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_47_25 : rangeOK (cfg2L rl47 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_47_26 : rangeOK (cfg2L rl47 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_47_27 : rangeOK (cfg2L rl47 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_47_28 : rangeOK (cfg2L rl47 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_47_29 : rangeOK (cfg2L rl47 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_47_30 : rangeOK (cfg2L rl47 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_47_31 : rangeOK (cfg2L rl47 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
