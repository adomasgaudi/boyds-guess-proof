import Boyd.Nine.CircleExpanded

namespace BoydClean.Nine.Circle34
open CircleGrid

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def expandedCoeffs : ℕ → List (List ℤ)
  | 1 => [[16], [-16, -16], [8, 0, 8], [-4, 4, 4, -4], [1, 0, -2, 0, 1]]
  | 2 => [[-2], [1, 1]]
  | 4 => [[1024], [-512, -512], [256, -2304, 0], [-128, 1024, 1152, 0], [64, -448, 1728, 0, 64], [-32, 192, -640, -864, -32, -32], [16, -80, 224, -480, 16, -80, 16], [32, -72, 128, 232, 32, 32, -8], [-16, 20, -28, 40, -12, 24, -12, 4], [-2, 0, -4, 4, -6, -14, -6, -6, 4, -2], [1, 1, 2, 0, 1, -1, 1, -1, 1, -1, 1]]
  | 5 => [[1024], [-512, -512], [-2304, 0], [1152, 1152, 0], [64, 0, 1728, 0, 64], [-32, -32, -864, -864, -32, -32], [16, -80, 0, -480, 0, -80, 16], [32, 40, 240, 240, 40, 32, 0], [-16, 20, 0, 40, 0, 20, -16, 0], [-2, 0, -4, -10, -20, -20, -10, -4, 0, -2], [1, 1, 2, 0, 1, -1, 1, 0, 2, 1, 1]]
  | 6 => [[512], [-256, -256], [128, -1024, 0], [-64, 448, 512, 0], [-192, 640, 0, 32], [16, 96, -224, -320, -16, 0], [-8, 72, -128, 8, -40, -8], [-16, -36, 28, 60, 16, 4, 4], [-2, 0, 6, -4, 4, -6, 8, 4, -2], [1, 1, 2, 2, 1, 0, -1, -1, -1, 1]]
  | 7 => [[512], [-256, -256], [-1024, 0], [64, 512, 512, 64], [-32, 640, -32, -32], [-16, -96, -320, -320, -80, 0], [8, 8, 40, -120, 40, 40, 8], [12, 36, 64, 60, 20, -4, 0], [-2, -6, -6, -12, -2, -10, -10, -6, -2], [1, 1, 0, -1, -1, 0, 1, 2, 1, 1]]
  | 8 => [[256], [-256, -128], [128, -384, 0], [384, 224, 32], [-16, -192, 128, -32, -16], [8, 8, -144, -96, -24, 0], [12, 72, 8, 24, 16, 8], [-2, -6, -6, 6, 2, -2, -8, -4], [1, 1, 0, -3, -1, 0, 2, 0, 1]]
  | 9 => [[256], [-128, -128], [-448, 0], [32, 224, 224, 32], [-16, -16, 224, -16, -16], [8, -32, -112, -112, -32, 8], [12, 16, -24, 16, 12, 0], [-2, -6, 4, 12, 12, 4, -6, -2], [1, 1, 0, -1, -1, -1, 0, 1, 1]]
  | 10 => [[1024], [-512], [-2560, 0], [1152, 128], [2240, 0, -64], [32, 0, 0, -864, -224, 32], [-16, -16, 0, -800, 0, 96, 0], [8, -32, 0, 0, 240, 112, -40, 0], [12, 16, 4, 100, 0, -36, 0, 0], [-2, -6, 4, -2, -2, -18, -14, 10, 0, 0], [1, 1, 0, -1, -1, -1, 0, 2, 0, 0, 1]]
  | 11 => [[512], [-256, -256], [-1024, 0], [64, 512, 512, 64], [-32, -32, 640, -32, 0], [-80, -320, -320, -96, -16], [8, 40, 40, -120, 40, 8, 8], [-4, 20, 60, 64, 36, 12, 0], [-2, -6, -10, -10, -2, -12, -6, -6, -2], [1, 1, 2, 1, 0, -1, -1, 0, 1, 1]]
  | 12 => [[4], [-2, -2], [1, -1, 1]]
  | 13 => [[16], [-8, -8], [4, -12, 4], [-2, 4, 4, -2], [1, -1, 1, -1, 1]]
  | 14 => [[64], [-32, -32], [16, -80, 16], [-8, 32, 32, -8], [4, -12, 24, -12, 4], [-2, 4, -6, -6, 4, -2], [1, -1, 1, -1, 1, -1, 1]]
  | 16 => [[-128], [64, 64], [192, -32], [-96, -80, 0], [-72, 40, 0], [4, 0, 36, 20, 0, 0], [-2, -2, 0, 4, -10, 0, -2], [1, -1, 1, -2, 0, 0, 1, 1]]
  | 18 => [[16], [], [-16, 0], [], [1, 0, 2, 0, 1]]
  | 19 => [[64], [], [-96, 0], [8, 0, 0, 8], [36, 0, 0], [-6, 0, 0, -6, 0], [1, 0, 0, -1, 0, 0, 1]]
  | _ => []

private theorem expanded_eq (z : ℂ) (p : ℕ × ℕ) (hp : p ∈ rowWeights .four) :
    expandedReal (‖z‖ ^ 2) z.re (expandedCoeffs p.1) =
      ‖NineTrace.evalAux (auxiliary p.1) z‖ ^ 2 := by
  simp only [rowWeights, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    rw [← sqEval_eq]
    norm_num [expandedReal, evalCoeffs, realOps, sqEval, horner, hornerStep,
      expandedCoeffs, auxiliaryCoeffs, List.foldl_cons, List.foldl_nil]
    ring

private theorem unit0 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -281200098803712⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit1 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281200098803712, -280925220896768⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit2 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -280925220896768⟩ 94935880144970055680 :=
  splitCell unit0 unit1

private theorem unit3 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-280925220896768, -280650342989824⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit4 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-280650342989824, -280375465082880⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit5 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-280925220896768, -280375465082880⟩ 94935880144970055680 :=
  splitCell unit3 unit4

private theorem unit6 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -280375465082880⟩ 94935880144970055680 :=
  splitCell unit2 unit5

private theorem unit7 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -279825709268992⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit8 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-279825709268992, -279275953455104⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit9 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -279275953455104⟩ 94935880144970055680 :=
  splitCell unit7 unit8

private theorem unit10 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -279275953455104⟩ 94935880144970055680 :=
  splitCell unit6 unit9

private theorem unit11 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-279275953455104, -278176441827328⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit12 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-278176441827328, -277076930199552⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit13 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-279275953455104, -277076930199552⟩ 94935880144970055680 :=
  splitCell unit11 unit12

private theorem unit14 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -277076930199552⟩ 94935880144970055680 :=
  splitCell unit10 unit13

private theorem unit15 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -275977418571776⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit16 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-275977418571776, -275427662757888⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit17 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-275427662757888, -274877906944000⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit18 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-275977418571776, -274877906944000⟩ 94935880144970055680 :=
  splitCell unit16 unit17

private theorem unit19 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -274877906944000⟩ 94935880144970055680 :=
  splitCell unit15 unit18

private theorem unit20 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-274877906944000, -272678883688448⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit21 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -272678883688448⟩ 94935880144970055680 :=
  splitCell unit19 unit20

private theorem unit22 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -272678883688448⟩ 94935880144970055680 :=
  splitCell unit14 unit21

private theorem unit23 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-272678883688448, -268280837177344⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit24 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-268280837177344, -266081813921792⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit25 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-266081813921792, -264982302294016⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit26 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-264982302294016, -264432546480128⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit27 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-264432546480128, -263882790666240⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit28 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-264982302294016, -263882790666240⟩ 94935880144970055680 :=
  splitCell unit26 unit27

private theorem unit29 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-266081813921792, -263882790666240⟩ 94935880144970055680 :=
  splitCell unit25 unit28

private theorem unit30 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-268280837177344, -263882790666240⟩ 94935880144970055680 :=
  splitCell unit24 unit29

private theorem unit31 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-272678883688448, -263882790666240⟩ 94935880144970055680 :=
  splitCell unit23 unit30

private theorem unit32 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -263882790666240⟩ 94935880144970055680 :=
  splitCell unit22 unit31

private theorem unit33 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -261683767410688⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit34 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-261683767410688, -259484744155136⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit35 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -259484744155136⟩ 94935880144970055680 :=
  splitCell unit33 unit34

private theorem unit36 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -258385232527360⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit37 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-258385232527360, -257285720899584⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit38 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -257285720899584⟩ 94935880144970055680 :=
  splitCell unit36 unit37

private theorem unit39 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-257285720899584, -256186209271808⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit40 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-256186209271808, -255086697644032⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit41 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-257285720899584, -255086697644032⟩ 94935880144970055680 :=
  splitCell unit39 unit40

private theorem unit42 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -255086697644032⟩ 94935880144970055680 :=
  splitCell unit38 unit41

private theorem unit43 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -255086697644032⟩ 94935880144970055680 :=
  splitCell unit35 unit42

private theorem unit44 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -253987186016256⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit45 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-253987186016256, -252887674388480⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit46 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -252887674388480⟩ 94935880144970055680 :=
  splitCell unit44 unit45

private theorem unit47 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-252887674388480, -250688651132928⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit48 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -250688651132928⟩ 94935880144970055680 :=
  splitCell unit46 unit47

private theorem unit49 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-250688651132928, -248489627877376⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit50 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-248489627877376, -246290604621824⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit51 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-250688651132928, -246290604621824⟩ 94935880144970055680 :=
  splitCell unit49 unit50

private theorem unit52 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -246290604621824⟩ 94935880144970055680 :=
  splitCell unit48 unit51

private theorem unit53 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -246290604621824⟩ 94935880144970055680 :=
  splitCell unit43 unit52

private theorem unit54 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -246290604621824⟩ 94935880144970055680 :=
  splitCell unit32 unit53

private theorem unit55 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -245191092994048⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit56 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-245191092994048, -244091581366272⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit57 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -244091581366272⟩ 94935880144970055680 :=
  splitCell unit55 unit56

private theorem unit58 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -243816703459328⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit59 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243747983982592⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit60 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-243747983982592, -243679264505856⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit61 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243679264505856⟩ 94935880144970055680 :=
  splitCell unit59 unit60

private theorem unit62 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-243679264505856, -243541825552384⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit63 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243541825552384⟩ 94935880144970055680 :=
  splitCell unit61 unit62

private theorem unit64 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -243541825552384⟩ 94935880144970055680 :=
  splitCell unit58 unit63

private theorem unit65 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-243541825552384, -242992069738496⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit66 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -242992069738496⟩ 94935880144970055680 :=
  splitCell unit64 unit65

private theorem unit67 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-242992069738496, -241892558110720⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit68 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -241892558110720⟩ 94935880144970055680 :=
  splitCell unit66 unit67

private theorem unit69 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -241892558110720⟩ 94935880144970055680 :=
  splitCell unit57 unit68

private theorem unit70 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-241892558110720, -239693534855168⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit71 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-239693534855168, -237494511599616⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit72 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-241892558110720, -237494511599616⟩ 94935880144970055680 :=
  splitCell unit70 unit71

private theorem unit73 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -237494511599616⟩ 94935880144970055680 :=
  splitCell unit69 unit72

private theorem unit74 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -235295488344064⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit75 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-235295488344064, -233096465088512⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit76 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -233096465088512⟩ 94935880144970055680 :=
  splitCell unit74 unit75

private theorem unit77 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-233096465088512, -230897441832960⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit78 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-230897441832960, -228698418577408⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit79 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-233096465088512, -228698418577408⟩ 94935880144970055680 :=
  splitCell unit77 unit78

private theorem unit80 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -228698418577408⟩ 94935880144970055680 :=
  splitCell unit76 unit79

private theorem unit81 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -228698418577408⟩ 94935880144970055680 :=
  splitCell unit73 unit80

private theorem unit82 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -224300372066304⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit83 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-224300372066304, -219902325555200⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit84 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -219902325555200⟩ 94935880144970055680 :=
  splitCell unit82 unit83

private theorem unit85 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-219902325555200, -215504279044096⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit86 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-215504279044096, -211106232532992⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit87 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-219902325555200, -211106232532992⟩ 94935880144970055680 :=
  splitCell unit85 unit86

private theorem unit88 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -211106232532992⟩ 94935880144970055680 :=
  splitCell unit84 unit87

private theorem unit89 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -211106232532992⟩ 94935880144970055680 :=
  splitCell unit81 unit88

private theorem unit90 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -211106232532992⟩ 94935880144970055680 :=
  splitCell unit54 unit89

private theorem unit91 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -202310139510784⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit92 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -200111116255232⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit93 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-200111116255232, -199011604627456⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit94 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-199011604627456, -197912092999680⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit95 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-200111116255232, -197912092999680⟩ 94935880144970055680 :=
  splitCell unit93 unit94

private theorem unit96 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -197912092999680⟩ 94935880144970055680 :=
  splitCell unit92 unit95

private theorem unit97 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-197912092999680, -193514046488576⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit98 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -193514046488576⟩ 94935880144970055680 :=
  splitCell unit96 unit97

private theorem unit99 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -193514046488576⟩ 94935880144970055680 :=
  splitCell unit91 unit98

private theorem unit100 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-193514046488576, -184717953466368⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit101 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-184717953466368, -180319906955264⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit102 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-180319906955264, -175921860444160⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit103 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-184717953466368, -175921860444160⟩ 94935880144970055680 :=
  splitCell unit101 unit102

private theorem unit104 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-193514046488576, -175921860444160⟩ 94935880144970055680 :=
  splitCell unit100 unit103

private theorem unit105 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -175921860444160⟩ 94935880144970055680 :=
  splitCell unit99 unit104

private theorem unit106 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -173722837188608⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit107 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-173722837188608, -171523813933056⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit108 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -171523813933056⟩ 94935880144970055680 :=
  splitCell unit106 unit107

private theorem unit109 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-171523813933056, -167125767421952⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit110 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -167125767421952⟩ 94935880144970055680 :=
  splitCell unit108 unit109

private theorem unit111 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-167125767421952, -158329674399744⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit112 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -158329674399744⟩ 94935880144970055680 :=
  splitCell unit110 unit111

private theorem unit113 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-158329674399744, -140737488355328⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit114 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -140737488355328⟩ 94935880144970055680 :=
  splitCell unit112 unit113

private theorem unit115 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -140737488355328⟩ 94935880144970055680 :=
  splitCell unit105 unit114

private theorem unit116 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -140737488355328⟩ 94935880144970055680 :=
  splitCell unit90 unit115

private theorem unit117 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -123145302310912⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit118 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-123145302310912, -105553116266496⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit119 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -105553116266496⟩ 94935880144970055680 :=
  splitCell unit117 unit118

private theorem unit120 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-105553116266496, -87960930222080⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit121 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-87960930222080, -79164837199872⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit122 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-79164837199872, -70368744177664⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit123 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-87960930222080, -70368744177664⟩ 94935880144970055680 :=
  splitCell unit121 unit122

private theorem unit124 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-105553116266496, -70368744177664⟩ 94935880144970055680 :=
  splitCell unit120 unit123

private theorem unit125 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -70368744177664⟩ 94935880144970055680 :=
  splitCell unit119 unit124

private theorem unit126 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, -52776558133248⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit127 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-52776558133248, -35184372088832⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit128 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, -35184372088832⟩ 94935880144970055680 :=
  splitCell unit126 unit127

private theorem unit129 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -30786325577728⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit130 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-30786325577728, -26388279066624⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit131 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -26388279066624⟩ 94935880144970055680 :=
  splitCell unit129 unit130

private theorem unit132 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-26388279066624, -17592186044416⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit133 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -17592186044416⟩ 94935880144970055680 :=
  splitCell unit131 unit132

private theorem unit134 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-17592186044416, -8796093022208⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit135 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-8796093022208, 0⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit136 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-17592186044416, 0⟩ 94935880144970055680 :=
  splitCell unit134 unit135

private theorem unit137 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, 0⟩ 94935880144970055680 :=
  splitCell unit133 unit136

private theorem unit138 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, 0⟩ 94935880144970055680 :=
  splitCell unit128 unit137

private theorem unit139 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, 0⟩ 94935880144970055680 :=
  splitCell unit125 unit138

private theorem unit140 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, 0⟩ 94935880144970055680 :=
  splitCell unit116 unit139

private theorem unit141 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨0, 8796093022208⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit142 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨8796093022208, 17592186044416⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit143 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨0, 17592186044416⟩ 94935880144970055680 :=
  splitCell unit141 unit142

private theorem unit144 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨17592186044416, 35184372088832⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit145 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨0, 35184372088832⟩ 94935880144970055680 :=
  splitCell unit143 unit144

private theorem unit146 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 43980465111040⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit147 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨43980465111040, 48378511622144⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit148 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨48378511622144, 52776558133248⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit149 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨43980465111040, 52776558133248⟩ 94935880144970055680 :=
  splitCell unit147 unit148

private theorem unit150 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 52776558133248⟩ 94935880144970055680 :=
  splitCell unit146 unit149

private theorem unit151 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨52776558133248, 61572651155456⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit152 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨61572651155456, 65970697666560⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit153 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨65970697666560, 70368744177664⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit154 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨61572651155456, 70368744177664⟩ 94935880144970055680 :=
  splitCell unit152 unit153

private theorem unit155 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨52776558133248, 70368744177664⟩ 94935880144970055680 :=
  splitCell unit151 unit154

private theorem unit156 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 70368744177664⟩ 94935880144970055680 :=
  splitCell unit150 unit155

private theorem unit157 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨0, 70368744177664⟩ 94935880144970055680 :=
  splitCell unit145 unit156

private theorem unit158 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 87960930222080⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit159 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨87960930222080, 105553116266496⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit160 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 105553116266496⟩ 94935880144970055680 :=
  splitCell unit158 unit159

private theorem unit161 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨105553116266496, 123145302310912⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit162 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨123145302310912, 140737488355328⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit163 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨105553116266496, 140737488355328⟩ 94935880144970055680 :=
  splitCell unit161 unit162

private theorem unit164 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 140737488355328⟩ 94935880144970055680 :=
  splitCell unit160 unit163

private theorem unit165 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨0, 140737488355328⟩ 94935880144970055680 :=
  splitCell unit157 unit164

private theorem unit166 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 158329674399744⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit167 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨158329674399744, 175921860444160⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit168 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 175921860444160⟩ 94935880144970055680 :=
  splitCell unit166 unit167

private theorem unit169 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 184717953466368⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit170 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 186916976721920⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit171 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨186916976721920, 188016488349696⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit172 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨188016488349696, 189115999977472⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit173 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨186916976721920, 189115999977472⟩ 94935880144970055680 :=
  splitCell unit171 unit172

private theorem unit174 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 189115999977472⟩ 94935880144970055680 :=
  splitCell unit170 unit173

private theorem unit175 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨189115999977472, 193514046488576⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit176 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 193514046488576⟩ 94935880144970055680 :=
  splitCell unit174 unit175

private theorem unit177 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 193514046488576⟩ 94935880144970055680 :=
  splitCell unit169 unit176

private theorem unit178 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 197912092999680⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit179 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨197912092999680, 202310139510784⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit180 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 202310139510784⟩ 94935880144970055680 :=
  splitCell unit178 unit179

private theorem unit181 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨202310139510784, 211106232532992⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit182 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 211106232532992⟩ 94935880144970055680 :=
  splitCell unit180 unit181

private theorem unit183 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 211106232532992⟩ 94935880144970055680 :=
  splitCell unit177 unit182

private theorem unit184 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 211106232532992⟩ 94935880144970055680 :=
  splitCell unit168 unit183

private theorem unit185 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 215504279044096⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit186 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨215504279044096, 219902325555200⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit187 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 219902325555200⟩ 94935880144970055680 :=
  splitCell unit185 unit186

private theorem unit188 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨219902325555200, 224300372066304⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit189 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨224300372066304, 226499395321856⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit190 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨226499395321856, 227598906949632⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit191 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨227598906949632, 228698418577408⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit192 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨226499395321856, 228698418577408⟩ 94935880144970055680 :=
  splitCell unit190 unit191

private theorem unit193 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨224300372066304, 228698418577408⟩ 94935880144970055680 :=
  splitCell unit189 unit192

private theorem unit194 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨219902325555200, 228698418577408⟩ 94935880144970055680 :=
  splitCell unit188 unit193

private theorem unit195 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 228698418577408⟩ 94935880144970055680 :=
  splitCell unit187 unit194

private theorem unit196 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 233096465088512⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit197 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨233096465088512, 235295488344064⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit198 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨235295488344064, 237494511599616⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit199 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨233096465088512, 237494511599616⟩ 94935880144970055680 :=
  splitCell unit197 unit198

private theorem unit200 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 237494511599616⟩ 94935880144970055680 :=
  splitCell unit196 unit199

private theorem unit201 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 239693534855168⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit202 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨239693534855168, 240793046482944⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit203 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨240793046482944, 241342802296832⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit204 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨241342802296832, 241892558110720⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit205 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨240793046482944, 241892558110720⟩ 94935880144970055680 :=
  splitCell unit203 unit204

private theorem unit206 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨239693534855168, 241892558110720⟩ 94935880144970055680 :=
  splitCell unit202 unit205

private theorem unit207 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 241892558110720⟩ 94935880144970055680 :=
  splitCell unit201 unit206

private theorem unit208 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242167436017664⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit209 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨242167436017664, 242442313924608⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit210 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242442313924608⟩ 94935880144970055680 :=
  splitCell unit208 unit209

private theorem unit211 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨242442313924608, 242717191831552⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit212 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨242717191831552, 242992069738496⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit213 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨242442313924608, 242992069738496⟩ 94935880144970055680 :=
  splitCell unit211 unit212

private theorem unit214 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242992069738496⟩ 94935880144970055680 :=
  splitCell unit210 unit213

private theorem unit215 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243266947645440⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit216 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨243266947645440, 243541825552384⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit217 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243541825552384⟩ 94935880144970055680 :=
  splitCell unit215 unit216

private theorem unit218 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 243816703459328⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit219 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨243816703459328, 243954142412800⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit220 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨243954142412800, 244091581366272⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit221 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨243816703459328, 244091581366272⟩ 94935880144970055680 :=
  splitCell unit219 unit220

private theorem unit222 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 244091581366272⟩ 94935880144970055680 :=
  splitCell unit218 unit221

private theorem unit223 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 244091581366272⟩ 94935880144970055680 :=
  splitCell unit217 unit222

private theorem unit224 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 244091581366272⟩ 94935880144970055680 :=
  splitCell unit214 unit223

private theorem unit225 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244229020319744⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit226 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244229020319744, 244366459273216⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit227 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244366459273216⟩ 94935880144970055680 :=
  splitCell unit225 unit226

private theorem unit228 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244366459273216, 244503898226688⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit229 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244503898226688, 244641337180160⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit230 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244366459273216, 244641337180160⟩ 94935880144970055680 :=
  splitCell unit228 unit229

private theorem unit231 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244641337180160⟩ 94935880144970055680 :=
  splitCell unit227 unit230

private theorem unit232 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 244778776133632⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit233 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244778776133632, 244916215087104⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit234 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 244916215087104⟩ 94935880144970055680 :=
  splitCell unit232 unit233

private theorem unit235 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244916215087104, 245191092994048⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit236 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 245191092994048⟩ 94935880144970055680 :=
  splitCell unit234 unit235

private theorem unit237 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 245191092994048⟩ 94935880144970055680 :=
  splitCell unit231 unit236

private theorem unit238 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 245465970900992⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit239 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨245465970900992, 245740848807936⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit240 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 245740848807936⟩ 94935880144970055680 :=
  splitCell unit238 unit239

private theorem unit241 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨245740848807936, 246015726714880⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit242 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246015726714880, 246290604621824⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit243 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨245740848807936, 246290604621824⟩ 94935880144970055680 :=
  splitCell unit241 unit242

private theorem unit244 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 246290604621824⟩ 94935880144970055680 :=
  splitCell unit240 unit243

private theorem unit245 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 246290604621824⟩ 94935880144970055680 :=
  splitCell unit237 unit244

private theorem unit246 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 246290604621824⟩ 94935880144970055680 :=
  splitCell unit224 unit245

private theorem unit247 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 246290604621824⟩ 94935880144970055680 :=
  splitCell unit207 unit246

private theorem unit248 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 246290604621824⟩ 94935880144970055680 :=
  splitCell unit200 unit247

private theorem unit249 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 246290604621824⟩ 94935880144970055680 :=
  splitCell unit195 unit248

private theorem unit250 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 246840360435712⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit251 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246840360435712, 247390116249600⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit252 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 247390116249600⟩ 94935880144970055680 :=
  splitCell unit250 unit251

private theorem unit253 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨247390116249600, 247939872063488⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit254 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨247939872063488, 248489627877376⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit255 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨247390116249600, 248489627877376⟩ 94935880144970055680 :=
  splitCell unit253 unit254

private theorem unit256 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 248489627877376⟩ 94935880144970055680 :=
  splitCell unit252 unit255

private theorem unit257 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 249039383691264⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit258 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨249039383691264, 249589139505152⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit259 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 249589139505152⟩ 94935880144970055680 :=
  splitCell unit257 unit258

private theorem unit260 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨249589139505152, 250138895319040⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit261 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨250138895319040, 250688651132928⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit262 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨249589139505152, 250688651132928⟩ 94935880144970055680 :=
  splitCell unit260 unit261

private theorem unit263 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 250688651132928⟩ 94935880144970055680 :=
  splitCell unit259 unit262

private theorem unit264 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 250688651132928⟩ 94935880144970055680 :=
  splitCell unit256 unit263

private theorem unit265 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 251238406946816⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit266 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨251238406946816, 251513284853760⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit267 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨251513284853760, 251788162760704⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit268 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨251238406946816, 251788162760704⟩ 94935880144970055680 :=
  splitCell unit266 unit267

private theorem unit269 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 251788162760704⟩ 94935880144970055680 :=
  splitCell unit265 unit268

private theorem unit270 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252063040667648⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit271 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252063040667648, 252337918574592⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit272 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252337918574592⟩ 94935880144970055680 :=
  splitCell unit270 unit271

private theorem unit273 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252337918574592, 252612796481536⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit274 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252612796481536, 252887674388480⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit275 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252337918574592, 252887674388480⟩ 94935880144970055680 :=
  splitCell unit273 unit274

private theorem unit276 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252887674388480⟩ 94935880144970055680 :=
  splitCell unit272 unit275

private theorem unit277 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 252887674388480⟩ 94935880144970055680 :=
  splitCell unit269 unit276

private theorem unit278 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253025113341952⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit279 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253025113341952, 253162552295424⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit280 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253162552295424⟩ 94935880144970055680 :=
  splitCell unit278 unit279

private theorem unit281 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253162552295424, 253299991248896⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit282 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253299991248896, 253437430202368⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit283 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253162552295424, 253437430202368⟩ 94935880144970055680 :=
  splitCell unit281 unit282

private theorem unit284 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253437430202368⟩ 94935880144970055680 :=
  splitCell unit280 unit283

private theorem unit285 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253574869155840⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit286 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253574869155840, 253712308109312⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit287 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253712308109312⟩ 94935880144970055680 :=
  splitCell unit285 unit286

private theorem unit288 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253712308109312, 253849747062784⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit289 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253849747062784, 253987186016256⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit290 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253712308109312, 253987186016256⟩ 94935880144970055680 :=
  splitCell unit288 unit289

private theorem unit291 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253987186016256⟩ 94935880144970055680 :=
  splitCell unit287 unit290

private theorem unit292 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253987186016256⟩ 94935880144970055680 :=
  splitCell unit284 unit291

private theorem unit293 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254124624969728⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit294 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨254124624969728, 254262063923200⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit295 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254262063923200⟩ 94935880144970055680 :=
  splitCell unit293 unit294

private theorem unit296 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨254262063923200, 254536941830144⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit297 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254536941830144⟩ 94935880144970055680 :=
  splitCell unit295 unit296

private theorem unit298 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨254536941830144, 254811819737088⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit299 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨254811819737088, 255086697644032⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit300 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨254536941830144, 255086697644032⟩ 94935880144970055680 :=
  splitCell unit298 unit299

private theorem unit301 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 255086697644032⟩ 94935880144970055680 :=
  splitCell unit297 unit300

private theorem unit302 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 255086697644032⟩ 94935880144970055680 :=
  splitCell unit292 unit301

private theorem unit303 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 255086697644032⟩ 94935880144970055680 :=
  splitCell unit277 unit302

private theorem unit304 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 255086697644032⟩ 94935880144970055680 :=
  splitCell unit264 unit303

private theorem unit305 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 255636453457920⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit306 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨255636453457920, 256186209271808⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit307 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 256186209271808⟩ 94935880144970055680 :=
  splitCell unit305 unit306

private theorem unit308 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨256186209271808, 256735965085696⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit309 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨256735965085696, 257010842992640⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit310 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨257010842992640, 257148281946112⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit311 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨257148281946112, 257285720899584⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit312 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨257010842992640, 257285720899584⟩ 94935880144970055680 :=
  splitCell unit310 unit311

private theorem unit313 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨256735965085696, 257285720899584⟩ 94935880144970055680 :=
  splitCell unit309 unit312

private theorem unit314 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨256186209271808, 257285720899584⟩ 94935880144970055680 :=
  splitCell unit308 unit313

private theorem unit315 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 257285720899584⟩ 94935880144970055680 :=
  splitCell unit307 unit314

private theorem unit316 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 258385232527360⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit317 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨258385232527360, 259484744155136⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit318 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 259484744155136⟩ 94935880144970055680 :=
  splitCell unit316 unit317

private theorem unit319 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 259484744155136⟩ 94935880144970055680 :=
  splitCell unit315 unit318

private theorem unit320 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨259484744155136, 261683767410688⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit321 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨261683767410688, 263882790666240⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit322 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨259484744155136, 263882790666240⟩ 94935880144970055680 :=
  splitCell unit320 unit321

private theorem unit323 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 263882790666240⟩ 94935880144970055680 :=
  splitCell unit319 unit322

private theorem unit324 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 263882790666240⟩ 94935880144970055680 :=
  splitCell unit304 unit323

private theorem unit325 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 268280837177344⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit326 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨268280837177344, 272678883688448⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit327 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 272678883688448⟩ 94935880144970055680 :=
  splitCell unit325 unit326

private theorem unit328 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨272678883688448, 277076930199552⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit329 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨277076930199552, 281474976710656⟩ 94935880144970055680 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit330 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨272678883688448, 281474976710656⟩ 94935880144970055680 :=
  splitCell unit328 unit329

private theorem unit331 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 281474976710656⟩ 94935880144970055680 :=
  splitCell unit327 unit330

private theorem unit332 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 281474976710656⟩ 94935880144970055680 :=
  splitCell unit324 unit331

private theorem unit333 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 281474976710656⟩ 94935880144970055680 :=
  splitCell unit249 unit332

private theorem unit334 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 281474976710656⟩ 94935880144970055680 :=
  splitCell unit184 unit333

private theorem unit335 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨0, 281474976710656⟩ 94935880144970055680 :=
  splitCell unit165 unit334

private theorem unit336 : CellCap .four ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, 281474976710656⟩ 94935880144970055680 :=
  splitCell unit140 unit335

private theorem outer0 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, -290373024507228⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer1 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-290373024507228, -285763928880129⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer2 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, -285763928880129⟩ 114661646512852828160 :=
  splitCell outer0 outer1

private theorem outer3 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-285763928880129, -276545737625931⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer4 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, -276545737625931⟩ 114661646512852828160 :=
  splitCell outer2 outer3

private theorem outer5 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-276545737625931, -267327546371734⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer6 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-267327546371734, -262718450744635⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer7 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-262718450744635, -258109355117536⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer8 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-267327546371734, -258109355117536⟩ 114661646512852828160 :=
  splitCell outer6 outer7

private theorem outer9 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-276545737625931, -258109355117536⟩ 114661646512852828160 :=
  splitCell outer5 outer8

private theorem outer10 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, -258109355117536⟩ 114661646512852828160 :=
  splitCell outer4 outer9

private theorem outer11 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-258109355117536, -253500259490438⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer12 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-253500259490438, -248891163863339⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer13 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-258109355117536, -248891163863339⟩ 114661646512852828160 :=
  splitCell outer11 outer12

private theorem outer14 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-248891163863339, -244282068236240⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer15 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-244282068236240, -241977520422691⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer16 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-241977520422691, -239672972609141⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer17 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-244282068236240, -239672972609141⟩ 114661646512852828160 :=
  splitCell outer15 outer16

private theorem outer18 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-248891163863339, -239672972609141⟩ 114661646512852828160 :=
  splitCell outer14 outer17

private theorem outer19 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-258109355117536, -239672972609141⟩ 114661646512852828160 :=
  splitCell outer13 outer18

private theorem outer20 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-239672972609141, -237368424795592⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer21 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-237368424795592, -236216150888817⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer22 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-236216150888817, -235063876982042⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer23 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-237368424795592, -235063876982042⟩ 114661646512852828160 :=
  splitCell outer21 outer22

private theorem outer24 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-239672972609141, -235063876982042⟩ 114661646512852828160 :=
  splitCell outer20 outer23

private theorem outer25 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-235063876982042, -233911603075268⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer26 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-233911603075268, -232759329168493⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer27 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-235063876982042, -232759329168493⟩ 114661646512852828160 :=
  splitCell outer25 outer26

private theorem outer28 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-232759329168493, -231607055261718⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer29 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-231607055261718, -230454781354943⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer30 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-232759329168493, -230454781354943⟩ 114661646512852828160 :=
  splitCell outer28 outer29

private theorem outer31 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-235063876982042, -230454781354943⟩ 114661646512852828160 :=
  splitCell outer27 outer30

private theorem outer32 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-239672972609141, -230454781354943⟩ 114661646512852828160 :=
  splitCell outer24 outer31

private theorem outer33 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-230454781354943, -228150233541394⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer34 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-228150233541394, -225845685727844⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer35 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-230454781354943, -225845685727844⟩ 114661646512852828160 :=
  splitCell outer33 outer34

private theorem outer36 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-225845685727844, -221236590100745⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer37 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-230454781354943, -221236590100745⟩ 114661646512852828160 :=
  splitCell outer35 outer36

private theorem outer38 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-239672972609141, -221236590100745⟩ 114661646512852828160 :=
  splitCell outer32 outer37

private theorem outer39 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-258109355117536, -221236590100745⟩ 114661646512852828160 :=
  splitCell outer19 outer38

private theorem outer40 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, -221236590100745⟩ 114661646512852828160 :=
  splitCell outer10 outer39

private theorem outer41 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-221236590100745, -216627494473647⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer42 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-216627494473647, -212018398846548⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer43 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-221236590100745, -212018398846548⟩ 114661646512852828160 :=
  splitCell outer41 outer42

private theorem outer44 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-212018398846548, -202800207592350⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer45 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-221236590100745, -202800207592350⟩ 114661646512852828160 :=
  splitCell outer43 outer44

private theorem outer46 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-202800207592350, -193582016338152⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer47 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-193582016338152, -184363825083954⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer48 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-202800207592350, -184363825083954⟩ 114661646512852828160 :=
  splitCell outer46 outer47

private theorem outer49 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-221236590100745, -184363825083954⟩ 114661646512852828160 :=
  splitCell outer45 outer48

private theorem outer50 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-184363825083954, -175145633829757⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer51 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-175145633829757, -165927442575559⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer52 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-184363825083954, -165927442575559⟩ 114661646512852828160 :=
  splitCell outer50 outer51

private theorem outer53 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-165927442575559, -156709251321361⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer54 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-156709251321361, -152100155694262⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer55 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-152100155694262, -149795607880713⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer56 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-149795607880713, -147491060067163⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer57 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-152100155694262, -147491060067163⟩ 114661646512852828160 :=
  splitCell outer55 outer56

private theorem outer58 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-156709251321361, -147491060067163⟩ 114661646512852828160 :=
  splitCell outer54 outer57

private theorem outer59 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-165927442575559, -147491060067163⟩ 114661646512852828160 :=
  splitCell outer53 outer58

private theorem outer60 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-184363825083954, -147491060067163⟩ 114661646512852828160 :=
  splitCell outer52 outer59

private theorem outer61 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-221236590100745, -147491060067163⟩ 114661646512852828160 :=
  splitCell outer49 outer60

private theorem outer62 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, -147491060067163⟩ 114661646512852828160 :=
  splitCell outer40 outer61

private theorem outer63 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-147491060067163, -145186512253614⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer64 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-145186512253614, -142881964440065⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer65 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-147491060067163, -142881964440065⟩ 114661646512852828160 :=
  splitCell outer63 outer64

private theorem outer66 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-142881964440065, -138272868812966⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer67 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-147491060067163, -138272868812966⟩ 114661646512852828160 :=
  splitCell outer65 outer66

private theorem outer68 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-138272868812966, -129054677558768⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer69 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-147491060067163, -129054677558768⟩ 114661646512852828160 :=
  splitCell outer67 outer68

private theorem outer70 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-129054677558768, -110618295050373⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer71 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-147491060067163, -110618295050373⟩ 114661646512852828160 :=
  splitCell outer69 outer70

private theorem outer72 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-110618295050373, -92181912541978⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer73 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-92181912541978, -73745530033582⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer74 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-110618295050373, -73745530033582⟩ 114661646512852828160 :=
  splitCell outer72 outer73

private theorem outer75 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-147491060067163, -73745530033582⟩ 114661646512852828160 :=
  splitCell outer71 outer74

private theorem outer76 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-73745530033582, -55309147525187⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer77 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-55309147525187, -46090956270989⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer78 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-46090956270989, -41481860643890⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer79 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-41481860643890, -39177312830341⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer80 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-39177312830341, -36872765016791⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer81 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-41481860643890, -36872765016791⟩ 114661646512852828160 :=
  splitCell outer79 outer80

private theorem outer82 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-46090956270989, -36872765016791⟩ 114661646512852828160 :=
  splitCell outer78 outer81

private theorem outer83 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-55309147525187, -36872765016791⟩ 114661646512852828160 :=
  splitCell outer77 outer82

private theorem outer84 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-73745530033582, -36872765016791⟩ 114661646512852828160 :=
  splitCell outer76 outer83

private theorem outer85 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-36872765016791, -34568217203242⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer86 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-34568217203242, -32263669389693⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer87 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-36872765016791, -32263669389693⟩ 114661646512852828160 :=
  splitCell outer85 outer86

private theorem outer88 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-32263669389693, -27654573762594⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer89 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-36872765016791, -27654573762594⟩ 114661646512852828160 :=
  splitCell outer87 outer88

private theorem outer90 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-27654573762594, -23045478135495⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer91 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-23045478135495, -18436382508396⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer92 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-27654573762594, -18436382508396⟩ 114661646512852828160 :=
  splitCell outer90 outer91

private theorem outer93 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-36872765016791, -18436382508396⟩ 114661646512852828160 :=
  splitCell outer89 outer92

private theorem outer94 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-18436382508396, -9218191254198⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer95 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-9218191254198, 0⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer96 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-18436382508396, 0⟩ 114661646512852828160 :=
  splitCell outer94 outer95

private theorem outer97 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-36872765016791, 0⟩ 114661646512852828160 :=
  splitCell outer93 outer96

private theorem outer98 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-73745530033582, 0⟩ 114661646512852828160 :=
  splitCell outer84 outer97

private theorem outer99 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-147491060067163, 0⟩ 114661646512852828160 :=
  splitCell outer75 outer98

private theorem outer100 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, 0⟩ 114661646512852828160 :=
  splitCell outer62 outer99

private theorem outer101 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨0, 9218191254197⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer102 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨9218191254197, 13827286881296⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer103 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨13827286881296, 16131834694845⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer104 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨16131834694845, 18436382508395⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer105 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨13827286881296, 18436382508395⟩ 114661646512852828160 :=
  splitCell outer103 outer104

private theorem outer106 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨9218191254197, 18436382508395⟩ 114661646512852828160 :=
  splitCell outer102 outer105

private theorem outer107 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨0, 18436382508395⟩ 114661646512852828160 :=
  splitCell outer101 outer106

private theorem outer108 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨18436382508395, 19588656415169⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer109 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨19588656415169, 20740930321944⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer110 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨18436382508395, 20740930321944⟩ 114661646512852828160 :=
  splitCell outer108 outer109

private theorem outer111 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨20740930321944, 21893204228718⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer112 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨21893204228718, 23045478135493⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer113 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨20740930321944, 23045478135493⟩ 114661646512852828160 :=
  splitCell outer111 outer112

private theorem outer114 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨18436382508395, 23045478135493⟩ 114661646512852828160 :=
  splitCell outer110 outer113

private theorem outer115 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨23045478135493, 25350025949042⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer116 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨25350025949042, 26502299855817⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer117 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨26502299855817, 27078436809204⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer118 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨27078436809204, 27654573762592⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer119 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨26502299855817, 27654573762592⟩ 114661646512852828160 :=
  splitCell outer117 outer118

private theorem outer120 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨25350025949042, 27654573762592⟩ 114661646512852828160 :=
  splitCell outer116 outer119

private theorem outer121 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨23045478135493, 27654573762592⟩ 114661646512852828160 :=
  splitCell outer115 outer120

private theorem outer122 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨18436382508395, 27654573762592⟩ 114661646512852828160 :=
  splitCell outer114 outer121

private theorem outer123 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨27654573762592, 28806847669366⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer124 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨28806847669366, 29959121576141⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer125 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨27654573762592, 29959121576141⟩ 114661646512852828160 :=
  splitCell outer123 outer124

private theorem outer126 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨29959121576141, 32263669389691⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer127 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨27654573762592, 32263669389691⟩ 114661646512852828160 :=
  splitCell outer125 outer126

private theorem outer128 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨32263669389691, 33415943296465⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer129 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨33415943296465, 34568217203240⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer130 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨32263669389691, 34568217203240⟩ 114661646512852828160 :=
  splitCell outer128 outer129

private theorem outer131 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨34568217203240, 35720491110015⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer132 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨35720491110015, 36872765016790⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer133 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨34568217203240, 36872765016790⟩ 114661646512852828160 :=
  splitCell outer131 outer132

private theorem outer134 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨32263669389691, 36872765016790⟩ 114661646512852828160 :=
  splitCell outer130 outer133

private theorem outer135 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨27654573762592, 36872765016790⟩ 114661646512852828160 :=
  splitCell outer127 outer134

private theorem outer136 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨18436382508395, 36872765016790⟩ 114661646512852828160 :=
  splitCell outer122 outer135

private theorem outer137 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨0, 36872765016790⟩ 114661646512852828160 :=
  splitCell outer107 outer136

private theorem outer138 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨36872765016790, 38025038923564⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer139 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨38025038923564, 39177312830339⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer140 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨36872765016790, 39177312830339⟩ 114661646512852828160 :=
  splitCell outer138 outer139

private theorem outer141 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨39177312830339, 41481860643888⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer142 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨36872765016790, 41481860643888⟩ 114661646512852828160 :=
  splitCell outer140 outer141

private theorem outer143 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨41481860643888, 43786408457437⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer144 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨43786408457437, 46090956270987⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer145 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨41481860643888, 46090956270987⟩ 114661646512852828160 :=
  splitCell outer143 outer144

private theorem outer146 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨36872765016790, 46090956270987⟩ 114661646512852828160 :=
  splitCell outer142 outer145

private theorem outer147 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨46090956270987, 50700051898086⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer148 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨50700051898086, 55309147525185⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer149 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨46090956270987, 55309147525185⟩ 114661646512852828160 :=
  splitCell outer147 outer148

private theorem outer150 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨36872765016790, 55309147525185⟩ 114661646512852828160 :=
  splitCell outer146 outer149

private theorem outer151 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨55309147525185, 64527338779383⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer152 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨64527338779383, 73745530033581⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer153 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨55309147525185, 73745530033581⟩ 114661646512852828160 :=
  splitCell outer151 outer152

private theorem outer154 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨36872765016790, 73745530033581⟩ 114661646512852828160 :=
  splitCell outer150 outer153

private theorem outer155 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨0, 73745530033581⟩ 114661646512852828160 :=
  splitCell outer137 outer154

private theorem outer156 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨73745530033581, 78354625660679⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer157 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨78354625660679, 80659173474228⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer158 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨80659173474228, 82963721287778⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer159 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨78354625660679, 82963721287778⟩ 114661646512852828160 :=
  splitCell outer157 outer158

private theorem outer160 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨73745530033581, 82963721287778⟩ 114661646512852828160 :=
  splitCell outer156 outer159

private theorem outer161 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨82963721287778, 84115995194552⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer162 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨84115995194552, 85268269101327⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer163 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨82963721287778, 85268269101327⟩ 114661646512852828160 :=
  splitCell outer161 outer162

private theorem outer164 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨85268269101327, 87572816914877⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer165 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨82963721287778, 87572816914877⟩ 114661646512852828160 :=
  splitCell outer163 outer164

private theorem outer166 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨87572816914877, 89877364728426⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer167 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨89877364728426, 92181912541976⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer168 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨87572816914877, 92181912541976⟩ 114661646512852828160 :=
  splitCell outer166 outer167

private theorem outer169 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨82963721287778, 92181912541976⟩ 114661646512852828160 :=
  splitCell outer165 outer168

private theorem outer170 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨73745530033581, 92181912541976⟩ 114661646512852828160 :=
  splitCell outer160 outer169

private theorem outer171 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨92181912541976, 96791008169075⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer172 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨96791008169075, 101400103796174⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer173 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨92181912541976, 101400103796174⟩ 114661646512852828160 :=
  splitCell outer171 outer172

private theorem outer174 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨101400103796174, 110618295050372⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer175 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨92181912541976, 110618295050372⟩ 114661646512852828160 :=
  splitCell outer173 outer174

private theorem outer176 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨73745530033581, 110618295050372⟩ 114661646512852828160 :=
  splitCell outer170 outer175

private theorem outer177 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨110618295050372, 129054677558767⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer178 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨129054677558767, 147491060067163⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer179 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨110618295050372, 147491060067163⟩ 114661646512852828160 :=
  splitCell outer177 outer178

private theorem outer180 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨73745530033581, 147491060067163⟩ 114661646512852828160 :=
  splitCell outer176 outer179

private theorem outer181 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨0, 147491060067163⟩ 114661646512852828160 :=
  splitCell outer155 outer180

private theorem outer182 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨147491060067163, 165927442575558⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer183 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨165927442575558, 175145633829755⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer184 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨175145633829755, 184363825083953⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer185 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨165927442575558, 184363825083953⟩ 114661646512852828160 :=
  splitCell outer183 outer184

private theorem outer186 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨147491060067163, 184363825083953⟩ 114661646512852828160 :=
  splitCell outer182 outer185

private theorem outer187 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨184363825083953, 188972920711051⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer188 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨188972920711051, 193582016338150⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer189 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨184363825083953, 193582016338150⟩ 114661646512852828160 :=
  splitCell outer187 outer188

private theorem outer190 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨193582016338150, 198191111965249⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer191 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨198191111965249, 200495659778798⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer192 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨200495659778798, 202800207592348⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer193 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨198191111965249, 202800207592348⟩ 114661646512852828160 :=
  splitCell outer191 outer192

private theorem outer194 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨193582016338150, 202800207592348⟩ 114661646512852828160 :=
  splitCell outer190 outer193

private theorem outer195 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨184363825083953, 202800207592348⟩ 114661646512852828160 :=
  splitCell outer189 outer194

private theorem outer196 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨202800207592348, 205104755405897⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer197 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨205104755405897, 206257029312672⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer198 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨206257029312672, 207409303219447⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer199 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨205104755405897, 207409303219447⟩ 114661646512852828160 :=
  splitCell outer197 outer198

private theorem outer200 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨202800207592348, 207409303219447⟩ 114661646512852828160 :=
  splitCell outer196 outer199

private theorem outer201 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨207409303219447, 207985440172834⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer202 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨207985440172834, 208561577126221⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer203 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨207409303219447, 208561577126221⟩ 114661646512852828160 :=
  splitCell outer201 outer202

private theorem outer204 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨208561577126221, 209137714079608⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer205 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨209137714079608, 209713851032996⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer206 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨208561577126221, 209713851032996⟩ 114661646512852828160 :=
  splitCell outer204 outer205

private theorem outer207 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨207409303219447, 209713851032996⟩ 114661646512852828160 :=
  splitCell outer203 outer206

private theorem outer208 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨209713851032996, 210289987986383⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer209 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨210289987986383, 210866124939771⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer210 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨209713851032996, 210866124939771⟩ 114661646512852828160 :=
  splitCell outer208 outer209

private theorem outer211 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨210866124939771, 211442261893158⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer212 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨211442261893158, 212018398846546⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer213 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨210866124939771, 212018398846546⟩ 114661646512852828160 :=
  splitCell outer211 outer212

private theorem outer214 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨209713851032996, 212018398846546⟩ 114661646512852828160 :=
  splitCell outer210 outer213

private theorem outer215 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨207409303219447, 212018398846546⟩ 114661646512852828160 :=
  splitCell outer207 outer214

private theorem outer216 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨202800207592348, 212018398846546⟩ 114661646512852828160 :=
  splitCell outer200 outer215

private theorem outer217 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨212018398846546, 212594535799933⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer218 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨212594535799933, 213170672753320⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer219 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨212018398846546, 213170672753320⟩ 114661646512852828160 :=
  splitCell outer217 outer218

private theorem outer220 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨213170672753320, 213746809706707⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer221 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨213746809706707, 214322946660095⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer222 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨213170672753320, 214322946660095⟩ 114661646512852828160 :=
  splitCell outer220 outer221

private theorem outer223 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨212018398846546, 214322946660095⟩ 114661646512852828160 :=
  splitCell outer219 outer222

private theorem outer224 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨214322946660095, 214899083613482⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer225 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨214899083613482, 215475220566870⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer226 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨214322946660095, 215475220566870⟩ 114661646512852828160 :=
  splitCell outer224 outer225

private theorem outer227 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨215475220566870, 216051357520257⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer228 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨216051357520257, 216627494473645⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer229 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨215475220566870, 216627494473645⟩ 114661646512852828160 :=
  splitCell outer227 outer228

private theorem outer230 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨214322946660095, 216627494473645⟩ 114661646512852828160 :=
  splitCell outer226 outer229

private theorem outer231 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨212018398846546, 216627494473645⟩ 114661646512852828160 :=
  splitCell outer223 outer230

private theorem outer232 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨216627494473645, 217779768380419⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer233 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨217779768380419, 218932042287194⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer234 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨216627494473645, 218932042287194⟩ 114661646512852828160 :=
  splitCell outer232 outer233

private theorem outer235 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨218932042287194, 220084316193969⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer236 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨220084316193969, 221236590100744⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer237 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨218932042287194, 221236590100744⟩ 114661646512852828160 :=
  splitCell outer235 outer236

private theorem outer238 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨216627494473645, 221236590100744⟩ 114661646512852828160 :=
  splitCell outer234 outer237

private theorem outer239 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨212018398846546, 221236590100744⟩ 114661646512852828160 :=
  splitCell outer231 outer238

private theorem outer240 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨202800207592348, 221236590100744⟩ 114661646512852828160 :=
  splitCell outer216 outer239

private theorem outer241 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨184363825083953, 221236590100744⟩ 114661646512852828160 :=
  splitCell outer195 outer240

private theorem outer242 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨147491060067163, 221236590100744⟩ 114661646512852828160 :=
  splitCell outer186 outer241

private theorem outer243 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨221236590100744, 222388864007518⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer244 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨222388864007518, 223541137914293⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer245 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨221236590100744, 223541137914293⟩ 114661646512852828160 :=
  splitCell outer243 outer244

private theorem outer246 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨223541137914293, 225845685727842⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer247 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨221236590100744, 225845685727842⟩ 114661646512852828160 :=
  splitCell outer245 outer246

private theorem outer248 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨225845685727842, 230454781354941⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer249 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨221236590100744, 230454781354941⟩ 114661646512852828160 :=
  splitCell outer247 outer248

private theorem outer250 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨230454781354941, 235063876982040⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer251 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨235063876982040, 239672972609139⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer252 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨230454781354941, 239672972609139⟩ 114661646512852828160 :=
  splitCell outer250 outer251

private theorem outer253 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨221236590100744, 239672972609139⟩ 114661646512852828160 :=
  splitCell outer249 outer252

private theorem outer254 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨239672972609139, 244282068236238⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer255 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨244282068236238, 246586616049787⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer256 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨246586616049787, 247738889956562⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer257 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨247738889956562, 248891163863337⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer258 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨246586616049787, 248891163863337⟩ 114661646512852828160 :=
  splitCell outer256 outer257

private theorem outer259 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨244282068236238, 248891163863337⟩ 114661646512852828160 :=
  splitCell outer255 outer258

private theorem outer260 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨239672972609139, 248891163863337⟩ 114661646512852828160 :=
  splitCell outer254 outer259

private theorem outer261 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨248891163863337, 250043437770111⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer262 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨250043437770111, 250619574723498⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer263 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨250619574723498, 251195711676886⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer264 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨250043437770111, 251195711676886⟩ 114661646512852828160 :=
  splitCell outer262 outer263

private theorem outer265 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨248891163863337, 251195711676886⟩ 114661646512852828160 :=
  splitCell outer261 outer264

private theorem outer266 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨251195711676886, 251771848630273⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer267 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨251771848630273, 252347985583661⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer268 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨251195711676886, 252347985583661⟩ 114661646512852828160 :=
  splitCell outer266 outer267

private theorem outer269 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨252347985583661, 252924122537048⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer270 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨252924122537048, 253212191013742⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer271 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨253212191013742, 253500259490436⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer272 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨252924122537048, 253500259490436⟩ 114661646512852828160 :=
  splitCell outer270 outer271

private theorem outer273 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨252347985583661, 253500259490436⟩ 114661646512852828160 :=
  splitCell outer269 outer272

private theorem outer274 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨251195711676886, 253500259490436⟩ 114661646512852828160 :=
  splitCell outer268 outer273

private theorem outer275 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨248891163863337, 253500259490436⟩ 114661646512852828160 :=
  splitCell outer265 outer274

private theorem outer276 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨253500259490436, 253788327967129⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer277 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨253788327967129, 254076396443823⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer278 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨253500259490436, 254076396443823⟩ 114661646512852828160 :=
  splitCell outer276 outer277

private theorem outer279 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254076396443823, 254364464920516⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer280 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254364464920516, 254652533397210⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer281 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254076396443823, 254652533397210⟩ 114661646512852828160 :=
  splitCell outer279 outer280

private theorem outer282 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨253500259490436, 254652533397210⟩ 114661646512852828160 :=
  splitCell outer278 outer281

private theorem outer283 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254652533397210, 254940601873903⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer284 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254940601873903, 255084636112250⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer285 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255084636112250, 255228670350597⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer286 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254940601873903, 255228670350597⟩ 114661646512852828160 :=
  splitCell outer284 outer285

private theorem outer287 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254652533397210, 255228670350597⟩ 114661646512852828160 :=
  splitCell outer283 outer286

private theorem outer288 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255228670350597, 255372704588944⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer289 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255372704588944, 255516738827291⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer290 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255228670350597, 255516738827291⟩ 114661646512852828160 :=
  splitCell outer288 outer289

private theorem outer291 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255516738827291, 255660773065638⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer292 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255660773065638, 255804807303985⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer293 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255516738827291, 255804807303985⟩ 114661646512852828160 :=
  splitCell outer291 outer292

private theorem outer294 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255228670350597, 255804807303985⟩ 114661646512852828160 :=
  splitCell outer290 outer293

private theorem outer295 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨254652533397210, 255804807303985⟩ 114661646512852828160 :=
  splitCell outer287 outer294

private theorem outer296 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨253500259490436, 255804807303985⟩ 114661646512852828160 :=
  splitCell outer282 outer295

private theorem outer297 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255804807303985, 255948841542331⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer298 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255948841542331, 256092875780678⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer299 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255804807303985, 256092875780678⟩ 114661646512852828160 :=
  splitCell outer297 outer298

private theorem outer300 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256092875780678, 256164892899851⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer301 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256164892899851, 256236910019025⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer302 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256092875780678, 256236910019025⟩ 114661646512852828160 :=
  splitCell outer300 outer301

private theorem outer303 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256236910019025, 256308927138198⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer304 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256308927138198, 256380944257372⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer305 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256236910019025, 256380944257372⟩ 114661646512852828160 :=
  splitCell outer303 outer304

private theorem outer306 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256092875780678, 256380944257372⟩ 114661646512852828160 :=
  splitCell outer302 outer305

private theorem outer307 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255804807303985, 256380944257372⟩ 114661646512852828160 :=
  splitCell outer299 outer306

private theorem outer308 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256380944257372, 256452961376545⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer309 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256452961376545, 256524978495719⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer310 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256380944257372, 256524978495719⟩ 114661646512852828160 :=
  splitCell outer308 outer309

private theorem outer311 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256524978495719, 256596995614892⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer312 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256596995614892, 256669012734066⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer313 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256524978495719, 256669012734066⟩ 114661646512852828160 :=
  splitCell outer311 outer312

private theorem outer314 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256380944257372, 256669012734066⟩ 114661646512852828160 :=
  splitCell outer310 outer313

private theorem outer315 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256669012734066, 256741029853239⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer316 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256741029853239, 256813046972413⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer317 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256669012734066, 256813046972413⟩ 114661646512852828160 :=
  splitCell outer315 outer316

private theorem outer318 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256813046972413, 256885064091586⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer319 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256885064091586, 256957081210760⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer320 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256813046972413, 256957081210760⟩ 114661646512852828160 :=
  splitCell outer318 outer319

private theorem outer321 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256669012734066, 256957081210760⟩ 114661646512852828160 :=
  splitCell outer317 outer320

private theorem outer322 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256380944257372, 256957081210760⟩ 114661646512852828160 :=
  splitCell outer314 outer321

private theorem outer323 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255804807303985, 256957081210760⟩ 114661646512852828160 :=
  splitCell outer307 outer322

private theorem outer324 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256957081210760, 257029098329933⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer325 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257029098329933, 257101115449106⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer326 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256957081210760, 257101115449106⟩ 114661646512852828160 :=
  splitCell outer324 outer325

private theorem outer327 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257101115449106, 257173132568279⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer328 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257173132568279, 257245149687453⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer329 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257101115449106, 257245149687453⟩ 114661646512852828160 :=
  splitCell outer327 outer328

private theorem outer330 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256957081210760, 257245149687453⟩ 114661646512852828160 :=
  splitCell outer326 outer329

private theorem outer331 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257245149687453, 257317166806626⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer332 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257317166806626, 257389183925800⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer333 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257245149687453, 257389183925800⟩ 114661646512852828160 :=
  splitCell outer331 outer332

private theorem outer334 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257389183925800, 257461201044973⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer335 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257461201044973, 257533218164147⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer336 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257389183925800, 257533218164147⟩ 114661646512852828160 :=
  splitCell outer334 outer335

private theorem outer337 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257245149687453, 257533218164147⟩ 114661646512852828160 :=
  splitCell outer333 outer336

private theorem outer338 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256957081210760, 257533218164147⟩ 114661646512852828160 :=
  splitCell outer330 outer337

private theorem outer339 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257533218164147, 257605235283320⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer340 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257605235283320, 257677252402494⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer341 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257533218164147, 257677252402494⟩ 114661646512852828160 :=
  splitCell outer339 outer340

private theorem outer342 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257677252402494, 257749269521667⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer343 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257749269521667, 257821286640841⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer344 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257677252402494, 257821286640841⟩ 114661646512852828160 :=
  splitCell outer342 outer343

private theorem outer345 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257533218164147, 257821286640841⟩ 114661646512852828160 :=
  splitCell outer341 outer344

private theorem outer346 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257821286640841, 257893303760014⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer347 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257893303760014, 257965320879188⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer348 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257821286640841, 257965320879188⟩ 114661646512852828160 :=
  splitCell outer346 outer347

private theorem outer349 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257965320879188, 258037337998361⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer350 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258037337998361, 258109355117535⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer351 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257965320879188, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer349 outer350

private theorem outer352 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257821286640841, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer348 outer351

private theorem outer353 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨257533218164147, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer345 outer352

private theorem outer354 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨256957081210760, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer338 outer353

private theorem outer355 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨255804807303985, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer323 outer354

private theorem outer356 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨253500259490436, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer296 outer355

private theorem outer357 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨248891163863337, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer275 outer356

private theorem outer358 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨239672972609139, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer260 outer357

private theorem outer359 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨221236590100744, 258109355117535⟩ 114661646512852828160 :=
  splitCell outer253 outer358

private theorem outer360 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 258181372236708⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer361 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258181372236708, 258253389355881⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer362 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 258253389355881⟩ 114661646512852828160 :=
  splitCell outer360 outer361

private theorem outer363 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258253389355881, 258325406475054⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer364 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258325406475054, 258397423594228⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer365 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258253389355881, 258397423594228⟩ 114661646512852828160 :=
  splitCell outer363 outer364

private theorem outer366 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 258397423594228⟩ 114661646512852828160 :=
  splitCell outer362 outer365

private theorem outer367 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258397423594228, 258541457832575⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer368 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258541457832575, 258685492070922⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer369 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258397423594228, 258685492070922⟩ 114661646512852828160 :=
  splitCell outer367 outer368

private theorem outer370 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 258685492070922⟩ 114661646512852828160 :=
  splitCell outer366 outer369

private theorem outer371 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258685492070922, 258829526309268⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer372 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258829526309268, 258973560547615⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer373 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258685492070922, 258973560547615⟩ 114661646512852828160 :=
  splitCell outer371 outer372

private theorem outer374 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258973560547615, 259117594785962⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer375 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259117594785962, 259261629024309⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer376 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258973560547615, 259261629024309⟩ 114661646512852828160 :=
  splitCell outer374 outer375

private theorem outer377 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258685492070922, 259261629024309⟩ 114661646512852828160 :=
  splitCell outer373 outer376

private theorem outer378 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 259261629024309⟩ 114661646512852828160 :=
  splitCell outer370 outer377

private theorem outer379 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259261629024309, 259405663262655⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer380 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259405663262655, 259549697501002⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer381 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259261629024309, 259549697501002⟩ 114661646512852828160 :=
  splitCell outer379 outer380

private theorem outer382 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259549697501002, 259693731739349⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer383 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259693731739349, 259837765977696⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer384 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259549697501002, 259837765977696⟩ 114661646512852828160 :=
  splitCell outer382 outer383

private theorem outer385 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259261629024309, 259837765977696⟩ 114661646512852828160 :=
  splitCell outer381 outer384

private theorem outer386 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259837765977696, 259981800216043⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer387 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259981800216043, 260125834454390⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer388 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259837765977696, 260125834454390⟩ 114661646512852828160 :=
  splitCell outer386 outer387

private theorem outer389 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260125834454390, 260413902931084⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer390 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259837765977696, 260413902931084⟩ 114661646512852828160 :=
  splitCell outer388 outer389

private theorem outer391 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨259261629024309, 260413902931084⟩ 114661646512852828160 :=
  splitCell outer385 outer390

private theorem outer392 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 260413902931084⟩ 114661646512852828160 :=
  splitCell outer378 outer391

private theorem outer393 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260413902931084, 260701971407777⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer394 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260701971407777, 260990039884471⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer395 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260413902931084, 260990039884471⟩ 114661646512852828160 :=
  splitCell outer393 outer394

private theorem outer396 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260990039884471, 261278108361164⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer397 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨261278108361164, 261566176837858⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer398 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260990039884471, 261566176837858⟩ 114661646512852828160 :=
  splitCell outer396 outer397

private theorem outer399 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260413902931084, 261566176837858⟩ 114661646512852828160 :=
  splitCell outer395 outer398

private theorem outer400 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨261566176837858, 261854245314551⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer401 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨261854245314551, 262142313791245⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer402 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨261566176837858, 262142313791245⟩ 114661646512852828160 :=
  splitCell outer400 outer401

private theorem outer403 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262142313791245, 262430382267939⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer404 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262430382267939, 262718450744633⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer405 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262142313791245, 262718450744633⟩ 114661646512852828160 :=
  splitCell outer403 outer404

private theorem outer406 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨261566176837858, 262718450744633⟩ 114661646512852828160 :=
  splitCell outer402 outer405

private theorem outer407 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨260413902931084, 262718450744633⟩ 114661646512852828160 :=
  splitCell outer399 outer406

private theorem outer408 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 262718450744633⟩ 114661646512852828160 :=
  splitCell outer392 outer407

private theorem outer409 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262718450744633, 263006519221326⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer410 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨263006519221326, 263294587698020⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer411 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262718450744633, 263294587698020⟩ 114661646512852828160 :=
  splitCell outer409 outer410

private theorem outer412 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨263294587698020, 263870724651407⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer413 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262718450744633, 263870724651407⟩ 114661646512852828160 :=
  splitCell outer411 outer412

private theorem outer414 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨263870724651407, 264446861604794⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer415 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨264446861604794, 265022998558182⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer416 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨263870724651407, 265022998558182⟩ 114661646512852828160 :=
  splitCell outer414 outer415

private theorem outer417 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262718450744633, 265022998558182⟩ 114661646512852828160 :=
  splitCell outer413 outer416

private theorem outer418 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨265022998558182, 265599135511569⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer419 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨265599135511569, 266175272464957⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer420 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨265022998558182, 266175272464957⟩ 114661646512852828160 :=
  splitCell outer418 outer419

private theorem outer421 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨266175272464957, 266751409418344⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer422 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨266751409418344, 267327546371732⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer423 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨266175272464957, 267327546371732⟩ 114661646512852828160 :=
  splitCell outer421 outer422

private theorem outer424 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨265022998558182, 267327546371732⟩ 114661646512852828160 :=
  splitCell outer420 outer423

private theorem outer425 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨262718450744633, 267327546371732⟩ 114661646512852828160 :=
  splitCell outer417 outer424

private theorem outer426 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 267327546371732⟩ 114661646512852828160 :=
  splitCell outer408 outer425

private theorem outer427 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨267327546371732, 267903683325119⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer428 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨267903683325119, 268479820278506⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer429 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨267327546371732, 268479820278506⟩ 114661646512852828160 :=
  splitCell outer427 outer428

private theorem outer430 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨268479820278506, 269055957231893⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer431 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨269055957231893, 269632094185281⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer432 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨268479820278506, 269632094185281⟩ 114661646512852828160 :=
  splitCell outer430 outer431

private theorem outer433 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨267327546371732, 269632094185281⟩ 114661646512852828160 :=
  splitCell outer429 outer432

private theorem outer434 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨269632094185281, 270208231138668⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer435 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨270208231138668, 270784368092056⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer436 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨269632094185281, 270784368092056⟩ 114661646512852828160 :=
  splitCell outer434 outer435

private theorem outer437 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨270784368092056, 271360505045443⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer438 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨271360505045443, 271936641998831⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer439 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨270784368092056, 271936641998831⟩ 114661646512852828160 :=
  splitCell outer437 outer438

private theorem outer440 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨269632094185281, 271936641998831⟩ 114661646512852828160 :=
  splitCell outer436 outer439

private theorem outer441 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨267327546371732, 271936641998831⟩ 114661646512852828160 :=
  splitCell outer433 outer440

private theorem outer442 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨271936641998831, 272224710475524⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer443 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨272224710475524, 272512778952218⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer444 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨271936641998831, 272512778952218⟩ 114661646512852828160 :=
  splitCell outer442 outer443

private theorem outer445 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨272512778952218, 272800847428911⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer446 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨272800847428911, 273088915905605⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer447 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨272512778952218, 273088915905605⟩ 114661646512852828160 :=
  splitCell outer445 outer446

private theorem outer448 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨271936641998831, 273088915905605⟩ 114661646512852828160 :=
  splitCell outer444 outer447

private theorem outer449 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273088915905605, 273232950143951⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer450 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273232950143951, 273376984382298⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer451 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273088915905605, 273376984382298⟩ 114661646512852828160 :=
  splitCell outer449 outer450

private theorem outer452 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273376984382298, 273521018620645⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer453 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273521018620645, 273665052858992⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer454 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273376984382298, 273665052858992⟩ 114661646512852828160 :=
  splitCell outer452 outer453

private theorem outer455 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273088915905605, 273665052858992⟩ 114661646512852828160 :=
  splitCell outer451 outer454

private theorem outer456 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273665052858992, 273809087097339⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer457 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273809087097339, 273953121335686⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer458 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273665052858992, 273953121335686⟩ 114661646512852828160 :=
  splitCell outer456 outer457

private theorem outer459 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273953121335686, 274097155574033⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer460 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274097155574033, 274241189812380⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer461 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273953121335686, 274241189812380⟩ 114661646512852828160 :=
  splitCell outer459 outer460

private theorem outer462 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273665052858992, 274241189812380⟩ 114661646512852828160 :=
  splitCell outer458 outer461

private theorem outer463 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨273088915905605, 274241189812380⟩ 114661646512852828160 :=
  splitCell outer455 outer462

private theorem outer464 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨271936641998831, 274241189812380⟩ 114661646512852828160 :=
  splitCell outer448 outer463

private theorem outer465 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274241189812380, 274385224050726⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer466 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274385224050726, 274529258289073⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer467 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274241189812380, 274529258289073⟩ 114661646512852828160 :=
  splitCell outer465 outer466

private theorem outer468 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274529258289073, 274817326765767⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer469 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274241189812380, 274817326765767⟩ 114661646512852828160 :=
  splitCell outer467 outer468

private theorem outer470 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274817326765767, 275105395242461⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer471 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275105395242461, 275393463719155⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer472 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274817326765767, 275393463719155⟩ 114661646512852828160 :=
  splitCell outer470 outer471

private theorem outer473 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274241189812380, 275393463719155⟩ 114661646512852828160 :=
  splitCell outer469 outer472

private theorem outer474 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275393463719155, 275681532195848⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer475 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275681532195848, 275969600672542⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer476 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275393463719155, 275969600672542⟩ 114661646512852828160 :=
  splitCell outer474 outer475

private theorem outer477 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275969600672542, 276113634910889⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer478 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276113634910889, 276185652030062⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer479 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276185652030062, 276257669149236⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer480 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276113634910889, 276257669149236⟩ 114661646512852828160 :=
  splitCell outer478 outer479

private theorem outer481 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275969600672542, 276257669149236⟩ 114661646512852828160 :=
  splitCell outer477 outer480

private theorem outer482 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276257669149236, 276293677708822⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer483 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276293677708822, 276329686268409⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer484 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276257669149236, 276329686268409⟩ 114661646512852828160 :=
  splitCell outer482 outer483

private theorem outer485 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276329686268409, 276401703387583⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer486 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276257669149236, 276401703387583⟩ 114661646512852828160 :=
  splitCell outer484 outer485

private theorem outer487 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276401703387583, 276545737625930⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer488 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276257669149236, 276545737625930⟩ 114661646512852828160 :=
  splitCell outer486 outer487

private theorem outer489 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275969600672542, 276545737625930⟩ 114661646512852828160 :=
  splitCell outer481 outer488

private theorem outer490 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨275393463719155, 276545737625930⟩ 114661646512852828160 :=
  splitCell outer476 outer489

private theorem outer491 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨274241189812380, 276545737625930⟩ 114661646512852828160 :=
  splitCell outer473 outer490

private theorem outer492 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨271936641998831, 276545737625930⟩ 114661646512852828160 :=
  splitCell outer464 outer491

private theorem outer493 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨267327546371732, 276545737625930⟩ 114661646512852828160 :=
  splitCell outer441 outer492

private theorem outer494 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 276545737625930⟩ 114661646512852828160 :=
  splitCell outer426 outer493

private theorem outer495 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276545737625930, 276833806102623⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer496 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276833806102623, 277121874579317⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer497 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276545737625930, 277121874579317⟩ 114661646512852828160 :=
  splitCell outer495 outer496

private theorem outer498 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277121874579317, 277409943056010⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer499 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277409943056010, 277698011532704⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer500 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277121874579317, 277698011532704⟩ 114661646512852828160 :=
  splitCell outer498 outer499

private theorem outer501 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276545737625930, 277698011532704⟩ 114661646512852828160 :=
  splitCell outer497 outer500

private theorem outer502 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277698011532704, 277842045771050⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer503 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277842045771050, 277986080009397⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer504 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277698011532704, 277986080009397⟩ 114661646512852828160 :=
  splitCell outer502 outer503

private theorem outer505 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277986080009397, 278130114247744⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer506 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278130114247744, 278274148486091⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer507 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277986080009397, 278274148486091⟩ 114661646512852828160 :=
  splitCell outer505 outer506

private theorem outer508 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277698011532704, 278274148486091⟩ 114661646512852828160 :=
  splitCell outer504 outer507

private theorem outer509 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278274148486091, 278346165605264⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer510 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278346165605264, 278418182724438⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer511 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278274148486091, 278418182724438⟩ 114661646512852828160 :=
  splitCell outer509 outer510

private theorem outer512 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278418182724438, 278490199843611⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer513 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278490199843611, 278562216962785⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer514 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278418182724438, 278562216962785⟩ 114661646512852828160 :=
  splitCell outer512 outer513

private theorem outer515 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278274148486091, 278562216962785⟩ 114661646512852828160 :=
  splitCell outer511 outer514

private theorem outer516 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278562216962785, 278634234081958⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer517 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278634234081958, 278706251201132⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer518 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278562216962785, 278706251201132⟩ 114661646512852828160 :=
  splitCell outer516 outer517

private theorem outer519 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278706251201132, 278850285439479⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer520 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278562216962785, 278850285439479⟩ 114661646512852828160 :=
  splitCell outer518 outer519

private theorem outer521 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278274148486091, 278850285439479⟩ 114661646512852828160 :=
  splitCell outer515 outer520

private theorem outer522 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨277698011532704, 278850285439479⟩ 114661646512852828160 :=
  splitCell outer508 outer521

private theorem outer523 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276545737625930, 278850285439479⟩ 114661646512852828160 :=
  splitCell outer501 outer522

private theorem outer524 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278850285439479, 278994319677825⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer525 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278994319677825, 279138353916172⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer526 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278850285439479, 279138353916172⟩ 114661646512852828160 :=
  splitCell outer524 outer525

private theorem outer527 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279138353916172, 279282388154519⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer528 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279282388154519, 279426422392866⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer529 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279138353916172, 279426422392866⟩ 114661646512852828160 :=
  splitCell outer527 outer528

private theorem outer530 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278850285439479, 279426422392866⟩ 114661646512852828160 :=
  splitCell outer526 outer529

private theorem outer531 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279426422392866, 279570456631213⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer532 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279570456631213, 279714490869560⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer533 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279426422392866, 279714490869560⟩ 114661646512852828160 :=
  splitCell outer531 outer532

private theorem outer534 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279714490869560, 279858525107907⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer535 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279858525107907, 280002559346254⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer536 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279714490869560, 280002559346254⟩ 114661646512852828160 :=
  splitCell outer534 outer535

private theorem outer537 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨279426422392866, 280002559346254⟩ 114661646512852828160 :=
  splitCell outer533 outer536

private theorem outer538 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278850285439479, 280002559346254⟩ 114661646512852828160 :=
  splitCell outer530 outer537

private theorem outer539 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280002559346254, 280146593584600⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer540 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280146593584600, 280290627822947⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer541 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280002559346254, 280290627822947⟩ 114661646512852828160 :=
  splitCell outer539 outer540

private theorem outer542 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280290627822947, 280434662061294⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer543 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280434662061294, 280578696299641⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer544 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280290627822947, 280578696299641⟩ 114661646512852828160 :=
  splitCell outer542 outer543

private theorem outer545 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280002559346254, 280578696299641⟩ 114661646512852828160 :=
  splitCell outer541 outer544

private theorem outer546 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280578696299641, 280722730537988⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer547 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280722730537988, 280866764776335⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer548 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280578696299641, 280866764776335⟩ 114661646512852828160 :=
  splitCell outer546 outer547

private theorem outer549 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280866764776335, 281010799014682⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer550 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281010799014682, 281154833253029⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer551 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280866764776335, 281154833253029⟩ 114661646512852828160 :=
  splitCell outer549 outer550

private theorem outer552 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280578696299641, 281154833253029⟩ 114661646512852828160 :=
  splitCell outer548 outer551

private theorem outer553 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨280002559346254, 281154833253029⟩ 114661646512852828160 :=
  splitCell outer545 outer552

private theorem outer554 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨278850285439479, 281154833253029⟩ 114661646512852828160 :=
  splitCell outer538 outer553

private theorem outer555 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276545737625930, 281154833253029⟩ 114661646512852828160 :=
  splitCell outer523 outer554

private theorem outer556 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281154833253029, 281442901729722⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer557 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281442901729722, 281730970206416⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer558 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281154833253029, 281730970206416⟩ 114661646512852828160 :=
  splitCell outer556 outer557

private theorem outer559 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281730970206416, 282307107159803⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer560 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281154833253029, 282307107159803⟩ 114661646512852828160 :=
  splitCell outer558 outer559

private theorem outer561 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨282307107159803, 283459381066578⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer562 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281154833253029, 283459381066578⟩ 114661646512852828160 :=
  splitCell outer560 outer561

private theorem outer563 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨283459381066578, 285763928880128⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer564 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨281154833253029, 285763928880128⟩ 114661646512852828160 :=
  splitCell outer562 outer563

private theorem outer565 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276545737625930, 285763928880128⟩ 114661646512852828160 :=
  splitCell outer555 outer564

private theorem outer566 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨285763928880128, 290373024507227⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer567 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨290373024507227, 294982120134326⟩ 114661646512852828160 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer568 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨285763928880128, 294982120134326⟩ 114661646512852828160 :=
  splitCell outer566 outer567

private theorem outer569 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨276545737625930, 294982120134326⟩ 114661646512852828160 :=
  splitCell outer565 outer568

private theorem outer570 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨258109355117535, 294982120134326⟩ 114661646512852828160 :=
  splitCell outer494 outer569

private theorem outer571 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨221236590100744, 294982120134326⟩ 114661646512852828160 :=
  splitCell outer359 outer570

private theorem outer572 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨147491060067163, 294982120134326⟩ 114661646512852828160 :=
  splitCell outer242 outer571

private theorem outer573 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨0, 294982120134326⟩ 114661646512852828160 :=
  splitCell outer181 outer572

private theorem outer574 : CellCap .four ⟨309137431027798, 309137431027799⟩ ⟨-294982120134326, 294982120134326⟩ 114661646512852828160 :=
  splitCell outer100 outer573

private theorem rowNodup : ((rowWeights .four).map Prod.fst).Nodup := by decide

private theorem rowWeight (p : ℕ × ℕ) (hp : p ∈ rowWeights .four) :
    p.2 = weight .four p.1 := by
  have h : ((rowWeights .four).all fun q => decide (q.2 = weight .four q.1)) = true := by decide
  exact of_decide_eq_true ((List.all_eq_true.mp h) p hp)

theorem row4_unit :
    LogCircleCap .four 1 BoydNine.ScalarRow.four.discBound := by
  apply rowCap unit336 ?_ ?_ ?_ rowNodup rowWeight
  · norm_num [Box.Holds, point, scale]
  · norm_num [point, scale]
  · norm_num [point, scale, BoydNine.ScalarRow.discBound]

theorem row4_outer :
    LogCircleCap .four (Real.exp (BoydNine.C * BoydNine.ScalarRow.four.radius)) BoydNine.ScalarRow.four.circleBound := by
  apply rowCap outer574 ?_ ?_ ?_ rowNodup rowWeight
  · rw [← Real.exp_nat_mul]
    change point 309137431027798 ≤ Real.exp _ ∧ Real.exp _ ≤ point 309137431027799
    constructor
    · refine le_trans ?_ (Real.sum_le_exp_of_nonneg (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius]) 10)
      norm_num [point, scale, BoydNine.C, BoydNine.ScalarRow.radius, Finset.sum_range_succ, Nat.factorial]
    · refine (Real.exp_bound' (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius])
        (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius]) (n := 10) (by decide)).trans ?_
      norm_num [point, scale, BoydNine.C, BoydNine.ScalarRow.radius, Finset.sum_range_succ, Nat.factorial]
  · refine (Real.exp_bound' (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius])
      (by norm_num [BoydNine.C, BoydNine.ScalarRow.radius]) (n := 10) (by decide)).trans ?_
    norm_num [point, scale, BoydNine.C, BoydNine.ScalarRow.radius, Finset.sum_range_succ, Nat.factorial]
  · norm_num [point, scale, BoydNine.ScalarRow.circleBound]

theorem row4_caps :
    LogCircleCap .four 1 BoydNine.ScalarRow.four.discBound ∧
      LogCircleCap .four (Real.exp (BoydNine.C * BoydNine.ScalarRow.four.radius))
        BoydNine.ScalarRow.four.circleBound :=
  ⟨row4_unit, row4_outer⟩

end BoydClean.Nine.Circle34
