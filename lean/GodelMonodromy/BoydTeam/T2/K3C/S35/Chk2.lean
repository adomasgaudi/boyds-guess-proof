/- T2 (AI-only, unrefereed; T6's pipeline). Kernel checks for certificate #2 of `k3_35` (light imports;
data copied verbatim from k3_d35_35_M_S2.json; `Cert2.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight
import GodelMonodromy.BoydTeam.T2.K3C.Consts

namespace BoydTeam.T2.K3C.S35

open BoydTeam.T6 BoydTeam.T6.Raw

def rl2 : RawL := ⟨1, -1, [(1, (1163, 100000)), (2, (92511, 100000)), (3, (8431, 20000)), (4, (679, 12500)), (5, (782, 3125)), (6, (3913, 100000)), (7, (16447, 100000)), (8, (821, 100000)), (9, (17, 20000)), (10, (377, 25000)), (11, (6899, 100000)), (12, (339, 20000)), (13, (2753, 50000)), (16, (191, 50000)), (17, (1669, 100000)), (18, (1853, 100000)), (30, (3069, 20000)), (42, (1371, 20000)), (50, (9, 12500)), (66, (781, 25000)), (78, (171, 20000))], (-38851, 20000), (217707, 100000), (108851, 50000), (-194421, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false

theorem c0_2_0 : rangeOK (cfg0L rl2 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_2_1 : rangeOK (cfg0L rl2 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_2_2 : rangeOK (cfg0L rl2 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_2_3 : rangeOK (cfg0L rl2 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_2_4 : rangeOK (cfg0L rl2 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_2_5 : rangeOK (cfg0L rl2 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_2_6 : rangeOK (cfg0L rl2 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_2_7 : rangeOK (cfg0L rl2 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_2_8 : rangeOK (cfg0L rl2 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_2_9 : rangeOK (cfg0L rl2 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_2_10 : rangeOK (cfg0L rl2 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_2_11 : rangeOK (cfg0L rl2 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_2_12 : rangeOK (cfg0L rl2 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_2_13 : rangeOK (cfg0L rl2 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_2_14 : rangeOK (cfg0L rl2 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_2_15 : rangeOK (cfg0L rl2 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_2_16 : rangeOK (cfg0L rl2 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_2_17 : rangeOK (cfg0L rl2 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_2_18 : rangeOK (cfg0L rl2 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_2_19 : rangeOK (cfg0L rl2 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_2_20 : rangeOK (cfg0L rl2 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_2_21 : rangeOK (cfg0L rl2 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_2_22 : rangeOK (cfg0L rl2 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_2_23 : rangeOK (cfg0L rl2 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_2_24 : rangeOK (cfg0L rl2 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_2_25 : rangeOK (cfg0L rl2 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_2_26 : rangeOK (cfg0L rl2 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_2_27 : rangeOK (cfg0L rl2 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_2_28 : rangeOK (cfg0L rl2 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_2_29 : rangeOK (cfg0L rl2 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_2_30 : rangeOK (cfg0L rl2 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_2_31 : rangeOK (cfg0L rl2 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_2_0 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_2_1 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_2_2 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_2_3 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_2_4 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_2_5 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_2_6 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_2_7 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_2_8 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_2_9 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_2_10 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_2_11 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_2_12 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_2_13 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_2_14 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_2_15 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_2_16 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_2_17 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_2_18 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_2_19 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_2_20 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_2_21 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_2_22 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_2_23 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_2_24 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_2_25 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_2_26 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_2_27 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_2_28 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_2_29 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_2_30 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_2_31 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_2_32 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_2_33 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_2_34 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_2_35 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_2_36 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_2_37 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_2_38 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_2_39 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_2_40 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_2_41 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_2_42 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_2_43 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_2_44 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_2_45 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_2_46 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_2_47 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_2_48 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_2_49 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_2_50 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_2_51 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_2_52 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_2_53 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_2_54 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_2_55 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_2_56 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_2_57 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_2_58 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_2_59 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_2_60 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_2_61 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_2_62 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_2_63 : rangeOK (cfg1L rl2 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_2_0 : rangeOK (cfg2L rl2 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_2_1 : rangeOK (cfg2L rl2 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_2_2 : rangeOK (cfg2L rl2 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_2_3 : rangeOK (cfg2L rl2 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_2_4 : rangeOK (cfg2L rl2 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_2_5 : rangeOK (cfg2L rl2 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_2_6 : rangeOK (cfg2L rl2 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_2_7 : rangeOK (cfg2L rl2 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_2_8 : rangeOK (cfg2L rl2 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_2_9 : rangeOK (cfg2L rl2 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_2_10 : rangeOK (cfg2L rl2 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_2_11 : rangeOK (cfg2L rl2 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_2_12 : rangeOK (cfg2L rl2 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_2_13 : rangeOK (cfg2L rl2 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_2_14 : rangeOK (cfg2L rl2 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_2_15 : rangeOK (cfg2L rl2 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_2_16 : rangeOK (cfg2L rl2 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_2_17 : rangeOK (cfg2L rl2 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_2_18 : rangeOK (cfg2L rl2 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_2_19 : rangeOK (cfg2L rl2 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_2_20 : rangeOK (cfg2L rl2 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_2_21 : rangeOK (cfg2L rl2 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_2_22 : rangeOK (cfg2L rl2 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_2_23 : rangeOK (cfg2L rl2 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_2_24 : rangeOK (cfg2L rl2 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_2_25 : rangeOK (cfg2L rl2 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_2_26 : rangeOK (cfg2L rl2 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_2_27 : rangeOK (cfg2L rl2 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_2_28 : rangeOK (cfg2L rl2 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_2_29 : rangeOK (cfg2L rl2 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_2_30 : rangeOK (cfg2L rl2 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_2_31 : rangeOK (cfg2L rl2 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T2.K3C.S35
