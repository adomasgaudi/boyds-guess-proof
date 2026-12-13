/- T2 (AI-only, unrefereed; T6's pipeline). Kernel checks for certificate #7 of `k3_35` (light imports;
data copied verbatim from k3_d35_35_M_S2.json; `Cert7.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight
import GodelMonodromy.BoydTeam.T2.K3C.Consts

namespace BoydTeam.T2.K3C.S35

open BoydTeam.T6 BoydTeam.T6.Raw

def rl7 : RawL := ⟨2, -1, [(1, (2679, 50000)), (2, (2679, 50000)), (3, (6137, 10000)), (4, (187, 100)), (5, (10637, 100000)), (6, (6137, 10000)), (7, (613, 4000)), (10, (10637, 100000)), (11, (2359, 100000)), (12, (129, 10000)), (13, (477, 25000)), (14, (613, 4000)), (16, (5841, 50000)), (20, (3697, 100000)), (22, (2359, 100000)), (24, (1713, 12500)), (26, (477, 25000)), (36, (102, 625)), (40, (3151, 100000)), (60, (28397, 100000)), (84, (14909, 100000))], (-4112, 3125), (242521, 100000), (242521, 100000), (-74617, 25000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false

theorem c0_7_0 : rangeOK (cfg0L rl7 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_7_1 : rangeOK (cfg0L rl7 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_7_2 : rangeOK (cfg0L rl7 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_7_3 : rangeOK (cfg0L rl7 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_7_4 : rangeOK (cfg0L rl7 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_7_5 : rangeOK (cfg0L rl7 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_7_6 : rangeOK (cfg0L rl7 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_7_7 : rangeOK (cfg0L rl7 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_7_8 : rangeOK (cfg0L rl7 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_7_9 : rangeOK (cfg0L rl7 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_7_10 : rangeOK (cfg0L rl7 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_7_11 : rangeOK (cfg0L rl7 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_7_12 : rangeOK (cfg0L rl7 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_7_13 : rangeOK (cfg0L rl7 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_7_14 : rangeOK (cfg0L rl7 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_7_15 : rangeOK (cfg0L rl7 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_7_16 : rangeOK (cfg0L rl7 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_7_17 : rangeOK (cfg0L rl7 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_7_18 : rangeOK (cfg0L rl7 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_7_19 : rangeOK (cfg0L rl7 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_7_20 : rangeOK (cfg0L rl7 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_7_21 : rangeOK (cfg0L rl7 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_7_22 : rangeOK (cfg0L rl7 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_7_23 : rangeOK (cfg0L rl7 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_7_24 : rangeOK (cfg0L rl7 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_7_25 : rangeOK (cfg0L rl7 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_7_26 : rangeOK (cfg0L rl7 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_7_27 : rangeOK (cfg0L rl7 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_7_28 : rangeOK (cfg0L rl7 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_7_29 : rangeOK (cfg0L rl7 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_7_30 : rangeOK (cfg0L rl7 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_7_31 : rangeOK (cfg0L rl7 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_7_0 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_7_1 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_7_2 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_7_3 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_7_4 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_7_5 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_7_6 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_7_7 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_7_8 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_7_9 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_7_10 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_7_11 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_7_12 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_7_13 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_7_14 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_7_15 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_7_16 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_7_17 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_7_18 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_7_19 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_7_20 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_7_21 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_7_22 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_7_23 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_7_24 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_7_25 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_7_26 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_7_27 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_7_28 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_7_29 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_7_30 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_7_31 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_7_32 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_7_33 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_7_34 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_7_35 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_7_36 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_7_37 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_7_38 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_7_39 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_7_40 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_7_41 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_7_42 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_7_43 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_7_44 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_7_45 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_7_46 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_7_47 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_7_48 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_7_49 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_7_50 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_7_51 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_7_52 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_7_53 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_7_54 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_7_55 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_7_56 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_7_57 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_7_58 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_7_59 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_7_60 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_7_61 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_7_62 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_7_63 : rangeOK (cfg1L rl7 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_7_0 : rangeOK (cfg2L rl7 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_7_1 : rangeOK (cfg2L rl7 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_7_2 : rangeOK (cfg2L rl7 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_7_3 : rangeOK (cfg2L rl7 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_7_4 : rangeOK (cfg2L rl7 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_7_5 : rangeOK (cfg2L rl7 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_7_6 : rangeOK (cfg2L rl7 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_7_7 : rangeOK (cfg2L rl7 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_7_8 : rangeOK (cfg2L rl7 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_7_9 : rangeOK (cfg2L rl7 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_7_10 : rangeOK (cfg2L rl7 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_7_11 : rangeOK (cfg2L rl7 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_7_12 : rangeOK (cfg2L rl7 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_7_13 : rangeOK (cfg2L rl7 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_7_14 : rangeOK (cfg2L rl7 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_7_15 : rangeOK (cfg2L rl7 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_7_16 : rangeOK (cfg2L rl7 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_7_17 : rangeOK (cfg2L rl7 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_7_18 : rangeOK (cfg2L rl7 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_7_19 : rangeOK (cfg2L rl7 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_7_20 : rangeOK (cfg2L rl7 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_7_21 : rangeOK (cfg2L rl7 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_7_22 : rangeOK (cfg2L rl7 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_7_23 : rangeOK (cfg2L rl7 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_7_24 : rangeOK (cfg2L rl7 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_7_25 : rangeOK (cfg2L rl7 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_7_26 : rangeOK (cfg2L rl7 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_7_27 : rangeOK (cfg2L rl7 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_7_28 : rangeOK (cfg2L rl7 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_7_29 : rangeOK (cfg2L rl7 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_7_30 : rangeOK (cfg2L rl7 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_7_31 : rangeOK (cfg2L rl7 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T2.K3C.S35
