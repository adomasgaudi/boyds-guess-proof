/- T6 (AI-only, unrefereed). Kernel checks for certificate #14 of `k2_41_inf` (light imports; data copied
verbatim from the JSON; `S22/Cert*.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight

namespace BoydTeam.T6.S41

open BoydTeam.T6 BoydTeam.T6.Raw

def rl14 : RawL := ⟨1, -1, [(1, (7163, 100000)), (2, (90043, 100000)), (3, (8463, 20000)), (4, (3937, 100000)), (5, (1987, 10000)), (6, (3337, 50000)), (7, (3621, 25000)), (10, (1573, 100000)), (11, (4847, 100000)), (12, (81, 3125)), (13, (1369, 25000)), (15, (641, 100000)), (17, (111, 5000)), (18, (347, 10000)), (24, (2681, 100000)), (29, (773, 100000)), (30, (5209, 25000)), (42, (7341, 100000)), (50, (1107, 100000)), (56, (27, 12500)), (63, (359, 50000)), (66, (3507, 100000)), (70, (27, 20000)), (78, (987, 100000))], (-151369, 100000), (45011, 25000), (45011, 25000), (-146247, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
-- sequential kernel checks: with async elaboration the pending checks keep their memory
set_option Elab.async false
set_option profiler true
set_option profiler.threshold 5000

theorem c0_14_0 : rangeOK (cfg0L rl14 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c0_14_1 : rangeOK (cfg0L rl14 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c0_14_2 : rangeOK (cfg0L rl14 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c0_14_3 : rangeOK (cfg0L rl14 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c0_14_4 : rangeOK (cfg0L rl14 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c0_14_5 : rangeOK (cfg0L rl14 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c0_14_6 : rangeOK (cfg0L rl14 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c0_14_7 : rangeOK (cfg0L rl14 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c0_14_8 : rangeOK (cfg0L rl14 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c0_14_9 : rangeOK (cfg0L rl14 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c0_14_10 : rangeOK (cfg0L rl14 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c0_14_11 : rangeOK (cfg0L rl14 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c0_14_12 : rangeOK (cfg0L rl14 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c0_14_13 : rangeOK (cfg0L rl14 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c0_14_14 : rangeOK (cfg0L rl14 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c0_14_15 : rangeOK (cfg0L rl14 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c0_14_16 : rangeOK (cfg0L rl14 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c0_14_17 : rangeOK (cfg0L rl14 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c0_14_18 : rangeOK (cfg0L rl14 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c0_14_19 : rangeOK (cfg0L rl14 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c0_14_20 : rangeOK (cfg0L rl14 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c0_14_21 : rangeOK (cfg0L rl14 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c0_14_22 : rangeOK (cfg0L rl14 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c0_14_23 : rangeOK (cfg0L rl14 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c0_14_24 : rangeOK (cfg0L rl14 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c0_14_25 : rangeOK (cfg0L rl14 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c0_14_26 : rangeOK (cfg0L rl14 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c0_14_27 : rangeOK (cfg0L rl14 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c0_14_28 : rangeOK (cfg0L rl14 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c0_14_29 : rangeOK (cfg0L rl14 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c0_14_30 : rangeOK (cfg0L rl14 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c0_14_31 : rangeOK (cfg0L rl14 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c0_14_32 : rangeOK (cfg0L rl14 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c0_14_33 : rangeOK (cfg0L rl14 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c0_14_34 : rangeOK (cfg0L rl14 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c0_14_35 : rangeOK (cfg0L rl14 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c0_14_36 : rangeOK (cfg0L rl14 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c0_14_37 : rangeOK (cfg0L rl14 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c0_14_38 : rangeOK (cfg0L rl14 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c0_14_39 : rangeOK (cfg0L rl14 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c0_14_40 : rangeOK (cfg0L rl14 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c0_14_41 : rangeOK (cfg0L rl14 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c0_14_42 : rangeOK (cfg0L rl14 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c0_14_43 : rangeOK (cfg0L rl14 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c0_14_44 : rangeOK (cfg0L rl14 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c0_14_45 : rangeOK (cfg0L rl14 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c0_14_46 : rangeOK (cfg0L rl14 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c0_14_47 : rangeOK (cfg0L rl14 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c0_14_48 : rangeOK (cfg0L rl14 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c0_14_49 : rangeOK (cfg0L rl14 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c0_14_50 : rangeOK (cfg0L rl14 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c0_14_51 : rangeOK (cfg0L rl14 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c0_14_52 : rangeOK (cfg0L rl14 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c0_14_53 : rangeOK (cfg0L rl14 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c0_14_54 : rangeOK (cfg0L rl14 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c0_14_55 : rangeOK (cfg0L rl14 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c0_14_56 : rangeOK (cfg0L rl14 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c0_14_57 : rangeOK (cfg0L rl14 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c0_14_58 : rangeOK (cfg0L rl14 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c0_14_59 : rangeOK (cfg0L rl14 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c0_14_60 : rangeOK (cfg0L rl14 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c0_14_61 : rangeOK (cfg0L rl14 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c0_14_62 : rangeOK (cfg0L rl14 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c0_14_63 : rangeOK (cfg0L rl14 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c0_14_64 : rangeOK (cfg0L rl14 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c0_14_65 : rangeOK (cfg0L rl14 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c0_14_66 : rangeOK (cfg0L rl14 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c0_14_67 : rangeOK (cfg0L rl14 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c0_14_68 : rangeOK (cfg0L rl14 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c0_14_69 : rangeOK (cfg0L rl14 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c0_14_70 : rangeOK (cfg0L rl14 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c0_14_71 : rangeOK (cfg0L rl14 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c0_14_72 : rangeOK (cfg0L rl14 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c0_14_73 : rangeOK (cfg0L rl14 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c0_14_74 : rangeOK (cfg0L rl14 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c0_14_75 : rangeOK (cfg0L rl14 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c0_14_76 : rangeOK (cfg0L rl14 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c0_14_77 : rangeOK (cfg0L rl14 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c0_14_78 : rangeOK (cfg0L rl14 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c0_14_79 : rangeOK (cfg0L rl14 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c0_14_80 : rangeOK (cfg0L rl14 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c0_14_81 : rangeOK (cfg0L rl14 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c0_14_82 : rangeOK (cfg0L rl14 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c0_14_83 : rangeOK (cfg0L rl14 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c0_14_84 : rangeOK (cfg0L rl14 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c0_14_85 : rangeOK (cfg0L rl14 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c0_14_86 : rangeOK (cfg0L rl14 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c0_14_87 : rangeOK (cfg0L rl14 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c0_14_88 : rangeOK (cfg0L rl14 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c0_14_89 : rangeOK (cfg0L rl14 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c0_14_90 : rangeOK (cfg0L rl14 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c0_14_91 : rangeOK (cfg0L rl14 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c0_14_92 : rangeOK (cfg0L rl14 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c0_14_93 : rangeOK (cfg0L rl14 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c0_14_94 : rangeOK (cfg0L rl14 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c0_14_95 : rangeOK (cfg0L rl14 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c0_14_96 : rangeOK (cfg0L rl14 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c0_14_97 : rangeOK (cfg0L rl14 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c0_14_98 : rangeOK (cfg0L rl14 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c0_14_99 : rangeOK (cfg0L rl14 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c0_14_100 : rangeOK (cfg0L rl14 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c0_14_101 : rangeOK (cfg0L rl14 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c0_14_102 : rangeOK (cfg0L rl14 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c0_14_103 : rangeOK (cfg0L rl14 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c0_14_104 : rangeOK (cfg0L rl14 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c0_14_105 : rangeOK (cfg0L rl14 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c0_14_106 : rangeOK (cfg0L rl14 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c0_14_107 : rangeOK (cfg0L rl14 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c0_14_108 : rangeOK (cfg0L rl14 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c0_14_109 : rangeOK (cfg0L rl14 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c0_14_110 : rangeOK (cfg0L rl14 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c0_14_111 : rangeOK (cfg0L rl14 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c0_14_112 : rangeOK (cfg0L rl14 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c0_14_113 : rangeOK (cfg0L rl14 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c0_14_114 : rangeOK (cfg0L rl14 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c0_14_115 : rangeOK (cfg0L rl14 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c0_14_116 : rangeOK (cfg0L rl14 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c0_14_117 : rangeOK (cfg0L rl14 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c0_14_118 : rangeOK (cfg0L rl14 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c0_14_119 : rangeOK (cfg0L rl14 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c0_14_120 : rangeOK (cfg0L rl14 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c0_14_121 : rangeOK (cfg0L rl14 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c0_14_122 : rangeOK (cfg0L rl14 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c0_14_123 : rangeOK (cfg0L rl14 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c0_14_124 : rangeOK (cfg0L rl14 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c0_14_125 : rangeOK (cfg0L rl14 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c0_14_126 : rangeOK (cfg0L rl14 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c0_14_127 : rangeOK (cfg0L rl14 (1, 8)) 14 7 127 1 = true := by decide +kernel
theorem c1_14_0 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 0 1 = true := by decide +kernel
theorem c1_14_1 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 1 1 = true := by decide +kernel
theorem c1_14_2 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 2 1 = true := by decide +kernel
theorem c1_14_3 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 3 1 = true := by decide +kernel
theorem c1_14_4 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 4 1 = true := by decide +kernel
theorem c1_14_5 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 5 1 = true := by decide +kernel
theorem c1_14_6 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 6 1 = true := by decide +kernel
theorem c1_14_7 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 7 1 = true := by decide +kernel
theorem c1_14_8 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 8 1 = true := by decide +kernel
theorem c1_14_9 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 9 1 = true := by decide +kernel
theorem c1_14_10 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 10 1 = true := by decide +kernel
theorem c1_14_11 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 11 1 = true := by decide +kernel
theorem c1_14_12 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 12 1 = true := by decide +kernel
theorem c1_14_13 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 13 1 = true := by decide +kernel
theorem c1_14_14 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 14 1 = true := by decide +kernel
theorem c1_14_15 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 15 1 = true := by decide +kernel
theorem c1_14_16 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 16 1 = true := by decide +kernel
theorem c1_14_17 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 17 1 = true := by decide +kernel
theorem c1_14_18 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 18 1 = true := by decide +kernel
theorem c1_14_19 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 19 1 = true := by decide +kernel
theorem c1_14_20 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 20 1 = true := by decide +kernel
theorem c1_14_21 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 21 1 = true := by decide +kernel
theorem c1_14_22 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 22 1 = true := by decide +kernel
theorem c1_14_23 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 23 1 = true := by decide +kernel
theorem c1_14_24 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 24 1 = true := by decide +kernel
theorem c1_14_25 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 25 1 = true := by decide +kernel
theorem c1_14_26 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 26 1 = true := by decide +kernel
theorem c1_14_27 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 27 1 = true := by decide +kernel
theorem c1_14_28 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 28 1 = true := by decide +kernel
theorem c1_14_29 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 29 1 = true := by decide +kernel
theorem c1_14_30 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 30 1 = true := by decide +kernel
theorem c1_14_31 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 31 1 = true := by decide +kernel
theorem c1_14_32 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 32 1 = true := by decide +kernel
theorem c1_14_33 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 33 1 = true := by decide +kernel
theorem c1_14_34 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 34 1 = true := by decide +kernel
theorem c1_14_35 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 35 1 = true := by decide +kernel
theorem c1_14_36 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 36 1 = true := by decide +kernel
theorem c1_14_37 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 37 1 = true := by decide +kernel
theorem c1_14_38 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 38 1 = true := by decide +kernel
theorem c1_14_39 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 39 1 = true := by decide +kernel
theorem c1_14_40 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 40 1 = true := by decide +kernel
theorem c1_14_41 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 41 1 = true := by decide +kernel
theorem c1_14_42 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 42 1 = true := by decide +kernel
theorem c1_14_43 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 43 1 = true := by decide +kernel
theorem c1_14_44 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 44 1 = true := by decide +kernel
theorem c1_14_45 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 45 1 = true := by decide +kernel
theorem c1_14_46 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 46 1 = true := by decide +kernel
theorem c1_14_47 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 47 1 = true := by decide +kernel
theorem c1_14_48 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 48 1 = true := by decide +kernel
theorem c1_14_49 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 49 1 = true := by decide +kernel
theorem c1_14_50 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 50 1 = true := by decide +kernel
theorem c1_14_51 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 51 1 = true := by decide +kernel
theorem c1_14_52 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 52 1 = true := by decide +kernel
theorem c1_14_53 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 53 1 = true := by decide +kernel
theorem c1_14_54 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 54 1 = true := by decide +kernel
theorem c1_14_55 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 55 1 = true := by decide +kernel
theorem c1_14_56 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 56 1 = true := by decide +kernel
theorem c1_14_57 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 57 1 = true := by decide +kernel
theorem c1_14_58 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 58 1 = true := by decide +kernel
theorem c1_14_59 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 59 1 = true := by decide +kernel
theorem c1_14_60 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 60 1 = true := by decide +kernel
theorem c1_14_61 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 61 1 = true := by decide +kernel
theorem c1_14_62 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 62 1 = true := by decide +kernel
theorem c1_14_63 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 63 1 = true := by decide +kernel
theorem c1_14_64 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 64 1 = true := by decide +kernel
theorem c1_14_65 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 65 1 = true := by decide +kernel
theorem c1_14_66 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 66 1 = true := by decide +kernel
theorem c1_14_67 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 67 1 = true := by decide +kernel
theorem c1_14_68 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 68 1 = true := by decide +kernel
theorem c1_14_69 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 69 1 = true := by decide +kernel
theorem c1_14_70 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 70 1 = true := by decide +kernel
theorem c1_14_71 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 71 1 = true := by decide +kernel
theorem c1_14_72 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 72 1 = true := by decide +kernel
theorem c1_14_73 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 73 1 = true := by decide +kernel
theorem c1_14_74 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 74 1 = true := by decide +kernel
theorem c1_14_75 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 75 1 = true := by decide +kernel
theorem c1_14_76 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 76 1 = true := by decide +kernel
theorem c1_14_77 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 77 1 = true := by decide +kernel
theorem c1_14_78 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 78 1 = true := by decide +kernel
theorem c1_14_79 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 79 1 = true := by decide +kernel
theorem c1_14_80 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 80 1 = true := by decide +kernel
theorem c1_14_81 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 81 1 = true := by decide +kernel
theorem c1_14_82 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 82 1 = true := by decide +kernel
theorem c1_14_83 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 83 1 = true := by decide +kernel
theorem c1_14_84 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 84 1 = true := by decide +kernel
theorem c1_14_85 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 85 1 = true := by decide +kernel
theorem c1_14_86 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 86 1 = true := by decide +kernel
theorem c1_14_87 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 87 1 = true := by decide +kernel
theorem c1_14_88 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 88 1 = true := by decide +kernel
theorem c1_14_89 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 89 1 = true := by decide +kernel
theorem c1_14_90 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 90 1 = true := by decide +kernel
theorem c1_14_91 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 91 1 = true := by decide +kernel
theorem c1_14_92 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 92 1 = true := by decide +kernel
theorem c1_14_93 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 93 1 = true := by decide +kernel
theorem c1_14_94 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 94 1 = true := by decide +kernel
theorem c1_14_95 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 95 1 = true := by decide +kernel
theorem c1_14_96 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 96 1 = true := by decide +kernel
theorem c1_14_97 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 97 1 = true := by decide +kernel
theorem c1_14_98 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 98 1 = true := by decide +kernel
theorem c1_14_99 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 99 1 = true := by decide +kernel
theorem c1_14_100 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 100 1 = true := by decide +kernel
theorem c1_14_101 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 101 1 = true := by decide +kernel
theorem c1_14_102 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 102 1 = true := by decide +kernel
theorem c1_14_103 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 103 1 = true := by decide +kernel
theorem c1_14_104 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 104 1 = true := by decide +kernel
theorem c1_14_105 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 105 1 = true := by decide +kernel
theorem c1_14_106 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 106 1 = true := by decide +kernel
theorem c1_14_107 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 107 1 = true := by decide +kernel
theorem c1_14_108 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 108 1 = true := by decide +kernel
theorem c1_14_109 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 109 1 = true := by decide +kernel
theorem c1_14_110 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 110 1 = true := by decide +kernel
theorem c1_14_111 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 111 1 = true := by decide +kernel
theorem c1_14_112 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 112 1 = true := by decide +kernel
theorem c1_14_113 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 113 1 = true := by decide +kernel
theorem c1_14_114 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 114 1 = true := by decide +kernel
theorem c1_14_115 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 115 1 = true := by decide +kernel
theorem c1_14_116 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 116 1 = true := by decide +kernel
theorem c1_14_117 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 117 1 = true := by decide +kernel
theorem c1_14_118 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 118 1 = true := by decide +kernel
theorem c1_14_119 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 119 1 = true := by decide +kernel
theorem c1_14_120 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 120 1 = true := by decide +kernel
theorem c1_14_121 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 121 1 = true := by decide +kernel
theorem c1_14_122 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 122 1 = true := by decide +kernel
theorem c1_14_123 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 123 1 = true := by decide +kernel
theorem c1_14_124 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 124 1 = true := by decide +kernel
theorem c1_14_125 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 125 1 = true := by decide +kernel
theorem c1_14_126 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 126 1 = true := by decide +kernel
theorem c1_14_127 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 127 1 = true := by decide +kernel
theorem c1_14_128 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 128 1 = true := by decide +kernel
theorem c1_14_129 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 129 1 = true := by decide +kernel
theorem c1_14_130 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 130 1 = true := by decide +kernel
theorem c1_14_131 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 131 1 = true := by decide +kernel
theorem c1_14_132 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 132 1 = true := by decide +kernel
theorem c1_14_133 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 133 1 = true := by decide +kernel
theorem c1_14_134 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 134 1 = true := by decide +kernel
theorem c1_14_135 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 135 1 = true := by decide +kernel
theorem c1_14_136 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 136 1 = true := by decide +kernel
theorem c1_14_137 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 137 1 = true := by decide +kernel
theorem c1_14_138 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 138 1 = true := by decide +kernel
theorem c1_14_139 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 139 1 = true := by decide +kernel
theorem c1_14_140 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 140 1 = true := by decide +kernel
theorem c1_14_141 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 141 1 = true := by decide +kernel
theorem c1_14_142 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 142 1 = true := by decide +kernel
theorem c1_14_143 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 143 1 = true := by decide +kernel
theorem c1_14_144 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 144 1 = true := by decide +kernel
theorem c1_14_145 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 145 1 = true := by decide +kernel
theorem c1_14_146 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 146 1 = true := by decide +kernel
theorem c1_14_147 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 147 1 = true := by decide +kernel
theorem c1_14_148 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 148 1 = true := by decide +kernel
theorem c1_14_149 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 149 1 = true := by decide +kernel
theorem c1_14_150 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 150 1 = true := by decide +kernel
theorem c1_14_151 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 151 1 = true := by decide +kernel
theorem c1_14_152 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 152 1 = true := by decide +kernel
theorem c1_14_153 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 153 1 = true := by decide +kernel
theorem c1_14_154 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 154 1 = true := by decide +kernel
theorem c1_14_155 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 155 1 = true := by decide +kernel
theorem c1_14_156 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 156 1 = true := by decide +kernel
theorem c1_14_157 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 157 1 = true := by decide +kernel
theorem c1_14_158 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 158 1 = true := by decide +kernel
theorem c1_14_159 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 159 1 = true := by decide +kernel
theorem c1_14_160 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 160 1 = true := by decide +kernel
theorem c1_14_161 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 161 1 = true := by decide +kernel
theorem c1_14_162 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 162 1 = true := by decide +kernel
theorem c1_14_163 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 163 1 = true := by decide +kernel
theorem c1_14_164 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 164 1 = true := by decide +kernel
theorem c1_14_165 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 165 1 = true := by decide +kernel
theorem c1_14_166 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 166 1 = true := by decide +kernel
theorem c1_14_167 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 167 1 = true := by decide +kernel
theorem c1_14_168 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 168 1 = true := by decide +kernel
theorem c1_14_169 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 169 1 = true := by decide +kernel
theorem c1_14_170 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 170 1 = true := by decide +kernel
theorem c1_14_171 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 171 1 = true := by decide +kernel
theorem c1_14_172 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 172 1 = true := by decide +kernel
theorem c1_14_173 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 173 1 = true := by decide +kernel
theorem c1_14_174 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 174 1 = true := by decide +kernel
theorem c1_14_175 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 175 1 = true := by decide +kernel
theorem c1_14_176 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 176 1 = true := by decide +kernel
theorem c1_14_177 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 177 1 = true := by decide +kernel
theorem c1_14_178 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 178 1 = true := by decide +kernel
theorem c1_14_179 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 179 1 = true := by decide +kernel
theorem c1_14_180 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 180 1 = true := by decide +kernel
theorem c1_14_181 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 181 1 = true := by decide +kernel
theorem c1_14_182 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 182 1 = true := by decide +kernel
theorem c1_14_183 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 183 1 = true := by decide +kernel
theorem c1_14_184 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 184 1 = true := by decide +kernel
theorem c1_14_185 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 185 1 = true := by decide +kernel
theorem c1_14_186 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 186 1 = true := by decide +kernel
theorem c1_14_187 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 187 1 = true := by decide +kernel
theorem c1_14_188 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 188 1 = true := by decide +kernel
theorem c1_14_189 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 189 1 = true := by decide +kernel
theorem c1_14_190 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 190 1 = true := by decide +kernel
theorem c1_14_191 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 191 1 = true := by decide +kernel
theorem c1_14_192 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 192 1 = true := by decide +kernel
theorem c1_14_193 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 193 1 = true := by decide +kernel
theorem c1_14_194 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 194 1 = true := by decide +kernel
theorem c1_14_195 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 195 1 = true := by decide +kernel
theorem c1_14_196 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 196 1 = true := by decide +kernel
theorem c1_14_197 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 197 1 = true := by decide +kernel
theorem c1_14_198 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 198 1 = true := by decide +kernel
theorem c1_14_199 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 199 1 = true := by decide +kernel
theorem c1_14_200 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 200 1 = true := by decide +kernel
theorem c1_14_201 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 201 1 = true := by decide +kernel
theorem c1_14_202 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 202 1 = true := by decide +kernel
theorem c1_14_203 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 203 1 = true := by decide +kernel
theorem c1_14_204 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 204 1 = true := by decide +kernel
theorem c1_14_205 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 205 1 = true := by decide +kernel
theorem c1_14_206 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 206 1 = true := by decide +kernel
theorem c1_14_207 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 207 1 = true := by decide +kernel
theorem c1_14_208 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 208 1 = true := by decide +kernel
theorem c1_14_209 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 209 1 = true := by decide +kernel
theorem c1_14_210 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 210 1 = true := by decide +kernel
theorem c1_14_211 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 211 1 = true := by decide +kernel
theorem c1_14_212 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 212 1 = true := by decide +kernel
theorem c1_14_213 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 213 1 = true := by decide +kernel
theorem c1_14_214 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 214 1 = true := by decide +kernel
theorem c1_14_215 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 215 1 = true := by decide +kernel
theorem c1_14_216 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 216 1 = true := by decide +kernel
theorem c1_14_217 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 217 1 = true := by decide +kernel
theorem c1_14_218 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 218 1 = true := by decide +kernel
theorem c1_14_219 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 219 1 = true := by decide +kernel
theorem c1_14_220 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 220 1 = true := by decide +kernel
theorem c1_14_221 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 221 1 = true := by decide +kernel
theorem c1_14_222 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 222 1 = true := by decide +kernel
theorem c1_14_223 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 223 1 = true := by decide +kernel
theorem c1_14_224 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 224 1 = true := by decide +kernel
theorem c1_14_225 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 225 1 = true := by decide +kernel
theorem c1_14_226 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 226 1 = true := by decide +kernel
theorem c1_14_227 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 227 1 = true := by decide +kernel
theorem c1_14_228 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 228 1 = true := by decide +kernel
theorem c1_14_229 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 229 1 = true := by decide +kernel
theorem c1_14_230 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 230 1 = true := by decide +kernel
theorem c1_14_231 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 231 1 = true := by decide +kernel
theorem c1_14_232 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 232 1 = true := by decide +kernel
theorem c1_14_233 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 233 1 = true := by decide +kernel
theorem c1_14_234 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 234 1 = true := by decide +kernel
theorem c1_14_235 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 235 1 = true := by decide +kernel
theorem c1_14_236 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 236 1 = true := by decide +kernel
theorem c1_14_237 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 237 1 = true := by decide +kernel
theorem c1_14_238 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 238 1 = true := by decide +kernel
theorem c1_14_239 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 239 1 = true := by decide +kernel
theorem c1_14_240 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 240 1 = true := by decide +kernel
theorem c1_14_241 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 241 1 = true := by decide +kernel
theorem c1_14_242 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 242 1 = true := by decide +kernel
theorem c1_14_243 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 243 1 = true := by decide +kernel
theorem c1_14_244 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 244 1 = true := by decide +kernel
theorem c1_14_245 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 245 1 = true := by decide +kernel
theorem c1_14_246 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 246 1 = true := by decide +kernel
theorem c1_14_247 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 247 1 = true := by decide +kernel
theorem c1_14_248 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 248 1 = true := by decide +kernel
theorem c1_14_249 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 249 1 = true := by decide +kernel
theorem c1_14_250 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 250 1 = true := by decide +kernel
theorem c1_14_251 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 251 1 = true := by decide +kernel
theorem c1_14_252 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 252 1 = true := by decide +kernel
theorem c1_14_253 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 253 1 = true := by decide +kernel
theorem c1_14_254 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 254 1 = true := by decide +kernel
theorem c1_14_255 : rangeOK (cfg1L rl14 R1_41 kap_41_1 (0, 0)) 14 8 255 1 = true := by decide +kernel
theorem c2_14_0 : rangeOK (cfg2L rl14 (1, 8)) 14 7 0 1 = true := by decide +kernel
theorem c2_14_1 : rangeOK (cfg2L rl14 (1, 8)) 14 7 1 1 = true := by decide +kernel
theorem c2_14_2 : rangeOK (cfg2L rl14 (1, 8)) 14 7 2 1 = true := by decide +kernel
theorem c2_14_3 : rangeOK (cfg2L rl14 (1, 8)) 14 7 3 1 = true := by decide +kernel
theorem c2_14_4 : rangeOK (cfg2L rl14 (1, 8)) 14 7 4 1 = true := by decide +kernel
theorem c2_14_5 : rangeOK (cfg2L rl14 (1, 8)) 14 7 5 1 = true := by decide +kernel
theorem c2_14_6 : rangeOK (cfg2L rl14 (1, 8)) 14 7 6 1 = true := by decide +kernel
theorem c2_14_7 : rangeOK (cfg2L rl14 (1, 8)) 14 7 7 1 = true := by decide +kernel
theorem c2_14_8 : rangeOK (cfg2L rl14 (1, 8)) 14 7 8 1 = true := by decide +kernel
theorem c2_14_9 : rangeOK (cfg2L rl14 (1, 8)) 14 7 9 1 = true := by decide +kernel
theorem c2_14_10 : rangeOK (cfg2L rl14 (1, 8)) 14 7 10 1 = true := by decide +kernel
theorem c2_14_11 : rangeOK (cfg2L rl14 (1, 8)) 14 7 11 1 = true := by decide +kernel
theorem c2_14_12 : rangeOK (cfg2L rl14 (1, 8)) 14 7 12 1 = true := by decide +kernel
theorem c2_14_13 : rangeOK (cfg2L rl14 (1, 8)) 14 7 13 1 = true := by decide +kernel
theorem c2_14_14 : rangeOK (cfg2L rl14 (1, 8)) 14 7 14 1 = true := by decide +kernel
theorem c2_14_15 : rangeOK (cfg2L rl14 (1, 8)) 14 7 15 1 = true := by decide +kernel
theorem c2_14_16 : rangeOK (cfg2L rl14 (1, 8)) 14 7 16 1 = true := by decide +kernel
theorem c2_14_17 : rangeOK (cfg2L rl14 (1, 8)) 14 7 17 1 = true := by decide +kernel
theorem c2_14_18 : rangeOK (cfg2L rl14 (1, 8)) 14 7 18 1 = true := by decide +kernel
theorem c2_14_19 : rangeOK (cfg2L rl14 (1, 8)) 14 7 19 1 = true := by decide +kernel
theorem c2_14_20 : rangeOK (cfg2L rl14 (1, 8)) 14 7 20 1 = true := by decide +kernel
theorem c2_14_21 : rangeOK (cfg2L rl14 (1, 8)) 14 7 21 1 = true := by decide +kernel
theorem c2_14_22 : rangeOK (cfg2L rl14 (1, 8)) 14 7 22 1 = true := by decide +kernel
theorem c2_14_23 : rangeOK (cfg2L rl14 (1, 8)) 14 7 23 1 = true := by decide +kernel
theorem c2_14_24 : rangeOK (cfg2L rl14 (1, 8)) 14 7 24 1 = true := by decide +kernel
theorem c2_14_25 : rangeOK (cfg2L rl14 (1, 8)) 14 7 25 1 = true := by decide +kernel
theorem c2_14_26 : rangeOK (cfg2L rl14 (1, 8)) 14 7 26 1 = true := by decide +kernel
theorem c2_14_27 : rangeOK (cfg2L rl14 (1, 8)) 14 7 27 1 = true := by decide +kernel
theorem c2_14_28 : rangeOK (cfg2L rl14 (1, 8)) 14 7 28 1 = true := by decide +kernel
theorem c2_14_29 : rangeOK (cfg2L rl14 (1, 8)) 14 7 29 1 = true := by decide +kernel
theorem c2_14_30 : rangeOK (cfg2L rl14 (1, 8)) 14 7 30 1 = true := by decide +kernel
theorem c2_14_31 : rangeOK (cfg2L rl14 (1, 8)) 14 7 31 1 = true := by decide +kernel
theorem c2_14_32 : rangeOK (cfg2L rl14 (1, 8)) 14 7 32 1 = true := by decide +kernel
theorem c2_14_33 : rangeOK (cfg2L rl14 (1, 8)) 14 7 33 1 = true := by decide +kernel
theorem c2_14_34 : rangeOK (cfg2L rl14 (1, 8)) 14 7 34 1 = true := by decide +kernel
theorem c2_14_35 : rangeOK (cfg2L rl14 (1, 8)) 14 7 35 1 = true := by decide +kernel
theorem c2_14_36 : rangeOK (cfg2L rl14 (1, 8)) 14 7 36 1 = true := by decide +kernel
theorem c2_14_37 : rangeOK (cfg2L rl14 (1, 8)) 14 7 37 1 = true := by decide +kernel
theorem c2_14_38 : rangeOK (cfg2L rl14 (1, 8)) 14 7 38 1 = true := by decide +kernel
theorem c2_14_39 : rangeOK (cfg2L rl14 (1, 8)) 14 7 39 1 = true := by decide +kernel
theorem c2_14_40 : rangeOK (cfg2L rl14 (1, 8)) 14 7 40 1 = true := by decide +kernel
theorem c2_14_41 : rangeOK (cfg2L rl14 (1, 8)) 14 7 41 1 = true := by decide +kernel
theorem c2_14_42 : rangeOK (cfg2L rl14 (1, 8)) 14 7 42 1 = true := by decide +kernel
theorem c2_14_43 : rangeOK (cfg2L rl14 (1, 8)) 14 7 43 1 = true := by decide +kernel
theorem c2_14_44 : rangeOK (cfg2L rl14 (1, 8)) 14 7 44 1 = true := by decide +kernel
theorem c2_14_45 : rangeOK (cfg2L rl14 (1, 8)) 14 7 45 1 = true := by decide +kernel
theorem c2_14_46 : rangeOK (cfg2L rl14 (1, 8)) 14 7 46 1 = true := by decide +kernel
theorem c2_14_47 : rangeOK (cfg2L rl14 (1, 8)) 14 7 47 1 = true := by decide +kernel
theorem c2_14_48 : rangeOK (cfg2L rl14 (1, 8)) 14 7 48 1 = true := by decide +kernel
theorem c2_14_49 : rangeOK (cfg2L rl14 (1, 8)) 14 7 49 1 = true := by decide +kernel
theorem c2_14_50 : rangeOK (cfg2L rl14 (1, 8)) 14 7 50 1 = true := by decide +kernel
theorem c2_14_51 : rangeOK (cfg2L rl14 (1, 8)) 14 7 51 1 = true := by decide +kernel
theorem c2_14_52 : rangeOK (cfg2L rl14 (1, 8)) 14 7 52 1 = true := by decide +kernel
theorem c2_14_53 : rangeOK (cfg2L rl14 (1, 8)) 14 7 53 1 = true := by decide +kernel
theorem c2_14_54 : rangeOK (cfg2L rl14 (1, 8)) 14 7 54 1 = true := by decide +kernel
theorem c2_14_55 : rangeOK (cfg2L rl14 (1, 8)) 14 7 55 1 = true := by decide +kernel
theorem c2_14_56 : rangeOK (cfg2L rl14 (1, 8)) 14 7 56 1 = true := by decide +kernel
theorem c2_14_57 : rangeOK (cfg2L rl14 (1, 8)) 14 7 57 1 = true := by decide +kernel
theorem c2_14_58 : rangeOK (cfg2L rl14 (1, 8)) 14 7 58 1 = true := by decide +kernel
theorem c2_14_59 : rangeOK (cfg2L rl14 (1, 8)) 14 7 59 1 = true := by decide +kernel
theorem c2_14_60 : rangeOK (cfg2L rl14 (1, 8)) 14 7 60 1 = true := by decide +kernel
theorem c2_14_61 : rangeOK (cfg2L rl14 (1, 8)) 14 7 61 1 = true := by decide +kernel
theorem c2_14_62 : rangeOK (cfg2L rl14 (1, 8)) 14 7 62 1 = true := by decide +kernel
theorem c2_14_63 : rangeOK (cfg2L rl14 (1, 8)) 14 7 63 1 = true := by decide +kernel
theorem c2_14_64 : rangeOK (cfg2L rl14 (1, 8)) 14 7 64 1 = true := by decide +kernel
theorem c2_14_65 : rangeOK (cfg2L rl14 (1, 8)) 14 7 65 1 = true := by decide +kernel
theorem c2_14_66 : rangeOK (cfg2L rl14 (1, 8)) 14 7 66 1 = true := by decide +kernel
theorem c2_14_67 : rangeOK (cfg2L rl14 (1, 8)) 14 7 67 1 = true := by decide +kernel
theorem c2_14_68 : rangeOK (cfg2L rl14 (1, 8)) 14 7 68 1 = true := by decide +kernel
theorem c2_14_69 : rangeOK (cfg2L rl14 (1, 8)) 14 7 69 1 = true := by decide +kernel
theorem c2_14_70 : rangeOK (cfg2L rl14 (1, 8)) 14 7 70 1 = true := by decide +kernel
theorem c2_14_71 : rangeOK (cfg2L rl14 (1, 8)) 14 7 71 1 = true := by decide +kernel
theorem c2_14_72 : rangeOK (cfg2L rl14 (1, 8)) 14 7 72 1 = true := by decide +kernel
theorem c2_14_73 : rangeOK (cfg2L rl14 (1, 8)) 14 7 73 1 = true := by decide +kernel
theorem c2_14_74 : rangeOK (cfg2L rl14 (1, 8)) 14 7 74 1 = true := by decide +kernel
theorem c2_14_75 : rangeOK (cfg2L rl14 (1, 8)) 14 7 75 1 = true := by decide +kernel
theorem c2_14_76 : rangeOK (cfg2L rl14 (1, 8)) 14 7 76 1 = true := by decide +kernel
theorem c2_14_77 : rangeOK (cfg2L rl14 (1, 8)) 14 7 77 1 = true := by decide +kernel
theorem c2_14_78 : rangeOK (cfg2L rl14 (1, 8)) 14 7 78 1 = true := by decide +kernel
theorem c2_14_79 : rangeOK (cfg2L rl14 (1, 8)) 14 7 79 1 = true := by decide +kernel
theorem c2_14_80 : rangeOK (cfg2L rl14 (1, 8)) 14 7 80 1 = true := by decide +kernel
theorem c2_14_81 : rangeOK (cfg2L rl14 (1, 8)) 14 7 81 1 = true := by decide +kernel
theorem c2_14_82 : rangeOK (cfg2L rl14 (1, 8)) 14 7 82 1 = true := by decide +kernel
theorem c2_14_83 : rangeOK (cfg2L rl14 (1, 8)) 14 7 83 1 = true := by decide +kernel
theorem c2_14_84 : rangeOK (cfg2L rl14 (1, 8)) 14 7 84 1 = true := by decide +kernel
theorem c2_14_85 : rangeOK (cfg2L rl14 (1, 8)) 14 7 85 1 = true := by decide +kernel
theorem c2_14_86 : rangeOK (cfg2L rl14 (1, 8)) 14 7 86 1 = true := by decide +kernel
theorem c2_14_87 : rangeOK (cfg2L rl14 (1, 8)) 14 7 87 1 = true := by decide +kernel
theorem c2_14_88 : rangeOK (cfg2L rl14 (1, 8)) 14 7 88 1 = true := by decide +kernel
theorem c2_14_89 : rangeOK (cfg2L rl14 (1, 8)) 14 7 89 1 = true := by decide +kernel
theorem c2_14_90 : rangeOK (cfg2L rl14 (1, 8)) 14 7 90 1 = true := by decide +kernel
theorem c2_14_91 : rangeOK (cfg2L rl14 (1, 8)) 14 7 91 1 = true := by decide +kernel
theorem c2_14_92 : rangeOK (cfg2L rl14 (1, 8)) 14 7 92 1 = true := by decide +kernel
theorem c2_14_93 : rangeOK (cfg2L rl14 (1, 8)) 14 7 93 1 = true := by decide +kernel
theorem c2_14_94 : rangeOK (cfg2L rl14 (1, 8)) 14 7 94 1 = true := by decide +kernel
theorem c2_14_95 : rangeOK (cfg2L rl14 (1, 8)) 14 7 95 1 = true := by decide +kernel
theorem c2_14_96 : rangeOK (cfg2L rl14 (1, 8)) 14 7 96 1 = true := by decide +kernel
theorem c2_14_97 : rangeOK (cfg2L rl14 (1, 8)) 14 7 97 1 = true := by decide +kernel
theorem c2_14_98 : rangeOK (cfg2L rl14 (1, 8)) 14 7 98 1 = true := by decide +kernel
theorem c2_14_99 : rangeOK (cfg2L rl14 (1, 8)) 14 7 99 1 = true := by decide +kernel
theorem c2_14_100 : rangeOK (cfg2L rl14 (1, 8)) 14 7 100 1 = true := by decide +kernel
theorem c2_14_101 : rangeOK (cfg2L rl14 (1, 8)) 14 7 101 1 = true := by decide +kernel
theorem c2_14_102 : rangeOK (cfg2L rl14 (1, 8)) 14 7 102 1 = true := by decide +kernel
theorem c2_14_103 : rangeOK (cfg2L rl14 (1, 8)) 14 7 103 1 = true := by decide +kernel
theorem c2_14_104 : rangeOK (cfg2L rl14 (1, 8)) 14 7 104 1 = true := by decide +kernel
theorem c2_14_105 : rangeOK (cfg2L rl14 (1, 8)) 14 7 105 1 = true := by decide +kernel
theorem c2_14_106 : rangeOK (cfg2L rl14 (1, 8)) 14 7 106 1 = true := by decide +kernel
theorem c2_14_107 : rangeOK (cfg2L rl14 (1, 8)) 14 7 107 1 = true := by decide +kernel
theorem c2_14_108 : rangeOK (cfg2L rl14 (1, 8)) 14 7 108 1 = true := by decide +kernel
theorem c2_14_109 : rangeOK (cfg2L rl14 (1, 8)) 14 7 109 1 = true := by decide +kernel
theorem c2_14_110 : rangeOK (cfg2L rl14 (1, 8)) 14 7 110 1 = true := by decide +kernel
theorem c2_14_111 : rangeOK (cfg2L rl14 (1, 8)) 14 7 111 1 = true := by decide +kernel
theorem c2_14_112 : rangeOK (cfg2L rl14 (1, 8)) 14 7 112 1 = true := by decide +kernel
theorem c2_14_113 : rangeOK (cfg2L rl14 (1, 8)) 14 7 113 1 = true := by decide +kernel
theorem c2_14_114 : rangeOK (cfg2L rl14 (1, 8)) 14 7 114 1 = true := by decide +kernel
theorem c2_14_115 : rangeOK (cfg2L rl14 (1, 8)) 14 7 115 1 = true := by decide +kernel
theorem c2_14_116 : rangeOK (cfg2L rl14 (1, 8)) 14 7 116 1 = true := by decide +kernel
theorem c2_14_117 : rangeOK (cfg2L rl14 (1, 8)) 14 7 117 1 = true := by decide +kernel
theorem c2_14_118 : rangeOK (cfg2L rl14 (1, 8)) 14 7 118 1 = true := by decide +kernel
theorem c2_14_119 : rangeOK (cfg2L rl14 (1, 8)) 14 7 119 1 = true := by decide +kernel
theorem c2_14_120 : rangeOK (cfg2L rl14 (1, 8)) 14 7 120 1 = true := by decide +kernel
theorem c2_14_121 : rangeOK (cfg2L rl14 (1, 8)) 14 7 121 1 = true := by decide +kernel
theorem c2_14_122 : rangeOK (cfg2L rl14 (1, 8)) 14 7 122 1 = true := by decide +kernel
theorem c2_14_123 : rangeOK (cfg2L rl14 (1, 8)) 14 7 123 1 = true := by decide +kernel
theorem c2_14_124 : rangeOK (cfg2L rl14 (1, 8)) 14 7 124 1 = true := by decide +kernel
theorem c2_14_125 : rangeOK (cfg2L rl14 (1, 8)) 14 7 125 1 = true := by decide +kernel
theorem c2_14_126 : rangeOK (cfg2L rl14 (1, 8)) 14 7 126 1 = true := by decide +kernel
theorem c2_14_127 : rangeOK (cfg2L rl14 (1, 8)) 14 7 127 1 = true := by decide +kernel

end BoydTeam.T6.S41
