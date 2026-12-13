/- T2 (AI-only, unrefereed; T6's pipeline). Kernel checks for certificate #0 of `k3_35` (light imports;
data copied verbatim from k3_d35_35_M_S2.json; `Cert0.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight
import GodelMonodromy.BoydTeam.T2.K3C.Consts

namespace BoydTeam.T2.K3C.S35

open BoydTeam.T6 BoydTeam.T6.Raw

def rl0 : RawL := ⟨1, 1, [(1, (92511, 100000)), (2, (1163, 100000)), (3, (3913, 100000)), (4, (679, 12500)), (5, (377, 25000)), (6, (8431, 20000)), (8, (821, 100000)), (9, (1853, 100000)), (10, (782, 3125)), (12, (339, 20000)), (14, (16447, 100000)), (15, (3069, 20000)), (16, (191, 50000)), (18, (17, 20000)), (21, (1371, 20000)), (22, (6899, 100000)), (25, (9, 12500)), (26, (2753, 50000)), (33, (781, 25000)), (34, (1669, 100000)), (39, (171, 20000))], (-38851, 20000), (217707, 100000), (108851, 50000), (-194421, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false

theorem c0_0_0 : rangeOK (cfg0L rl0 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_0_1 : rangeOK (cfg0L rl0 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_0_2 : rangeOK (cfg0L rl0 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_0_3 : rangeOK (cfg0L rl0 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_0_4 : rangeOK (cfg0L rl0 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_0_5 : rangeOK (cfg0L rl0 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_0_6 : rangeOK (cfg0L rl0 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_0_7 : rangeOK (cfg0L rl0 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_0_8 : rangeOK (cfg0L rl0 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_0_9 : rangeOK (cfg0L rl0 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_0_10 : rangeOK (cfg0L rl0 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_0_11 : rangeOK (cfg0L rl0 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_0_12 : rangeOK (cfg0L rl0 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_0_13 : rangeOK (cfg0L rl0 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_0_14 : rangeOK (cfg0L rl0 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_0_15 : rangeOK (cfg0L rl0 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_0_16 : rangeOK (cfg0L rl0 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_0_17 : rangeOK (cfg0L rl0 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_0_18 : rangeOK (cfg0L rl0 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_0_19 : rangeOK (cfg0L rl0 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_0_20 : rangeOK (cfg0L rl0 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_0_21 : rangeOK (cfg0L rl0 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_0_22 : rangeOK (cfg0L rl0 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_0_23 : rangeOK (cfg0L rl0 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_0_24 : rangeOK (cfg0L rl0 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_0_25 : rangeOK (cfg0L rl0 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_0_26 : rangeOK (cfg0L rl0 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_0_27 : rangeOK (cfg0L rl0 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_0_28 : rangeOK (cfg0L rl0 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_0_29 : rangeOK (cfg0L rl0 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_0_30 : rangeOK (cfg0L rl0 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_0_31 : rangeOK (cfg0L rl0 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_0_0 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_0_1 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_0_2 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_0_3 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_0_4 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_0_5 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_0_6 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_0_7 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_0_8 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_0_9 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_0_10 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_0_11 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_0_12 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_0_13 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_0_14 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_0_15 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_0_16 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_0_17 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_0_18 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_0_19 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_0_20 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_0_21 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_0_22 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_0_23 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_0_24 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_0_25 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_0_26 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_0_27 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_0_28 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_0_29 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_0_30 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_0_31 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_0_32 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_0_33 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_0_34 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_0_35 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_0_36 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_0_37 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_0_38 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_0_39 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_0_40 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_0_41 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_0_42 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_0_43 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_0_44 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_0_45 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_0_46 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_0_47 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_0_48 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_0_49 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_0_50 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_0_51 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_0_52 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_0_53 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_0_54 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_0_55 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_0_56 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_0_57 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_0_58 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_0_59 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_0_60 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_0_61 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_0_62 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_0_63 : rangeOK (cfg1L rl0 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_1 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_0_0 : rangeOK (cfg2L rl0 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_0_1 : rangeOK (cfg2L rl0 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_0_2 : rangeOK (cfg2L rl0 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_0_3 : rangeOK (cfg2L rl0 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_0_4 : rangeOK (cfg2L rl0 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_0_5 : rangeOK (cfg2L rl0 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_0_6 : rangeOK (cfg2L rl0 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_0_7 : rangeOK (cfg2L rl0 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_0_8 : rangeOK (cfg2L rl0 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_0_9 : rangeOK (cfg2L rl0 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_0_10 : rangeOK (cfg2L rl0 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_0_11 : rangeOK (cfg2L rl0 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_0_12 : rangeOK (cfg2L rl0 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_0_13 : rangeOK (cfg2L rl0 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_0_14 : rangeOK (cfg2L rl0 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_0_15 : rangeOK (cfg2L rl0 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_0_16 : rangeOK (cfg2L rl0 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_0_17 : rangeOK (cfg2L rl0 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_0_18 : rangeOK (cfg2L rl0 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_0_19 : rangeOK (cfg2L rl0 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_0_20 : rangeOK (cfg2L rl0 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_0_21 : rangeOK (cfg2L rl0 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_0_22 : rangeOK (cfg2L rl0 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_0_23 : rangeOK (cfg2L rl0 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_0_24 : rangeOK (cfg2L rl0 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_0_25 : rangeOK (cfg2L rl0 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_0_26 : rangeOK (cfg2L rl0 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_0_27 : rangeOK (cfg2L rl0 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_0_28 : rangeOK (cfg2L rl0 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_0_29 : rangeOK (cfg2L rl0 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_0_30 : rangeOK (cfg2L rl0 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_0_31 : rangeOK (cfg2L rl0 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T2.K3C.S35
