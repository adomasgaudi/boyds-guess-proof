/- T6 (AI-only, unrefereed). Kernel checks for certificate #3 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl3 : RawL := ⟨1, 1, [(1, (5387, 6250)), (2, (6137, 100000)), (4, (1939, 100000)), (5, (2407, 100000)), (6, (33379, 100000)), (7, (283, 25000)), (8, (1741, 100000)), (9, (1017, 20000)), (10, (5933, 50000)), (12, (697, 10000)), (14, (9241, 100000)), (15, (15189, 100000)), (18, (163, 100000)), (20, (681, 50000)), (21, (491, 6250)), (22, (311, 12500)), (26, (4397, 100000)), (30, (147, 100000)), (33, (1877, 50000)), (34, (689, 50000)), (35, (81, 20000)), (39, (599, 50000)), (55, (43, 20000)), (57, (99, 100000)), (62, (2, 3125)), (69, (161, 50000))], (-93949, 100000), (33609, 25000), (26887, 20000), (-100419, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_3_0 : rangeOK (cfg0L rl3 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c0_3_1 : rangeOK (cfg0L rl3 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c0_3_2 : rangeOK (cfg0L rl3 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c0_3_3 : rangeOK (cfg0L rl3 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c0_3_4 : rangeOK (cfg0L rl3 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c0_3_5 : rangeOK (cfg0L rl3 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c0_3_6 : rangeOK (cfg0L rl3 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c0_3_7 : rangeOK (cfg0L rl3 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c0_3_8 : rangeOK (cfg0L rl3 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c0_3_9 : rangeOK (cfg0L rl3 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c0_3_10 : rangeOK (cfg0L rl3 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c0_3_11 : rangeOK (cfg0L rl3 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c0_3_12 : rangeOK (cfg0L rl3 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c0_3_13 : rangeOK (cfg0L rl3 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c0_3_14 : rangeOK (cfg0L rl3 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c0_3_15 : rangeOK (cfg0L rl3 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c0_3_16 : rangeOK (cfg0L rl3 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c0_3_17 : rangeOK (cfg0L rl3 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c0_3_18 : rangeOK (cfg0L rl3 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c0_3_19 : rangeOK (cfg0L rl3 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c0_3_20 : rangeOK (cfg0L rl3 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c0_3_21 : rangeOK (cfg0L rl3 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c0_3_22 : rangeOK (cfg0L rl3 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c0_3_23 : rangeOK (cfg0L rl3 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c0_3_24 : rangeOK (cfg0L rl3 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c0_3_25 : rangeOK (cfg0L rl3 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c0_3_26 : rangeOK (cfg0L rl3 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c0_3_27 : rangeOK (cfg0L rl3 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c0_3_28 : rangeOK (cfg0L rl3 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c0_3_29 : rangeOK (cfg0L rl3 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c0_3_30 : rangeOK (cfg0L rl3 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c0_3_31 : rangeOK (cfg0L rl3 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c0_3_32 : rangeOK (cfg0L rl3 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c0_3_33 : rangeOK (cfg0L rl3 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c0_3_34 : rangeOK (cfg0L rl3 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c0_3_35 : rangeOK (cfg0L rl3 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c0_3_36 : rangeOK (cfg0L rl3 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c0_3_37 : rangeOK (cfg0L rl3 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c0_3_38 : rangeOK (cfg0L rl3 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c0_3_39 : rangeOK (cfg0L rl3 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c0_3_40 : rangeOK (cfg0L rl3 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c0_3_41 : rangeOK (cfg0L rl3 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c0_3_42 : rangeOK (cfg0L rl3 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c0_3_43 : rangeOK (cfg0L rl3 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c0_3_44 : rangeOK (cfg0L rl3 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c0_3_45 : rangeOK (cfg0L rl3 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c0_3_46 : rangeOK (cfg0L rl3 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c0_3_47 : rangeOK (cfg0L rl3 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c0_3_48 : rangeOK (cfg0L rl3 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c0_3_49 : rangeOK (cfg0L rl3 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c0_3_50 : rangeOK (cfg0L rl3 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c0_3_51 : rangeOK (cfg0L rl3 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c0_3_52 : rangeOK (cfg0L rl3 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c0_3_53 : rangeOK (cfg0L rl3 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c0_3_54 : rangeOK (cfg0L rl3 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c0_3_55 : rangeOK (cfg0L rl3 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c0_3_56 : rangeOK (cfg0L rl3 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c0_3_57 : rangeOK (cfg0L rl3 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c0_3_58 : rangeOK (cfg0L rl3 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c0_3_59 : rangeOK (cfg0L rl3 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c0_3_60 : rangeOK (cfg0L rl3 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c0_3_61 : rangeOK (cfg0L rl3 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c0_3_62 : rangeOK (cfg0L rl3 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c0_3_63 : rangeOK (cfg0L rl3 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c0_3_64 : rangeOK (cfg0L rl3 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c0_3_65 : rangeOK (cfg0L rl3 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c0_3_66 : rangeOK (cfg0L rl3 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c0_3_67 : rangeOK (cfg0L rl3 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c0_3_68 : rangeOK (cfg0L rl3 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c0_3_69 : rangeOK (cfg0L rl3 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c0_3_70 : rangeOK (cfg0L rl3 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c0_3_71 : rangeOK (cfg0L rl3 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c0_3_72 : rangeOK (cfg0L rl3 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c0_3_73 : rangeOK (cfg0L rl3 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c0_3_74 : rangeOK (cfg0L rl3 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c0_3_75 : rangeOK (cfg0L rl3 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c0_3_76 : rangeOK (cfg0L rl3 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c0_3_77 : rangeOK (cfg0L rl3 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c0_3_78 : rangeOK (cfg0L rl3 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c0_3_79 : rangeOK (cfg0L rl3 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c0_3_80 : rangeOK (cfg0L rl3 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c0_3_81 : rangeOK (cfg0L rl3 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c0_3_82 : rangeOK (cfg0L rl3 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c0_3_83 : rangeOK (cfg0L rl3 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c0_3_84 : rangeOK (cfg0L rl3 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c0_3_85 : rangeOK (cfg0L rl3 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c0_3_86 : rangeOK (cfg0L rl3 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c0_3_87 : rangeOK (cfg0L rl3 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c0_3_88 : rangeOK (cfg0L rl3 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c0_3_89 : rangeOK (cfg0L rl3 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c0_3_90 : rangeOK (cfg0L rl3 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c0_3_91 : rangeOK (cfg0L rl3 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c0_3_92 : rangeOK (cfg0L rl3 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c0_3_93 : rangeOK (cfg0L rl3 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c0_3_94 : rangeOK (cfg0L rl3 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c0_3_95 : rangeOK (cfg0L rl3 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c0_3_96 : rangeOK (cfg0L rl3 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c0_3_97 : rangeOK (cfg0L rl3 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c0_3_98 : rangeOK (cfg0L rl3 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c0_3_99 : rangeOK (cfg0L rl3 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c0_3_100 : rangeOK (cfg0L rl3 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c0_3_101 : rangeOK (cfg0L rl3 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c0_3_102 : rangeOK (cfg0L rl3 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c0_3_103 : rangeOK (cfg0L rl3 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c0_3_104 : rangeOK (cfg0L rl3 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c0_3_105 : rangeOK (cfg0L rl3 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c0_3_106 : rangeOK (cfg0L rl3 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c0_3_107 : rangeOK (cfg0L rl3 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c0_3_108 : rangeOK (cfg0L rl3 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c0_3_109 : rangeOK (cfg0L rl3 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c0_3_110 : rangeOK (cfg0L rl3 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c0_3_111 : rangeOK (cfg0L rl3 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c0_3_112 : rangeOK (cfg0L rl3 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c0_3_113 : rangeOK (cfg0L rl3 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c0_3_114 : rangeOK (cfg0L rl3 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c0_3_115 : rangeOK (cfg0L rl3 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c0_3_116 : rangeOK (cfg0L rl3 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c0_3_117 : rangeOK (cfg0L rl3 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c0_3_118 : rangeOK (cfg0L rl3 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c0_3_119 : rangeOK (cfg0L rl3 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c0_3_120 : rangeOK (cfg0L rl3 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c0_3_121 : rangeOK (cfg0L rl3 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c0_3_122 : rangeOK (cfg0L rl3 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c0_3_123 : rangeOK (cfg0L rl3 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c0_3_124 : rangeOK (cfg0L rl3 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c0_3_125 : rangeOK (cfg0L rl3 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c0_3_126 : rangeOK (cfg0L rl3 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c0_3_127 : rangeOK (cfg0L rl3 (1, 8)) 14 7 127 1 = true := by decide +kernel
theorem c1_3_0 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 0 1 = true := by decide +kernel
theorem c1_3_1 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 1 1 = true := by decide +kernel
theorem c1_3_2 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 2 1 = true := by decide +kernel
theorem c1_3_3 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 3 1 = true := by decide +kernel
theorem c1_3_4 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 4 1 = true := by decide +kernel
theorem c1_3_5 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 5 1 = true := by decide +kernel
theorem c1_3_6 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 6 1 = true := by decide +kernel
theorem c1_3_7 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 7 1 = true := by decide +kernel
theorem c1_3_8 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 8 1 = true := by decide +kernel
theorem c1_3_9 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 9 1 = true := by decide +kernel
theorem c1_3_10 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 10 1 = true := by decide +kernel
theorem c1_3_11 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 11 1 = true := by decide +kernel
theorem c1_3_12 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 12 1 = true := by decide +kernel
theorem c1_3_13 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 13 1 = true := by decide +kernel
theorem c1_3_14 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 14 1 = true := by decide +kernel
theorem c1_3_15 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 15 1 = true := by decide +kernel
theorem c1_3_16 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 16 1 = true := by decide +kernel
theorem c1_3_17 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 17 1 = true := by decide +kernel
theorem c1_3_18 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 18 1 = true := by decide +kernel
theorem c1_3_19 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 19 1 = true := by decide +kernel
theorem c1_3_20 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 20 1 = true := by decide +kernel
theorem c1_3_21 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 21 1 = true := by decide +kernel
theorem c1_3_22 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 22 1 = true := by decide +kernel
theorem c1_3_23 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 23 1 = true := by decide +kernel
theorem c1_3_24 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 24 1 = true := by decide +kernel
theorem c1_3_25 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 25 1 = true := by decide +kernel
theorem c1_3_26 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 26 1 = true := by decide +kernel
theorem c1_3_27 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 27 1 = true := by decide +kernel
theorem c1_3_28 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 28 1 = true := by decide +kernel
theorem c1_3_29 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 29 1 = true := by decide +kernel
theorem c1_3_30 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 30 1 = true := by decide +kernel
theorem c1_3_31 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 31 1 = true := by decide +kernel
theorem c1_3_32 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 32 1 = true := by decide +kernel
theorem c1_3_33 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 33 1 = true := by decide +kernel
theorem c1_3_34 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 34 1 = true := by decide +kernel
theorem c1_3_35 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 35 1 = true := by decide +kernel
theorem c1_3_36 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 36 1 = true := by decide +kernel
theorem c1_3_37 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 37 1 = true := by decide +kernel
theorem c1_3_38 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 38 1 = true := by decide +kernel
theorem c1_3_39 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 39 1 = true := by decide +kernel
theorem c1_3_40 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 40 1 = true := by decide +kernel
theorem c1_3_41 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 41 1 = true := by decide +kernel
theorem c1_3_42 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 42 1 = true := by decide +kernel
theorem c1_3_43 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 43 1 = true := by decide +kernel
theorem c1_3_44 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 44 1 = true := by decide +kernel
theorem c1_3_45 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 45 1 = true := by decide +kernel
theorem c1_3_46 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 46 1 = true := by decide +kernel
theorem c1_3_47 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 47 1 = true := by decide +kernel
theorem c1_3_48 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 48 1 = true := by decide +kernel
theorem c1_3_49 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 49 1 = true := by decide +kernel
theorem c1_3_50 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 50 1 = true := by decide +kernel
theorem c1_3_51 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 51 1 = true := by decide +kernel
theorem c1_3_52 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 52 1 = true := by decide +kernel
theorem c1_3_53 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 53 1 = true := by decide +kernel
theorem c1_3_54 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 54 1 = true := by decide +kernel
theorem c1_3_55 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 55 1 = true := by decide +kernel
theorem c1_3_56 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 56 1 = true := by decide +kernel
theorem c1_3_57 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 57 1 = true := by decide +kernel
theorem c1_3_58 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 58 1 = true := by decide +kernel
theorem c1_3_59 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 59 1 = true := by decide +kernel
theorem c1_3_60 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 60 1 = true := by decide +kernel
theorem c1_3_61 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 61 1 = true := by decide +kernel
theorem c1_3_62 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 62 1 = true := by decide +kernel
theorem c1_3_63 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 63 1 = true := by decide +kernel
theorem c1_3_64 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 64 1 = true := by decide +kernel
theorem c1_3_65 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 65 1 = true := by decide +kernel
theorem c1_3_66 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 66 1 = true := by decide +kernel
theorem c1_3_67 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 67 1 = true := by decide +kernel
theorem c1_3_68 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 68 1 = true := by decide +kernel
theorem c1_3_69 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 69 1 = true := by decide +kernel
theorem c1_3_70 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 70 1 = true := by decide +kernel
theorem c1_3_71 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 71 1 = true := by decide +kernel
theorem c1_3_72 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 72 1 = true := by decide +kernel
theorem c1_3_73 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 73 1 = true := by decide +kernel
theorem c1_3_74 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 74 1 = true := by decide +kernel
theorem c1_3_75 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 75 1 = true := by decide +kernel
theorem c1_3_76 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 76 1 = true := by decide +kernel
theorem c1_3_77 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 77 1 = true := by decide +kernel
theorem c1_3_78 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 78 1 = true := by decide +kernel
theorem c1_3_79 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 79 1 = true := by decide +kernel
theorem c1_3_80 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 80 1 = true := by decide +kernel
theorem c1_3_81 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 81 1 = true := by decide +kernel
theorem c1_3_82 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 82 1 = true := by decide +kernel
theorem c1_3_83 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 83 1 = true := by decide +kernel
theorem c1_3_84 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 84 1 = true := by decide +kernel
theorem c1_3_85 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 85 1 = true := by decide +kernel
theorem c1_3_86 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 86 1 = true := by decide +kernel
theorem c1_3_87 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 87 1 = true := by decide +kernel
theorem c1_3_88 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 88 1 = true := by decide +kernel
theorem c1_3_89 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 89 1 = true := by decide +kernel
theorem c1_3_90 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 90 1 = true := by decide +kernel
theorem c1_3_91 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 91 1 = true := by decide +kernel
theorem c1_3_92 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 92 1 = true := by decide +kernel
theorem c1_3_93 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 93 1 = true := by decide +kernel
theorem c1_3_94 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 94 1 = true := by decide +kernel
theorem c1_3_95 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 95 1 = true := by decide +kernel
theorem c1_3_96 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 96 1 = true := by decide +kernel
theorem c1_3_97 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 97 1 = true := by decide +kernel
theorem c1_3_98 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 98 1 = true := by decide +kernel
theorem c1_3_99 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 99 1 = true := by decide +kernel
theorem c1_3_100 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 100 1 = true := by decide +kernel
theorem c1_3_101 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 101 1 = true := by decide +kernel
theorem c1_3_102 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 102 1 = true := by decide +kernel
theorem c1_3_103 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 103 1 = true := by decide +kernel
theorem c1_3_104 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 104 1 = true := by decide +kernel
theorem c1_3_105 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 105 1 = true := by decide +kernel
theorem c1_3_106 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 106 1 = true := by decide +kernel
theorem c1_3_107 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 107 1 = true := by decide +kernel
theorem c1_3_108 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 108 1 = true := by decide +kernel
theorem c1_3_109 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 109 1 = true := by decide +kernel
theorem c1_3_110 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 110 1 = true := by decide +kernel
theorem c1_3_111 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 111 1 = true := by decide +kernel
theorem c1_3_112 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 112 1 = true := by decide +kernel
theorem c1_3_113 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 113 1 = true := by decide +kernel
theorem c1_3_114 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 114 1 = true := by decide +kernel
theorem c1_3_115 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 115 1 = true := by decide +kernel
theorem c1_3_116 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 116 1 = true := by decide +kernel
theorem c1_3_117 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 117 1 = true := by decide +kernel
theorem c1_3_118 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 118 1 = true := by decide +kernel
theorem c1_3_119 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 119 1 = true := by decide +kernel
theorem c1_3_120 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 120 1 = true := by decide +kernel
theorem c1_3_121 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 121 1 = true := by decide +kernel
theorem c1_3_122 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 122 1 = true := by decide +kernel
theorem c1_3_123 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 123 1 = true := by decide +kernel
theorem c1_3_124 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 124 1 = true := by decide +kernel
theorem c1_3_125 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 125 1 = true := by decide +kernel
theorem c1_3_126 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 126 1 = true := by decide +kernel
theorem c1_3_127 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 127 1 = true := by decide +kernel
theorem c1_3_128 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 128 1 = true := by decide +kernel
theorem c1_3_129 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 129 1 = true := by decide +kernel
theorem c1_3_130 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 130 1 = true := by decide +kernel
theorem c1_3_131 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 131 1 = true := by decide +kernel
theorem c1_3_132 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 132 1 = true := by decide +kernel
theorem c1_3_133 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 133 1 = true := by decide +kernel
theorem c1_3_134 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 134 1 = true := by decide +kernel
theorem c1_3_135 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 135 1 = true := by decide +kernel
theorem c1_3_136 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 136 1 = true := by decide +kernel
theorem c1_3_137 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 137 1 = true := by decide +kernel
theorem c1_3_138 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 138 1 = true := by decide +kernel
theorem c1_3_139 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 139 1 = true := by decide +kernel
theorem c1_3_140 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 140 1 = true := by decide +kernel
theorem c1_3_141 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 141 1 = true := by decide +kernel
theorem c1_3_142 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 142 1 = true := by decide +kernel
theorem c1_3_143 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 143 1 = true := by decide +kernel
theorem c1_3_144 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 144 1 = true := by decide +kernel
theorem c1_3_145 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 145 1 = true := by decide +kernel
theorem c1_3_146 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 146 1 = true := by decide +kernel
theorem c1_3_147 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 147 1 = true := by decide +kernel
theorem c1_3_148 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 148 1 = true := by decide +kernel
theorem c1_3_149 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 149 1 = true := by decide +kernel
theorem c1_3_150 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 150 1 = true := by decide +kernel
theorem c1_3_151 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 151 1 = true := by decide +kernel
theorem c1_3_152 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 152 1 = true := by decide +kernel
theorem c1_3_153 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 153 1 = true := by decide +kernel
theorem c1_3_154 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 154 1 = true := by decide +kernel
theorem c1_3_155 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 155 1 = true := by decide +kernel
theorem c1_3_156 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 156 1 = true := by decide +kernel
theorem c1_3_157 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 157 1 = true := by decide +kernel
theorem c1_3_158 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 158 1 = true := by decide +kernel
theorem c1_3_159 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 159 1 = true := by decide +kernel
theorem c1_3_160 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 160 1 = true := by decide +kernel
theorem c1_3_161 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 161 1 = true := by decide +kernel
theorem c1_3_162 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 162 1 = true := by decide +kernel
theorem c1_3_163 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 163 1 = true := by decide +kernel
theorem c1_3_164 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 164 1 = true := by decide +kernel
theorem c1_3_165 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 165 1 = true := by decide +kernel
theorem c1_3_166 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 166 1 = true := by decide +kernel
theorem c1_3_167 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 167 1 = true := by decide +kernel
theorem c1_3_168 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 168 1 = true := by decide +kernel
theorem c1_3_169 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 169 1 = true := by decide +kernel
theorem c1_3_170 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 170 1 = true := by decide +kernel
theorem c1_3_171 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 171 1 = true := by decide +kernel
theorem c1_3_172 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 172 1 = true := by decide +kernel
theorem c1_3_173 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 173 1 = true := by decide +kernel
theorem c1_3_174 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 174 1 = true := by decide +kernel
theorem c1_3_175 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 175 1 = true := by decide +kernel
theorem c1_3_176 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 176 1 = true := by decide +kernel
theorem c1_3_177 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 177 1 = true := by decide +kernel
theorem c1_3_178 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 178 1 = true := by decide +kernel
theorem c1_3_179 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 179 1 = true := by decide +kernel
theorem c1_3_180 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 180 1 = true := by decide +kernel
theorem c1_3_181 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 181 1 = true := by decide +kernel
theorem c1_3_182 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 182 1 = true := by decide +kernel
theorem c1_3_183 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 183 1 = true := by decide +kernel
theorem c1_3_184 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 184 1 = true := by decide +kernel
theorem c1_3_185 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 185 1 = true := by decide +kernel
theorem c1_3_186 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 186 1 = true := by decide +kernel
theorem c1_3_187 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 187 1 = true := by decide +kernel
theorem c1_3_188 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 188 1 = true := by decide +kernel
theorem c1_3_189 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 189 1 = true := by decide +kernel
theorem c1_3_190 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 190 1 = true := by decide +kernel
theorem c1_3_191 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 191 1 = true := by decide +kernel
theorem c1_3_192 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 192 1 = true := by decide +kernel
theorem c1_3_193 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 193 1 = true := by decide +kernel
theorem c1_3_194 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 194 1 = true := by decide +kernel
theorem c1_3_195 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 195 1 = true := by decide +kernel
theorem c1_3_196 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 196 1 = true := by decide +kernel
theorem c1_3_197 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 197 1 = true := by decide +kernel
theorem c1_3_198 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 198 1 = true := by decide +kernel
theorem c1_3_199 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 199 1 = true := by decide +kernel
theorem c1_3_200 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 200 1 = true := by decide +kernel
theorem c1_3_201 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 201 1 = true := by decide +kernel
theorem c1_3_202 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 202 1 = true := by decide +kernel
theorem c1_3_203 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 203 1 = true := by decide +kernel
theorem c1_3_204 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 204 1 = true := by decide +kernel
theorem c1_3_205 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 205 1 = true := by decide +kernel
theorem c1_3_206 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 206 1 = true := by decide +kernel
theorem c1_3_207 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 207 1 = true := by decide +kernel
theorem c1_3_208 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 208 1 = true := by decide +kernel
theorem c1_3_209 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 209 1 = true := by decide +kernel
theorem c1_3_210 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 210 1 = true := by decide +kernel
theorem c1_3_211 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 211 1 = true := by decide +kernel
theorem c1_3_212 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 212 1 = true := by decide +kernel
theorem c1_3_213 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 213 1 = true := by decide +kernel
theorem c1_3_214 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 214 1 = true := by decide +kernel
theorem c1_3_215 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 215 1 = true := by decide +kernel
theorem c1_3_216 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 216 1 = true := by decide +kernel
theorem c1_3_217 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 217 1 = true := by decide +kernel
theorem c1_3_218 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 218 1 = true := by decide +kernel
theorem c1_3_219 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 219 1 = true := by decide +kernel
theorem c1_3_220 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 220 1 = true := by decide +kernel
theorem c1_3_221 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 221 1 = true := by decide +kernel
theorem c1_3_222 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 222 1 = true := by decide +kernel
theorem c1_3_223 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 223 1 = true := by decide +kernel
theorem c1_3_224 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 224 1 = true := by decide +kernel
theorem c1_3_225 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 225 1 = true := by decide +kernel
theorem c1_3_226 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 226 1 = true := by decide +kernel
theorem c1_3_227 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 227 1 = true := by decide +kernel
theorem c1_3_228 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 228 1 = true := by decide +kernel
theorem c1_3_229 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 229 1 = true := by decide +kernel
theorem c1_3_230 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 230 1 = true := by decide +kernel
theorem c1_3_231 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 231 1 = true := by decide +kernel
theorem c1_3_232 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 232 1 = true := by decide +kernel
theorem c1_3_233 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 233 1 = true := by decide +kernel
theorem c1_3_234 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 234 1 = true := by decide +kernel
theorem c1_3_235 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 235 1 = true := by decide +kernel
theorem c1_3_236 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 236 1 = true := by decide +kernel
theorem c1_3_237 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 237 1 = true := by decide +kernel
theorem c1_3_238 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 238 1 = true := by decide +kernel
theorem c1_3_239 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 239 1 = true := by decide +kernel
theorem c1_3_240 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 240 1 = true := by decide +kernel
theorem c1_3_241 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 241 1 = true := by decide +kernel
theorem c1_3_242 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 242 1 = true := by decide +kernel
theorem c1_3_243 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 243 1 = true := by decide +kernel
theorem c1_3_244 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 244 1 = true := by decide +kernel
theorem c1_3_245 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 245 1 = true := by decide +kernel
theorem c1_3_246 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 246 1 = true := by decide +kernel
theorem c1_3_247 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 247 1 = true := by decide +kernel
theorem c1_3_248 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 248 1 = true := by decide +kernel
theorem c1_3_249 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 249 1 = true := by decide +kernel
theorem c1_3_250 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 250 1 = true := by decide +kernel
theorem c1_3_251 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 251 1 = true := by decide +kernel
theorem c1_3_252 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 252 1 = true := by decide +kernel
theorem c1_3_253 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 253 1 = true := by decide +kernel
theorem c1_3_254 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 254 1 = true := by decide +kernel
theorem c1_3_255 : rangeOK (cfg1L rl3 R1_41 kap_41_1 (0, 0)) 14 8 255 1 = true := by decide +kernel
theorem c2_3_0 : rangeOK (cfg2L rl3 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c2_3_1 : rangeOK (cfg2L rl3 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c2_3_2 : rangeOK (cfg2L rl3 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c2_3_3 : rangeOK (cfg2L rl3 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c2_3_4 : rangeOK (cfg2L rl3 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c2_3_5 : rangeOK (cfg2L rl3 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c2_3_6 : rangeOK (cfg2L rl3 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c2_3_7 : rangeOK (cfg2L rl3 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c2_3_8 : rangeOK (cfg2L rl3 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c2_3_9 : rangeOK (cfg2L rl3 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c2_3_10 : rangeOK (cfg2L rl3 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c2_3_11 : rangeOK (cfg2L rl3 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c2_3_12 : rangeOK (cfg2L rl3 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c2_3_13 : rangeOK (cfg2L rl3 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c2_3_14 : rangeOK (cfg2L rl3 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c2_3_15 : rangeOK (cfg2L rl3 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c2_3_16 : rangeOK (cfg2L rl3 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c2_3_17 : rangeOK (cfg2L rl3 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c2_3_18 : rangeOK (cfg2L rl3 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c2_3_19 : rangeOK (cfg2L rl3 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c2_3_20 : rangeOK (cfg2L rl3 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c2_3_21 : rangeOK (cfg2L rl3 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c2_3_22 : rangeOK (cfg2L rl3 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c2_3_23 : rangeOK (cfg2L rl3 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c2_3_24 : rangeOK (cfg2L rl3 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c2_3_25 : rangeOK (cfg2L rl3 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c2_3_26 : rangeOK (cfg2L rl3 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c2_3_27 : rangeOK (cfg2L rl3 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c2_3_28 : rangeOK (cfg2L rl3 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c2_3_29 : rangeOK (cfg2L rl3 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c2_3_30 : rangeOK (cfg2L rl3 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c2_3_31 : rangeOK (cfg2L rl3 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c2_3_32 : rangeOK (cfg2L rl3 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c2_3_33 : rangeOK (cfg2L rl3 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c2_3_34 : rangeOK (cfg2L rl3 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c2_3_35 : rangeOK (cfg2L rl3 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c2_3_36 : rangeOK (cfg2L rl3 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c2_3_37 : rangeOK (cfg2L rl3 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c2_3_38 : rangeOK (cfg2L rl3 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c2_3_39 : rangeOK (cfg2L rl3 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c2_3_40 : rangeOK (cfg2L rl3 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c2_3_41 : rangeOK (cfg2L rl3 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c2_3_42 : rangeOK (cfg2L rl3 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c2_3_43 : rangeOK (cfg2L rl3 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c2_3_44 : rangeOK (cfg2L rl3 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c2_3_45 : rangeOK (cfg2L rl3 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c2_3_46 : rangeOK (cfg2L rl3 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c2_3_47 : rangeOK (cfg2L rl3 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c2_3_48 : rangeOK (cfg2L rl3 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c2_3_49 : rangeOK (cfg2L rl3 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c2_3_50 : rangeOK (cfg2L rl3 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c2_3_51 : rangeOK (cfg2L rl3 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c2_3_52 : rangeOK (cfg2L rl3 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c2_3_53 : rangeOK (cfg2L rl3 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c2_3_54 : rangeOK (cfg2L rl3 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c2_3_55 : rangeOK (cfg2L rl3 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c2_3_56 : rangeOK (cfg2L rl3 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c2_3_57 : rangeOK (cfg2L rl3 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c2_3_58 : rangeOK (cfg2L rl3 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c2_3_59 : rangeOK (cfg2L rl3 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c2_3_60 : rangeOK (cfg2L rl3 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c2_3_61 : rangeOK (cfg2L rl3 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c2_3_62 : rangeOK (cfg2L rl3 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c2_3_63 : rangeOK (cfg2L rl3 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c2_3_64 : rangeOK (cfg2L rl3 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c2_3_65 : rangeOK (cfg2L rl3 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c2_3_66 : rangeOK (cfg2L rl3 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c2_3_67 : rangeOK (cfg2L rl3 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c2_3_68 : rangeOK (cfg2L rl3 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c2_3_69 : rangeOK (cfg2L rl3 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c2_3_70 : rangeOK (cfg2L rl3 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c2_3_71 : rangeOK (cfg2L rl3 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c2_3_72 : rangeOK (cfg2L rl3 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c2_3_73 : rangeOK (cfg2L rl3 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c2_3_74 : rangeOK (cfg2L rl3 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c2_3_75 : rangeOK (cfg2L rl3 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c2_3_76 : rangeOK (cfg2L rl3 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c2_3_77 : rangeOK (cfg2L rl3 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c2_3_78 : rangeOK (cfg2L rl3 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c2_3_79 : rangeOK (cfg2L rl3 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c2_3_80 : rangeOK (cfg2L rl3 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c2_3_81 : rangeOK (cfg2L rl3 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c2_3_82 : rangeOK (cfg2L rl3 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c2_3_83 : rangeOK (cfg2L rl3 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c2_3_84 : rangeOK (cfg2L rl3 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c2_3_85 : rangeOK (cfg2L rl3 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c2_3_86 : rangeOK (cfg2L rl3 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c2_3_87 : rangeOK (cfg2L rl3 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c2_3_88 : rangeOK (cfg2L rl3 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c2_3_89 : rangeOK (cfg2L rl3 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c2_3_90 : rangeOK (cfg2L rl3 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c2_3_91 : rangeOK (cfg2L rl3 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c2_3_92 : rangeOK (cfg2L rl3 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c2_3_93 : rangeOK (cfg2L rl3 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c2_3_94 : rangeOK (cfg2L rl3 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c2_3_95 : rangeOK (cfg2L rl3 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c2_3_96 : rangeOK (cfg2L rl3 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c2_3_97 : rangeOK (cfg2L rl3 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c2_3_98 : rangeOK (cfg2L rl3 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c2_3_99 : rangeOK (cfg2L rl3 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c2_3_100 : rangeOK (cfg2L rl3 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c2_3_101 : rangeOK (cfg2L rl3 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c2_3_102 : rangeOK (cfg2L rl3 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c2_3_103 : rangeOK (cfg2L rl3 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c2_3_104 : rangeOK (cfg2L rl3 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c2_3_105 : rangeOK (cfg2L rl3 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c2_3_106 : rangeOK (cfg2L rl3 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c2_3_107 : rangeOK (cfg2L rl3 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c2_3_108 : rangeOK (cfg2L rl3 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c2_3_109 : rangeOK (cfg2L rl3 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c2_3_110 : rangeOK (cfg2L rl3 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c2_3_111 : rangeOK (cfg2L rl3 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c2_3_112 : rangeOK (cfg2L rl3 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c2_3_113 : rangeOK (cfg2L rl3 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c2_3_114 : rangeOK (cfg2L rl3 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c2_3_115 : rangeOK (cfg2L rl3 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c2_3_116 : rangeOK (cfg2L rl3 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c2_3_117 : rangeOK (cfg2L rl3 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c2_3_118 : rangeOK (cfg2L rl3 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c2_3_119 : rangeOK (cfg2L rl3 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c2_3_120 : rangeOK (cfg2L rl3 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c2_3_121 : rangeOK (cfg2L rl3 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c2_3_122 : rangeOK (cfg2L rl3 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c2_3_123 : rangeOK (cfg2L rl3 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c2_3_124 : rangeOK (cfg2L rl3 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c2_3_125 : rangeOK (cfg2L rl3 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c2_3_126 : rangeOK (cfg2L rl3 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c2_3_127 : rangeOK (cfg2L rl3 (1, 8)) 14 7 127 1 = true := by decide +kernel

end BoydTeam.T6.S41
