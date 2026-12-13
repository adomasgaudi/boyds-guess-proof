/- T6 (AI-only, unrefereed). Kernel checks for certificate #39 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl39 : RawL := ⟨2, -1, [(1, (4969, 100000)), (2, (4969, 100000)), (3, (2809, 4000)), (4, (92279, 50000)), (5, (11379, 100000)), (6, (2809, 4000)), (7, (7083, 50000)), (8, (741, 100000)), (9, (1889, 100000)), (10, (11379, 100000)), (11, (137, 5000)), (13, (2413, 50000)), (14, (7083, 50000)), (16, (4131, 50000)), (18, (1889, 100000)), (20, (1667, 50000)), (22, (137, 5000)), (24, (13743, 100000)), (26, (2413, 50000)), (36, (15009, 100000)), (60, (15949, 50000)), (84, (16189, 100000))], (-160639, 100000), (6481, 2500), (6481, 2500), (-63933, 20000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_39_0 : rangeOK (cfg0L rl39 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_39_1 : rangeOK (cfg0L rl39 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_39_2 : rangeOK (cfg0L rl39 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_39_3 : rangeOK (cfg0L rl39 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_39_4 : rangeOK (cfg0L rl39 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_39_5 : rangeOK (cfg0L rl39 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_39_6 : rangeOK (cfg0L rl39 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_39_7 : rangeOK (cfg0L rl39 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_39_8 : rangeOK (cfg0L rl39 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_39_9 : rangeOK (cfg0L rl39 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_39_10 : rangeOK (cfg0L rl39 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_39_11 : rangeOK (cfg0L rl39 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_39_12 : rangeOK (cfg0L rl39 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_39_13 : rangeOK (cfg0L rl39 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_39_14 : rangeOK (cfg0L rl39 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_39_15 : rangeOK (cfg0L rl39 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_39_16 : rangeOK (cfg0L rl39 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_39_17 : rangeOK (cfg0L rl39 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_39_18 : rangeOK (cfg0L rl39 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_39_19 : rangeOK (cfg0L rl39 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_39_20 : rangeOK (cfg0L rl39 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_39_21 : rangeOK (cfg0L rl39 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_39_22 : rangeOK (cfg0L rl39 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_39_23 : rangeOK (cfg0L rl39 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_39_24 : rangeOK (cfg0L rl39 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_39_25 : rangeOK (cfg0L rl39 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_39_26 : rangeOK (cfg0L rl39 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_39_27 : rangeOK (cfg0L rl39 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_39_28 : rangeOK (cfg0L rl39 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_39_29 : rangeOK (cfg0L rl39 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_39_30 : rangeOK (cfg0L rl39 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_39_31 : rangeOK (cfg0L rl39 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_39_0 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_39_1 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_39_2 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_39_3 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_39_4 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_39_5 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_39_6 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_39_7 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_39_8 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_39_9 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_39_10 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_39_11 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_39_12 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_39_13 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_39_14 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_39_15 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_39_16 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_39_17 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_39_18 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_39_19 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_39_20 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_39_21 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_39_22 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_39_23 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_39_24 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_39_25 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_39_26 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_39_27 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_39_28 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_39_29 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_39_30 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_39_31 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_39_32 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_39_33 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_39_34 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_39_35 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_39_36 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_39_37 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_39_38 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_39_39 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_39_40 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_39_41 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_39_42 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_39_43 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_39_44 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_39_45 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_39_46 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_39_47 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_39_48 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_39_49 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_39_50 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_39_51 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_39_52 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_39_53 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_39_54 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_39_55 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_39_56 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_39_57 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_39_58 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_39_59 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_39_60 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_39_61 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_39_62 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_39_63 : rangeOK (cfg1L rl39 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_39_0 : rangeOK (cfg2L rl39 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_39_1 : rangeOK (cfg2L rl39 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_39_2 : rangeOK (cfg2L rl39 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_39_3 : rangeOK (cfg2L rl39 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_39_4 : rangeOK (cfg2L rl39 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_39_5 : rangeOK (cfg2L rl39 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_39_6 : rangeOK (cfg2L rl39 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_39_7 : rangeOK (cfg2L rl39 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_39_8 : rangeOK (cfg2L rl39 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_39_9 : rangeOK (cfg2L rl39 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_39_10 : rangeOK (cfg2L rl39 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_39_11 : rangeOK (cfg2L rl39 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_39_12 : rangeOK (cfg2L rl39 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_39_13 : rangeOK (cfg2L rl39 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_39_14 : rangeOK (cfg2L rl39 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_39_15 : rangeOK (cfg2L rl39 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_39_16 : rangeOK (cfg2L rl39 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_39_17 : rangeOK (cfg2L rl39 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_39_18 : rangeOK (cfg2L rl39 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_39_19 : rangeOK (cfg2L rl39 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_39_20 : rangeOK (cfg2L rl39 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_39_21 : rangeOK (cfg2L rl39 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_39_22 : rangeOK (cfg2L rl39 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_39_23 : rangeOK (cfg2L rl39 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_39_24 : rangeOK (cfg2L rl39 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_39_25 : rangeOK (cfg2L rl39 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_39_26 : rangeOK (cfg2L rl39 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_39_27 : rangeOK (cfg2L rl39 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_39_28 : rangeOK (cfg2L rl39 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_39_29 : rangeOK (cfg2L rl39 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_39_30 : rangeOK (cfg2L rl39 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_39_31 : rangeOK (cfg2L rl39 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
