/- T6 (AI-only, unrefereed). Kernel checks for certificate #6 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl6 : RawL := ⟨1, 1, [(1, (94213, 100000)), (2, (4959, 100000)), (3, (327, 6250)), (4, (2359, 50000)), (5, (241, 12500)), (6, (8503, 20000)), (8, (663, 100000)), (9, (689, 25000)), (10, (24493, 100000)), (12, (741, 100000)), (14, (4057, 25000)), (15, (3427, 20000)), (20, (9, 100000)), (21, (313, 4000)), (22, (5091, 100000)), (24, (21, 3125)), (25, (647, 100000)), (26, (4711, 100000)), (30, (13, 100000)), (33, (2917, 100000)), (34, (1989, 100000)), (39, (91, 20000)), (55, (179, 50000)), (56, (181, 100000)), (57, (133, 50000))], (-43273, 25000), (2473, 1250), (2473, 1250), (-81399, 50000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_6_0 : rangeOK (cfg0L rl6 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c0_6_1 : rangeOK (cfg0L rl6 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c0_6_2 : rangeOK (cfg0L rl6 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c0_6_3 : rangeOK (cfg0L rl6 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c0_6_4 : rangeOK (cfg0L rl6 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c0_6_5 : rangeOK (cfg0L rl6 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c0_6_6 : rangeOK (cfg0L rl6 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c0_6_7 : rangeOK (cfg0L rl6 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c0_6_8 : rangeOK (cfg0L rl6 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c0_6_9 : rangeOK (cfg0L rl6 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c0_6_10 : rangeOK (cfg0L rl6 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c0_6_11 : rangeOK (cfg0L rl6 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c0_6_12 : rangeOK (cfg0L rl6 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c0_6_13 : rangeOK (cfg0L rl6 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c0_6_14 : rangeOK (cfg0L rl6 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c0_6_15 : rangeOK (cfg0L rl6 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c0_6_16 : rangeOK (cfg0L rl6 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c0_6_17 : rangeOK (cfg0L rl6 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c0_6_18 : rangeOK (cfg0L rl6 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c0_6_19 : rangeOK (cfg0L rl6 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c0_6_20 : rangeOK (cfg0L rl6 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c0_6_21 : rangeOK (cfg0L rl6 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c0_6_22 : rangeOK (cfg0L rl6 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c0_6_23 : rangeOK (cfg0L rl6 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c0_6_24 : rangeOK (cfg0L rl6 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c0_6_25 : rangeOK (cfg0L rl6 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c0_6_26 : rangeOK (cfg0L rl6 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c0_6_27 : rangeOK (cfg0L rl6 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c0_6_28 : rangeOK (cfg0L rl6 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c0_6_29 : rangeOK (cfg0L rl6 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c0_6_30 : rangeOK (cfg0L rl6 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c0_6_31 : rangeOK (cfg0L rl6 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c0_6_32 : rangeOK (cfg0L rl6 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c0_6_33 : rangeOK (cfg0L rl6 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c0_6_34 : rangeOK (cfg0L rl6 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c0_6_35 : rangeOK (cfg0L rl6 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c0_6_36 : rangeOK (cfg0L rl6 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c0_6_37 : rangeOK (cfg0L rl6 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c0_6_38 : rangeOK (cfg0L rl6 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c0_6_39 : rangeOK (cfg0L rl6 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c0_6_40 : rangeOK (cfg0L rl6 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c0_6_41 : rangeOK (cfg0L rl6 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c0_6_42 : rangeOK (cfg0L rl6 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c0_6_43 : rangeOK (cfg0L rl6 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c0_6_44 : rangeOK (cfg0L rl6 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c0_6_45 : rangeOK (cfg0L rl6 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c0_6_46 : rangeOK (cfg0L rl6 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c0_6_47 : rangeOK (cfg0L rl6 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c0_6_48 : rangeOK (cfg0L rl6 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c0_6_49 : rangeOK (cfg0L rl6 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c0_6_50 : rangeOK (cfg0L rl6 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c0_6_51 : rangeOK (cfg0L rl6 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c0_6_52 : rangeOK (cfg0L rl6 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c0_6_53 : rangeOK (cfg0L rl6 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c0_6_54 : rangeOK (cfg0L rl6 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c0_6_55 : rangeOK (cfg0L rl6 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c0_6_56 : rangeOK (cfg0L rl6 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c0_6_57 : rangeOK (cfg0L rl6 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c0_6_58 : rangeOK (cfg0L rl6 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c0_6_59 : rangeOK (cfg0L rl6 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c0_6_60 : rangeOK (cfg0L rl6 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c0_6_61 : rangeOK (cfg0L rl6 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c0_6_62 : rangeOK (cfg0L rl6 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c0_6_63 : rangeOK (cfg0L rl6 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c0_6_64 : rangeOK (cfg0L rl6 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c0_6_65 : rangeOK (cfg0L rl6 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c0_6_66 : rangeOK (cfg0L rl6 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c0_6_67 : rangeOK (cfg0L rl6 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c0_6_68 : rangeOK (cfg0L rl6 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c0_6_69 : rangeOK (cfg0L rl6 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c0_6_70 : rangeOK (cfg0L rl6 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c0_6_71 : rangeOK (cfg0L rl6 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c0_6_72 : rangeOK (cfg0L rl6 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c0_6_73 : rangeOK (cfg0L rl6 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c0_6_74 : rangeOK (cfg0L rl6 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c0_6_75 : rangeOK (cfg0L rl6 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c0_6_76 : rangeOK (cfg0L rl6 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c0_6_77 : rangeOK (cfg0L rl6 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c0_6_78 : rangeOK (cfg0L rl6 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c0_6_79 : rangeOK (cfg0L rl6 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c0_6_80 : rangeOK (cfg0L rl6 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c0_6_81 : rangeOK (cfg0L rl6 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c0_6_82 : rangeOK (cfg0L rl6 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c0_6_83 : rangeOK (cfg0L rl6 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c0_6_84 : rangeOK (cfg0L rl6 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c0_6_85 : rangeOK (cfg0L rl6 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c0_6_86 : rangeOK (cfg0L rl6 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c0_6_87 : rangeOK (cfg0L rl6 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c0_6_88 : rangeOK (cfg0L rl6 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c0_6_89 : rangeOK (cfg0L rl6 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c0_6_90 : rangeOK (cfg0L rl6 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c0_6_91 : rangeOK (cfg0L rl6 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c0_6_92 : rangeOK (cfg0L rl6 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c0_6_93 : rangeOK (cfg0L rl6 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c0_6_94 : rangeOK (cfg0L rl6 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c0_6_95 : rangeOK (cfg0L rl6 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c0_6_96 : rangeOK (cfg0L rl6 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c0_6_97 : rangeOK (cfg0L rl6 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c0_6_98 : rangeOK (cfg0L rl6 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c0_6_99 : rangeOK (cfg0L rl6 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c0_6_100 : rangeOK (cfg0L rl6 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c0_6_101 : rangeOK (cfg0L rl6 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c0_6_102 : rangeOK (cfg0L rl6 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c0_6_103 : rangeOK (cfg0L rl6 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c0_6_104 : rangeOK (cfg0L rl6 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c0_6_105 : rangeOK (cfg0L rl6 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c0_6_106 : rangeOK (cfg0L rl6 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c0_6_107 : rangeOK (cfg0L rl6 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c0_6_108 : rangeOK (cfg0L rl6 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c0_6_109 : rangeOK (cfg0L rl6 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c0_6_110 : rangeOK (cfg0L rl6 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c0_6_111 : rangeOK (cfg0L rl6 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c0_6_112 : rangeOK (cfg0L rl6 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c0_6_113 : rangeOK (cfg0L rl6 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c0_6_114 : rangeOK (cfg0L rl6 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c0_6_115 : rangeOK (cfg0L rl6 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c0_6_116 : rangeOK (cfg0L rl6 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c0_6_117 : rangeOK (cfg0L rl6 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c0_6_118 : rangeOK (cfg0L rl6 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c0_6_119 : rangeOK (cfg0L rl6 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c0_6_120 : rangeOK (cfg0L rl6 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c0_6_121 : rangeOK (cfg0L rl6 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c0_6_122 : rangeOK (cfg0L rl6 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c0_6_123 : rangeOK (cfg0L rl6 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c0_6_124 : rangeOK (cfg0L rl6 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c0_6_125 : rangeOK (cfg0L rl6 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c0_6_126 : rangeOK (cfg0L rl6 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c0_6_127 : rangeOK (cfg0L rl6 (1, 8)) 14 7 127 1 = true := by decide +kernel
theorem c1_6_0 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 0 1 = true := by decide +kernel
theorem c1_6_1 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 1 1 = true := by decide +kernel
theorem c1_6_2 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 2 1 = true := by decide +kernel
theorem c1_6_3 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 3 1 = true := by decide +kernel
theorem c1_6_4 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 4 1 = true := by decide +kernel
theorem c1_6_5 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 5 1 = true := by decide +kernel
theorem c1_6_6 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 6 1 = true := by decide +kernel
theorem c1_6_7 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 7 1 = true := by decide +kernel
theorem c1_6_8 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 8 1 = true := by decide +kernel
theorem c1_6_9 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 9 1 = true := by decide +kernel
theorem c1_6_10 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 10 1 = true := by decide +kernel
theorem c1_6_11 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 11 1 = true := by decide +kernel
theorem c1_6_12 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 12 1 = true := by decide +kernel
theorem c1_6_13 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 13 1 = true := by decide +kernel
theorem c1_6_14 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 14 1 = true := by decide +kernel
theorem c1_6_15 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 15 1 = true := by decide +kernel
theorem c1_6_16 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 16 1 = true := by decide +kernel
theorem c1_6_17 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 17 1 = true := by decide +kernel
theorem c1_6_18 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 18 1 = true := by decide +kernel
theorem c1_6_19 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 19 1 = true := by decide +kernel
theorem c1_6_20 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 20 1 = true := by decide +kernel
theorem c1_6_21 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 21 1 = true := by decide +kernel
theorem c1_6_22 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 22 1 = true := by decide +kernel
theorem c1_6_23 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 23 1 = true := by decide +kernel
theorem c1_6_24 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 24 1 = true := by decide +kernel
theorem c1_6_25 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 25 1 = true := by decide +kernel
theorem c1_6_26 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 26 1 = true := by decide +kernel
theorem c1_6_27 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 27 1 = true := by decide +kernel
theorem c1_6_28 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 28 1 = true := by decide +kernel
theorem c1_6_29 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 29 1 = true := by decide +kernel
theorem c1_6_30 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 30 1 = true := by decide +kernel
theorem c1_6_31 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 31 1 = true := by decide +kernel
theorem c1_6_32 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 32 1 = true := by decide +kernel
theorem c1_6_33 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 33 1 = true := by decide +kernel
theorem c1_6_34 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 34 1 = true := by decide +kernel
theorem c1_6_35 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 35 1 = true := by decide +kernel
theorem c1_6_36 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 36 1 = true := by decide +kernel
theorem c1_6_37 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 37 1 = true := by decide +kernel
theorem c1_6_38 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 38 1 = true := by decide +kernel
theorem c1_6_39 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 39 1 = true := by decide +kernel
theorem c1_6_40 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 40 1 = true := by decide +kernel
theorem c1_6_41 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 41 1 = true := by decide +kernel
theorem c1_6_42 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 42 1 = true := by decide +kernel
theorem c1_6_43 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 43 1 = true := by decide +kernel
theorem c1_6_44 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 44 1 = true := by decide +kernel
theorem c1_6_45 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 45 1 = true := by decide +kernel
theorem c1_6_46 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 46 1 = true := by decide +kernel
theorem c1_6_47 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 47 1 = true := by decide +kernel
theorem c1_6_48 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 48 1 = true := by decide +kernel
theorem c1_6_49 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 49 1 = true := by decide +kernel
theorem c1_6_50 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 50 1 = true := by decide +kernel
theorem c1_6_51 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 51 1 = true := by decide +kernel
theorem c1_6_52 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 52 1 = true := by decide +kernel
theorem c1_6_53 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 53 1 = true := by decide +kernel
theorem c1_6_54 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 54 1 = true := by decide +kernel
theorem c1_6_55 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 55 1 = true := by decide +kernel
theorem c1_6_56 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 56 1 = true := by decide +kernel
theorem c1_6_57 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 57 1 = true := by decide +kernel
theorem c1_6_58 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 58 1 = true := by decide +kernel
theorem c1_6_59 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 59 1 = true := by decide +kernel
theorem c1_6_60 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 60 1 = true := by decide +kernel
theorem c1_6_61 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 61 1 = true := by decide +kernel
theorem c1_6_62 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 62 1 = true := by decide +kernel
theorem c1_6_63 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 63 1 = true := by decide +kernel
theorem c1_6_64 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 64 1 = true := by decide +kernel
theorem c1_6_65 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 65 1 = true := by decide +kernel
theorem c1_6_66 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 66 1 = true := by decide +kernel
theorem c1_6_67 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 67 1 = true := by decide +kernel
theorem c1_6_68 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 68 1 = true := by decide +kernel
theorem c1_6_69 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 69 1 = true := by decide +kernel
theorem c1_6_70 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 70 1 = true := by decide +kernel
theorem c1_6_71 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 71 1 = true := by decide +kernel
theorem c1_6_72 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 72 1 = true := by decide +kernel
theorem c1_6_73 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 73 1 = true := by decide +kernel
theorem c1_6_74 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 74 1 = true := by decide +kernel
theorem c1_6_75 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 75 1 = true := by decide +kernel
theorem c1_6_76 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 76 1 = true := by decide +kernel
theorem c1_6_77 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 77 1 = true := by decide +kernel
theorem c1_6_78 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 78 1 = true := by decide +kernel
theorem c1_6_79 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 79 1 = true := by decide +kernel
theorem c1_6_80 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 80 1 = true := by decide +kernel
theorem c1_6_81 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 81 1 = true := by decide +kernel
theorem c1_6_82 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 82 1 = true := by decide +kernel
theorem c1_6_83 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 83 1 = true := by decide +kernel
theorem c1_6_84 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 84 1 = true := by decide +kernel
theorem c1_6_85 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 85 1 = true := by decide +kernel
theorem c1_6_86 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 86 1 = true := by decide +kernel
theorem c1_6_87 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 87 1 = true := by decide +kernel
theorem c1_6_88 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 88 1 = true := by decide +kernel
theorem c1_6_89 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 89 1 = true := by decide +kernel
theorem c1_6_90 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 90 1 = true := by decide +kernel
theorem c1_6_91 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 91 1 = true := by decide +kernel
theorem c1_6_92 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 92 1 = true := by decide +kernel
theorem c1_6_93 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 93 1 = true := by decide +kernel
theorem c1_6_94 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 94 1 = true := by decide +kernel
theorem c1_6_95 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 95 1 = true := by decide +kernel
theorem c1_6_96 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 96 1 = true := by decide +kernel
theorem c1_6_97 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 97 1 = true := by decide +kernel
theorem c1_6_98 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 98 1 = true := by decide +kernel
theorem c1_6_99 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 99 1 = true := by decide +kernel
theorem c1_6_100 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 100 1 = true := by decide +kernel
theorem c1_6_101 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 101 1 = true := by decide +kernel
theorem c1_6_102 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 102 1 = true := by decide +kernel
theorem c1_6_103 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 103 1 = true := by decide +kernel
theorem c1_6_104 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 104 1 = true := by decide +kernel
theorem c1_6_105 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 105 1 = true := by decide +kernel
theorem c1_6_106 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 106 1 = true := by decide +kernel
theorem c1_6_107 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 107 1 = true := by decide +kernel
theorem c1_6_108 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 108 1 = true := by decide +kernel
theorem c1_6_109 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 109 1 = true := by decide +kernel
theorem c1_6_110 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 110 1 = true := by decide +kernel
theorem c1_6_111 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 111 1 = true := by decide +kernel
theorem c1_6_112 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 112 1 = true := by decide +kernel
theorem c1_6_113 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 113 1 = true := by decide +kernel
theorem c1_6_114 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 114 1 = true := by decide +kernel
theorem c1_6_115 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 115 1 = true := by decide +kernel
theorem c1_6_116 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 116 1 = true := by decide +kernel
theorem c1_6_117 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 117 1 = true := by decide +kernel
theorem c1_6_118 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 118 1 = true := by decide +kernel
theorem c1_6_119 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 119 1 = true := by decide +kernel
theorem c1_6_120 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 120 1 = true := by decide +kernel
theorem c1_6_121 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 121 1 = true := by decide +kernel
theorem c1_6_122 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 122 1 = true := by decide +kernel
theorem c1_6_123 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 123 1 = true := by decide +kernel
theorem c1_6_124 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 124 1 = true := by decide +kernel
theorem c1_6_125 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 125 1 = true := by decide +kernel
theorem c1_6_126 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 126 1 = true := by decide +kernel
theorem c1_6_127 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 127 1 = true := by decide +kernel
theorem c1_6_128 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 128 1 = true := by decide +kernel
theorem c1_6_129 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 129 1 = true := by decide +kernel
theorem c1_6_130 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 130 1 = true := by decide +kernel
theorem c1_6_131 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 131 1 = true := by decide +kernel
theorem c1_6_132 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 132 1 = true := by decide +kernel
theorem c1_6_133 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 133 1 = true := by decide +kernel
theorem c1_6_134 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 134 1 = true := by decide +kernel
theorem c1_6_135 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 135 1 = true := by decide +kernel
theorem c1_6_136 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 136 1 = true := by decide +kernel
theorem c1_6_137 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 137 1 = true := by decide +kernel
theorem c1_6_138 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 138 1 = true := by decide +kernel
theorem c1_6_139 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 139 1 = true := by decide +kernel
theorem c1_6_140 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 140 1 = true := by decide +kernel
theorem c1_6_141 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 141 1 = true := by decide +kernel
theorem c1_6_142 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 142 1 = true := by decide +kernel
theorem c1_6_143 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 143 1 = true := by decide +kernel
theorem c1_6_144 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 144 1 = true := by decide +kernel
theorem c1_6_145 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 145 1 = true := by decide +kernel
theorem c1_6_146 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 146 1 = true := by decide +kernel
theorem c1_6_147 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 147 1 = true := by decide +kernel
theorem c1_6_148 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 148 1 = true := by decide +kernel
theorem c1_6_149 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 149 1 = true := by decide +kernel
theorem c1_6_150 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 150 1 = true := by decide +kernel
theorem c1_6_151 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 151 1 = true := by decide +kernel
theorem c1_6_152 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 152 1 = true := by decide +kernel
theorem c1_6_153 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 153 1 = true := by decide +kernel
theorem c1_6_154 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 154 1 = true := by decide +kernel
theorem c1_6_155 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 155 1 = true := by decide +kernel
theorem c1_6_156 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 156 1 = true := by decide +kernel
theorem c1_6_157 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 157 1 = true := by decide +kernel
theorem c1_6_158 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 158 1 = true := by decide +kernel
theorem c1_6_159 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 159 1 = true := by decide +kernel
theorem c1_6_160 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 160 1 = true := by decide +kernel
theorem c1_6_161 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 161 1 = true := by decide +kernel
theorem c1_6_162 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 162 1 = true := by decide +kernel
theorem c1_6_163 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 163 1 = true := by decide +kernel
theorem c1_6_164 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 164 1 = true := by decide +kernel
theorem c1_6_165 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 165 1 = true := by decide +kernel
theorem c1_6_166 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 166 1 = true := by decide +kernel
theorem c1_6_167 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 167 1 = true := by decide +kernel
theorem c1_6_168 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 168 1 = true := by decide +kernel
theorem c1_6_169 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 169 1 = true := by decide +kernel
theorem c1_6_170 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 170 1 = true := by decide +kernel
theorem c1_6_171 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 171 1 = true := by decide +kernel
theorem c1_6_172 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 172 1 = true := by decide +kernel
theorem c1_6_173 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 173 1 = true := by decide +kernel
theorem c1_6_174 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 174 1 = true := by decide +kernel
theorem c1_6_175 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 175 1 = true := by decide +kernel
theorem c1_6_176 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 176 1 = true := by decide +kernel
theorem c1_6_177 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 177 1 = true := by decide +kernel
theorem c1_6_178 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 178 1 = true := by decide +kernel
theorem c1_6_179 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 179 1 = true := by decide +kernel
theorem c1_6_180 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 180 1 = true := by decide +kernel
theorem c1_6_181 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 181 1 = true := by decide +kernel
theorem c1_6_182 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 182 1 = true := by decide +kernel
theorem c1_6_183 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 183 1 = true := by decide +kernel
theorem c1_6_184 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 184 1 = true := by decide +kernel
theorem c1_6_185 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 185 1 = true := by decide +kernel
theorem c1_6_186 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 186 1 = true := by decide +kernel
theorem c1_6_187 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 187 1 = true := by decide +kernel
theorem c1_6_188 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 188 1 = true := by decide +kernel
theorem c1_6_189 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 189 1 = true := by decide +kernel
theorem c1_6_190 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 190 1 = true := by decide +kernel
theorem c1_6_191 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 191 1 = true := by decide +kernel
theorem c1_6_192 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 192 1 = true := by decide +kernel
theorem c1_6_193 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 193 1 = true := by decide +kernel
theorem c1_6_194 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 194 1 = true := by decide +kernel
theorem c1_6_195 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 195 1 = true := by decide +kernel
theorem c1_6_196 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 196 1 = true := by decide +kernel
theorem c1_6_197 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 197 1 = true := by decide +kernel
theorem c1_6_198 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 198 1 = true := by decide +kernel
theorem c1_6_199 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 199 1 = true := by decide +kernel
theorem c1_6_200 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 200 1 = true := by decide +kernel
theorem c1_6_201 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 201 1 = true := by decide +kernel
theorem c1_6_202 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 202 1 = true := by decide +kernel
theorem c1_6_203 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 203 1 = true := by decide +kernel
theorem c1_6_204 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 204 1 = true := by decide +kernel
theorem c1_6_205 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 205 1 = true := by decide +kernel
theorem c1_6_206 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 206 1 = true := by decide +kernel
theorem c1_6_207 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 207 1 = true := by decide +kernel
theorem c1_6_208 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 208 1 = true := by decide +kernel
theorem c1_6_209 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 209 1 = true := by decide +kernel
theorem c1_6_210 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 210 1 = true := by decide +kernel
theorem c1_6_211 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 211 1 = true := by decide +kernel
theorem c1_6_212 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 212 1 = true := by decide +kernel
theorem c1_6_213 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 213 1 = true := by decide +kernel
theorem c1_6_214 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 214 1 = true := by decide +kernel
theorem c1_6_215 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 215 1 = true := by decide +kernel
theorem c1_6_216 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 216 1 = true := by decide +kernel
theorem c1_6_217 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 217 1 = true := by decide +kernel
theorem c1_6_218 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 218 1 = true := by decide +kernel
theorem c1_6_219 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 219 1 = true := by decide +kernel
theorem c1_6_220 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 220 1 = true := by decide +kernel
theorem c1_6_221 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 221 1 = true := by decide +kernel
theorem c1_6_222 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 222 1 = true := by decide +kernel
theorem c1_6_223 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 223 1 = true := by decide +kernel
theorem c1_6_224 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 224 1 = true := by decide +kernel
theorem c1_6_225 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 225 1 = true := by decide +kernel
theorem c1_6_226 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 226 1 = true := by decide +kernel
theorem c1_6_227 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 227 1 = true := by decide +kernel
theorem c1_6_228 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 228 1 = true := by decide +kernel
theorem c1_6_229 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 229 1 = true := by decide +kernel
theorem c1_6_230 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 230 1 = true := by decide +kernel
theorem c1_6_231 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 231 1 = true := by decide +kernel
theorem c1_6_232 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 232 1 = true := by decide +kernel
theorem c1_6_233 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 233 1 = true := by decide +kernel
theorem c1_6_234 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 234 1 = true := by decide +kernel
theorem c1_6_235 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 235 1 = true := by decide +kernel
theorem c1_6_236 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 236 1 = true := by decide +kernel
theorem c1_6_237 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 237 1 = true := by decide +kernel
theorem c1_6_238 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 238 1 = true := by decide +kernel
theorem c1_6_239 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 239 1 = true := by decide +kernel
theorem c1_6_240 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 240 1 = true := by decide +kernel
theorem c1_6_241 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 241 1 = true := by decide +kernel
theorem c1_6_242 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 242 1 = true := by decide +kernel
theorem c1_6_243 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 243 1 = true := by decide +kernel
theorem c1_6_244 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 244 1 = true := by decide +kernel
theorem c1_6_245 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 245 1 = true := by decide +kernel
theorem c1_6_246 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 246 1 = true := by decide +kernel
theorem c1_6_247 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 247 1 = true := by decide +kernel
theorem c1_6_248 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 248 1 = true := by decide +kernel
theorem c1_6_249 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 249 1 = true := by decide +kernel
theorem c1_6_250 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 250 1 = true := by decide +kernel
theorem c1_6_251 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 251 1 = true := by decide +kernel
theorem c1_6_252 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 252 1 = true := by decide +kernel
theorem c1_6_253 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 253 1 = true := by decide +kernel
theorem c1_6_254 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 254 1 = true := by decide +kernel
theorem c1_6_255 : rangeOK (cfg1L rl6 R1_41 kap_41_1 (0, 0)) 14 8 255 1 = true := by decide +kernel
theorem c2_6_0 : rangeOK (cfg2L rl6 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c2_6_1 : rangeOK (cfg2L rl6 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c2_6_2 : rangeOK (cfg2L rl6 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c2_6_3 : rangeOK (cfg2L rl6 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c2_6_4 : rangeOK (cfg2L rl6 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c2_6_5 : rangeOK (cfg2L rl6 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c2_6_6 : rangeOK (cfg2L rl6 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c2_6_7 : rangeOK (cfg2L rl6 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c2_6_8 : rangeOK (cfg2L rl6 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c2_6_9 : rangeOK (cfg2L rl6 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c2_6_10 : rangeOK (cfg2L rl6 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c2_6_11 : rangeOK (cfg2L rl6 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c2_6_12 : rangeOK (cfg2L rl6 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c2_6_13 : rangeOK (cfg2L rl6 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c2_6_14 : rangeOK (cfg2L rl6 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c2_6_15 : rangeOK (cfg2L rl6 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c2_6_16 : rangeOK (cfg2L rl6 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c2_6_17 : rangeOK (cfg2L rl6 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c2_6_18 : rangeOK (cfg2L rl6 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c2_6_19 : rangeOK (cfg2L rl6 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c2_6_20 : rangeOK (cfg2L rl6 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c2_6_21 : rangeOK (cfg2L rl6 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c2_6_22 : rangeOK (cfg2L rl6 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c2_6_23 : rangeOK (cfg2L rl6 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c2_6_24 : rangeOK (cfg2L rl6 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c2_6_25 : rangeOK (cfg2L rl6 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c2_6_26 : rangeOK (cfg2L rl6 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c2_6_27 : rangeOK (cfg2L rl6 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c2_6_28 : rangeOK (cfg2L rl6 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c2_6_29 : rangeOK (cfg2L rl6 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c2_6_30 : rangeOK (cfg2L rl6 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c2_6_31 : rangeOK (cfg2L rl6 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c2_6_32 : rangeOK (cfg2L rl6 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c2_6_33 : rangeOK (cfg2L rl6 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c2_6_34 : rangeOK (cfg2L rl6 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c2_6_35 : rangeOK (cfg2L rl6 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c2_6_36 : rangeOK (cfg2L rl6 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c2_6_37 : rangeOK (cfg2L rl6 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c2_6_38 : rangeOK (cfg2L rl6 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c2_6_39 : rangeOK (cfg2L rl6 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c2_6_40 : rangeOK (cfg2L rl6 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c2_6_41 : rangeOK (cfg2L rl6 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c2_6_42 : rangeOK (cfg2L rl6 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c2_6_43 : rangeOK (cfg2L rl6 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c2_6_44 : rangeOK (cfg2L rl6 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c2_6_45 : rangeOK (cfg2L rl6 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c2_6_46 : rangeOK (cfg2L rl6 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c2_6_47 : rangeOK (cfg2L rl6 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c2_6_48 : rangeOK (cfg2L rl6 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c2_6_49 : rangeOK (cfg2L rl6 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c2_6_50 : rangeOK (cfg2L rl6 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c2_6_51 : rangeOK (cfg2L rl6 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c2_6_52 : rangeOK (cfg2L rl6 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c2_6_53 : rangeOK (cfg2L rl6 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c2_6_54 : rangeOK (cfg2L rl6 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c2_6_55 : rangeOK (cfg2L rl6 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c2_6_56 : rangeOK (cfg2L rl6 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c2_6_57 : rangeOK (cfg2L rl6 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c2_6_58 : rangeOK (cfg2L rl6 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c2_6_59 : rangeOK (cfg2L rl6 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c2_6_60 : rangeOK (cfg2L rl6 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c2_6_61 : rangeOK (cfg2L rl6 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c2_6_62 : rangeOK (cfg2L rl6 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c2_6_63 : rangeOK (cfg2L rl6 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c2_6_64 : rangeOK (cfg2L rl6 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c2_6_65 : rangeOK (cfg2L rl6 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c2_6_66 : rangeOK (cfg2L rl6 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c2_6_67 : rangeOK (cfg2L rl6 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c2_6_68 : rangeOK (cfg2L rl6 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c2_6_69 : rangeOK (cfg2L rl6 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c2_6_70 : rangeOK (cfg2L rl6 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c2_6_71 : rangeOK (cfg2L rl6 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c2_6_72 : rangeOK (cfg2L rl6 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c2_6_73 : rangeOK (cfg2L rl6 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c2_6_74 : rangeOK (cfg2L rl6 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c2_6_75 : rangeOK (cfg2L rl6 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c2_6_76 : rangeOK (cfg2L rl6 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c2_6_77 : rangeOK (cfg2L rl6 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c2_6_78 : rangeOK (cfg2L rl6 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c2_6_79 : rangeOK (cfg2L rl6 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c2_6_80 : rangeOK (cfg2L rl6 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c2_6_81 : rangeOK (cfg2L rl6 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c2_6_82 : rangeOK (cfg2L rl6 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c2_6_83 : rangeOK (cfg2L rl6 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c2_6_84 : rangeOK (cfg2L rl6 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c2_6_85 : rangeOK (cfg2L rl6 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c2_6_86 : rangeOK (cfg2L rl6 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c2_6_87 : rangeOK (cfg2L rl6 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c2_6_88 : rangeOK (cfg2L rl6 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c2_6_89 : rangeOK (cfg2L rl6 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c2_6_90 : rangeOK (cfg2L rl6 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c2_6_91 : rangeOK (cfg2L rl6 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c2_6_92 : rangeOK (cfg2L rl6 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c2_6_93 : rangeOK (cfg2L rl6 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c2_6_94 : rangeOK (cfg2L rl6 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c2_6_95 : rangeOK (cfg2L rl6 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c2_6_96 : rangeOK (cfg2L rl6 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c2_6_97 : rangeOK (cfg2L rl6 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c2_6_98 : rangeOK (cfg2L rl6 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c2_6_99 : rangeOK (cfg2L rl6 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c2_6_100 : rangeOK (cfg2L rl6 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c2_6_101 : rangeOK (cfg2L rl6 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c2_6_102 : rangeOK (cfg2L rl6 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c2_6_103 : rangeOK (cfg2L rl6 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c2_6_104 : rangeOK (cfg2L rl6 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c2_6_105 : rangeOK (cfg2L rl6 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c2_6_106 : rangeOK (cfg2L rl6 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c2_6_107 : rangeOK (cfg2L rl6 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c2_6_108 : rangeOK (cfg2L rl6 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c2_6_109 : rangeOK (cfg2L rl6 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c2_6_110 : rangeOK (cfg2L rl6 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c2_6_111 : rangeOK (cfg2L rl6 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c2_6_112 : rangeOK (cfg2L rl6 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c2_6_113 : rangeOK (cfg2L rl6 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c2_6_114 : rangeOK (cfg2L rl6 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c2_6_115 : rangeOK (cfg2L rl6 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c2_6_116 : rangeOK (cfg2L rl6 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c2_6_117 : rangeOK (cfg2L rl6 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c2_6_118 : rangeOK (cfg2L rl6 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c2_6_119 : rangeOK (cfg2L rl6 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c2_6_120 : rangeOK (cfg2L rl6 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c2_6_121 : rangeOK (cfg2L rl6 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c2_6_122 : rangeOK (cfg2L rl6 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c2_6_123 : rangeOK (cfg2L rl6 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c2_6_124 : rangeOK (cfg2L rl6 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c2_6_125 : rangeOK (cfg2L rl6 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c2_6_126 : rangeOK (cfg2L rl6 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c2_6_127 : rangeOK (cfg2L rl6 (1, 8)) 14 7 127 1 = true := by decide +kernel

end BoydTeam.T6.S41
