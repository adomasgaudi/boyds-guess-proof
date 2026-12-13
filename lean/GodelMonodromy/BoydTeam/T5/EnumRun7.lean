import GodelMonodromy.BoydTeam.T5.EnumSplit
import GodelMonodromy.BoydTeam.T5.EnumRun6

/-!
# T5 / EnumRun7: the search in degree 7, checked by the Lean kernel in 80 parts

AI-written (Lean team member T5, 13 Dec 2026), unrefereed.

The tree of degree 7 (scale `ρ_7 = p_7/2^30`, leaf tests to `s_{21}`) is cut at level 2;
part `i` checks the subtree below the `i`-th level-2 prefix (`partOK`, vacuous for `i` beyond
the number of prefixes).  Each part is a separate kernel check (memory).
-/

namespace BoydTeam.T5

set_option maxRecDepth 100000

theorem part7_0 : partOK 7 (pTab 7) 30 21 18 2 0 = true := by decide +kernel
theorem part7_1 : partOK 7 (pTab 7) 30 21 18 2 1 = true := by decide +kernel
theorem part7_2 : partOK 7 (pTab 7) 30 21 18 2 2 = true := by decide +kernel
theorem part7_3 : partOK 7 (pTab 7) 30 21 18 2 3 = true := by decide +kernel
theorem part7_4 : partOK 7 (pTab 7) 30 21 18 2 4 = true := by decide +kernel
theorem part7_5 : partOK 7 (pTab 7) 30 21 18 2 5 = true := by decide +kernel
theorem part7_6 : partOK 7 (pTab 7) 30 21 18 2 6 = true := by decide +kernel
theorem part7_7 : partOK 7 (pTab 7) 30 21 18 2 7 = true := by decide +kernel
theorem part7_8 : partOK 7 (pTab 7) 30 21 18 2 8 = true := by decide +kernel
theorem part7_9 : partOK 7 (pTab 7) 30 21 18 2 9 = true := by decide +kernel
theorem part7_10 : partOK 7 (pTab 7) 30 21 18 2 10 = true := by decide +kernel
theorem part7_11 : partOK 7 (pTab 7) 30 21 18 2 11 = true := by decide +kernel
theorem part7_12 : partOK 7 (pTab 7) 30 21 18 2 12 = true := by decide +kernel
theorem part7_13 : partOK 7 (pTab 7) 30 21 18 2 13 = true := by decide +kernel
theorem part7_14 : partOK 7 (pTab 7) 30 21 18 2 14 = true := by decide +kernel
theorem part7_15 : partOK 7 (pTab 7) 30 21 18 2 15 = true := by decide +kernel
theorem part7_16 : partOK 7 (pTab 7) 30 21 18 2 16 = true := by decide +kernel
theorem part7_17 : partOK 7 (pTab 7) 30 21 18 2 17 = true := by decide +kernel
theorem part7_18 : partOK 7 (pTab 7) 30 21 18 2 18 = true := by decide +kernel
theorem part7_19 : partOK 7 (pTab 7) 30 21 18 2 19 = true := by decide +kernel
theorem part7_20 : partOK 7 (pTab 7) 30 21 18 2 20 = true := by decide +kernel
theorem part7_21 : partOK 7 (pTab 7) 30 21 18 2 21 = true := by decide +kernel
theorem part7_22 : partOK 7 (pTab 7) 30 21 18 2 22 = true := by decide +kernel
theorem part7_23 : partOK 7 (pTab 7) 30 21 18 2 23 = true := by decide +kernel
theorem part7_24 : partOK 7 (pTab 7) 30 21 18 2 24 = true := by decide +kernel
theorem part7_25 : partOK 7 (pTab 7) 30 21 18 2 25 = true := by decide +kernel
theorem part7_26 : partOK 7 (pTab 7) 30 21 18 2 26 = true := by decide +kernel
theorem part7_27 : partOK 7 (pTab 7) 30 21 18 2 27 = true := by decide +kernel
theorem part7_28 : partOK 7 (pTab 7) 30 21 18 2 28 = true := by decide +kernel
theorem part7_29 : partOK 7 (pTab 7) 30 21 18 2 29 = true := by decide +kernel
theorem part7_30 : partOK 7 (pTab 7) 30 21 18 2 30 = true := by decide +kernel
theorem part7_31 : partOK 7 (pTab 7) 30 21 18 2 31 = true := by decide +kernel
theorem part7_32 : partOK 7 (pTab 7) 30 21 18 2 32 = true := by decide +kernel
theorem part7_33 : partOK 7 (pTab 7) 30 21 18 2 33 = true := by decide +kernel
theorem part7_34 : partOK 7 (pTab 7) 30 21 18 2 34 = true := by decide +kernel
theorem part7_35 : partOK 7 (pTab 7) 30 21 18 2 35 = true := by decide +kernel
theorem part7_36 : partOK 7 (pTab 7) 30 21 18 2 36 = true := by decide +kernel
theorem part7_37 : partOK 7 (pTab 7) 30 21 18 2 37 = true := by decide +kernel
theorem part7_38 : partOK 7 (pTab 7) 30 21 18 2 38 = true := by decide +kernel
theorem part7_39 : partOK 7 (pTab 7) 30 21 18 2 39 = true := by decide +kernel
theorem part7_40 : partOK 7 (pTab 7) 30 21 18 2 40 = true := by decide +kernel
theorem part7_41 : partOK 7 (pTab 7) 30 21 18 2 41 = true := by decide +kernel
theorem part7_42 : partOK 7 (pTab 7) 30 21 18 2 42 = true := by decide +kernel
theorem part7_43 : partOK 7 (pTab 7) 30 21 18 2 43 = true := by decide +kernel
theorem part7_44 : partOK 7 (pTab 7) 30 21 18 2 44 = true := by decide +kernel
theorem part7_45 : partOK 7 (pTab 7) 30 21 18 2 45 = true := by decide +kernel
theorem part7_46 : partOK 7 (pTab 7) 30 21 18 2 46 = true := by decide +kernel
theorem part7_47 : partOK 7 (pTab 7) 30 21 18 2 47 = true := by decide +kernel
theorem part7_48 : partOK 7 (pTab 7) 30 21 18 2 48 = true := by decide +kernel
theorem part7_49 : partOK 7 (pTab 7) 30 21 18 2 49 = true := by decide +kernel
theorem part7_50 : partOK 7 (pTab 7) 30 21 18 2 50 = true := by decide +kernel
theorem part7_51 : partOK 7 (pTab 7) 30 21 18 2 51 = true := by decide +kernel
theorem part7_52 : partOK 7 (pTab 7) 30 21 18 2 52 = true := by decide +kernel
theorem part7_53 : partOK 7 (pTab 7) 30 21 18 2 53 = true := by decide +kernel
theorem part7_54 : partOK 7 (pTab 7) 30 21 18 2 54 = true := by decide +kernel
theorem part7_55 : partOK 7 (pTab 7) 30 21 18 2 55 = true := by decide +kernel
theorem part7_56 : partOK 7 (pTab 7) 30 21 18 2 56 = true := by decide +kernel
theorem part7_57 : partOK 7 (pTab 7) 30 21 18 2 57 = true := by decide +kernel
theorem part7_58 : partOK 7 (pTab 7) 30 21 18 2 58 = true := by decide +kernel
theorem part7_59 : partOK 7 (pTab 7) 30 21 18 2 59 = true := by decide +kernel
theorem part7_60 : partOK 7 (pTab 7) 30 21 18 2 60 = true := by decide +kernel
theorem part7_61 : partOK 7 (pTab 7) 30 21 18 2 61 = true := by decide +kernel
theorem part7_62 : partOK 7 (pTab 7) 30 21 18 2 62 = true := by decide +kernel
theorem part7_63 : partOK 7 (pTab 7) 30 21 18 2 63 = true := by decide +kernel
theorem part7_64 : partOK 7 (pTab 7) 30 21 18 2 64 = true := by decide +kernel
theorem part7_65 : partOK 7 (pTab 7) 30 21 18 2 65 = true := by decide +kernel
theorem part7_66 : partOK 7 (pTab 7) 30 21 18 2 66 = true := by decide +kernel
theorem part7_67 : partOK 7 (pTab 7) 30 21 18 2 67 = true := by decide +kernel
theorem part7_68 : partOK 7 (pTab 7) 30 21 18 2 68 = true := by decide +kernel
theorem part7_69 : partOK 7 (pTab 7) 30 21 18 2 69 = true := by decide +kernel
theorem part7_70 : partOK 7 (pTab 7) 30 21 18 2 70 = true := by decide +kernel
theorem part7_71 : partOK 7 (pTab 7) 30 21 18 2 71 = true := by decide +kernel
theorem part7_72 : partOK 7 (pTab 7) 30 21 18 2 72 = true := by decide +kernel
theorem part7_73 : partOK 7 (pTab 7) 30 21 18 2 73 = true := by decide +kernel
theorem part7_74 : partOK 7 (pTab 7) 30 21 18 2 74 = true := by decide +kernel
theorem part7_75 : partOK 7 (pTab 7) 30 21 18 2 75 = true := by decide +kernel
theorem part7_76 : partOK 7 (pTab 7) 30 21 18 2 76 = true := by decide +kernel
theorem part7_77 : partOK 7 (pTab 7) 30 21 18 2 77 = true := by decide +kernel
theorem part7_78 : partOK 7 (pTab 7) 30 21 18 2 78 = true := by decide +kernel
theorem part7_79 : partOK 7 (pTab 7) 30 21 18 2 79 = true := by decide +kernel

theorem len7 : (prefixes 7 (pTab 7) 30 2).length ≤ 80 := by decide +kernel

/-- **`SearchClass 7 ρ_7`, proved in Lean** (kernel evaluation of the search, in parts). -/
theorem searchClass7 : SearchClass 7 (rhoTab 7) := by
  refine searchClass_of_split (K := 21) (nMax := 18) (j := 2) (by norm_num) (by norm_num)
    (pTab_pos (by norm_num) (by norm_num)) (by norm_num) len7 ?_
  intro i hi
  match i, hi with
  | 0, _ => exact part7_0
  | 1, _ => exact part7_1
  | 2, _ => exact part7_2
  | 3, _ => exact part7_3
  | 4, _ => exact part7_4
  | 5, _ => exact part7_5
  | 6, _ => exact part7_6
  | 7, _ => exact part7_7
  | 8, _ => exact part7_8
  | 9, _ => exact part7_9
  | 10, _ => exact part7_10
  | 11, _ => exact part7_11
  | 12, _ => exact part7_12
  | 13, _ => exact part7_13
  | 14, _ => exact part7_14
  | 15, _ => exact part7_15
  | 16, _ => exact part7_16
  | 17, _ => exact part7_17
  | 18, _ => exact part7_18
  | 19, _ => exact part7_19
  | 20, _ => exact part7_20
  | 21, _ => exact part7_21
  | 22, _ => exact part7_22
  | 23, _ => exact part7_23
  | 24, _ => exact part7_24
  | 25, _ => exact part7_25
  | 26, _ => exact part7_26
  | 27, _ => exact part7_27
  | 28, _ => exact part7_28
  | 29, _ => exact part7_29
  | 30, _ => exact part7_30
  | 31, _ => exact part7_31
  | 32, _ => exact part7_32
  | 33, _ => exact part7_33
  | 34, _ => exact part7_34
  | 35, _ => exact part7_35
  | 36, _ => exact part7_36
  | 37, _ => exact part7_37
  | 38, _ => exact part7_38
  | 39, _ => exact part7_39
  | 40, _ => exact part7_40
  | 41, _ => exact part7_41
  | 42, _ => exact part7_42
  | 43, _ => exact part7_43
  | 44, _ => exact part7_44
  | 45, _ => exact part7_45
  | 46, _ => exact part7_46
  | 47, _ => exact part7_47
  | 48, _ => exact part7_48
  | 49, _ => exact part7_49
  | 50, _ => exact part7_50
  | 51, _ => exact part7_51
  | 52, _ => exact part7_52
  | 53, _ => exact part7_53
  | 54, _ => exact part7_54
  | 55, _ => exact part7_55
  | 56, _ => exact part7_56
  | 57, _ => exact part7_57
  | 58, _ => exact part7_58
  | 59, _ => exact part7_59
  | 60, _ => exact part7_60
  | 61, _ => exact part7_61
  | 62, _ => exact part7_62
  | 63, _ => exact part7_63
  | 64, _ => exact part7_64
  | 65, _ => exact part7_65
  | 66, _ => exact part7_66
  | 67, _ => exact part7_67
  | 68, _ => exact part7_68
  | 69, _ => exact part7_69
  | 70, _ => exact part7_70
  | 71, _ => exact part7_71
  | 72, _ => exact part7_72
  | 73, _ => exact part7_73
  | 74, _ => exact part7_74
  | 75, _ => exact part7_75
  | 76, _ => exact part7_76
  | 77, _ => exact part7_77
  | 78, _ => exact part7_78
  | 79, _ => exact part7_79
  | n + 80, h => exact absurd h (by omega)

end BoydTeam.T5

#print axioms BoydTeam.T5.searchClass7
