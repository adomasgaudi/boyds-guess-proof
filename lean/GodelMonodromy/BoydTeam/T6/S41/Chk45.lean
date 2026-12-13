/- T6 (AI-only, unrefereed). Kernel checks for certificate #45 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl45 : RawL := ⟨2, -1, [(1, (349, 50000)), (2, (349, 50000)), (3, (87579, 100000)), (4, (208737, 100000)), (5, (11201, 25000)), (6, (87579, 100000)), (7, (9107, 25000)), (8, (13773, 100000)), (10, (11201, 25000)), (11, (9389, 100000)), (13, (1453, 20000)), (14, (9107, 25000)), (16, (8633, 100000)), (22, (9389, 100000)), (26, (1453, 20000)), (36, (6239, 100000)), (60, (11519, 50000)), (84, (10547, 100000))], (-380619, 100000), (5467, 1250), (437357, 100000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_45_0 : rangeOK (cfg0L rl45 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_45_1 : rangeOK (cfg0L rl45 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_45_2 : rangeOK (cfg0L rl45 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_45_3 : rangeOK (cfg0L rl45 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_45_4 : rangeOK (cfg0L rl45 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_45_5 : rangeOK (cfg0L rl45 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_45_6 : rangeOK (cfg0L rl45 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_45_7 : rangeOK (cfg0L rl45 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_45_8 : rangeOK (cfg0L rl45 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_45_9 : rangeOK (cfg0L rl45 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_45_10 : rangeOK (cfg0L rl45 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_45_11 : rangeOK (cfg0L rl45 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_45_12 : rangeOK (cfg0L rl45 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_45_13 : rangeOK (cfg0L rl45 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_45_14 : rangeOK (cfg0L rl45 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_45_15 : rangeOK (cfg0L rl45 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_45_16 : rangeOK (cfg0L rl45 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_45_17 : rangeOK (cfg0L rl45 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_45_18 : rangeOK (cfg0L rl45 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_45_19 : rangeOK (cfg0L rl45 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_45_20 : rangeOK (cfg0L rl45 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_45_21 : rangeOK (cfg0L rl45 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_45_22 : rangeOK (cfg0L rl45 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_45_23 : rangeOK (cfg0L rl45 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_45_24 : rangeOK (cfg0L rl45 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_45_25 : rangeOK (cfg0L rl45 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_45_26 : rangeOK (cfg0L rl45 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_45_27 : rangeOK (cfg0L rl45 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_45_28 : rangeOK (cfg0L rl45 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_45_29 : rangeOK (cfg0L rl45 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_45_30 : rangeOK (cfg0L rl45 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_45_31 : rangeOK (cfg0L rl45 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_45_0 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_45_1 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_45_2 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_45_3 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_45_4 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_45_5 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_45_6 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_45_7 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_45_8 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_45_9 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_45_10 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_45_11 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_45_12 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_45_13 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_45_14 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_45_15 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_45_16 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_45_17 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_45_18 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_45_19 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_45_20 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_45_21 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_45_22 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_45_23 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_45_24 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_45_25 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_45_26 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_45_27 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_45_28 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_45_29 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_45_30 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_45_31 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_45_32 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_45_33 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_45_34 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_45_35 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_45_36 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_45_37 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_45_38 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_45_39 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_45_40 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_45_41 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_45_42 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_45_43 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_45_44 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_45_45 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_45_46 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_45_47 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_45_48 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_45_49 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_45_50 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_45_51 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_45_52 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_45_53 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_45_54 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_45_55 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_45_56 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_45_57 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_45_58 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_45_59 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_45_60 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_45_61 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_45_62 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_45_63 : rangeOK (cfg1L rl45 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_45_0 : rangeOK (cfg2L rl45 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_45_1 : rangeOK (cfg2L rl45 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_45_2 : rangeOK (cfg2L rl45 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_45_3 : rangeOK (cfg2L rl45 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_45_4 : rangeOK (cfg2L rl45 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_45_5 : rangeOK (cfg2L rl45 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_45_6 : rangeOK (cfg2L rl45 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_45_7 : rangeOK (cfg2L rl45 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_45_8 : rangeOK (cfg2L rl45 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_45_9 : rangeOK (cfg2L rl45 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_45_10 : rangeOK (cfg2L rl45 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_45_11 : rangeOK (cfg2L rl45 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_45_12 : rangeOK (cfg2L rl45 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_45_13 : rangeOK (cfg2L rl45 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_45_14 : rangeOK (cfg2L rl45 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_45_15 : rangeOK (cfg2L rl45 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_45_16 : rangeOK (cfg2L rl45 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_45_17 : rangeOK (cfg2L rl45 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_45_18 : rangeOK (cfg2L rl45 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_45_19 : rangeOK (cfg2L rl45 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_45_20 : rangeOK (cfg2L rl45 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_45_21 : rangeOK (cfg2L rl45 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_45_22 : rangeOK (cfg2L rl45 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_45_23 : rangeOK (cfg2L rl45 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_45_24 : rangeOK (cfg2L rl45 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_45_25 : rangeOK (cfg2L rl45 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_45_26 : rangeOK (cfg2L rl45 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_45_27 : rangeOK (cfg2L rl45 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_45_28 : rangeOK (cfg2L rl45 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_45_29 : rangeOK (cfg2L rl45 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_45_30 : rangeOK (cfg2L rl45 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_45_31 : rangeOK (cfg2L rl45 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
