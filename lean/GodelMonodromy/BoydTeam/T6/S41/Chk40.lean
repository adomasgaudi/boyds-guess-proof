/- T6 (AI-only, unrefereed). Kernel checks for certificate #40 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl40 : RawL := ⟨2, -1, [(3, (554, 625)), (4, (53197, 25000)), (5, (44961, 100000)), (6, (554, 625)), (7, (35863, 100000)), (8, (453, 3125)), (9, (361, 100000)), (10, (44961, 100000)), (11, (881, 10000)), (13, (3313, 50000)), (14, (35863, 100000)), (16, (8929, 100000)), (18, (361, 100000)), (22, (881, 10000)), (24, (21, 12500)), (26, (3313, 50000)), (32, (6, 3125)), (36, (7047, 100000)), (60, (21483, 100000)), (84, (307, 3125))], (-192753, 50000), (441951, 100000), (22097, 5000), (-614539, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_40_0 : rangeOK (cfg0L rl40 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_40_1 : rangeOK (cfg0L rl40 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_40_2 : rangeOK (cfg0L rl40 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_40_3 : rangeOK (cfg0L rl40 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_40_4 : rangeOK (cfg0L rl40 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_40_5 : rangeOK (cfg0L rl40 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_40_6 : rangeOK (cfg0L rl40 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_40_7 : rangeOK (cfg0L rl40 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_40_8 : rangeOK (cfg0L rl40 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_40_9 : rangeOK (cfg0L rl40 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_40_10 : rangeOK (cfg0L rl40 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_40_11 : rangeOK (cfg0L rl40 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_40_12 : rangeOK (cfg0L rl40 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_40_13 : rangeOK (cfg0L rl40 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_40_14 : rangeOK (cfg0L rl40 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_40_15 : rangeOK (cfg0L rl40 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_40_16 : rangeOK (cfg0L rl40 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_40_17 : rangeOK (cfg0L rl40 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_40_18 : rangeOK (cfg0L rl40 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_40_19 : rangeOK (cfg0L rl40 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_40_20 : rangeOK (cfg0L rl40 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_40_21 : rangeOK (cfg0L rl40 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_40_22 : rangeOK (cfg0L rl40 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_40_23 : rangeOK (cfg0L rl40 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_40_24 : rangeOK (cfg0L rl40 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_40_25 : rangeOK (cfg0L rl40 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_40_26 : rangeOK (cfg0L rl40 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_40_27 : rangeOK (cfg0L rl40 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_40_28 : rangeOK (cfg0L rl40 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_40_29 : rangeOK (cfg0L rl40 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_40_30 : rangeOK (cfg0L rl40 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_40_31 : rangeOK (cfg0L rl40 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_40_0 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_40_1 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_40_2 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_40_3 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_40_4 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_40_5 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_40_6 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_40_7 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_40_8 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_40_9 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_40_10 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_40_11 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_40_12 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_40_13 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_40_14 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_40_15 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_40_16 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_40_17 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_40_18 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_40_19 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_40_20 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_40_21 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_40_22 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_40_23 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_40_24 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_40_25 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_40_26 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_40_27 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_40_28 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_40_29 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_40_30 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_40_31 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_40_32 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_40_33 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_40_34 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_40_35 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_40_36 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_40_37 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_40_38 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_40_39 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_40_40 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_40_41 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_40_42 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_40_43 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_40_44 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_40_45 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_40_46 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_40_47 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_40_48 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_40_49 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_40_50 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_40_51 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_40_52 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_40_53 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_40_54 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_40_55 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_40_56 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_40_57 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_40_58 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_40_59 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_40_60 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_40_61 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_40_62 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_40_63 : rangeOK (cfg1L rl40 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_40_0 : rangeOK (cfg2L rl40 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_40_1 : rangeOK (cfg2L rl40 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_40_2 : rangeOK (cfg2L rl40 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_40_3 : rangeOK (cfg2L rl40 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_40_4 : rangeOK (cfg2L rl40 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_40_5 : rangeOK (cfg2L rl40 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_40_6 : rangeOK (cfg2L rl40 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_40_7 : rangeOK (cfg2L rl40 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_40_8 : rangeOK (cfg2L rl40 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_40_9 : rangeOK (cfg2L rl40 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_40_10 : rangeOK (cfg2L rl40 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_40_11 : rangeOK (cfg2L rl40 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_40_12 : rangeOK (cfg2L rl40 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_40_13 : rangeOK (cfg2L rl40 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_40_14 : rangeOK (cfg2L rl40 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_40_15 : rangeOK (cfg2L rl40 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_40_16 : rangeOK (cfg2L rl40 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_40_17 : rangeOK (cfg2L rl40 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_40_18 : rangeOK (cfg2L rl40 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_40_19 : rangeOK (cfg2L rl40 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_40_20 : rangeOK (cfg2L rl40 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_40_21 : rangeOK (cfg2L rl40 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_40_22 : rangeOK (cfg2L rl40 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_40_23 : rangeOK (cfg2L rl40 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_40_24 : rangeOK (cfg2L rl40 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_40_25 : rangeOK (cfg2L rl40 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_40_26 : rangeOK (cfg2L rl40 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_40_27 : rangeOK (cfg2L rl40 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_40_28 : rangeOK (cfg2L rl40 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_40_29 : rangeOK (cfg2L rl40 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_40_30 : rangeOK (cfg2L rl40 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_40_31 : rangeOK (cfg2L rl40 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
