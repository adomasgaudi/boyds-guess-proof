/- T2 (AI-only, unrefereed; T6's pipeline). Kernel checks for certificate #5 of `k3_35` (light imports;
data copied verbatim from k3_d35_35_M_S2.json; `Cert5.lean` proves by `rfl` that it is T2's transcription). -/
import GodelMonodromy.BoydTeam.T6.RawLight
import GodelMonodromy.BoydTeam.T2.K3C.Consts

namespace BoydTeam.T2.K3C.S35

open BoydTeam.T6 BoydTeam.T6.Raw

def rl5 : RawL := ⟨2, 1, [(1, (183659, 100000)), (2, (183659, 100000)), (3, (241, 20000)), (4, (1341, 20000)), (5, (451, 12500)), (6, (241, 20000)), (9, (7607, 50000)), (10, (451, 12500)), (12, (30941, 50000)), (15, (27983, 100000)), (16, (2113, 20000)), (18, (7607, 50000)), (20, (1549, 12500)), (21, (14677, 100000)), (24, (14253, 100000)), (28, (3937, 25000)), (30, (27983, 100000)), (33, (263, 20000)), (40, (3309, 100000)), (42, (14677, 100000)), (44, (27, 1000)), (52, (2949, 100000)), (66, (263, 20000))], (-131647, 100000), (60633, 25000), (60633, 25000), (-297427, 100000)⟩

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option Elab.async false

theorem c0_5_0 : rangeOK (cfg0L rl5 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c0_5_1 : rangeOK (cfg0L rl5 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c0_5_2 : rangeOK (cfg0L rl5 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c0_5_3 : rangeOK (cfg0L rl5 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c0_5_4 : rangeOK (cfg0L rl5 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c0_5_5 : rangeOK (cfg0L rl5 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c0_5_6 : rangeOK (cfg0L rl5 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c0_5_7 : rangeOK (cfg0L rl5 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c0_5_8 : rangeOK (cfg0L rl5 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c0_5_9 : rangeOK (cfg0L rl5 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c0_5_10 : rangeOK (cfg0L rl5 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c0_5_11 : rangeOK (cfg0L rl5 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c0_5_12 : rangeOK (cfg0L rl5 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c0_5_13 : rangeOK (cfg0L rl5 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c0_5_14 : rangeOK (cfg0L rl5 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c0_5_15 : rangeOK (cfg0L rl5 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c0_5_16 : rangeOK (cfg0L rl5 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c0_5_17 : rangeOK (cfg0L rl5 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c0_5_18 : rangeOK (cfg0L rl5 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c0_5_19 : rangeOK (cfg0L rl5 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c0_5_20 : rangeOK (cfg0L rl5 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c0_5_21 : rangeOK (cfg0L rl5 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c0_5_22 : rangeOK (cfg0L rl5 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c0_5_23 : rangeOK (cfg0L rl5 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c0_5_24 : rangeOK (cfg0L rl5 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c0_5_25 : rangeOK (cfg0L rl5 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c0_5_26 : rangeOK (cfg0L rl5 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c0_5_27 : rangeOK (cfg0L rl5 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c0_5_28 : rangeOK (cfg0L rl5 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c0_5_29 : rangeOK (cfg0L rl5 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c0_5_30 : rangeOK (cfg0L rl5 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c0_5_31 : rangeOK (cfg0L rl5 (1, 8)) 14 5 31 1 = true := by decide +kernel
theorem c1_5_0 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 0 1 = true := by decide +kernel
theorem c1_5_1 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 1 1 = true := by decide +kernel
theorem c1_5_2 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 2 1 = true := by decide +kernel
theorem c1_5_3 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 3 1 = true := by decide +kernel
theorem c1_5_4 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 4 1 = true := by decide +kernel
theorem c1_5_5 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 5 1 = true := by decide +kernel
theorem c1_5_6 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 6 1 = true := by decide +kernel
theorem c1_5_7 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 7 1 = true := by decide +kernel
theorem c1_5_8 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 8 1 = true := by decide +kernel
theorem c1_5_9 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 9 1 = true := by decide +kernel
theorem c1_5_10 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 10 1 = true := by decide +kernel
theorem c1_5_11 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 11 1 = true := by decide +kernel
theorem c1_5_12 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 12 1 = true := by decide +kernel
theorem c1_5_13 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 13 1 = true := by decide +kernel
theorem c1_5_14 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 14 1 = true := by decide +kernel
theorem c1_5_15 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 15 1 = true := by decide +kernel
theorem c1_5_16 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 16 1 = true := by decide +kernel
theorem c1_5_17 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 17 1 = true := by decide +kernel
theorem c1_5_18 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 18 1 = true := by decide +kernel
theorem c1_5_19 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 19 1 = true := by decide +kernel
theorem c1_5_20 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 20 1 = true := by decide +kernel
theorem c1_5_21 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 21 1 = true := by decide +kernel
theorem c1_5_22 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 22 1 = true := by decide +kernel
theorem c1_5_23 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 23 1 = true := by decide +kernel
theorem c1_5_24 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 24 1 = true := by decide +kernel
theorem c1_5_25 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 25 1 = true := by decide +kernel
theorem c1_5_26 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 26 1 = true := by decide +kernel
theorem c1_5_27 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 27 1 = true := by decide +kernel
theorem c1_5_28 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 28 1 = true := by decide +kernel
theorem c1_5_29 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 29 1 = true := by decide +kernel
theorem c1_5_30 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 30 1 = true := by decide +kernel
theorem c1_5_31 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 31 1 = true := by decide +kernel
theorem c1_5_32 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 32 1 = true := by decide +kernel
theorem c1_5_33 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 33 1 = true := by decide +kernel
theorem c1_5_34 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 34 1 = true := by decide +kernel
theorem c1_5_35 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 35 1 = true := by decide +kernel
theorem c1_5_36 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 36 1 = true := by decide +kernel
theorem c1_5_37 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 37 1 = true := by decide +kernel
theorem c1_5_38 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 38 1 = true := by decide +kernel
theorem c1_5_39 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 39 1 = true := by decide +kernel
theorem c1_5_40 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 40 1 = true := by decide +kernel
theorem c1_5_41 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 41 1 = true := by decide +kernel
theorem c1_5_42 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 42 1 = true := by decide +kernel
theorem c1_5_43 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 43 1 = true := by decide +kernel
theorem c1_5_44 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 44 1 = true := by decide +kernel
theorem c1_5_45 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 45 1 = true := by decide +kernel
theorem c1_5_46 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 46 1 = true := by decide +kernel
theorem c1_5_47 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 47 1 = true := by decide +kernel
theorem c1_5_48 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 48 1 = true := by decide +kernel
theorem c1_5_49 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 49 1 = true := by decide +kernel
theorem c1_5_50 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 50 1 = true := by decide +kernel
theorem c1_5_51 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 51 1 = true := by decide +kernel
theorem c1_5_52 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 52 1 = true := by decide +kernel
theorem c1_5_53 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 53 1 = true := by decide +kernel
theorem c1_5_54 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 54 1 = true := by decide +kernel
theorem c1_5_55 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 55 1 = true := by decide +kernel
theorem c1_5_56 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 56 1 = true := by decide +kernel
theorem c1_5_57 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 57 1 = true := by decide +kernel
theorem c1_5_58 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 58 1 = true := by decide +kernel
theorem c1_5_59 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 59 1 = true := by decide +kernel
theorem c1_5_60 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 60 1 = true := by decide +kernel
theorem c1_5_61 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 61 1 = true := by decide +kernel
theorem c1_5_62 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 62 1 = true := by decide +kernel
theorem c1_5_63 : rangeOK (cfg1L rl5 BoydTeam.T2.K3C.R1_35 BoydTeam.T2.K3C.kap_35_2 (0, 0)) 14 6 63 1 = true := by decide +kernel
theorem c2_5_0 : rangeOK (cfg2L rl5 (1, 8)) 14 5 0 1 = true := by decide +kernel
theorem c2_5_1 : rangeOK (cfg2L rl5 (1, 8)) 14 5 1 1 = true := by decide +kernel
theorem c2_5_2 : rangeOK (cfg2L rl5 (1, 8)) 14 5 2 1 = true := by decide +kernel
theorem c2_5_3 : rangeOK (cfg2L rl5 (1, 8)) 14 5 3 1 = true := by decide +kernel
theorem c2_5_4 : rangeOK (cfg2L rl5 (1, 8)) 14 5 4 1 = true := by decide +kernel
theorem c2_5_5 : rangeOK (cfg2L rl5 (1, 8)) 14 5 5 1 = true := by decide +kernel
theorem c2_5_6 : rangeOK (cfg2L rl5 (1, 8)) 14 5 6 1 = true := by decide +kernel
theorem c2_5_7 : rangeOK (cfg2L rl5 (1, 8)) 14 5 7 1 = true := by decide +kernel
theorem c2_5_8 : rangeOK (cfg2L rl5 (1, 8)) 14 5 8 1 = true := by decide +kernel
theorem c2_5_9 : rangeOK (cfg2L rl5 (1, 8)) 14 5 9 1 = true := by decide +kernel
theorem c2_5_10 : rangeOK (cfg2L rl5 (1, 8)) 14 5 10 1 = true := by decide +kernel
theorem c2_5_11 : rangeOK (cfg2L rl5 (1, 8)) 14 5 11 1 = true := by decide +kernel
theorem c2_5_12 : rangeOK (cfg2L rl5 (1, 8)) 14 5 12 1 = true := by decide +kernel
theorem c2_5_13 : rangeOK (cfg2L rl5 (1, 8)) 14 5 13 1 = true := by decide +kernel
theorem c2_5_14 : rangeOK (cfg2L rl5 (1, 8)) 14 5 14 1 = true := by decide +kernel
theorem c2_5_15 : rangeOK (cfg2L rl5 (1, 8)) 14 5 15 1 = true := by decide +kernel
theorem c2_5_16 : rangeOK (cfg2L rl5 (1, 8)) 14 5 16 1 = true := by decide +kernel
theorem c2_5_17 : rangeOK (cfg2L rl5 (1, 8)) 14 5 17 1 = true := by decide +kernel
theorem c2_5_18 : rangeOK (cfg2L rl5 (1, 8)) 14 5 18 1 = true := by decide +kernel
theorem c2_5_19 : rangeOK (cfg2L rl5 (1, 8)) 14 5 19 1 = true := by decide +kernel
theorem c2_5_20 : rangeOK (cfg2L rl5 (1, 8)) 14 5 20 1 = true := by decide +kernel
theorem c2_5_21 : rangeOK (cfg2L rl5 (1, 8)) 14 5 21 1 = true := by decide +kernel
theorem c2_5_22 : rangeOK (cfg2L rl5 (1, 8)) 14 5 22 1 = true := by decide +kernel
theorem c2_5_23 : rangeOK (cfg2L rl5 (1, 8)) 14 5 23 1 = true := by decide +kernel
theorem c2_5_24 : rangeOK (cfg2L rl5 (1, 8)) 14 5 24 1 = true := by decide +kernel
theorem c2_5_25 : rangeOK (cfg2L rl5 (1, 8)) 14 5 25 1 = true := by decide +kernel
theorem c2_5_26 : rangeOK (cfg2L rl5 (1, 8)) 14 5 26 1 = true := by decide +kernel
theorem c2_5_27 : rangeOK (cfg2L rl5 (1, 8)) 14 5 27 1 = true := by decide +kernel
theorem c2_5_28 : rangeOK (cfg2L rl5 (1, 8)) 14 5 28 1 = true := by decide +kernel
theorem c2_5_29 : rangeOK (cfg2L rl5 (1, 8)) 14 5 29 1 = true := by decide +kernel
theorem c2_5_30 : rangeOK (cfg2L rl5 (1, 8)) 14 5 30 1 = true := by decide +kernel
theorem c2_5_31 : rangeOK (cfg2L rl5 (1, 8)) 14 5 31 1 = true := by decide +kernel

end BoydTeam.T2.K3C.S35
