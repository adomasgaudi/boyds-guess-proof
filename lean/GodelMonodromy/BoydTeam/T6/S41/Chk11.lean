/- T6 (AI-only, unrefereed). Kernel checks for certificate #11 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl11 : RawL := ⟨1, 1, [(1, (8601, 10000)), (2, (2937, 50000)), (4, (937, 50000)), (5, (2271, 100000)), (6, (16677, 50000)), (7, (49, 5000)), (8, (859, 50000)), (9, (1247, 25000)), (10, (743, 6250)), (12, (3487, 50000)), (14, (183, 2000)), (15, (15267, 100000)), (18, (7, 6250)), (20, (319, 25000)), (21, (1939, 25000)), (22, (519, 20000)), (26, (2129, 50000)), (30, (1, 625)), (33, (3793, 100000)), (34, (353, 25000)), (35, (323, 100000)), (39, (643, 50000)), (55, (33, 20000)), (57, (39, 100000)), (62, (1, 100000)), (69, (403, 100000))], (-47147, 50000), (5387, 4000), (5387, 4000), (0, 1)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_11_0 : rangeOK (cfg0L rl11 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c0_11_1 : rangeOK (cfg0L rl11 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c0_11_2 : rangeOK (cfg0L rl11 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c0_11_3 : rangeOK (cfg0L rl11 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c0_11_4 : rangeOK (cfg0L rl11 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c0_11_5 : rangeOK (cfg0L rl11 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c0_11_6 : rangeOK (cfg0L rl11 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c0_11_7 : rangeOK (cfg0L rl11 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c0_11_8 : rangeOK (cfg0L rl11 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c0_11_9 : rangeOK (cfg0L rl11 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c0_11_10 : rangeOK (cfg0L rl11 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c0_11_11 : rangeOK (cfg0L rl11 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c0_11_12 : rangeOK (cfg0L rl11 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c0_11_13 : rangeOK (cfg0L rl11 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c0_11_14 : rangeOK (cfg0L rl11 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c0_11_15 : rangeOK (cfg0L rl11 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c0_11_16 : rangeOK (cfg0L rl11 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c0_11_17 : rangeOK (cfg0L rl11 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c0_11_18 : rangeOK (cfg0L rl11 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c0_11_19 : rangeOK (cfg0L rl11 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c0_11_20 : rangeOK (cfg0L rl11 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c0_11_21 : rangeOK (cfg0L rl11 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c0_11_22 : rangeOK (cfg0L rl11 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c0_11_23 : rangeOK (cfg0L rl11 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c0_11_24 : rangeOK (cfg0L rl11 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c0_11_25 : rangeOK (cfg0L rl11 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c0_11_26 : rangeOK (cfg0L rl11 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c0_11_27 : rangeOK (cfg0L rl11 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c0_11_28 : rangeOK (cfg0L rl11 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c0_11_29 : rangeOK (cfg0L rl11 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c0_11_30 : rangeOK (cfg0L rl11 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c0_11_31 : rangeOK (cfg0L rl11 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c0_11_32 : rangeOK (cfg0L rl11 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c0_11_33 : rangeOK (cfg0L rl11 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c0_11_34 : rangeOK (cfg0L rl11 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c0_11_35 : rangeOK (cfg0L rl11 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c0_11_36 : rangeOK (cfg0L rl11 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c0_11_37 : rangeOK (cfg0L rl11 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c0_11_38 : rangeOK (cfg0L rl11 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c0_11_39 : rangeOK (cfg0L rl11 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c0_11_40 : rangeOK (cfg0L rl11 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c0_11_41 : rangeOK (cfg0L rl11 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c0_11_42 : rangeOK (cfg0L rl11 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c0_11_43 : rangeOK (cfg0L rl11 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c0_11_44 : rangeOK (cfg0L rl11 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c0_11_45 : rangeOK (cfg0L rl11 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c0_11_46 : rangeOK (cfg0L rl11 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c0_11_47 : rangeOK (cfg0L rl11 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c0_11_48 : rangeOK (cfg0L rl11 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c0_11_49 : rangeOK (cfg0L rl11 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c0_11_50 : rangeOK (cfg0L rl11 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c0_11_51 : rangeOK (cfg0L rl11 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c0_11_52 : rangeOK (cfg0L rl11 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c0_11_53 : rangeOK (cfg0L rl11 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c0_11_54 : rangeOK (cfg0L rl11 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c0_11_55 : rangeOK (cfg0L rl11 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c0_11_56 : rangeOK (cfg0L rl11 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c0_11_57 : rangeOK (cfg0L rl11 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c0_11_58 : rangeOK (cfg0L rl11 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c0_11_59 : rangeOK (cfg0L rl11 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c0_11_60 : rangeOK (cfg0L rl11 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c0_11_61 : rangeOK (cfg0L rl11 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c0_11_62 : rangeOK (cfg0L rl11 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c0_11_63 : rangeOK (cfg0L rl11 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c0_11_64 : rangeOK (cfg0L rl11 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c0_11_65 : rangeOK (cfg0L rl11 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c0_11_66 : rangeOK (cfg0L rl11 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c0_11_67 : rangeOK (cfg0L rl11 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c0_11_68 : rangeOK (cfg0L rl11 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c0_11_69 : rangeOK (cfg0L rl11 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c0_11_70 : rangeOK (cfg0L rl11 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c0_11_71 : rangeOK (cfg0L rl11 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c0_11_72 : rangeOK (cfg0L rl11 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c0_11_73 : rangeOK (cfg0L rl11 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c0_11_74 : rangeOK (cfg0L rl11 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c0_11_75 : rangeOK (cfg0L rl11 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c0_11_76 : rangeOK (cfg0L rl11 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c0_11_77 : rangeOK (cfg0L rl11 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c0_11_78 : rangeOK (cfg0L rl11 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c0_11_79 : rangeOK (cfg0L rl11 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c0_11_80 : rangeOK (cfg0L rl11 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c0_11_81 : rangeOK (cfg0L rl11 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c0_11_82 : rangeOK (cfg0L rl11 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c0_11_83 : rangeOK (cfg0L rl11 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c0_11_84 : rangeOK (cfg0L rl11 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c0_11_85 : rangeOK (cfg0L rl11 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c0_11_86 : rangeOK (cfg0L rl11 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c0_11_87 : rangeOK (cfg0L rl11 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c0_11_88 : rangeOK (cfg0L rl11 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c0_11_89 : rangeOK (cfg0L rl11 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c0_11_90 : rangeOK (cfg0L rl11 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c0_11_91 : rangeOK (cfg0L rl11 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c0_11_92 : rangeOK (cfg0L rl11 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c0_11_93 : rangeOK (cfg0L rl11 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c0_11_94 : rangeOK (cfg0L rl11 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c0_11_95 : rangeOK (cfg0L rl11 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c0_11_96 : rangeOK (cfg0L rl11 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c0_11_97 : rangeOK (cfg0L rl11 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c0_11_98 : rangeOK (cfg0L rl11 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c0_11_99 : rangeOK (cfg0L rl11 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c0_11_100 : rangeOK (cfg0L rl11 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c0_11_101 : rangeOK (cfg0L rl11 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c0_11_102 : rangeOK (cfg0L rl11 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c0_11_103 : rangeOK (cfg0L rl11 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c0_11_104 : rangeOK (cfg0L rl11 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c0_11_105 : rangeOK (cfg0L rl11 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c0_11_106 : rangeOK (cfg0L rl11 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c0_11_107 : rangeOK (cfg0L rl11 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c0_11_108 : rangeOK (cfg0L rl11 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c0_11_109 : rangeOK (cfg0L rl11 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c0_11_110 : rangeOK (cfg0L rl11 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c0_11_111 : rangeOK (cfg0L rl11 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c0_11_112 : rangeOK (cfg0L rl11 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c0_11_113 : rangeOK (cfg0L rl11 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c0_11_114 : rangeOK (cfg0L rl11 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c0_11_115 : rangeOK (cfg0L rl11 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c0_11_116 : rangeOK (cfg0L rl11 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c0_11_117 : rangeOK (cfg0L rl11 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c0_11_118 : rangeOK (cfg0L rl11 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c0_11_119 : rangeOK (cfg0L rl11 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c0_11_120 : rangeOK (cfg0L rl11 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c0_11_121 : rangeOK (cfg0L rl11 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c0_11_122 : rangeOK (cfg0L rl11 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c0_11_123 : rangeOK (cfg0L rl11 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c0_11_124 : rangeOK (cfg0L rl11 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c0_11_125 : rangeOK (cfg0L rl11 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c0_11_126 : rangeOK (cfg0L rl11 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c0_11_127 : rangeOK (cfg0L rl11 (1, 8)) 14 7 127 1 = true := by decide +kernel
theorem c1_11_0 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 0 1 = true := by decide +kernel
theorem c1_11_1 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 1 1 = true := by decide +kernel
theorem c1_11_2 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 2 1 = true := by decide +kernel
theorem c1_11_3 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 3 1 = true := by decide +kernel
theorem c1_11_4 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 4 1 = true := by decide +kernel
theorem c1_11_5 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 5 1 = true := by decide +kernel
theorem c1_11_6 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 6 1 = true := by decide +kernel
theorem c1_11_7 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 7 1 = true := by decide +kernel
theorem c1_11_8 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 8 1 = true := by decide +kernel
theorem c1_11_9 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 9 1 = true := by decide +kernel
theorem c1_11_10 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 10 1 = true := by decide +kernel
theorem c1_11_11 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 11 1 = true := by decide +kernel
theorem c1_11_12 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 12 1 = true := by decide +kernel
theorem c1_11_13 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 13 1 = true := by decide +kernel
theorem c1_11_14 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 14 1 = true := by decide +kernel
theorem c1_11_15 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 15 1 = true := by decide +kernel
theorem c1_11_16 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 16 1 = true := by decide +kernel
theorem c1_11_17 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 17 1 = true := by decide +kernel
theorem c1_11_18 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 18 1 = true := by decide +kernel
theorem c1_11_19 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 19 1 = true := by decide +kernel
theorem c1_11_20 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 20 1 = true := by decide +kernel
theorem c1_11_21 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 21 1 = true := by decide +kernel
theorem c1_11_22 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 22 1 = true := by decide +kernel
theorem c1_11_23 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 23 1 = true := by decide +kernel
theorem c1_11_24 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 24 1 = true := by decide +kernel
theorem c1_11_25 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 25 1 = true := by decide +kernel
theorem c1_11_26 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 26 1 = true := by decide +kernel
theorem c1_11_27 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 27 1 = true := by decide +kernel
theorem c1_11_28 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 28 1 = true := by decide +kernel
theorem c1_11_29 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 29 1 = true := by decide +kernel
theorem c1_11_30 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 30 1 = true := by decide +kernel
theorem c1_11_31 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 31 1 = true := by decide +kernel
theorem c1_11_32 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 32 1 = true := by decide +kernel
theorem c1_11_33 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 33 1 = true := by decide +kernel
theorem c1_11_34 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 34 1 = true := by decide +kernel
theorem c1_11_35 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 35 1 = true := by decide +kernel
theorem c1_11_36 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 36 1 = true := by decide +kernel
theorem c1_11_37 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 37 1 = true := by decide +kernel
theorem c1_11_38 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 38 1 = true := by decide +kernel
theorem c1_11_39 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 39 1 = true := by decide +kernel
theorem c1_11_40 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 40 1 = true := by decide +kernel
theorem c1_11_41 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 41 1 = true := by decide +kernel
theorem c1_11_42 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 42 1 = true := by decide +kernel
theorem c1_11_43 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 43 1 = true := by decide +kernel
theorem c1_11_44 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 44 1 = true := by decide +kernel
theorem c1_11_45 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 45 1 = true := by decide +kernel
theorem c1_11_46 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 46 1 = true := by decide +kernel
theorem c1_11_47 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 47 1 = true := by decide +kernel
theorem c1_11_48 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 48 1 = true := by decide +kernel
theorem c1_11_49 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 49 1 = true := by decide +kernel
theorem c1_11_50 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 50 1 = true := by decide +kernel
theorem c1_11_51 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 51 1 = true := by decide +kernel
theorem c1_11_52 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 52 1 = true := by decide +kernel
theorem c1_11_53 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 53 1 = true := by decide +kernel
theorem c1_11_54 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 54 1 = true := by decide +kernel
theorem c1_11_55 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 55 1 = true := by decide +kernel
theorem c1_11_56 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 56 1 = true := by decide +kernel
theorem c1_11_57 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 57 1 = true := by decide +kernel
theorem c1_11_58 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 58 1 = true := by decide +kernel
theorem c1_11_59 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 59 1 = true := by decide +kernel
theorem c1_11_60 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 60 1 = true := by decide +kernel
theorem c1_11_61 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 61 1 = true := by decide +kernel
theorem c1_11_62 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 62 1 = true := by decide +kernel
theorem c1_11_63 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 63 1 = true := by decide +kernel
theorem c1_11_64 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 64 1 = true := by decide +kernel
theorem c1_11_65 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 65 1 = true := by decide +kernel
theorem c1_11_66 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 66 1 = true := by decide +kernel
theorem c1_11_67 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 67 1 = true := by decide +kernel
theorem c1_11_68 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 68 1 = true := by decide +kernel
theorem c1_11_69 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 69 1 = true := by decide +kernel
theorem c1_11_70 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 70 1 = true := by decide +kernel
theorem c1_11_71 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 71 1 = true := by decide +kernel
theorem c1_11_72 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 72 1 = true := by decide +kernel
theorem c1_11_73 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 73 1 = true := by decide +kernel
theorem c1_11_74 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 74 1 = true := by decide +kernel
theorem c1_11_75 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 75 1 = true := by decide +kernel
theorem c1_11_76 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 76 1 = true := by decide +kernel
theorem c1_11_77 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 77 1 = true := by decide +kernel
theorem c1_11_78 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 78 1 = true := by decide +kernel
theorem c1_11_79 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 79 1 = true := by decide +kernel
theorem c1_11_80 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 80 1 = true := by decide +kernel
theorem c1_11_81 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 81 1 = true := by decide +kernel
theorem c1_11_82 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 82 1 = true := by decide +kernel
theorem c1_11_83 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 83 1 = true := by decide +kernel
theorem c1_11_84 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 84 1 = true := by decide +kernel
theorem c1_11_85 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 85 1 = true := by decide +kernel
theorem c1_11_86 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 86 1 = true := by decide +kernel
theorem c1_11_87 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 87 1 = true := by decide +kernel
theorem c1_11_88 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 88 1 = true := by decide +kernel
theorem c1_11_89 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 89 1 = true := by decide +kernel
theorem c1_11_90 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 90 1 = true := by decide +kernel
theorem c1_11_91 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 91 1 = true := by decide +kernel
theorem c1_11_92 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 92 1 = true := by decide +kernel
theorem c1_11_93 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 93 1 = true := by decide +kernel
theorem c1_11_94 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 94 1 = true := by decide +kernel
theorem c1_11_95 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 95 1 = true := by decide +kernel
theorem c1_11_96 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 96 1 = true := by decide +kernel
theorem c1_11_97 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 97 1 = true := by decide +kernel
theorem c1_11_98 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 98 1 = true := by decide +kernel
theorem c1_11_99 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 99 1 = true := by decide +kernel
theorem c1_11_100 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 100 1 = true := by decide +kernel
theorem c1_11_101 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 101 1 = true := by decide +kernel
theorem c1_11_102 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 102 1 = true := by decide +kernel
theorem c1_11_103 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 103 1 = true := by decide +kernel
theorem c1_11_104 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 104 1 = true := by decide +kernel
theorem c1_11_105 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 105 1 = true := by decide +kernel
theorem c1_11_106 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 106 1 = true := by decide +kernel
theorem c1_11_107 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 107 1 = true := by decide +kernel
theorem c1_11_108 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 108 1 = true := by decide +kernel
theorem c1_11_109 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 109 1 = true := by decide +kernel
theorem c1_11_110 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 110 1 = true := by decide +kernel
theorem c1_11_111 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 111 1 = true := by decide +kernel
theorem c1_11_112 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 112 1 = true := by decide +kernel
theorem c1_11_113 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 113 1 = true := by decide +kernel
theorem c1_11_114 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 114 1 = true := by decide +kernel
theorem c1_11_115 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 115 1 = true := by decide +kernel
theorem c1_11_116 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 116 1 = true := by decide +kernel
theorem c1_11_117 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 117 1 = true := by decide +kernel
theorem c1_11_118 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 118 1 = true := by decide +kernel
theorem c1_11_119 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 119 1 = true := by decide +kernel
theorem c1_11_120 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 120 1 = true := by decide +kernel
theorem c1_11_121 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 121 1 = true := by decide +kernel
theorem c1_11_122 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 122 1 = true := by decide +kernel
theorem c1_11_123 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 123 1 = true := by decide +kernel
theorem c1_11_124 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 124 1 = true := by decide +kernel
theorem c1_11_125 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 125 1 = true := by decide +kernel
theorem c1_11_126 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 126 1 = true := by decide +kernel
theorem c1_11_127 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 127 1 = true := by decide +kernel
theorem c1_11_128 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 128 1 = true := by decide +kernel
theorem c1_11_129 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 129 1 = true := by decide +kernel
theorem c1_11_130 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 130 1 = true := by decide +kernel
theorem c1_11_131 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 131 1 = true := by decide +kernel
theorem c1_11_132 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 132 1 = true := by decide +kernel
theorem c1_11_133 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 133 1 = true := by decide +kernel
theorem c1_11_134 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 134 1 = true := by decide +kernel
theorem c1_11_135 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 135 1 = true := by decide +kernel
theorem c1_11_136 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 136 1 = true := by decide +kernel
theorem c1_11_137 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 137 1 = true := by decide +kernel
theorem c1_11_138 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 138 1 = true := by decide +kernel
theorem c1_11_139 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 139 1 = true := by decide +kernel
theorem c1_11_140 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 140 1 = true := by decide +kernel
theorem c1_11_141 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 141 1 = true := by decide +kernel
theorem c1_11_142 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 142 1 = true := by decide +kernel
theorem c1_11_143 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 143 1 = true := by decide +kernel
theorem c1_11_144 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 144 1 = true := by decide +kernel
theorem c1_11_145 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 145 1 = true := by decide +kernel
theorem c1_11_146 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 146 1 = true := by decide +kernel
theorem c1_11_147 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 147 1 = true := by decide +kernel
theorem c1_11_148 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 148 1 = true := by decide +kernel
theorem c1_11_149 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 149 1 = true := by decide +kernel
theorem c1_11_150 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 150 1 = true := by decide +kernel
theorem c1_11_151 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 151 1 = true := by decide +kernel
theorem c1_11_152 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 152 1 = true := by decide +kernel
theorem c1_11_153 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 153 1 = true := by decide +kernel
theorem c1_11_154 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 154 1 = true := by decide +kernel
theorem c1_11_155 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 155 1 = true := by decide +kernel
theorem c1_11_156 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 156 1 = true := by decide +kernel
theorem c1_11_157 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 157 1 = true := by decide +kernel
theorem c1_11_158 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 158 1 = true := by decide +kernel
theorem c1_11_159 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 159 1 = true := by decide +kernel
theorem c1_11_160 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 160 1 = true := by decide +kernel
theorem c1_11_161 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 161 1 = true := by decide +kernel
theorem c1_11_162 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 162 1 = true := by decide +kernel
theorem c1_11_163 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 163 1 = true := by decide +kernel
theorem c1_11_164 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 164 1 = true := by decide +kernel
theorem c1_11_165 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 165 1 = true := by decide +kernel
theorem c1_11_166 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 166 1 = true := by decide +kernel
theorem c1_11_167 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 167 1 = true := by decide +kernel
theorem c1_11_168 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 168 1 = true := by decide +kernel
theorem c1_11_169 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 169 1 = true := by decide +kernel
theorem c1_11_170 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 170 1 = true := by decide +kernel
theorem c1_11_171 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 171 1 = true := by decide +kernel
theorem c1_11_172 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 172 1 = true := by decide +kernel
theorem c1_11_173 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 173 1 = true := by decide +kernel
theorem c1_11_174 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 174 1 = true := by decide +kernel
theorem c1_11_175 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 175 1 = true := by decide +kernel
theorem c1_11_176 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 176 1 = true := by decide +kernel
theorem c1_11_177 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 177 1 = true := by decide +kernel
theorem c1_11_178 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 178 1 = true := by decide +kernel
theorem c1_11_179 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 179 1 = true := by decide +kernel
theorem c1_11_180 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 180 1 = true := by decide +kernel
theorem c1_11_181 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 181 1 = true := by decide +kernel
theorem c1_11_182 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 182 1 = true := by decide +kernel
theorem c1_11_183 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 183 1 = true := by decide +kernel
theorem c1_11_184 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 184 1 = true := by decide +kernel
theorem c1_11_185 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 185 1 = true := by decide +kernel
theorem c1_11_186 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 186 1 = true := by decide +kernel
theorem c1_11_187 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 187 1 = true := by decide +kernel
theorem c1_11_188 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 188 1 = true := by decide +kernel
theorem c1_11_189 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 189 1 = true := by decide +kernel
theorem c1_11_190 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 190 1 = true := by decide +kernel
theorem c1_11_191 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 191 1 = true := by decide +kernel
theorem c1_11_192 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 192 1 = true := by decide +kernel
theorem c1_11_193 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 193 1 = true := by decide +kernel
theorem c1_11_194 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 194 1 = true := by decide +kernel
theorem c1_11_195 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 195 1 = true := by decide +kernel
theorem c1_11_196 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 196 1 = true := by decide +kernel
theorem c1_11_197 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 197 1 = true := by decide +kernel
theorem c1_11_198 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 198 1 = true := by decide +kernel
theorem c1_11_199 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 199 1 = true := by decide +kernel
theorem c1_11_200 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 200 1 = true := by decide +kernel
theorem c1_11_201 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 201 1 = true := by decide +kernel
theorem c1_11_202 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 202 1 = true := by decide +kernel
theorem c1_11_203 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 203 1 = true := by decide +kernel
theorem c1_11_204 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 204 1 = true := by decide +kernel
theorem c1_11_205 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 205 1 = true := by decide +kernel
theorem c1_11_206 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 206 1 = true := by decide +kernel
theorem c1_11_207 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 207 1 = true := by decide +kernel
theorem c1_11_208 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 208 1 = true := by decide +kernel
theorem c1_11_209 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 209 1 = true := by decide +kernel
theorem c1_11_210 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 210 1 = true := by decide +kernel
theorem c1_11_211 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 211 1 = true := by decide +kernel
theorem c1_11_212 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 212 1 = true := by decide +kernel
theorem c1_11_213 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 213 1 = true := by decide +kernel
theorem c1_11_214 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 214 1 = true := by decide +kernel
theorem c1_11_215 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 215 1 = true := by decide +kernel
theorem c1_11_216 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 216 1 = true := by decide +kernel
theorem c1_11_217 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 217 1 = true := by decide +kernel
theorem c1_11_218 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 218 1 = true := by decide +kernel
theorem c1_11_219 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 219 1 = true := by decide +kernel
theorem c1_11_220 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 220 1 = true := by decide +kernel
theorem c1_11_221 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 221 1 = true := by decide +kernel
theorem c1_11_222 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 222 1 = true := by decide +kernel
theorem c1_11_223 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 223 1 = true := by decide +kernel
theorem c1_11_224 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 224 1 = true := by decide +kernel
theorem c1_11_225 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 225 1 = true := by decide +kernel
theorem c1_11_226 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 226 1 = true := by decide +kernel
theorem c1_11_227 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 227 1 = true := by decide +kernel
theorem c1_11_228 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 228 1 = true := by decide +kernel
theorem c1_11_229 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 229 1 = true := by decide +kernel
theorem c1_11_230 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 230 1 = true := by decide +kernel
theorem c1_11_231 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 231 1 = true := by decide +kernel
theorem c1_11_232 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 232 1 = true := by decide +kernel
theorem c1_11_233 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 233 1 = true := by decide +kernel
theorem c1_11_234 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 234 1 = true := by decide +kernel
theorem c1_11_235 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 235 1 = true := by decide +kernel
theorem c1_11_236 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 236 1 = true := by decide +kernel
theorem c1_11_237 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 237 1 = true := by decide +kernel
theorem c1_11_238 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 238 1 = true := by decide +kernel
theorem c1_11_239 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 239 1 = true := by decide +kernel
theorem c1_11_240 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 240 1 = true := by decide +kernel
theorem c1_11_241 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 241 1 = true := by decide +kernel
theorem c1_11_242 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 242 1 = true := by decide +kernel
theorem c1_11_243 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 243 1 = true := by decide +kernel
theorem c1_11_244 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 244 1 = true := by decide +kernel
theorem c1_11_245 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 245 1 = true := by decide +kernel
theorem c1_11_246 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 246 1 = true := by decide +kernel
theorem c1_11_247 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 247 1 = true := by decide +kernel
theorem c1_11_248 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 248 1 = true := by decide +kernel
theorem c1_11_249 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 249 1 = true := by decide +kernel
theorem c1_11_250 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 250 1 = true := by decide +kernel
theorem c1_11_251 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 251 1 = true := by decide +kernel
theorem c1_11_252 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 252 1 = true := by decide +kernel
theorem c1_11_253 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 253 1 = true := by decide +kernel
theorem c1_11_254 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 254 1 = true := by decide +kernel
theorem c1_11_255 : rangeOK (cfg1L rl11 R1_41 kap_41_1 (0, 0)) 14 8 255 1 = true := by decide +kernel
theorem c2_11_0 : rangeOK (cfg2L rl11 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c2_11_1 : rangeOK (cfg2L rl11 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c2_11_2 : rangeOK (cfg2L rl11 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c2_11_3 : rangeOK (cfg2L rl11 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c2_11_4 : rangeOK (cfg2L rl11 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c2_11_5 : rangeOK (cfg2L rl11 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c2_11_6 : rangeOK (cfg2L rl11 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c2_11_7 : rangeOK (cfg2L rl11 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c2_11_8 : rangeOK (cfg2L rl11 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c2_11_9 : rangeOK (cfg2L rl11 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c2_11_10 : rangeOK (cfg2L rl11 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c2_11_11 : rangeOK (cfg2L rl11 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c2_11_12 : rangeOK (cfg2L rl11 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c2_11_13 : rangeOK (cfg2L rl11 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c2_11_14 : rangeOK (cfg2L rl11 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c2_11_15 : rangeOK (cfg2L rl11 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c2_11_16 : rangeOK (cfg2L rl11 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c2_11_17 : rangeOK (cfg2L rl11 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c2_11_18 : rangeOK (cfg2L rl11 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c2_11_19 : rangeOK (cfg2L rl11 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c2_11_20 : rangeOK (cfg2L rl11 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c2_11_21 : rangeOK (cfg2L rl11 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c2_11_22 : rangeOK (cfg2L rl11 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c2_11_23 : rangeOK (cfg2L rl11 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c2_11_24 : rangeOK (cfg2L rl11 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c2_11_25 : rangeOK (cfg2L rl11 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c2_11_26 : rangeOK (cfg2L rl11 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c2_11_27 : rangeOK (cfg2L rl11 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c2_11_28 : rangeOK (cfg2L rl11 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c2_11_29 : rangeOK (cfg2L rl11 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c2_11_30 : rangeOK (cfg2L rl11 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c2_11_31 : rangeOK (cfg2L rl11 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c2_11_32 : rangeOK (cfg2L rl11 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c2_11_33 : rangeOK (cfg2L rl11 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c2_11_34 : rangeOK (cfg2L rl11 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c2_11_35 : rangeOK (cfg2L rl11 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c2_11_36 : rangeOK (cfg2L rl11 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c2_11_37 : rangeOK (cfg2L rl11 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c2_11_38 : rangeOK (cfg2L rl11 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c2_11_39 : rangeOK (cfg2L rl11 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c2_11_40 : rangeOK (cfg2L rl11 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c2_11_41 : rangeOK (cfg2L rl11 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c2_11_42 : rangeOK (cfg2L rl11 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c2_11_43 : rangeOK (cfg2L rl11 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c2_11_44 : rangeOK (cfg2L rl11 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c2_11_45 : rangeOK (cfg2L rl11 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c2_11_46 : rangeOK (cfg2L rl11 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c2_11_47 : rangeOK (cfg2L rl11 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c2_11_48 : rangeOK (cfg2L rl11 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c2_11_49 : rangeOK (cfg2L rl11 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c2_11_50 : rangeOK (cfg2L rl11 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c2_11_51 : rangeOK (cfg2L rl11 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c2_11_52 : rangeOK (cfg2L rl11 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c2_11_53 : rangeOK (cfg2L rl11 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c2_11_54 : rangeOK (cfg2L rl11 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c2_11_55 : rangeOK (cfg2L rl11 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c2_11_56 : rangeOK (cfg2L rl11 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c2_11_57 : rangeOK (cfg2L rl11 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c2_11_58 : rangeOK (cfg2L rl11 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c2_11_59 : rangeOK (cfg2L rl11 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c2_11_60 : rangeOK (cfg2L rl11 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c2_11_61 : rangeOK (cfg2L rl11 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c2_11_62 : rangeOK (cfg2L rl11 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c2_11_63 : rangeOK (cfg2L rl11 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c2_11_64 : rangeOK (cfg2L rl11 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c2_11_65 : rangeOK (cfg2L rl11 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c2_11_66 : rangeOK (cfg2L rl11 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c2_11_67 : rangeOK (cfg2L rl11 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c2_11_68 : rangeOK (cfg2L rl11 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c2_11_69 : rangeOK (cfg2L rl11 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c2_11_70 : rangeOK (cfg2L rl11 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c2_11_71 : rangeOK (cfg2L rl11 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c2_11_72 : rangeOK (cfg2L rl11 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c2_11_73 : rangeOK (cfg2L rl11 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c2_11_74 : rangeOK (cfg2L rl11 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c2_11_75 : rangeOK (cfg2L rl11 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c2_11_76 : rangeOK (cfg2L rl11 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c2_11_77 : rangeOK (cfg2L rl11 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c2_11_78 : rangeOK (cfg2L rl11 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c2_11_79 : rangeOK (cfg2L rl11 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c2_11_80 : rangeOK (cfg2L rl11 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c2_11_81 : rangeOK (cfg2L rl11 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c2_11_82 : rangeOK (cfg2L rl11 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c2_11_83 : rangeOK (cfg2L rl11 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c2_11_84 : rangeOK (cfg2L rl11 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c2_11_85 : rangeOK (cfg2L rl11 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c2_11_86 : rangeOK (cfg2L rl11 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c2_11_87 : rangeOK (cfg2L rl11 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c2_11_88 : rangeOK (cfg2L rl11 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c2_11_89 : rangeOK (cfg2L rl11 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c2_11_90 : rangeOK (cfg2L rl11 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c2_11_91 : rangeOK (cfg2L rl11 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c2_11_92 : rangeOK (cfg2L rl11 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c2_11_93 : rangeOK (cfg2L rl11 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c2_11_94 : rangeOK (cfg2L rl11 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c2_11_95 : rangeOK (cfg2L rl11 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c2_11_96 : rangeOK (cfg2L rl11 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c2_11_97 : rangeOK (cfg2L rl11 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c2_11_98 : rangeOK (cfg2L rl11 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c2_11_99 : rangeOK (cfg2L rl11 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c2_11_100 : rangeOK (cfg2L rl11 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c2_11_101 : rangeOK (cfg2L rl11 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c2_11_102 : rangeOK (cfg2L rl11 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c2_11_103 : rangeOK (cfg2L rl11 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c2_11_104 : rangeOK (cfg2L rl11 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c2_11_105 : rangeOK (cfg2L rl11 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c2_11_106 : rangeOK (cfg2L rl11 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c2_11_107 : rangeOK (cfg2L rl11 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c2_11_108 : rangeOK (cfg2L rl11 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c2_11_109 : rangeOK (cfg2L rl11 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c2_11_110 : rangeOK (cfg2L rl11 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c2_11_111 : rangeOK (cfg2L rl11 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c2_11_112 : rangeOK (cfg2L rl11 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c2_11_113 : rangeOK (cfg2L rl11 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c2_11_114 : rangeOK (cfg2L rl11 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c2_11_115 : rangeOK (cfg2L rl11 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c2_11_116 : rangeOK (cfg2L rl11 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c2_11_117 : rangeOK (cfg2L rl11 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c2_11_118 : rangeOK (cfg2L rl11 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c2_11_119 : rangeOK (cfg2L rl11 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c2_11_120 : rangeOK (cfg2L rl11 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c2_11_121 : rangeOK (cfg2L rl11 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c2_11_122 : rangeOK (cfg2L rl11 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c2_11_123 : rangeOK (cfg2L rl11 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c2_11_124 : rangeOK (cfg2L rl11 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c2_11_125 : rangeOK (cfg2L rl11 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c2_11_126 : rangeOK (cfg2L rl11 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c2_11_127 : rangeOK (cfg2L rl11 (1, 8)) 14 7 127 1 = true := by decide +kernel

end BoydTeam.T6.S41
