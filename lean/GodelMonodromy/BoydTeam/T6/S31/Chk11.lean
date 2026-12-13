/- T6 (AI-only, unrefereed). Kernel checks for certificate #11 of `k2_31_41` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S31

open BoydTeam.T6 BoydTeam.T6.Raw

def rl11 : RawL := ⟨2, 1, [(1, (196411, 100000)), (2, (196411, 100000)), (4, (3517, 100000)), (5, (1, 32)), (8, (461, 50000)), (9, (4081, 25000)), (10, (1, 32)), (12, (4139, 6250)), (15, (1803, 6250)), (16, (5487, 50000)), (18, (4081, 25000)), (20, (10133, 100000)), (21, (14721, 100000)), (24, (12991, 100000)), (28, (29, 200)), (30, (1803, 6250)), (42, (14721, 100000)), (44, (1899, 100000)), (52, (783, 50000))], (-74973, 50000), (64091, 25000), (64091, 25000), (-314803, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_11_0 : rangeOK (cfg0L rl11 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_11_1 : rangeOK (cfg0L rl11 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_11_2 : rangeOK (cfg0L rl11 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_11_3 : rangeOK (cfg0L rl11 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_11_4 : rangeOK (cfg0L rl11 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_11_5 : rangeOK (cfg0L rl11 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_11_6 : rangeOK (cfg0L rl11 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_11_7 : rangeOK (cfg0L rl11 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_11_8 : rangeOK (cfg0L rl11 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_11_9 : rangeOK (cfg0L rl11 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_11_10 : rangeOK (cfg0L rl11 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_11_11 : rangeOK (cfg0L rl11 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_11_12 : rangeOK (cfg0L rl11 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_11_13 : rangeOK (cfg0L rl11 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_11_14 : rangeOK (cfg0L rl11 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_11_15 : rangeOK (cfg0L rl11 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_11_16 : rangeOK (cfg0L rl11 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_11_17 : rangeOK (cfg0L rl11 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_11_18 : rangeOK (cfg0L rl11 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_11_19 : rangeOK (cfg0L rl11 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_11_20 : rangeOK (cfg0L rl11 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_11_21 : rangeOK (cfg0L rl11 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_11_22 : rangeOK (cfg0L rl11 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_11_23 : rangeOK (cfg0L rl11 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_11_24 : rangeOK (cfg0L rl11 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_11_25 : rangeOK (cfg0L rl11 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_11_26 : rangeOK (cfg0L rl11 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_11_27 : rangeOK (cfg0L rl11 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_11_28 : rangeOK (cfg0L rl11 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_11_29 : rangeOK (cfg0L rl11 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_11_30 : rangeOK (cfg0L rl11 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_11_31 : rangeOK (cfg0L rl11 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_11_0 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_11_1 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_11_2 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_11_3 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_11_4 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_11_5 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_11_6 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_11_7 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_11_8 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_11_9 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_11_10 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_11_11 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_11_12 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_11_13 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_11_14 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_11_15 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_11_16 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_11_17 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_11_18 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_11_19 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_11_20 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_11_21 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_11_22 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_11_23 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_11_24 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_11_25 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_11_26 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_11_27 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_11_28 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_11_29 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_11_30 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_11_31 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_11_32 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_11_33 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_11_34 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_11_35 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_11_36 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_11_37 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_11_38 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_11_39 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_11_40 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_11_41 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_11_42 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_11_43 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_11_44 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_11_45 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_11_46 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_11_47 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_11_48 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_11_49 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_11_50 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_11_51 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_11_52 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_11_53 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_11_54 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_11_55 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_11_56 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_11_57 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_11_58 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_11_59 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_11_60 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_11_61 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_11_62 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_11_63 : rangeOK (cfg1L rl11 R1_31 kap_31_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_11_0 : rangeOK (cfg2L rl11 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_11_1 : rangeOK (cfg2L rl11 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_11_2 : rangeOK (cfg2L rl11 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_11_3 : rangeOK (cfg2L rl11 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_11_4 : rangeOK (cfg2L rl11 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_11_5 : rangeOK (cfg2L rl11 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_11_6 : rangeOK (cfg2L rl11 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_11_7 : rangeOK (cfg2L rl11 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_11_8 : rangeOK (cfg2L rl11 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_11_9 : rangeOK (cfg2L rl11 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_11_10 : rangeOK (cfg2L rl11 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_11_11 : rangeOK (cfg2L rl11 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_11_12 : rangeOK (cfg2L rl11 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_11_13 : rangeOK (cfg2L rl11 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_11_14 : rangeOK (cfg2L rl11 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_11_15 : rangeOK (cfg2L rl11 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_11_16 : rangeOK (cfg2L rl11 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_11_17 : rangeOK (cfg2L rl11 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_11_18 : rangeOK (cfg2L rl11 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_11_19 : rangeOK (cfg2L rl11 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_11_20 : rangeOK (cfg2L rl11 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_11_21 : rangeOK (cfg2L rl11 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_11_22 : rangeOK (cfg2L rl11 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_11_23 : rangeOK (cfg2L rl11 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_11_24 : rangeOK (cfg2L rl11 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_11_25 : rangeOK (cfg2L rl11 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_11_26 : rangeOK (cfg2L rl11 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_11_27 : rangeOK (cfg2L rl11 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_11_28 : rangeOK (cfg2L rl11 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_11_29 : rangeOK (cfg2L rl11 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_11_30 : rangeOK (cfg2L rl11 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_11_31 : rangeOK (cfg2L rl11 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S31
