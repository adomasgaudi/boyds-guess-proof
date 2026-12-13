/- T6 (AI-only, unrefereed). Kernel checks for certificate #2 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl2 : RawL := ⟨1, 1, [(1, (45309, 50000)), (2, (729, 10000)), (3, (1387, 25000)), (4, (4453, 100000)), (5, (1919, 100000)), (6, (21437, 50000)), (9, (1139, 25000)), (10, (2533, 12500)), (12, (2839, 100000)), (14, (7059, 50000)), (15, (19393, 100000)), (21, (3691, 50000)), (22, (953, 25000)), (24, (2049, 100000)), (25, (17, 2500)), (26, (3003, 50000)), (30, (507, 100000)), (33, (2759, 100000)), (34, (2259, 100000)), (35, (13, 20000)), (39, (339, 50000)), (55, (1147, 100000)), (56, (157, 50000)), (57, (83, 100000)), (58, (687, 100000))], (-150469, 100000), (179253, 100000), (179253, 100000), (-17923, 12500)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_2_0 : rangeOK (cfg0L rl2 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c0_2_1 : rangeOK (cfg0L rl2 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c0_2_2 : rangeOK (cfg0L rl2 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c0_2_3 : rangeOK (cfg0L rl2 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c0_2_4 : rangeOK (cfg0L rl2 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c0_2_5 : rangeOK (cfg0L rl2 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c0_2_6 : rangeOK (cfg0L rl2 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c0_2_7 : rangeOK (cfg0L rl2 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c0_2_8 : rangeOK (cfg0L rl2 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c0_2_9 : rangeOK (cfg0L rl2 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c0_2_10 : rangeOK (cfg0L rl2 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c0_2_11 : rangeOK (cfg0L rl2 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c0_2_12 : rangeOK (cfg0L rl2 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c0_2_13 : rangeOK (cfg0L rl2 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c0_2_14 : rangeOK (cfg0L rl2 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c0_2_15 : rangeOK (cfg0L rl2 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c0_2_16 : rangeOK (cfg0L rl2 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c0_2_17 : rangeOK (cfg0L rl2 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c0_2_18 : rangeOK (cfg0L rl2 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c0_2_19 : rangeOK (cfg0L rl2 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c0_2_20 : rangeOK (cfg0L rl2 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c0_2_21 : rangeOK (cfg0L rl2 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c0_2_22 : rangeOK (cfg0L rl2 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c0_2_23 : rangeOK (cfg0L rl2 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c0_2_24 : rangeOK (cfg0L rl2 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c0_2_25 : rangeOK (cfg0L rl2 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c0_2_26 : rangeOK (cfg0L rl2 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c0_2_27 : rangeOK (cfg0L rl2 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c0_2_28 : rangeOK (cfg0L rl2 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c0_2_29 : rangeOK (cfg0L rl2 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c0_2_30 : rangeOK (cfg0L rl2 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c0_2_31 : rangeOK (cfg0L rl2 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c0_2_32 : rangeOK (cfg0L rl2 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c0_2_33 : rangeOK (cfg0L rl2 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c0_2_34 : rangeOK (cfg0L rl2 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c0_2_35 : rangeOK (cfg0L rl2 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c0_2_36 : rangeOK (cfg0L rl2 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c0_2_37 : rangeOK (cfg0L rl2 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c0_2_38 : rangeOK (cfg0L rl2 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c0_2_39 : rangeOK (cfg0L rl2 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c0_2_40 : rangeOK (cfg0L rl2 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c0_2_41 : rangeOK (cfg0L rl2 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c0_2_42 : rangeOK (cfg0L rl2 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c0_2_43 : rangeOK (cfg0L rl2 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c0_2_44 : rangeOK (cfg0L rl2 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c0_2_45 : rangeOK (cfg0L rl2 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c0_2_46 : rangeOK (cfg0L rl2 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c0_2_47 : rangeOK (cfg0L rl2 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c0_2_48 : rangeOK (cfg0L rl2 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c0_2_49 : rangeOK (cfg0L rl2 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c0_2_50 : rangeOK (cfg0L rl2 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c0_2_51 : rangeOK (cfg0L rl2 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c0_2_52 : rangeOK (cfg0L rl2 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c0_2_53 : rangeOK (cfg0L rl2 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c0_2_54 : rangeOK (cfg0L rl2 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c0_2_55 : rangeOK (cfg0L rl2 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c0_2_56 : rangeOK (cfg0L rl2 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c0_2_57 : rangeOK (cfg0L rl2 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c0_2_58 : rangeOK (cfg0L rl2 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c0_2_59 : rangeOK (cfg0L rl2 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c0_2_60 : rangeOK (cfg0L rl2 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c0_2_61 : rangeOK (cfg0L rl2 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c0_2_62 : rangeOK (cfg0L rl2 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c0_2_63 : rangeOK (cfg0L rl2 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c0_2_64 : rangeOK (cfg0L rl2 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c0_2_65 : rangeOK (cfg0L rl2 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c0_2_66 : rangeOK (cfg0L rl2 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c0_2_67 : rangeOK (cfg0L rl2 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c0_2_68 : rangeOK (cfg0L rl2 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c0_2_69 : rangeOK (cfg0L rl2 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c0_2_70 : rangeOK (cfg0L rl2 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c0_2_71 : rangeOK (cfg0L rl2 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c0_2_72 : rangeOK (cfg0L rl2 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c0_2_73 : rangeOK (cfg0L rl2 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c0_2_74 : rangeOK (cfg0L rl2 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c0_2_75 : rangeOK (cfg0L rl2 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c0_2_76 : rangeOK (cfg0L rl2 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c0_2_77 : rangeOK (cfg0L rl2 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c0_2_78 : rangeOK (cfg0L rl2 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c0_2_79 : rangeOK (cfg0L rl2 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c0_2_80 : rangeOK (cfg0L rl2 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c0_2_81 : rangeOK (cfg0L rl2 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c0_2_82 : rangeOK (cfg0L rl2 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c0_2_83 : rangeOK (cfg0L rl2 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c0_2_84 : rangeOK (cfg0L rl2 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c0_2_85 : rangeOK (cfg0L rl2 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c0_2_86 : rangeOK (cfg0L rl2 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c0_2_87 : rangeOK (cfg0L rl2 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c0_2_88 : rangeOK (cfg0L rl2 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c0_2_89 : rangeOK (cfg0L rl2 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c0_2_90 : rangeOK (cfg0L rl2 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c0_2_91 : rangeOK (cfg0L rl2 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c0_2_92 : rangeOK (cfg0L rl2 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c0_2_93 : rangeOK (cfg0L rl2 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c0_2_94 : rangeOK (cfg0L rl2 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c0_2_95 : rangeOK (cfg0L rl2 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c0_2_96 : rangeOK (cfg0L rl2 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c0_2_97 : rangeOK (cfg0L rl2 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c0_2_98 : rangeOK (cfg0L rl2 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c0_2_99 : rangeOK (cfg0L rl2 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c0_2_100 : rangeOK (cfg0L rl2 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c0_2_101 : rangeOK (cfg0L rl2 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c0_2_102 : rangeOK (cfg0L rl2 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c0_2_103 : rangeOK (cfg0L rl2 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c0_2_104 : rangeOK (cfg0L rl2 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c0_2_105 : rangeOK (cfg0L rl2 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c0_2_106 : rangeOK (cfg0L rl2 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c0_2_107 : rangeOK (cfg0L rl2 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c0_2_108 : rangeOK (cfg0L rl2 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c0_2_109 : rangeOK (cfg0L rl2 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c0_2_110 : rangeOK (cfg0L rl2 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c0_2_111 : rangeOK (cfg0L rl2 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c0_2_112 : rangeOK (cfg0L rl2 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c0_2_113 : rangeOK (cfg0L rl2 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c0_2_114 : rangeOK (cfg0L rl2 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c0_2_115 : rangeOK (cfg0L rl2 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c0_2_116 : rangeOK (cfg0L rl2 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c0_2_117 : rangeOK (cfg0L rl2 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c0_2_118 : rangeOK (cfg0L rl2 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c0_2_119 : rangeOK (cfg0L rl2 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c0_2_120 : rangeOK (cfg0L rl2 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c0_2_121 : rangeOK (cfg0L rl2 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c0_2_122 : rangeOK (cfg0L rl2 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c0_2_123 : rangeOK (cfg0L rl2 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c0_2_124 : rangeOK (cfg0L rl2 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c0_2_125 : rangeOK (cfg0L rl2 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c0_2_126 : rangeOK (cfg0L rl2 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c0_2_127 : rangeOK (cfg0L rl2 (1, 8)) 14 7 127 1 = true := by decide +kernel
theorem c1_2_0 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 0 1 = true := by decide +kernel
theorem c1_2_1 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 1 1 = true := by decide +kernel
theorem c1_2_2 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 2 1 = true := by decide +kernel
theorem c1_2_3 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 3 1 = true := by decide +kernel
theorem c1_2_4 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 4 1 = true := by decide +kernel
theorem c1_2_5 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 5 1 = true := by decide +kernel
theorem c1_2_6 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 6 1 = true := by decide +kernel
theorem c1_2_7 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 7 1 = true := by decide +kernel
theorem c1_2_8 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 8 1 = true := by decide +kernel
theorem c1_2_9 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 9 1 = true := by decide +kernel
theorem c1_2_10 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 10 1 = true := by decide +kernel
theorem c1_2_11 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 11 1 = true := by decide +kernel
theorem c1_2_12 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 12 1 = true := by decide +kernel
theorem c1_2_13 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 13 1 = true := by decide +kernel
theorem c1_2_14 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 14 1 = true := by decide +kernel
theorem c1_2_15 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 15 1 = true := by decide +kernel
theorem c1_2_16 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 16 1 = true := by decide +kernel
theorem c1_2_17 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 17 1 = true := by decide +kernel
theorem c1_2_18 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 18 1 = true := by decide +kernel
theorem c1_2_19 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 19 1 = true := by decide +kernel
theorem c1_2_20 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 20 1 = true := by decide +kernel
theorem c1_2_21 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 21 1 = true := by decide +kernel
theorem c1_2_22 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 22 1 = true := by decide +kernel
theorem c1_2_23 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 23 1 = true := by decide +kernel
theorem c1_2_24 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 24 1 = true := by decide +kernel
theorem c1_2_25 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 25 1 = true := by decide +kernel
theorem c1_2_26 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 26 1 = true := by decide +kernel
theorem c1_2_27 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 27 1 = true := by decide +kernel
theorem c1_2_28 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 28 1 = true := by decide +kernel
theorem c1_2_29 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 29 1 = true := by decide +kernel
theorem c1_2_30 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 30 1 = true := by decide +kernel
theorem c1_2_31 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 31 1 = true := by decide +kernel
theorem c1_2_32 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 32 1 = true := by decide +kernel
theorem c1_2_33 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 33 1 = true := by decide +kernel
theorem c1_2_34 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 34 1 = true := by decide +kernel
theorem c1_2_35 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 35 1 = true := by decide +kernel
theorem c1_2_36 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 36 1 = true := by decide +kernel
theorem c1_2_37 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 37 1 = true := by decide +kernel
theorem c1_2_38 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 38 1 = true := by decide +kernel
theorem c1_2_39 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 39 1 = true := by decide +kernel
theorem c1_2_40 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 40 1 = true := by decide +kernel
theorem c1_2_41 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 41 1 = true := by decide +kernel
theorem c1_2_42 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 42 1 = true := by decide +kernel
theorem c1_2_43 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 43 1 = true := by decide +kernel
theorem c1_2_44 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 44 1 = true := by decide +kernel
theorem c1_2_45 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 45 1 = true := by decide +kernel
theorem c1_2_46 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 46 1 = true := by decide +kernel
theorem c1_2_47 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 47 1 = true := by decide +kernel
theorem c1_2_48 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 48 1 = true := by decide +kernel
theorem c1_2_49 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 49 1 = true := by decide +kernel
theorem c1_2_50 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 50 1 = true := by decide +kernel
theorem c1_2_51 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 51 1 = true := by decide +kernel
theorem c1_2_52 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 52 1 = true := by decide +kernel
theorem c1_2_53 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 53 1 = true := by decide +kernel
theorem c1_2_54 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 54 1 = true := by decide +kernel
theorem c1_2_55 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 55 1 = true := by decide +kernel
theorem c1_2_56 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 56 1 = true := by decide +kernel
theorem c1_2_57 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 57 1 = true := by decide +kernel
theorem c1_2_58 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 58 1 = true := by decide +kernel
theorem c1_2_59 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 59 1 = true := by decide +kernel
theorem c1_2_60 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 60 1 = true := by decide +kernel
theorem c1_2_61 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 61 1 = true := by decide +kernel
theorem c1_2_62 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 62 1 = true := by decide +kernel
theorem c1_2_63 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 63 1 = true := by decide +kernel
theorem c1_2_64 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 64 1 = true := by decide +kernel
theorem c1_2_65 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 65 1 = true := by decide +kernel
theorem c1_2_66 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 66 1 = true := by decide +kernel
theorem c1_2_67 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 67 1 = true := by decide +kernel
theorem c1_2_68 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 68 1 = true := by decide +kernel
theorem c1_2_69 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 69 1 = true := by decide +kernel
theorem c1_2_70 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 70 1 = true := by decide +kernel
theorem c1_2_71 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 71 1 = true := by decide +kernel
theorem c1_2_72 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 72 1 = true := by decide +kernel
theorem c1_2_73 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 73 1 = true := by decide +kernel
theorem c1_2_74 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 74 1 = true := by decide +kernel
theorem c1_2_75 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 75 1 = true := by decide +kernel
theorem c1_2_76 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 76 1 = true := by decide +kernel
theorem c1_2_77 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 77 1 = true := by decide +kernel
theorem c1_2_78 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 78 1 = true := by decide +kernel
theorem c1_2_79 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 79 1 = true := by decide +kernel
theorem c1_2_80 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 80 1 = true := by decide +kernel
theorem c1_2_81 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 81 1 = true := by decide +kernel
theorem c1_2_82 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 82 1 = true := by decide +kernel
theorem c1_2_83 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 83 1 = true := by decide +kernel
theorem c1_2_84 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 84 1 = true := by decide +kernel
theorem c1_2_85 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 85 1 = true := by decide +kernel
theorem c1_2_86 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 86 1 = true := by decide +kernel
theorem c1_2_87 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 87 1 = true := by decide +kernel
theorem c1_2_88 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 88 1 = true := by decide +kernel
theorem c1_2_89 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 89 1 = true := by decide +kernel
theorem c1_2_90 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 90 1 = true := by decide +kernel
theorem c1_2_91 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 91 1 = true := by decide +kernel
theorem c1_2_92 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 92 1 = true := by decide +kernel
theorem c1_2_93 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 93 1 = true := by decide +kernel
theorem c1_2_94 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 94 1 = true := by decide +kernel
theorem c1_2_95 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 95 1 = true := by decide +kernel
theorem c1_2_96 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 96 1 = true := by decide +kernel
theorem c1_2_97 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 97 1 = true := by decide +kernel
theorem c1_2_98 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 98 1 = true := by decide +kernel
theorem c1_2_99 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 99 1 = true := by decide +kernel
theorem c1_2_100 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 100 1 = true := by decide +kernel
theorem c1_2_101 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 101 1 = true := by decide +kernel
theorem c1_2_102 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 102 1 = true := by decide +kernel
theorem c1_2_103 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 103 1 = true := by decide +kernel
theorem c1_2_104 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 104 1 = true := by decide +kernel
theorem c1_2_105 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 105 1 = true := by decide +kernel
theorem c1_2_106 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 106 1 = true := by decide +kernel
theorem c1_2_107 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 107 1 = true := by decide +kernel
theorem c1_2_108 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 108 1 = true := by decide +kernel
theorem c1_2_109 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 109 1 = true := by decide +kernel
theorem c1_2_110 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 110 1 = true := by decide +kernel
theorem c1_2_111 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 111 1 = true := by decide +kernel
theorem c1_2_112 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 112 1 = true := by decide +kernel
theorem c1_2_113 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 113 1 = true := by decide +kernel
theorem c1_2_114 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 114 1 = true := by decide +kernel
theorem c1_2_115 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 115 1 = true := by decide +kernel
theorem c1_2_116 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 116 1 = true := by decide +kernel
theorem c1_2_117 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 117 1 = true := by decide +kernel
theorem c1_2_118 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 118 1 = true := by decide +kernel
theorem c1_2_119 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 119 1 = true := by decide +kernel
theorem c1_2_120 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 120 1 = true := by decide +kernel
theorem c1_2_121 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 121 1 = true := by decide +kernel
theorem c1_2_122 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 122 1 = true := by decide +kernel
theorem c1_2_123 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 123 1 = true := by decide +kernel
theorem c1_2_124 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 124 1 = true := by decide +kernel
theorem c1_2_125 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 125 1 = true := by decide +kernel
theorem c1_2_126 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 126 1 = true := by decide +kernel
theorem c1_2_127 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 127 1 = true := by decide +kernel
theorem c1_2_128 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 128 1 = true := by decide +kernel
theorem c1_2_129 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 129 1 = true := by decide +kernel
theorem c1_2_130 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 130 1 = true := by decide +kernel
theorem c1_2_131 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 131 1 = true := by decide +kernel
theorem c1_2_132 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 132 1 = true := by decide +kernel
theorem c1_2_133 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 133 1 = true := by decide +kernel
theorem c1_2_134 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 134 1 = true := by decide +kernel
theorem c1_2_135 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 135 1 = true := by decide +kernel
theorem c1_2_136 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 136 1 = true := by decide +kernel
theorem c1_2_137 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 137 1 = true := by decide +kernel
theorem c1_2_138 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 138 1 = true := by decide +kernel
theorem c1_2_139 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 139 1 = true := by decide +kernel
theorem c1_2_140 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 140 1 = true := by decide +kernel
theorem c1_2_141 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 141 1 = true := by decide +kernel
theorem c1_2_142 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 142 1 = true := by decide +kernel
theorem c1_2_143 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 143 1 = true := by decide +kernel
theorem c1_2_144 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 144 1 = true := by decide +kernel
theorem c1_2_145 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 145 1 = true := by decide +kernel
theorem c1_2_146 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 146 1 = true := by decide +kernel
theorem c1_2_147 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 147 1 = true := by decide +kernel
theorem c1_2_148 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 148 1 = true := by decide +kernel
theorem c1_2_149 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 149 1 = true := by decide +kernel
theorem c1_2_150 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 150 1 = true := by decide +kernel
theorem c1_2_151 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 151 1 = true := by decide +kernel
theorem c1_2_152 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 152 1 = true := by decide +kernel
theorem c1_2_153 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 153 1 = true := by decide +kernel
theorem c1_2_154 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 154 1 = true := by decide +kernel
theorem c1_2_155 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 155 1 = true := by decide +kernel
theorem c1_2_156 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 156 1 = true := by decide +kernel
theorem c1_2_157 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 157 1 = true := by decide +kernel
theorem c1_2_158 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 158 1 = true := by decide +kernel
theorem c1_2_159 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 159 1 = true := by decide +kernel
theorem c1_2_160 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 160 1 = true := by decide +kernel
theorem c1_2_161 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 161 1 = true := by decide +kernel
theorem c1_2_162 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 162 1 = true := by decide +kernel
theorem c1_2_163 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 163 1 = true := by decide +kernel
theorem c1_2_164 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 164 1 = true := by decide +kernel
theorem c1_2_165 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 165 1 = true := by decide +kernel
theorem c1_2_166 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 166 1 = true := by decide +kernel
theorem c1_2_167 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 167 1 = true := by decide +kernel
theorem c1_2_168 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 168 1 = true := by decide +kernel
theorem c1_2_169 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 169 1 = true := by decide +kernel
theorem c1_2_170 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 170 1 = true := by decide +kernel
theorem c1_2_171 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 171 1 = true := by decide +kernel
theorem c1_2_172 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 172 1 = true := by decide +kernel
theorem c1_2_173 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 173 1 = true := by decide +kernel
theorem c1_2_174 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 174 1 = true := by decide +kernel
theorem c1_2_175 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 175 1 = true := by decide +kernel
theorem c1_2_176 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 176 1 = true := by decide +kernel
theorem c1_2_177 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 177 1 = true := by decide +kernel
theorem c1_2_178 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 178 1 = true := by decide +kernel
theorem c1_2_179 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 179 1 = true := by decide +kernel
theorem c1_2_180 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 180 1 = true := by decide +kernel
theorem c1_2_181 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 181 1 = true := by decide +kernel
theorem c1_2_182 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 182 1 = true := by decide +kernel
theorem c1_2_183 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 183 1 = true := by decide +kernel
theorem c1_2_184 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 184 1 = true := by decide +kernel
theorem c1_2_185 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 185 1 = true := by decide +kernel
theorem c1_2_186 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 186 1 = true := by decide +kernel
theorem c1_2_187 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 187 1 = true := by decide +kernel
theorem c1_2_188 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 188 1 = true := by decide +kernel
theorem c1_2_189 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 189 1 = true := by decide +kernel
theorem c1_2_190 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 190 1 = true := by decide +kernel
theorem c1_2_191 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 191 1 = true := by decide +kernel
theorem c1_2_192 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 192 1 = true := by decide +kernel
theorem c1_2_193 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 193 1 = true := by decide +kernel
theorem c1_2_194 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 194 1 = true := by decide +kernel
theorem c1_2_195 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 195 1 = true := by decide +kernel
theorem c1_2_196 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 196 1 = true := by decide +kernel
theorem c1_2_197 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 197 1 = true := by decide +kernel
theorem c1_2_198 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 198 1 = true := by decide +kernel
theorem c1_2_199 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 199 1 = true := by decide +kernel
theorem c1_2_200 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 200 1 = true := by decide +kernel
theorem c1_2_201 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 201 1 = true := by decide +kernel
theorem c1_2_202 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 202 1 = true := by decide +kernel
theorem c1_2_203 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 203 1 = true := by decide +kernel
theorem c1_2_204 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 204 1 = true := by decide +kernel
theorem c1_2_205 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 205 1 = true := by decide +kernel
theorem c1_2_206 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 206 1 = true := by decide +kernel
theorem c1_2_207 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 207 1 = true := by decide +kernel
theorem c1_2_208 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 208 1 = true := by decide +kernel
theorem c1_2_209 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 209 1 = true := by decide +kernel
theorem c1_2_210 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 210 1 = true := by decide +kernel
theorem c1_2_211 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 211 1 = true := by decide +kernel
theorem c1_2_212 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 212 1 = true := by decide +kernel
theorem c1_2_213 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 213 1 = true := by decide +kernel
theorem c1_2_214 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 214 1 = true := by decide +kernel
theorem c1_2_215 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 215 1 = true := by decide +kernel
theorem c1_2_216 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 216 1 = true := by decide +kernel
theorem c1_2_217 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 217 1 = true := by decide +kernel
theorem c1_2_218 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 218 1 = true := by decide +kernel
theorem c1_2_219 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 219 1 = true := by decide +kernel
theorem c1_2_220 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 220 1 = true := by decide +kernel
theorem c1_2_221 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 221 1 = true := by decide +kernel
theorem c1_2_222 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 222 1 = true := by decide +kernel
theorem c1_2_223 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 223 1 = true := by decide +kernel
theorem c1_2_224 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 224 1 = true := by decide +kernel
theorem c1_2_225 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 225 1 = true := by decide +kernel
theorem c1_2_226 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 226 1 = true := by decide +kernel
theorem c1_2_227 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 227 1 = true := by decide +kernel
theorem c1_2_228 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 228 1 = true := by decide +kernel
theorem c1_2_229 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 229 1 = true := by decide +kernel
theorem c1_2_230 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 230 1 = true := by decide +kernel
theorem c1_2_231 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 231 1 = true := by decide +kernel
theorem c1_2_232 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 232 1 = true := by decide +kernel
theorem c1_2_233 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 233 1 = true := by decide +kernel
theorem c1_2_234 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 234 1 = true := by decide +kernel
theorem c1_2_235 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 235 1 = true := by decide +kernel
theorem c1_2_236 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 236 1 = true := by decide +kernel
theorem c1_2_237 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 237 1 = true := by decide +kernel
theorem c1_2_238 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 238 1 = true := by decide +kernel
theorem c1_2_239 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 239 1 = true := by decide +kernel
theorem c1_2_240 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 240 1 = true := by decide +kernel
theorem c1_2_241 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 241 1 = true := by decide +kernel
theorem c1_2_242 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 242 1 = true := by decide +kernel
theorem c1_2_243 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 243 1 = true := by decide +kernel
theorem c1_2_244 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 244 1 = true := by decide +kernel
theorem c1_2_245 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 245 1 = true := by decide +kernel
theorem c1_2_246 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 246 1 = true := by decide +kernel
theorem c1_2_247 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 247 1 = true := by decide +kernel
theorem c1_2_248 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 248 1 = true := by decide +kernel
theorem c1_2_249 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 249 1 = true := by decide +kernel
theorem c1_2_250 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 250 1 = true := by decide +kernel
theorem c1_2_251 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 251 1 = true := by decide +kernel
theorem c1_2_252 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 252 1 = true := by decide +kernel
theorem c1_2_253 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 253 1 = true := by decide +kernel
theorem c1_2_254 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 254 1 = true := by decide +kernel
theorem c1_2_255 : rangeOK (cfg1L rl2 R1_41 kap_41_1 (0, 0)) 14 8 255 1 = true := by decide +kernel
theorem c2_2_0 : rangeOK (cfg2L rl2 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c2_2_1 : rangeOK (cfg2L rl2 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c2_2_2 : rangeOK (cfg2L rl2 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c2_2_3 : rangeOK (cfg2L rl2 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c2_2_4 : rangeOK (cfg2L rl2 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c2_2_5 : rangeOK (cfg2L rl2 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c2_2_6 : rangeOK (cfg2L rl2 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c2_2_7 : rangeOK (cfg2L rl2 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c2_2_8 : rangeOK (cfg2L rl2 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c2_2_9 : rangeOK (cfg2L rl2 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c2_2_10 : rangeOK (cfg2L rl2 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c2_2_11 : rangeOK (cfg2L rl2 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c2_2_12 : rangeOK (cfg2L rl2 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c2_2_13 : rangeOK (cfg2L rl2 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c2_2_14 : rangeOK (cfg2L rl2 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c2_2_15 : rangeOK (cfg2L rl2 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c2_2_16 : rangeOK (cfg2L rl2 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c2_2_17 : rangeOK (cfg2L rl2 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c2_2_18 : rangeOK (cfg2L rl2 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c2_2_19 : rangeOK (cfg2L rl2 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c2_2_20 : rangeOK (cfg2L rl2 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c2_2_21 : rangeOK (cfg2L rl2 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c2_2_22 : rangeOK (cfg2L rl2 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c2_2_23 : rangeOK (cfg2L rl2 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c2_2_24 : rangeOK (cfg2L rl2 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c2_2_25 : rangeOK (cfg2L rl2 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c2_2_26 : rangeOK (cfg2L rl2 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c2_2_27 : rangeOK (cfg2L rl2 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c2_2_28 : rangeOK (cfg2L rl2 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c2_2_29 : rangeOK (cfg2L rl2 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c2_2_30 : rangeOK (cfg2L rl2 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c2_2_31 : rangeOK (cfg2L rl2 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c2_2_32 : rangeOK (cfg2L rl2 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c2_2_33 : rangeOK (cfg2L rl2 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c2_2_34 : rangeOK (cfg2L rl2 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c2_2_35 : rangeOK (cfg2L rl2 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c2_2_36 : rangeOK (cfg2L rl2 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c2_2_37 : rangeOK (cfg2L rl2 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c2_2_38 : rangeOK (cfg2L rl2 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c2_2_39 : rangeOK (cfg2L rl2 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c2_2_40 : rangeOK (cfg2L rl2 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c2_2_41 : rangeOK (cfg2L rl2 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c2_2_42 : rangeOK (cfg2L rl2 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c2_2_43 : rangeOK (cfg2L rl2 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c2_2_44 : rangeOK (cfg2L rl2 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c2_2_45 : rangeOK (cfg2L rl2 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c2_2_46 : rangeOK (cfg2L rl2 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c2_2_47 : rangeOK (cfg2L rl2 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c2_2_48 : rangeOK (cfg2L rl2 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c2_2_49 : rangeOK (cfg2L rl2 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c2_2_50 : rangeOK (cfg2L rl2 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c2_2_51 : rangeOK (cfg2L rl2 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c2_2_52 : rangeOK (cfg2L rl2 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c2_2_53 : rangeOK (cfg2L rl2 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c2_2_54 : rangeOK (cfg2L rl2 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c2_2_55 : rangeOK (cfg2L rl2 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c2_2_56 : rangeOK (cfg2L rl2 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c2_2_57 : rangeOK (cfg2L rl2 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c2_2_58 : rangeOK (cfg2L rl2 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c2_2_59 : rangeOK (cfg2L rl2 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c2_2_60 : rangeOK (cfg2L rl2 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c2_2_61 : rangeOK (cfg2L rl2 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c2_2_62 : rangeOK (cfg2L rl2 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c2_2_63 : rangeOK (cfg2L rl2 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c2_2_64 : rangeOK (cfg2L rl2 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c2_2_65 : rangeOK (cfg2L rl2 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c2_2_66 : rangeOK (cfg2L rl2 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c2_2_67 : rangeOK (cfg2L rl2 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c2_2_68 : rangeOK (cfg2L rl2 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c2_2_69 : rangeOK (cfg2L rl2 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c2_2_70 : rangeOK (cfg2L rl2 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c2_2_71 : rangeOK (cfg2L rl2 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c2_2_72 : rangeOK (cfg2L rl2 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c2_2_73 : rangeOK (cfg2L rl2 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c2_2_74 : rangeOK (cfg2L rl2 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c2_2_75 : rangeOK (cfg2L rl2 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c2_2_76 : rangeOK (cfg2L rl2 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c2_2_77 : rangeOK (cfg2L rl2 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c2_2_78 : rangeOK (cfg2L rl2 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c2_2_79 : rangeOK (cfg2L rl2 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c2_2_80 : rangeOK (cfg2L rl2 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c2_2_81 : rangeOK (cfg2L rl2 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c2_2_82 : rangeOK (cfg2L rl2 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c2_2_83 : rangeOK (cfg2L rl2 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c2_2_84 : rangeOK (cfg2L rl2 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c2_2_85 : rangeOK (cfg2L rl2 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c2_2_86 : rangeOK (cfg2L rl2 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c2_2_87 : rangeOK (cfg2L rl2 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c2_2_88 : rangeOK (cfg2L rl2 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c2_2_89 : rangeOK (cfg2L rl2 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c2_2_90 : rangeOK (cfg2L rl2 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c2_2_91 : rangeOK (cfg2L rl2 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c2_2_92 : rangeOK (cfg2L rl2 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c2_2_93 : rangeOK (cfg2L rl2 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c2_2_94 : rangeOK (cfg2L rl2 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c2_2_95 : rangeOK (cfg2L rl2 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c2_2_96 : rangeOK (cfg2L rl2 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c2_2_97 : rangeOK (cfg2L rl2 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c2_2_98 : rangeOK (cfg2L rl2 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c2_2_99 : rangeOK (cfg2L rl2 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c2_2_100 : rangeOK (cfg2L rl2 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c2_2_101 : rangeOK (cfg2L rl2 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c2_2_102 : rangeOK (cfg2L rl2 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c2_2_103 : rangeOK (cfg2L rl2 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c2_2_104 : rangeOK (cfg2L rl2 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c2_2_105 : rangeOK (cfg2L rl2 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c2_2_106 : rangeOK (cfg2L rl2 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c2_2_107 : rangeOK (cfg2L rl2 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c2_2_108 : rangeOK (cfg2L rl2 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c2_2_109 : rangeOK (cfg2L rl2 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c2_2_110 : rangeOK (cfg2L rl2 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c2_2_111 : rangeOK (cfg2L rl2 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c2_2_112 : rangeOK (cfg2L rl2 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c2_2_113 : rangeOK (cfg2L rl2 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c2_2_114 : rangeOK (cfg2L rl2 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c2_2_115 : rangeOK (cfg2L rl2 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c2_2_116 : rangeOK (cfg2L rl2 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c2_2_117 : rangeOK (cfg2L rl2 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c2_2_118 : rangeOK (cfg2L rl2 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c2_2_119 : rangeOK (cfg2L rl2 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c2_2_120 : rangeOK (cfg2L rl2 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c2_2_121 : rangeOK (cfg2L rl2 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c2_2_122 : rangeOK (cfg2L rl2 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c2_2_123 : rangeOK (cfg2L rl2 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c2_2_124 : rangeOK (cfg2L rl2 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c2_2_125 : rangeOK (cfg2L rl2 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c2_2_126 : rangeOK (cfg2L rl2 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c2_2_127 : rangeOK (cfg2L rl2 (1, 8)) 14 7 127 1 = true := by decide +kernel

end BoydTeam.T6.S41
