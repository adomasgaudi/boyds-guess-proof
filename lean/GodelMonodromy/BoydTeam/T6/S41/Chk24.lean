/- T6 (AI-only, unrefereed). Kernel checks for certificate #24 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl24 : RawL := ⟨2, 1, [(1, (212251, 100000)), (2, (212251, 100000)), (4, (19, 100000)), (8, (13947, 100000)), (9, (176, 3125)), (12, (89237, 100000)), (15, (161, 800)), (16, (7743, 100000)), (18, (176, 3125)), (20, (46981, 100000)), (21, (219, 2500)), (24, (349, 100000)), (28, (35999, 100000)), (30, (161, 800)), (32, (319, 50000)), (33, (2333, 100000)), (42, (219, 2500)), (44, (7627, 100000)), (52, (6667, 100000)), (66, (2333, 100000))], (-192643, 50000), (220801, 50000), (88319, 20000), (-612441, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_24_0 : rangeOK (cfg0L rl24 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_24_1 : rangeOK (cfg0L rl24 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_24_2 : rangeOK (cfg0L rl24 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_24_3 : rangeOK (cfg0L rl24 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_24_4 : rangeOK (cfg0L rl24 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_24_5 : rangeOK (cfg0L rl24 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_24_6 : rangeOK (cfg0L rl24 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_24_7 : rangeOK (cfg0L rl24 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_24_8 : rangeOK (cfg0L rl24 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_24_9 : rangeOK (cfg0L rl24 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_24_10 : rangeOK (cfg0L rl24 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_24_11 : rangeOK (cfg0L rl24 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_24_12 : rangeOK (cfg0L rl24 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_24_13 : rangeOK (cfg0L rl24 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_24_14 : rangeOK (cfg0L rl24 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_24_15 : rangeOK (cfg0L rl24 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_24_16 : rangeOK (cfg0L rl24 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_24_17 : rangeOK (cfg0L rl24 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_24_18 : rangeOK (cfg0L rl24 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_24_19 : rangeOK (cfg0L rl24 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_24_20 : rangeOK (cfg0L rl24 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_24_21 : rangeOK (cfg0L rl24 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_24_22 : rangeOK (cfg0L rl24 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_24_23 : rangeOK (cfg0L rl24 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_24_24 : rangeOK (cfg0L rl24 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_24_25 : rangeOK (cfg0L rl24 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_24_26 : rangeOK (cfg0L rl24 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_24_27 : rangeOK (cfg0L rl24 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_24_28 : rangeOK (cfg0L rl24 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_24_29 : rangeOK (cfg0L rl24 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_24_30 : rangeOK (cfg0L rl24 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_24_31 : rangeOK (cfg0L rl24 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_24_0 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_24_1 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_24_2 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_24_3 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_24_4 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_24_5 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_24_6 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_24_7 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_24_8 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_24_9 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_24_10 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_24_11 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_24_12 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_24_13 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_24_14 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_24_15 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_24_16 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_24_17 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_24_18 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_24_19 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_24_20 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_24_21 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_24_22 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_24_23 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_24_24 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_24_25 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_24_26 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_24_27 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_24_28 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_24_29 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_24_30 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_24_31 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_24_32 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_24_33 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_24_34 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_24_35 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_24_36 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_24_37 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_24_38 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_24_39 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_24_40 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_24_41 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_24_42 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_24_43 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_24_44 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_24_45 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_24_46 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_24_47 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_24_48 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_24_49 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_24_50 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_24_51 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_24_52 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_24_53 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_24_54 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_24_55 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_24_56 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_24_57 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_24_58 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_24_59 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_24_60 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_24_61 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_24_62 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_24_63 : rangeOK (cfg1L rl24 R1_41 kap_41_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_24_0 : rangeOK (cfg2L rl24 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_24_1 : rangeOK (cfg2L rl24 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_24_2 : rangeOK (cfg2L rl24 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_24_3 : rangeOK (cfg2L rl24 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_24_4 : rangeOK (cfg2L rl24 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_24_5 : rangeOK (cfg2L rl24 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_24_6 : rangeOK (cfg2L rl24 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_24_7 : rangeOK (cfg2L rl24 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_24_8 : rangeOK (cfg2L rl24 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_24_9 : rangeOK (cfg2L rl24 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_24_10 : rangeOK (cfg2L rl24 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_24_11 : rangeOK (cfg2L rl24 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_24_12 : rangeOK (cfg2L rl24 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_24_13 : rangeOK (cfg2L rl24 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_24_14 : rangeOK (cfg2L rl24 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_24_15 : rangeOK (cfg2L rl24 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_24_16 : rangeOK (cfg2L rl24 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_24_17 : rangeOK (cfg2L rl24 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_24_18 : rangeOK (cfg2L rl24 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_24_19 : rangeOK (cfg2L rl24 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_24_20 : rangeOK (cfg2L rl24 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_24_21 : rangeOK (cfg2L rl24 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_24_22 : rangeOK (cfg2L rl24 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_24_23 : rangeOK (cfg2L rl24 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_24_24 : rangeOK (cfg2L rl24 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_24_25 : rangeOK (cfg2L rl24 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_24_26 : rangeOK (cfg2L rl24 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_24_27 : rangeOK (cfg2L rl24 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_24_28 : rangeOK (cfg2L rl24 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_24_29 : rangeOK (cfg2L rl24 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_24_30 : rangeOK (cfg2L rl24 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_24_31 : rangeOK (cfg2L rl24 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T6.S41
