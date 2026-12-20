import Boyd.Nine.CircleExpanded

namespace BoydClean.Nine
open CircleGrid

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option maxErrors 1

private def expandedCoeffs : ℕ → List (List ℤ)
  | 1 => [[16], [-16, -16], [8, 0, 8], [-4, 4, 4, -4], [1, 0, -2, 0, 1]]
  | 2 => [[-2], [1, 1]]
  | 3 => [[-32], [16, 16], [32, 0], [-16, -16, 0], [-2, 0, -4, 0, -2], [1, 1, 2, 2, 1, 1]]
  | 4 => [[1024], [-512, -512], [256, -2304, 0], [-128, 1024, 1152, 0], [64, -448, 1728, 0, 64], [-32, 192, -640, -864, -32, -32], [16, -80, 224, -480, 16, -80, 16], [32, -72, 128, 232, 32, 32, -8], [-16, 20, -28, 40, -12, 24, -12, 4], [-2, 0, -4, 4, -6, -14, -6, -6, 4, -2], [1, 1, 2, 0, 1, -1, 1, -1, 1, -1, 1]]
  | 5 => [[1024], [-512, -512], [-2304, 0], [1152, 1152, 0], [64, 0, 1728, 0, 64], [-32, -32, -864, -864, -32, -32], [16, -80, 0, -480, 0, -80, 16], [32, 40, 240, 240, 40, 32, 0], [-16, 20, 0, 40, 0, 20, -16, 0], [-2, 0, -4, -10, -20, -20, -10, -4, 0, -2], [1, 1, 2, 0, 1, -1, 1, 0, 2, 1, 1]]
  | 7 => [[512], [-256, -256], [-1024, 0], [64, 512, 512, 64], [-32, 640, -32, -32], [-16, -96, -320, -320, -80, 0], [8, 8, 40, -120, 40, 40, 8], [12, 36, 64, 60, 20, -4, 0], [-2, -6, -6, -12, -2, -10, -10, -6, -2], [1, 1, 0, -1, -1, 0, 1, 2, 1, 1]]
  | 8 => [[256], [-256, -128], [128, -384, 0], [384, 224, 32], [-16, -192, 128, -32, -16], [8, 8, -144, -96, -24, 0], [12, 72, 8, 24, 16, 8], [-2, -6, -6, 6, 2, -2, -8, -4], [1, 1, 0, -3, -1, 0, 2, 0, 1]]
  | 9 => [[256], [-128, -128], [-448, 0], [32, 224, 224, 32], [-16, -16, 224, -16, -16], [8, -32, -112, -112, -32, 8], [12, 16, -24, 16, 12, 0], [-2, -6, 4, 12, 12, 4, -6, -2], [1, 1, 0, -1, -1, -1, 0, 1, 1]]
  | 10 => [[1024], [-512], [-2560, 0], [1152, 128], [2240, 0, -64], [32, 0, 0, -864, -224, 32], [-16, -16, 0, -800, 0, 96, 0], [8, -32, 0, 0, 240, 112, -40, 0], [12, 16, 4, 100, 0, -36, 0, 0], [-2, -6, 4, -2, -2, -18, -14, 10, 0, 0], [1, 1, 0, -1, -1, -1, 0, 2, 0, 0, 1]]
  | 11 => [[512], [-256, -256], [-1024, 0], [64, 512, 512, 64], [-32, -32, 640, -32, 0], [-80, -320, -320, -96, -16], [8, 40, 40, -120, 40, 8, 8], [-4, 20, 60, 64, 36, 12, 0], [-2, -6, -10, -10, -2, -12, -6, -6, -2], [1, 1, 2, 1, 0, -1, -1, 0, 1, 1]]
  | 12 => [[4], [-2, -2], [1, -1, 1]]
  | 13 => [[16], [-8, -8], [4, -12, 4], [-2, 4, 4, -2], [1, -1, 1, -1, 1]]
  | 14 => [[64], [-32, -32], [16, -80, 16], [-8, 32, 32, -8], [4, -12, 24, -12, 4], [-2, 4, -6, -6, 4, -2], [1, -1, 1, -1, 1, -1, 1]]
  | 17 => [[64], [], [-96, 0], [-8, 0, 0, -8], [36, 0, 0], [6, 0, 0, 6, 0], [1, 0, 0, -1, 0, 0, 1]]
  | 19 => [[64], [], [-96, 0], [8, 0, 0, 8], [36, 0, 0], [-6, 0, 0, -6, 0], [1, 0, 0, -1, 0, 0, 1]]
  | _ => []

private theorem expanded_eq (z : ℂ) (p : ℕ × ℕ) (hp : p ∈ rowWeights .two) :
    expandedReal (‖z‖ ^ 2) z.re (expandedCoeffs p.1) =
      ‖NineTrace.evalAux (auxiliary p.1) z‖ ^ 2 := by
  simp only [rowWeights, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    rw [← sqEval_eq]
    norm_num [expandedReal, evalCoeffs, realOps, sqEval, horner, hornerStep,
      expandedCoeffs, auxiliaryCoeffs, List.foldl_cons, List.foldl_nil]
    ring

private theorem unit0 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -281200098803712⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit1 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281200098803712, -280925220896768⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit2 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -280925220896768⟩ 87842710731861524480 :=
  splitCell unit0 unit1

private theorem unit3 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-280925220896768, -280650342989824⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit4 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-280650342989824, -280375465082880⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit5 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-280925220896768, -280375465082880⟩ 87842710731861524480 :=
  splitCell unit3 unit4

private theorem unit6 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -280375465082880⟩ 87842710731861524480 :=
  splitCell unit2 unit5

private theorem unit7 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -280100587175936⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit8 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-280100587175936, -279825709268992⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit9 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -279825709268992⟩ 87842710731861524480 :=
  splitCell unit7 unit8

private theorem unit10 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-279825709268992, -279275953455104⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit11 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -279275953455104⟩ 87842710731861524480 :=
  splitCell unit9 unit10

private theorem unit12 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -279275953455104⟩ 87842710731861524480 :=
  splitCell unit6 unit11

private theorem unit13 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-279275953455104, -278176441827328⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit14 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-278176441827328, -277076930199552⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit15 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-279275953455104, -277076930199552⟩ 87842710731861524480 :=
  splitCell unit13 unit14

private theorem unit16 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -277076930199552⟩ 87842710731861524480 :=
  splitCell unit12 unit15

private theorem unit17 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -275977418571776⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit18 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-275977418571776, -275427662757888⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit19 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-275427662757888, -274877906944000⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit20 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-275977418571776, -274877906944000⟩ 87842710731861524480 :=
  splitCell unit18 unit19

private theorem unit21 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -274877906944000⟩ 87842710731861524480 :=
  splitCell unit17 unit20

private theorem unit22 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-274877906944000, -272678883688448⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit23 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -272678883688448⟩ 87842710731861524480 :=
  splitCell unit21 unit22

private theorem unit24 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -272678883688448⟩ 87842710731861524480 :=
  splitCell unit16 unit23

private theorem unit25 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-272678883688448, -270479860432896⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit26 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-270479860432896, -268280837177344⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit27 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-272678883688448, -268280837177344⟩ 87842710731861524480 :=
  splitCell unit25 unit26

private theorem unit28 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-268280837177344, -266081813921792⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit29 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-266081813921792, -264982302294016⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit30 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-264982302294016, -264432546480128⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit31 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-264432546480128, -263882790666240⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit32 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-264982302294016, -263882790666240⟩ 87842710731861524480 :=
  splitCell unit30 unit31

private theorem unit33 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-266081813921792, -263882790666240⟩ 87842710731861524480 :=
  splitCell unit29 unit32

private theorem unit34 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-268280837177344, -263882790666240⟩ 87842710731861524480 :=
  splitCell unit28 unit33

private theorem unit35 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-272678883688448, -263882790666240⟩ 87842710731861524480 :=
  splitCell unit27 unit34

private theorem unit36 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -263882790666240⟩ 87842710731861524480 :=
  splitCell unit24 unit35

private theorem unit37 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -261683767410688⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit38 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-261683767410688, -259484744155136⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit39 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -259484744155136⟩ 87842710731861524480 :=
  splitCell unit37 unit38

private theorem unit40 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -258385232527360⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit41 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-258385232527360, -257285720899584⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit42 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -257285720899584⟩ 87842710731861524480 :=
  splitCell unit40 unit41

private theorem unit43 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-257285720899584, -256186209271808⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit44 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-256186209271808, -255086697644032⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit45 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-257285720899584, -255086697644032⟩ 87842710731861524480 :=
  splitCell unit43 unit44

private theorem unit46 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -255086697644032⟩ 87842710731861524480 :=
  splitCell unit42 unit45

private theorem unit47 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -255086697644032⟩ 87842710731861524480 :=
  splitCell unit39 unit46

private theorem unit48 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -252887674388480⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit49 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-252887674388480, -250688651132928⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit50 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -250688651132928⟩ 87842710731861524480 :=
  splitCell unit48 unit49

private theorem unit51 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-250688651132928, -248489627877376⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit52 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-248489627877376, -246290604621824⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit53 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-250688651132928, -246290604621824⟩ 87842710731861524480 :=
  splitCell unit51 unit52

private theorem unit54 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -246290604621824⟩ 87842710731861524480 :=
  splitCell unit50 unit53

private theorem unit55 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -246290604621824⟩ 87842710731861524480 :=
  splitCell unit47 unit54

private theorem unit56 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -246290604621824⟩ 87842710731861524480 :=
  splitCell unit36 unit55

private theorem unit57 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -245191092994048⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit58 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-245191092994048, -244091581366272⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit59 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -244091581366272⟩ 87842710731861524480 :=
  splitCell unit57 unit58

private theorem unit60 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -243816703459328⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit61 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243747983982592⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit62 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-243747983982592, -243679264505856⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit63 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243679264505856⟩ 87842710731861524480 :=
  splitCell unit61 unit62

private theorem unit64 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-243679264505856, -243541825552384⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit65 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243541825552384⟩ 87842710731861524480 :=
  splitCell unit63 unit64

private theorem unit66 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -243541825552384⟩ 87842710731861524480 :=
  splitCell unit60 unit65

private theorem unit67 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-243541825552384, -242992069738496⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit68 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -242992069738496⟩ 87842710731861524480 :=
  splitCell unit66 unit67

private theorem unit69 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-242992069738496, -241892558110720⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit70 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -241892558110720⟩ 87842710731861524480 :=
  splitCell unit68 unit69

private theorem unit71 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -241892558110720⟩ 87842710731861524480 :=
  splitCell unit59 unit70

private theorem unit72 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-241892558110720, -239693534855168⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit73 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-239693534855168, -237494511599616⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit74 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-241892558110720, -237494511599616⟩ 87842710731861524480 :=
  splitCell unit72 unit73

private theorem unit75 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -237494511599616⟩ 87842710731861524480 :=
  splitCell unit71 unit74

private theorem unit76 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -233096465088512⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit77 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-233096465088512, -228698418577408⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit78 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -228698418577408⟩ 87842710731861524480 :=
  splitCell unit76 unit77

private theorem unit79 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -228698418577408⟩ 87842710731861524480 :=
  splitCell unit75 unit78

private theorem unit80 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -224300372066304⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit81 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-224300372066304, -219902325555200⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit82 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -219902325555200⟩ 87842710731861524480 :=
  splitCell unit80 unit81

private theorem unit83 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-219902325555200, -215504279044096⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit84 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-215504279044096, -211106232532992⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit85 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-219902325555200, -211106232532992⟩ 87842710731861524480 :=
  splitCell unit83 unit84

private theorem unit86 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -211106232532992⟩ 87842710731861524480 :=
  splitCell unit82 unit85

private theorem unit87 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -211106232532992⟩ 87842710731861524480 :=
  splitCell unit79 unit86

private theorem unit88 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -211106232532992⟩ 87842710731861524480 :=
  splitCell unit56 unit87

private theorem unit89 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -202310139510784⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit90 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -200111116255232⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit91 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-200111116255232, -199011604627456⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit92 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-199011604627456, -197912092999680⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit93 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-200111116255232, -197912092999680⟩ 87842710731861524480 :=
  splitCell unit91 unit92

private theorem unit94 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -197912092999680⟩ 87842710731861524480 :=
  splitCell unit90 unit93

private theorem unit95 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-197912092999680, -193514046488576⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit96 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -193514046488576⟩ 87842710731861524480 :=
  splitCell unit94 unit95

private theorem unit97 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -193514046488576⟩ 87842710731861524480 :=
  splitCell unit89 unit96

private theorem unit98 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-193514046488576, -184717953466368⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit99 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-184717953466368, -180319906955264⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit100 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-180319906955264, -175921860444160⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit101 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-184717953466368, -175921860444160⟩ 87842710731861524480 :=
  splitCell unit99 unit100

private theorem unit102 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-193514046488576, -175921860444160⟩ 87842710731861524480 :=
  splitCell unit98 unit101

private theorem unit103 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -175921860444160⟩ 87842710731861524480 :=
  splitCell unit97 unit102

private theorem unit104 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -173722837188608⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit105 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-173722837188608, -171523813933056⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit106 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -171523813933056⟩ 87842710731861524480 :=
  splitCell unit104 unit105

private theorem unit107 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-171523813933056, -167125767421952⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit108 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -167125767421952⟩ 87842710731861524480 :=
  splitCell unit106 unit107

private theorem unit109 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-167125767421952, -158329674399744⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit110 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -158329674399744⟩ 87842710731861524480 :=
  splitCell unit108 unit109

private theorem unit111 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-158329674399744, -140737488355328⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit112 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -140737488355328⟩ 87842710731861524480 :=
  splitCell unit110 unit111

private theorem unit113 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -140737488355328⟩ 87842710731861524480 :=
  splitCell unit103 unit112

private theorem unit114 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -140737488355328⟩ 87842710731861524480 :=
  splitCell unit88 unit113

private theorem unit115 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -123145302310912⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit116 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-123145302310912, -105553116266496⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit117 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -105553116266496⟩ 87842710731861524480 :=
  splitCell unit115 unit116

private theorem unit118 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-105553116266496, -96757023244288⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit119 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-96757023244288, -87960930222080⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit120 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-105553116266496, -87960930222080⟩ 87842710731861524480 :=
  splitCell unit118 unit119

private theorem unit121 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-87960930222080, -79164837199872⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit122 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-79164837199872, -70368744177664⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit123 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-87960930222080, -70368744177664⟩ 87842710731861524480 :=
  splitCell unit121 unit122

private theorem unit124 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-105553116266496, -70368744177664⟩ 87842710731861524480 :=
  splitCell unit120 unit123

private theorem unit125 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -70368744177664⟩ 87842710731861524480 :=
  splitCell unit117 unit124

private theorem unit126 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, -52776558133248⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit127 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-52776558133248, -35184372088832⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit128 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, -35184372088832⟩ 87842710731861524480 :=
  splitCell unit126 unit127

private theorem unit129 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -30786325577728⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit130 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-30786325577728, -26388279066624⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit131 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -26388279066624⟩ 87842710731861524480 :=
  splitCell unit129 unit130

private theorem unit132 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-26388279066624, -17592186044416⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit133 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -17592186044416⟩ 87842710731861524480 :=
  splitCell unit131 unit132

private theorem unit134 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-17592186044416, -8796093022208⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit135 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-8796093022208, 0⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit136 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-17592186044416, 0⟩ 87842710731861524480 :=
  splitCell unit134 unit135

private theorem unit137 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, 0⟩ 87842710731861524480 :=
  splitCell unit133 unit136

private theorem unit138 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, 0⟩ 87842710731861524480 :=
  splitCell unit128 unit137

private theorem unit139 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, 0⟩ 87842710731861524480 :=
  splitCell unit125 unit138

private theorem unit140 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, 0⟩ 87842710731861524480 :=
  splitCell unit114 unit139

private theorem unit141 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨0, 8796093022208⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit142 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨8796093022208, 17592186044416⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit143 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨0, 17592186044416⟩ 87842710731861524480 :=
  splitCell unit141 unit142

private theorem unit144 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨17592186044416, 35184372088832⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit145 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨0, 35184372088832⟩ 87842710731861524480 :=
  splitCell unit143 unit144

private theorem unit146 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 43980465111040⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit147 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨43980465111040, 48378511622144⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit148 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨48378511622144, 52776558133248⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit149 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨43980465111040, 52776558133248⟩ 87842710731861524480 :=
  splitCell unit147 unit148

private theorem unit150 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 52776558133248⟩ 87842710731861524480 :=
  splitCell unit146 unit149

private theorem unit151 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨52776558133248, 61572651155456⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit152 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨61572651155456, 65970697666560⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit153 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨65970697666560, 70368744177664⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit154 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨61572651155456, 70368744177664⟩ 87842710731861524480 :=
  splitCell unit152 unit153

private theorem unit155 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨52776558133248, 70368744177664⟩ 87842710731861524480 :=
  splitCell unit151 unit154

private theorem unit156 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 70368744177664⟩ 87842710731861524480 :=
  splitCell unit150 unit155

private theorem unit157 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨0, 70368744177664⟩ 87842710731861524480 :=
  splitCell unit145 unit156

private theorem unit158 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 87960930222080⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit159 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨87960930222080, 105553116266496⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit160 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 105553116266496⟩ 87842710731861524480 :=
  splitCell unit158 unit159

private theorem unit161 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨105553116266496, 123145302310912⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit162 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨123145302310912, 140737488355328⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit163 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨105553116266496, 140737488355328⟩ 87842710731861524480 :=
  splitCell unit161 unit162

private theorem unit164 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 140737488355328⟩ 87842710731861524480 :=
  splitCell unit160 unit163

private theorem unit165 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨0, 140737488355328⟩ 87842710731861524480 :=
  splitCell unit157 unit164

private theorem unit166 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 158329674399744⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit167 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨158329674399744, 175921860444160⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit168 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 175921860444160⟩ 87842710731861524480 :=
  splitCell unit166 unit167

private theorem unit169 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 184717953466368⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit170 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 186916976721920⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit171 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨186916976721920, 188016488349696⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit172 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨188016488349696, 188566244163584⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit173 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨188566244163584, 189115999977472⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit174 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨188016488349696, 189115999977472⟩ 87842710731861524480 :=
  splitCell unit172 unit173

private theorem unit175 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨186916976721920, 189115999977472⟩ 87842710731861524480 :=
  splitCell unit171 unit174

private theorem unit176 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 189115999977472⟩ 87842710731861524480 :=
  splitCell unit170 unit175

private theorem unit177 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨189115999977472, 191315023233024⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit178 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨191315023233024, 193514046488576⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit179 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨189115999977472, 193514046488576⟩ 87842710731861524480 :=
  splitCell unit177 unit178

private theorem unit180 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 193514046488576⟩ 87842710731861524480 :=
  splitCell unit176 unit179

private theorem unit181 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 193514046488576⟩ 87842710731861524480 :=
  splitCell unit169 unit180

private theorem unit182 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 197912092999680⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit183 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨197912092999680, 199011604627456⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit184 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨199011604627456, 200111116255232⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit185 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨197912092999680, 200111116255232⟩ 87842710731861524480 :=
  splitCell unit183 unit184

private theorem unit186 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨200111116255232, 202310139510784⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit187 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨197912092999680, 202310139510784⟩ 87842710731861524480 :=
  splitCell unit185 unit186

private theorem unit188 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 202310139510784⟩ 87842710731861524480 :=
  splitCell unit182 unit187

private theorem unit189 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨202310139510784, 206708186021888⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit190 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨206708186021888, 211106232532992⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit191 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨202310139510784, 211106232532992⟩ 87842710731861524480 :=
  splitCell unit189 unit190

private theorem unit192 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 211106232532992⟩ 87842710731861524480 :=
  splitCell unit188 unit191

private theorem unit193 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 211106232532992⟩ 87842710731861524480 :=
  splitCell unit181 unit192

private theorem unit194 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 211106232532992⟩ 87842710731861524480 :=
  splitCell unit168 unit193

private theorem unit195 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 215504279044096⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit196 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨215504279044096, 219902325555200⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit197 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 219902325555200⟩ 87842710731861524480 :=
  splitCell unit195 unit196

private theorem unit198 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨219902325555200, 224300372066304⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit199 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨224300372066304, 226499395321856⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit200 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨226499395321856, 227598906949632⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit201 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨227598906949632, 228698418577408⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit202 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨226499395321856, 228698418577408⟩ 87842710731861524480 :=
  splitCell unit200 unit201

private theorem unit203 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨224300372066304, 228698418577408⟩ 87842710731861524480 :=
  splitCell unit199 unit202

private theorem unit204 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨219902325555200, 228698418577408⟩ 87842710731861524480 :=
  splitCell unit198 unit203

private theorem unit205 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 228698418577408⟩ 87842710731861524480 :=
  splitCell unit197 unit204

private theorem unit206 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 233096465088512⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit207 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨233096465088512, 235295488344064⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit208 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨235295488344064, 237494511599616⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit209 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨233096465088512, 237494511599616⟩ 87842710731861524480 :=
  splitCell unit207 unit208

private theorem unit210 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 237494511599616⟩ 87842710731861524480 :=
  splitCell unit206 unit209

private theorem unit211 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 238594023227392⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit212 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨238594023227392, 239693534855168⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit213 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 239693534855168⟩ 87842710731861524480 :=
  splitCell unit211 unit212

private theorem unit214 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨239693534855168, 240243290669056⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit215 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨240243290669056, 240793046482944⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit216 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨239693534855168, 240793046482944⟩ 87842710731861524480 :=
  splitCell unit214 unit215

private theorem unit217 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨240793046482944, 241342802296832⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit218 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨241342802296832, 241892558110720⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit219 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨240793046482944, 241892558110720⟩ 87842710731861524480 :=
  splitCell unit217 unit218

private theorem unit220 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨239693534855168, 241892558110720⟩ 87842710731861524480 :=
  splitCell unit216 unit219

private theorem unit221 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 241892558110720⟩ 87842710731861524480 :=
  splitCell unit213 unit220

private theorem unit222 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242167436017664⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit223 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242167436017664, 242442313924608⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit224 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242442313924608⟩ 87842710731861524480 :=
  splitCell unit222 unit223

private theorem unit225 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242442313924608, 242717191831552⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit226 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242717191831552, 242854630785024⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit227 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242854630785024, 242992069738496⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit228 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242717191831552, 242992069738496⟩ 87842710731861524480 :=
  splitCell unit226 unit227

private theorem unit229 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242442313924608, 242992069738496⟩ 87842710731861524480 :=
  splitCell unit225 unit228

private theorem unit230 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242992069738496⟩ 87842710731861524480 :=
  splitCell unit224 unit229

private theorem unit231 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243129508691968⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit232 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243129508691968, 243266947645440⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit233 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243266947645440⟩ 87842710731861524480 :=
  splitCell unit231 unit232

private theorem unit234 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243266947645440, 243335667122176⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit235 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243335667122176, 243404386598912⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit236 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243266947645440, 243404386598912⟩ 87842710731861524480 :=
  splitCell unit234 unit235

private theorem unit237 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243404386598912, 243473106075648⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit238 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243473106075648, 243541825552384⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit239 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243404386598912, 243541825552384⟩ 87842710731861524480 :=
  splitCell unit237 unit238

private theorem unit240 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243266947645440, 243541825552384⟩ 87842710731861524480 :=
  splitCell unit236 unit239

private theorem unit241 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243541825552384⟩ 87842710731861524480 :=
  splitCell unit233 unit240

private theorem unit242 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 243610545029120⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit243 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243610545029120, 243679264505856⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit244 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 243679264505856⟩ 87842710731861524480 :=
  splitCell unit242 unit243

private theorem unit245 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243679264505856, 243747983982592⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit246 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243747983982592, 243816703459328⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit247 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243679264505856, 243816703459328⟩ 87842710731861524480 :=
  splitCell unit245 unit246

private theorem unit248 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 243816703459328⟩ 87842710731861524480 :=
  splitCell unit244 unit247

private theorem unit249 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243816703459328, 243885422936064⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit250 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243885422936064, 243954142412800⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit251 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243816703459328, 243954142412800⟩ 87842710731861524480 :=
  splitCell unit249 unit250

private theorem unit252 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243954142412800, 244022861889536⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit253 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244022861889536, 244091581366272⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit254 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243954142412800, 244091581366272⟩ 87842710731861524480 :=
  splitCell unit252 unit253

private theorem unit255 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243816703459328, 244091581366272⟩ 87842710731861524480 :=
  splitCell unit251 unit254

private theorem unit256 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 244091581366272⟩ 87842710731861524480 :=
  splitCell unit248 unit255

private theorem unit257 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 244091581366272⟩ 87842710731861524480 :=
  splitCell unit241 unit256

private theorem unit258 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 244091581366272⟩ 87842710731861524480 :=
  splitCell unit230 unit257

private theorem unit259 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244160300843008⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit260 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244160300843008, 244229020319744⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit261 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244229020319744⟩ 87842710731861524480 :=
  splitCell unit259 unit260

private theorem unit262 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244229020319744, 244297739796480⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit263 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244297739796480, 244366459273216⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit264 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244229020319744, 244366459273216⟩ 87842710731861524480 :=
  splitCell unit262 unit263

private theorem unit265 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244366459273216⟩ 87842710731861524480 :=
  splitCell unit261 unit264

private theorem unit266 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244366459273216, 244503898226688⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit267 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244503898226688, 244641337180160⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit268 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244366459273216, 244641337180160⟩ 87842710731861524480 :=
  splitCell unit266 unit267

private theorem unit269 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244641337180160⟩ 87842710731861524480 :=
  splitCell unit265 unit268

private theorem unit270 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 244778776133632⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit271 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244778776133632, 244916215087104⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit272 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 244916215087104⟩ 87842710731861524480 :=
  splitCell unit270 unit271

private theorem unit273 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244916215087104, 245053654040576⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit274 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨245053654040576, 245191092994048⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit275 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244916215087104, 245191092994048⟩ 87842710731861524480 :=
  splitCell unit273 unit274

private theorem unit276 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 245191092994048⟩ 87842710731861524480 :=
  splitCell unit272 unit275

private theorem unit277 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 245191092994048⟩ 87842710731861524480 :=
  splitCell unit269 unit276

private theorem unit278 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 245465970900992⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit279 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨245465970900992, 245740848807936⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit280 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 245740848807936⟩ 87842710731861524480 :=
  splitCell unit278 unit279

private theorem unit281 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨245740848807936, 246015726714880⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit282 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246015726714880, 246290604621824⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit283 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨245740848807936, 246290604621824⟩ 87842710731861524480 :=
  splitCell unit281 unit282

private theorem unit284 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 246290604621824⟩ 87842710731861524480 :=
  splitCell unit280 unit283

private theorem unit285 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 246290604621824⟩ 87842710731861524480 :=
  splitCell unit277 unit284

private theorem unit286 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 246290604621824⟩ 87842710731861524480 :=
  splitCell unit258 unit285

private theorem unit287 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 246290604621824⟩ 87842710731861524480 :=
  splitCell unit221 unit286

private theorem unit288 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 246290604621824⟩ 87842710731861524480 :=
  splitCell unit210 unit287

private theorem unit289 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 246290604621824⟩ 87842710731861524480 :=
  splitCell unit205 unit288

private theorem unit290 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 246565482528768⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit291 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246565482528768, 246840360435712⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit292 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 246840360435712⟩ 87842710731861524480 :=
  splitCell unit290 unit291

private theorem unit293 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246840360435712, 247115238342656⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit294 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨247115238342656, 247390116249600⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit295 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246840360435712, 247390116249600⟩ 87842710731861524480 :=
  splitCell unit293 unit294

private theorem unit296 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 247390116249600⟩ 87842710731861524480 :=
  splitCell unit292 unit295

private theorem unit297 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨247390116249600, 247664994156544⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit298 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨247664994156544, 247939872063488⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit299 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨247390116249600, 247939872063488⟩ 87842710731861524480 :=
  splitCell unit297 unit298

private theorem unit300 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨247939872063488, 248489627877376⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit301 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨247390116249600, 248489627877376⟩ 87842710731861524480 :=
  splitCell unit299 unit300

private theorem unit302 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 248489627877376⟩ 87842710731861524480 :=
  splitCell unit296 unit301

private theorem unit303 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 249039383691264⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit304 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨249039383691264, 249589139505152⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit305 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 249589139505152⟩ 87842710731861524480 :=
  splitCell unit303 unit304

private theorem unit306 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨249589139505152, 250138895319040⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit307 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250138895319040, 250413773225984⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit308 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250413773225984, 250688651132928⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit309 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250138895319040, 250688651132928⟩ 87842710731861524480 :=
  splitCell unit307 unit308

private theorem unit310 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨249589139505152, 250688651132928⟩ 87842710731861524480 :=
  splitCell unit306 unit309

private theorem unit311 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 250688651132928⟩ 87842710731861524480 :=
  splitCell unit305 unit310

private theorem unit312 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 250688651132928⟩ 87842710731861524480 :=
  splitCell unit302 unit311

private theorem unit313 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 250963529039872⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit314 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250963529039872, 251238406946816⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit315 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 251238406946816⟩ 87842710731861524480 :=
  splitCell unit313 unit314

private theorem unit316 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨251238406946816, 251513284853760⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit317 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨251513284853760, 251788162760704⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit318 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨251238406946816, 251788162760704⟩ 87842710731861524480 :=
  splitCell unit316 unit317

private theorem unit319 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 251788162760704⟩ 87842710731861524480 :=
  splitCell unit315 unit318

private theorem unit320 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252063040667648⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit321 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252063040667648, 252337918574592⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit322 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252337918574592⟩ 87842710731861524480 :=
  splitCell unit320 unit321

private theorem unit323 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252337918574592, 252612796481536⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit324 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252612796481536, 252750235435008⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit325 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252750235435008, 252887674388480⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit326 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252612796481536, 252887674388480⟩ 87842710731861524480 :=
  splitCell unit324 unit325

private theorem unit327 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252337918574592, 252887674388480⟩ 87842710731861524480 :=
  splitCell unit323 unit326

private theorem unit328 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252887674388480⟩ 87842710731861524480 :=
  splitCell unit322 unit327

private theorem unit329 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 252887674388480⟩ 87842710731861524480 :=
  splitCell unit319 unit328

private theorem unit330 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253025113341952⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit331 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253025113341952, 253162552295424⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit332 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253162552295424⟩ 87842710731861524480 :=
  splitCell unit330 unit331

private theorem unit333 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253162552295424, 253231271772160⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit334 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253231271772160, 253299991248896⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit335 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253162552295424, 253299991248896⟩ 87842710731861524480 :=
  splitCell unit333 unit334

private theorem unit336 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253299991248896, 253368710725632⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit337 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253368710725632, 253437430202368⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit338 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253299991248896, 253437430202368⟩ 87842710731861524480 :=
  splitCell unit336 unit337

private theorem unit339 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253162552295424, 253437430202368⟩ 87842710731861524480 :=
  splitCell unit335 unit338

private theorem unit340 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253437430202368⟩ 87842710731861524480 :=
  splitCell unit332 unit339

private theorem unit341 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253506149679104⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit342 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253506149679104, 253574869155840⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit343 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253574869155840⟩ 87842710731861524480 :=
  splitCell unit341 unit342

private theorem unit344 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253574869155840, 253643588632576⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit345 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253643588632576, 253712308109312⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit346 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253574869155840, 253712308109312⟩ 87842710731861524480 :=
  splitCell unit344 unit345

private theorem unit347 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253712308109312⟩ 87842710731861524480 :=
  splitCell unit343 unit346

private theorem unit348 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253712308109312, 253781027586048⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit349 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253781027586048, 253849747062784⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit350 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253712308109312, 253849747062784⟩ 87842710731861524480 :=
  splitCell unit348 unit349

private theorem unit351 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253849747062784, 253918466539520⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit352 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253918466539520, 253987186016256⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit353 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253849747062784, 253987186016256⟩ 87842710731861524480 :=
  splitCell unit351 unit352

private theorem unit354 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253712308109312, 253987186016256⟩ 87842710731861524480 :=
  splitCell unit350 unit353

private theorem unit355 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253987186016256⟩ 87842710731861524480 :=
  splitCell unit347 unit354

private theorem unit356 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253987186016256⟩ 87842710731861524480 :=
  splitCell unit340 unit355

private theorem unit357 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254124624969728⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit358 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨254124624969728, 254262063923200⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit359 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254262063923200⟩ 87842710731861524480 :=
  splitCell unit357 unit358

private theorem unit360 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨254262063923200, 254536941830144⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit361 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254536941830144⟩ 87842710731861524480 :=
  splitCell unit359 unit360

private theorem unit362 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨254536941830144, 254811819737088⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit363 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨254811819737088, 255086697644032⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit364 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨254536941830144, 255086697644032⟩ 87842710731861524480 :=
  splitCell unit362 unit363

private theorem unit365 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 255086697644032⟩ 87842710731861524480 :=
  splitCell unit361 unit364

private theorem unit366 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 255086697644032⟩ 87842710731861524480 :=
  splitCell unit356 unit365

private theorem unit367 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 255086697644032⟩ 87842710731861524480 :=
  splitCell unit329 unit366

private theorem unit368 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 255086697644032⟩ 87842710731861524480 :=
  splitCell unit312 unit367

private theorem unit369 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 255636453457920⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit370 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨255636453457920, 256186209271808⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit371 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 256186209271808⟩ 87842710731861524480 :=
  splitCell unit369 unit370

private theorem unit372 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨256186209271808, 256735965085696⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit373 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨256735965085696, 257010842992640⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit374 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨257010842992640, 257148281946112⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit375 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨257148281946112, 257285720899584⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit376 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨257010842992640, 257285720899584⟩ 87842710731861524480 :=
  splitCell unit374 unit375

private theorem unit377 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨256735965085696, 257285720899584⟩ 87842710731861524480 :=
  splitCell unit373 unit376

private theorem unit378 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨256186209271808, 257285720899584⟩ 87842710731861524480 :=
  splitCell unit372 unit377

private theorem unit379 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 257285720899584⟩ 87842710731861524480 :=
  splitCell unit371 unit378

private theorem unit380 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 257835476713472⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit381 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨257835476713472, 258385232527360⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit382 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 258385232527360⟩ 87842710731861524480 :=
  splitCell unit380 unit381

private theorem unit383 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨258385232527360, 259484744155136⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit384 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 259484744155136⟩ 87842710731861524480 :=
  splitCell unit382 unit383

private theorem unit385 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 259484744155136⟩ 87842710731861524480 :=
  splitCell unit379 unit384

private theorem unit386 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨259484744155136, 260584255782912⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit387 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨260584255782912, 261683767410688⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit388 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨259484744155136, 261683767410688⟩ 87842710731861524480 :=
  splitCell unit386 unit387

private theorem unit389 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨261683767410688, 263882790666240⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit390 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨259484744155136, 263882790666240⟩ 87842710731861524480 :=
  splitCell unit388 unit389

private theorem unit391 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 263882790666240⟩ 87842710731861524480 :=
  splitCell unit385 unit390

private theorem unit392 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 263882790666240⟩ 87842710731861524480 :=
  splitCell unit368 unit391

private theorem unit393 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 266081813921792⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit394 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨266081813921792, 268280837177344⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit395 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 268280837177344⟩ 87842710731861524480 :=
  splitCell unit393 unit394

private theorem unit396 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨268280837177344, 272678883688448⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit397 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 272678883688448⟩ 87842710731861524480 :=
  splitCell unit395 unit396

private theorem unit398 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨272678883688448, 277076930199552⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit399 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨277076930199552, 281474976710656⟩ 87842710731861524480 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit400 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨272678883688448, 281474976710656⟩ 87842710731861524480 :=
  splitCell unit398 unit399

private theorem unit401 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 281474976710656⟩ 87842710731861524480 :=
  splitCell unit397 unit400

private theorem unit402 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 281474976710656⟩ 87842710731861524480 :=
  splitCell unit392 unit401

private theorem unit403 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 281474976710656⟩ 87842710731861524480 :=
  splitCell unit289 unit402

private theorem unit404 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 281474976710656⟩ 87842710731861524480 :=
  splitCell unit194 unit403

private theorem unit405 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨0, 281474976710656⟩ 87842710731861524480 :=
  splitCell unit165 unit404

private theorem unit406 : CellCap .two ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, 281474976710656⟩ 87842710731861524480 :=
  splitCell unit140 unit405

private theorem outer0 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -290566677348946⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer1 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-290566677348946, -289998053714212⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer2 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -289998053714212⟩ 97559226927913369600 :=
  splitCell outer0 outer1

private theorem outer3 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-289998053714212, -288860806444745⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer4 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -288860806444745⟩ 97559226927913369600 :=
  splitCell outer2 outer3

private theorem outer5 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-288860806444745, -286586311905810⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer6 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -286586311905810⟩ 97559226927913369600 :=
  splitCell outer4 outer5

private theorem outer7 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-286586311905810, -282037322827940⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer8 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -282037322827940⟩ 97559226927913369600 :=
  splitCell outer6 outer7

private theorem outer9 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-282037322827940, -279762828289005⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer10 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-279762828289005, -277488333750070⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer11 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-282037322827940, -277488333750070⟩ 97559226927913369600 :=
  splitCell outer9 outer10

private theorem outer12 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-277488333750070, -272939344672200⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer13 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-282037322827940, -272939344672200⟩ 97559226927913369600 :=
  splitCell outer11 outer12

private theorem outer14 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -272939344672200⟩ 97559226927913369600 :=
  splitCell outer8 outer13

private theorem outer15 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-272939344672200, -270664850133265⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer16 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-270664850133265, -269527602863798⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer17 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-269527602863798, -268390355594330⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer18 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-270664850133265, -268390355594330⟩ 97559226927913369600 :=
  splitCell outer16 outer17

private theorem outer19 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-272939344672200, -268390355594330⟩ 97559226927913369600 :=
  splitCell outer15 outer18

private theorem outer20 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-268390355594330, -267253108324863⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer21 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-267253108324863, -266115861055395⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer22 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-268390355594330, -266115861055395⟩ 97559226927913369600 :=
  splitCell outer20 outer21

private theorem outer23 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-266115861055395, -264978613785928⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer24 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-264978613785928, -263841366516460⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer25 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-266115861055395, -263841366516460⟩ 97559226927913369600 :=
  splitCell outer23 outer24

private theorem outer26 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-268390355594330, -263841366516460⟩ 97559226927913369600 :=
  splitCell outer22 outer25

private theorem outer27 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-272939344672200, -263841366516460⟩ 97559226927913369600 :=
  splitCell outer19 outer26

private theorem outer28 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-263841366516460, -261566871977525⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer29 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-261566871977525, -259292377438590⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer30 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-263841366516460, -259292377438590⟩ 97559226927913369600 :=
  splitCell outer28 outer29

private theorem outer31 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-259292377438590, -257017882899655⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer32 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-257017882899655, -254743388360720⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer33 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-259292377438590, -254743388360720⟩ 97559226927913369600 :=
  splitCell outer31 outer32

private theorem outer34 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-263841366516460, -254743388360720⟩ 97559226927913369600 :=
  splitCell outer30 outer33

private theorem outer35 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-272939344672200, -254743388360720⟩ 97559226927913369600 :=
  splitCell outer27 outer34

private theorem outer36 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -254743388360720⟩ 97559226927913369600 :=
  splitCell outer14 outer35

private theorem outer37 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-254743388360720, -250194399282850⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer38 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-250194399282850, -245645410204980⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer39 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-254743388360720, -245645410204980⟩ 97559226927913369600 :=
  splitCell outer37 outer38

private theorem outer40 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-245645410204980, -243370915666045⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer41 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-243370915666045, -241096421127110⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer42 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-245645410204980, -241096421127110⟩ 97559226927913369600 :=
  splitCell outer40 outer41

private theorem outer43 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-241096421127110, -238821926588175⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer44 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-238821926588175, -237684679318708⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer45 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-237684679318708, -236547432049240⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer46 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-238821926588175, -236547432049240⟩ 97559226927913369600 :=
  splitCell outer44 outer45

private theorem outer47 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-241096421127110, -236547432049240⟩ 97559226927913369600 :=
  splitCell outer43 outer46

private theorem outer48 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-245645410204980, -236547432049240⟩ 97559226927913369600 :=
  splitCell outer42 outer47

private theorem outer49 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-254743388360720, -236547432049240⟩ 97559226927913369600 :=
  splitCell outer39 outer48

private theorem outer50 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-236547432049240, -235410184779773⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer51 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-235410184779773, -234272937510305⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer52 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-236547432049240, -234272937510305⟩ 97559226927913369600 :=
  splitCell outer50 outer51

private theorem outer53 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-234272937510305, -233135690240838⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer54 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-233135690240838, -231998442971370⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer55 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-234272937510305, -231998442971370⟩ 97559226927913369600 :=
  splitCell outer53 outer54

private theorem outer56 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-236547432049240, -231998442971370⟩ 97559226927913369600 :=
  splitCell outer52 outer55

private theorem outer57 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-231998442971370, -230861195701903⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer58 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-230861195701903, -229723948432435⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer59 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-231998442971370, -229723948432435⟩ 97559226927913369600 :=
  splitCell outer57 outer58

private theorem outer60 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-229723948432435, -228586701162968⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer61 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-228586701162968, -227449453893500⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer62 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-229723948432435, -227449453893500⟩ 97559226927913369600 :=
  splitCell outer60 outer61

private theorem outer63 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-231998442971370, -227449453893500⟩ 97559226927913369600 :=
  splitCell outer59 outer62

private theorem outer64 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-236547432049240, -227449453893500⟩ 97559226927913369600 :=
  splitCell outer56 outer63

private theorem outer65 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-227449453893500, -225174959354565⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer66 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-225174959354565, -222900464815630⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer67 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-227449453893500, -222900464815630⟩ 97559226927913369600 :=
  splitCell outer65 outer66

private theorem outer68 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-222900464815630, -218351475737760⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer69 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-227449453893500, -218351475737760⟩ 97559226927913369600 :=
  splitCell outer67 outer68

private theorem outer70 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-236547432049240, -218351475737760⟩ 97559226927913369600 :=
  splitCell outer64 outer69

private theorem outer71 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-254743388360720, -218351475737760⟩ 97559226927913369600 :=
  splitCell outer49 outer70

private theorem outer72 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -218351475737760⟩ 97559226927913369600 :=
  splitCell outer36 outer71

private theorem outer73 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-218351475737760, -213802486659890⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer74 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-213802486659890, -209253497582020⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer75 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-218351475737760, -209253497582020⟩ 97559226927913369600 :=
  splitCell outer73 outer74

private theorem outer76 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-209253497582020, -200155519426280⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer77 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-218351475737760, -200155519426280⟩ 97559226927913369600 :=
  splitCell outer75 outer76

private theorem outer78 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-200155519426280, -191057541270540⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer79 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-191057541270540, -181959563114800⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer80 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-200155519426280, -181959563114800⟩ 97559226927913369600 :=
  splitCell outer78 outer79

private theorem outer81 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-218351475737760, -181959563114800⟩ 97559226927913369600 :=
  splitCell outer77 outer80

private theorem outer82 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-181959563114800, -172861584959060⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer83 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-172861584959060, -163763606803320⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer84 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-181959563114800, -163763606803320⟩ 97559226927913369600 :=
  splitCell outer82 outer83

private theorem outer85 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-163763606803320, -154665628647580⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer86 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-154665628647580, -150116639569710⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer87 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-150116639569710, -147842145030775⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer88 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-147842145030775, -145567650491840⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer89 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-150116639569710, -145567650491840⟩ 97559226927913369600 :=
  splitCell outer87 outer88

private theorem outer90 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-154665628647580, -145567650491840⟩ 97559226927913369600 :=
  splitCell outer86 outer89

private theorem outer91 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-163763606803320, -145567650491840⟩ 97559226927913369600 :=
  splitCell outer85 outer90

private theorem outer92 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-181959563114800, -145567650491840⟩ 97559226927913369600 :=
  splitCell outer84 outer91

private theorem outer93 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-218351475737760, -145567650491840⟩ 97559226927913369600 :=
  splitCell outer81 outer92

private theorem outer94 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, -145567650491840⟩ 97559226927913369600 :=
  splitCell outer72 outer93

private theorem outer95 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-145567650491840, -143293155952905⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer96 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-143293155952905, -141018661413970⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer97 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-145567650491840, -141018661413970⟩ 97559226927913369600 :=
  splitCell outer95 outer96

private theorem outer98 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-141018661413970, -138744166875035⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer99 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-138744166875035, -136469672336100⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer100 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-141018661413970, -136469672336100⟩ 97559226927913369600 :=
  splitCell outer98 outer99

private theorem outer101 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-145567650491840, -136469672336100⟩ 97559226927913369600 :=
  splitCell outer97 outer100

private theorem outer102 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-136469672336100, -131920683258230⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer103 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-131920683258230, -127371694180360⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer104 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-136469672336100, -127371694180360⟩ 97559226927913369600 :=
  splitCell outer102 outer103

private theorem outer105 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-145567650491840, -127371694180360⟩ 97559226927913369600 :=
  splitCell outer101 outer104

private theorem outer106 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-127371694180360, -118273716024620⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer107 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-118273716024620, -109175737868880⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer108 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-127371694180360, -109175737868880⟩ 97559226927913369600 :=
  splitCell outer106 outer107

private theorem outer109 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-145567650491840, -109175737868880⟩ 97559226927913369600 :=
  splitCell outer105 outer108

private theorem outer110 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-109175737868880, -90979781557400⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer111 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-90979781557400, -72783825245920⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer112 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-109175737868880, -72783825245920⟩ 97559226927913369600 :=
  splitCell outer110 outer111

private theorem outer113 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-145567650491840, -72783825245920⟩ 97559226927913369600 :=
  splitCell outer109 outer112

private theorem outer114 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-72783825245920, -63685847090180⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer115 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-63685847090180, -54587868934440⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer116 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-72783825245920, -54587868934440⟩ 97559226927913369600 :=
  splitCell outer114 outer115

private theorem outer117 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-54587868934440, -50038879856570⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer118 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-50038879856570, -47764385317635⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer119 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-47764385317635, -45489890778700⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer120 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-50038879856570, -45489890778700⟩ 97559226927913369600 :=
  splitCell outer118 outer119

private theorem outer121 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-54587868934440, -45489890778700⟩ 97559226927913369600 :=
  splitCell outer117 outer120

private theorem outer122 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-45489890778700, -43215396239765⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer123 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-43215396239765, -40940901700830⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer124 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-45489890778700, -40940901700830⟩ 97559226927913369600 :=
  splitCell outer122 outer123

private theorem outer125 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-40940901700830, -38666407161895⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer126 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-38666407161895, -36391912622960⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer127 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-40940901700830, -36391912622960⟩ 97559226927913369600 :=
  splitCell outer125 outer126

private theorem outer128 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-45489890778700, -36391912622960⟩ 97559226927913369600 :=
  splitCell outer124 outer127

private theorem outer129 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-54587868934440, -36391912622960⟩ 97559226927913369600 :=
  splitCell outer121 outer128

private theorem outer130 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-72783825245920, -36391912622960⟩ 97559226927913369600 :=
  splitCell outer116 outer129

private theorem outer131 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-36391912622960, -27293934467220⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer132 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-27293934467220, -18195956311480⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer133 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-36391912622960, -18195956311480⟩ 97559226927913369600 :=
  splitCell outer131 outer132

private theorem outer134 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-18195956311480, -9097978155740⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer135 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-9097978155740, 0⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer136 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-18195956311480, 0⟩ 97559226927913369600 :=
  splitCell outer134 outer135

private theorem outer137 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-36391912622960, 0⟩ 97559226927913369600 :=
  splitCell outer133 outer136

private theorem outer138 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-72783825245920, 0⟩ 97559226927913369600 :=
  splitCell outer130 outer137

private theorem outer139 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-145567650491840, 0⟩ 97559226927913369600 :=
  splitCell outer113 outer138

private theorem outer140 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, 0⟩ 97559226927913369600 :=
  splitCell outer94 outer139

private theorem outer141 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨0, 9097978155739⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer142 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨9097978155739, 13646967233609⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer143 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨13646967233609, 18195956311479⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer144 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨9097978155739, 18195956311479⟩ 97559226927913369600 :=
  splitCell outer142 outer143

private theorem outer145 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨0, 18195956311479⟩ 97559226927913369600 :=
  splitCell outer141 outer144

private theorem outer146 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨18195956311479, 20470450850414⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer147 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨20470450850414, 22744945389349⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer148 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨18195956311479, 22744945389349⟩ 97559226927913369600 :=
  splitCell outer146 outer147

private theorem outer149 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨22744945389349, 23882192658816⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer150 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨23882192658816, 25019439928284⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer151 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨22744945389349, 25019439928284⟩ 97559226927913369600 :=
  splitCell outer149 outer150

private theorem outer152 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨25019439928284, 26156687197751⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer153 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨26156687197751, 27293934467219⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer154 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨25019439928284, 27293934467219⟩ 97559226927913369600 :=
  splitCell outer152 outer153

private theorem outer155 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨22744945389349, 27293934467219⟩ 97559226927913369600 :=
  splitCell outer151 outer154

private theorem outer156 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨18195956311479, 27293934467219⟩ 97559226927913369600 :=
  splitCell outer148 outer155

private theorem outer157 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨27293934467219, 28431181736686⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer158 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨28431181736686, 29568429006154⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer159 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨27293934467219, 29568429006154⟩ 97559226927913369600 :=
  splitCell outer157 outer158

private theorem outer160 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨29568429006154, 30705676275621⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer161 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨30705676275621, 31842923545089⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer162 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨29568429006154, 31842923545089⟩ 97559226927913369600 :=
  splitCell outer160 outer161

private theorem outer163 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨27293934467219, 31842923545089⟩ 97559226927913369600 :=
  splitCell outer159 outer162

private theorem outer164 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨31842923545089, 34117418084024⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer165 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨34117418084024, 36391912622959⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer166 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨31842923545089, 36391912622959⟩ 97559226927913369600 :=
  splitCell outer164 outer165

private theorem outer167 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨27293934467219, 36391912622959⟩ 97559226927913369600 :=
  splitCell outer163 outer166

private theorem outer168 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨18195956311479, 36391912622959⟩ 97559226927913369600 :=
  splitCell outer156 outer167

private theorem outer169 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨0, 36391912622959⟩ 97559226927913369600 :=
  splitCell outer145 outer168

private theorem outer170 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨36391912622959, 40940901700829⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer171 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨40940901700829, 45489890778699⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer172 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨36391912622959, 45489890778699⟩ 97559226927913369600 :=
  splitCell outer170 outer171

private theorem outer173 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨45489890778699, 54587868934439⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer174 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨36391912622959, 54587868934439⟩ 97559226927913369600 :=
  splitCell outer172 outer173

private theorem outer175 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨54587868934439, 63685847090179⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer176 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨63685847090179, 72783825245919⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer177 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨54587868934439, 72783825245919⟩ 97559226927913369600 :=
  splitCell outer175 outer176

private theorem outer178 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨36391912622959, 72783825245919⟩ 97559226927913369600 :=
  splitCell outer174 outer177

private theorem outer179 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨0, 72783825245919⟩ 97559226927913369600 :=
  splitCell outer169 outer178

private theorem outer180 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨72783825245919, 77332814323789⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer181 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨77332814323789, 81881803401659⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer182 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨72783825245919, 81881803401659⟩ 97559226927913369600 :=
  splitCell outer180 outer181

private theorem outer183 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨81881803401659, 84156297940594⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer184 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨84156297940594, 86430792479529⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer185 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨81881803401659, 86430792479529⟩ 97559226927913369600 :=
  splitCell outer183 outer184

private theorem outer186 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨86430792479529, 88705287018464⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer187 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨88705287018464, 90979781557399⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer188 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨86430792479529, 90979781557399⟩ 97559226927913369600 :=
  splitCell outer186 outer187

private theorem outer189 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨81881803401659, 90979781557399⟩ 97559226927913369600 :=
  splitCell outer185 outer188

private theorem outer190 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨72783825245919, 90979781557399⟩ 97559226927913369600 :=
  splitCell outer182 outer189

private theorem outer191 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨90979781557399, 95528770635269⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer192 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨95528770635269, 100077759713139⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer193 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨90979781557399, 100077759713139⟩ 97559226927913369600 :=
  splitCell outer191 outer192

private theorem outer194 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨100077759713139, 109175737868879⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer195 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨90979781557399, 109175737868879⟩ 97559226927913369600 :=
  splitCell outer193 outer194

private theorem outer196 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨72783825245919, 109175737868879⟩ 97559226927913369600 :=
  splitCell outer190 outer195

private theorem outer197 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨109175737868879, 127371694180359⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer198 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨127371694180359, 145567650491839⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer199 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨109175737868879, 145567650491839⟩ 97559226927913369600 :=
  splitCell outer197 outer198

private theorem outer200 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨72783825245919, 145567650491839⟩ 97559226927913369600 :=
  splitCell outer196 outer199

private theorem outer201 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨0, 145567650491839⟩ 97559226927913369600 :=
  splitCell outer179 outer200

private theorem outer202 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨145567650491839, 163763606803319⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer203 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨163763606803319, 172861584959059⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer204 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨172861584959059, 181959563114799⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer205 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨163763606803319, 181959563114799⟩ 97559226927913369600 :=
  splitCell outer203 outer204

private theorem outer206 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨145567650491839, 181959563114799⟩ 97559226927913369600 :=
  splitCell outer202 outer205

private theorem outer207 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨181959563114799, 186508552192669⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer208 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨186508552192669, 191057541270539⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer209 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨181959563114799, 191057541270539⟩ 97559226927913369600 :=
  splitCell outer207 outer208

private theorem outer210 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨191057541270539, 193332035809474⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer211 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨193332035809474, 195606530348409⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer212 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨191057541270539, 195606530348409⟩ 97559226927913369600 :=
  splitCell outer210 outer211

private theorem outer213 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨195606530348409, 197881024887344⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer214 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨197881024887344, 199018272156811⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer215 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨199018272156811, 200155519426279⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer216 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨197881024887344, 200155519426279⟩ 97559226927913369600 :=
  splitCell outer214 outer215

private theorem outer217 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨195606530348409, 200155519426279⟩ 97559226927913369600 :=
  splitCell outer213 outer216

private theorem outer218 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨191057541270539, 200155519426279⟩ 97559226927913369600 :=
  splitCell outer212 outer217

private theorem outer219 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨181959563114799, 200155519426279⟩ 97559226927913369600 :=
  splitCell outer209 outer218

private theorem outer220 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨200155519426279, 201292766695746⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer221 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨201292766695746, 202430013965214⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer222 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨200155519426279, 202430013965214⟩ 97559226927913369600 :=
  splitCell outer220 outer221

private theorem outer223 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨202430013965214, 203567261234681⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer224 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨203567261234681, 204704508504149⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer225 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨202430013965214, 204704508504149⟩ 97559226927913369600 :=
  splitCell outer223 outer224

private theorem outer226 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨200155519426279, 204704508504149⟩ 97559226927913369600 :=
  splitCell outer222 outer225

private theorem outer227 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨204704508504149, 205841755773616⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer228 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨205841755773616, 206979003043084⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer229 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨204704508504149, 206979003043084⟩ 97559226927913369600 :=
  splitCell outer227 outer228

private theorem outer230 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨206979003043084, 207547626677817⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer231 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨207547626677817, 208116250312551⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer232 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨206979003043084, 208116250312551⟩ 97559226927913369600 :=
  splitCell outer230 outer231

private theorem outer233 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨208116250312551, 208684873947285⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer234 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨208684873947285, 209253497582019⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer235 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨208116250312551, 209253497582019⟩ 97559226927913369600 :=
  splitCell outer233 outer234

private theorem outer236 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨206979003043084, 209253497582019⟩ 97559226927913369600 :=
  splitCell outer232 outer235

private theorem outer237 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨204704508504149, 209253497582019⟩ 97559226927913369600 :=
  splitCell outer229 outer236

private theorem outer238 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨200155519426279, 209253497582019⟩ 97559226927913369600 :=
  splitCell outer226 outer237

private theorem outer239 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨209253497582019, 209822121216752⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer240 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨209822121216752, 210106433034119⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer241 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨210106433034119, 210390744851486⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer242 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨209822121216752, 210390744851486⟩ 97559226927913369600 :=
  splitCell outer240 outer241

private theorem outer243 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨209253497582019, 210390744851486⟩ 97559226927913369600 :=
  splitCell outer239 outer242

private theorem outer244 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨210390744851486, 210675056668853⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer245 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨210675056668853, 210959368486220⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer246 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨210390744851486, 210959368486220⟩ 97559226927913369600 :=
  splitCell outer244 outer245

private theorem outer247 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨210959368486220, 211243680303587⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer248 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨211243680303587, 211527992120954⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer249 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨210959368486220, 211527992120954⟩ 97559226927913369600 :=
  splitCell outer247 outer248

private theorem outer250 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨210390744851486, 211527992120954⟩ 97559226927913369600 :=
  splitCell outer246 outer249

private theorem outer251 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨209253497582019, 211527992120954⟩ 97559226927913369600 :=
  splitCell outer243 outer250

private theorem outer252 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨211527992120954, 212096615755687⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer253 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨212096615755687, 212665239390421⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer254 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨211527992120954, 212665239390421⟩ 97559226927913369600 :=
  splitCell outer252 outer253

private theorem outer255 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨212665239390421, 213233863025155⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer256 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨213233863025155, 213802486659889⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer257 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨212665239390421, 213802486659889⟩ 97559226927913369600 :=
  splitCell outer255 outer256

private theorem outer258 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨211527992120954, 213802486659889⟩ 97559226927913369600 :=
  splitCell outer254 outer257

private theorem outer259 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨209253497582019, 213802486659889⟩ 97559226927913369600 :=
  splitCell outer251 outer258

private theorem outer260 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨213802486659889, 214939733929356⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer261 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨214939733929356, 216076981198824⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer262 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨213802486659889, 216076981198824⟩ 97559226927913369600 :=
  splitCell outer260 outer261

private theorem outer263 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨216076981198824, 217214228468291⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer264 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨217214228468291, 217782852103025⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer265 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨217782852103025, 218351475737759⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer266 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨217214228468291, 218351475737759⟩ 97559226927913369600 :=
  splitCell outer264 outer265

private theorem outer267 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨216076981198824, 218351475737759⟩ 97559226927913369600 :=
  splitCell outer263 outer266

private theorem outer268 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨213802486659889, 218351475737759⟩ 97559226927913369600 :=
  splitCell outer262 outer267

private theorem outer269 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨209253497582019, 218351475737759⟩ 97559226927913369600 :=
  splitCell outer259 outer268

private theorem outer270 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨200155519426279, 218351475737759⟩ 97559226927913369600 :=
  splitCell outer238 outer269

private theorem outer271 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨181959563114799, 218351475737759⟩ 97559226927913369600 :=
  splitCell outer219 outer270

private theorem outer272 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨145567650491839, 218351475737759⟩ 97559226927913369600 :=
  splitCell outer206 outer271

private theorem outer273 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 218920099372492⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer274 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218920099372492, 219062255281175⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer275 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219062255281175, 219204411189859⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer276 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218920099372492, 219204411189859⟩ 97559226927913369600 :=
  splitCell outer274 outer275

private theorem outer277 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219204411189859, 219346567098542⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer278 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219346567098542, 219488723007226⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer279 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219204411189859, 219488723007226⟩ 97559226927913369600 :=
  splitCell outer277 outer278

private theorem outer280 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218920099372492, 219488723007226⟩ 97559226927913369600 :=
  splitCell outer276 outer279

private theorem outer281 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 219488723007226⟩ 97559226927913369600 :=
  splitCell outer273 outer280

private theorem outer282 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219488723007226, 219773034824593⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer283 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219773034824593, 220057346641960⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer284 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219488723007226, 220057346641960⟩ 97559226927913369600 :=
  splitCell outer282 outer283

private theorem outer285 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨220057346641960, 220625970276694⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer286 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨219488723007226, 220625970276694⟩ 97559226927913369600 :=
  splitCell outer284 outer285

private theorem outer287 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 220625970276694⟩ 97559226927913369600 :=
  splitCell outer281 outer286

private theorem outer288 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨220625970276694, 221763217546161⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer289 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨221763217546161, 222900464815629⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer290 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨220625970276694, 222900464815629⟩ 97559226927913369600 :=
  splitCell outer288 outer289

private theorem outer291 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 222900464815629⟩ 97559226927913369600 :=
  splitCell outer287 outer290

private theorem outer292 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨222900464815629, 225174959354564⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer293 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨225174959354564, 227449453893499⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer294 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨222900464815629, 227449453893499⟩ 97559226927913369600 :=
  splitCell outer292 outer293

private theorem outer295 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 227449453893499⟩ 97559226927913369600 :=
  splitCell outer291 outer294

private theorem outer296 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨227449453893499, 231998442971369⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer297 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨231998442971369, 236547432049239⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer298 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨227449453893499, 236547432049239⟩ 97559226927913369600 :=
  splitCell outer296 outer297

private theorem outer299 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 236547432049239⟩ 97559226927913369600 :=
  splitCell outer295 outer298

private theorem outer300 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨236547432049239, 241096421127109⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer301 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨241096421127109, 243370915666044⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer302 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨243370915666044, 244508162935511⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer303 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨244508162935511, 245645410204979⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer304 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨243370915666044, 245645410204979⟩ 97559226927913369600 :=
  splitCell outer302 outer303

private theorem outer305 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨241096421127109, 245645410204979⟩ 97559226927913369600 :=
  splitCell outer301 outer304

private theorem outer306 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨236547432049239, 245645410204979⟩ 97559226927913369600 :=
  splitCell outer300 outer305

private theorem outer307 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨245645410204979, 246214033839712⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer308 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨246214033839712, 246782657474446⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer309 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨245645410204979, 246782657474446⟩ 97559226927913369600 :=
  splitCell outer307 outer308

private theorem outer310 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨246782657474446, 247351281109180⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer311 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨247351281109180, 247919904743914⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer312 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨246782657474446, 247919904743914⟩ 97559226927913369600 :=
  splitCell outer310 outer311

private theorem outer313 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨245645410204979, 247919904743914⟩ 97559226927913369600 :=
  splitCell outer309 outer312

private theorem outer314 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨247919904743914, 248204216561280⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer315 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨248204216561280, 248488528378647⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer316 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨247919904743914, 248488528378647⟩ 97559226927913369600 :=
  splitCell outer314 outer315

private theorem outer317 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨248488528378647, 248772840196014⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer318 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨248772840196014, 249057152013381⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer319 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨248488528378647, 249057152013381⟩ 97559226927913369600 :=
  splitCell outer317 outer318

private theorem outer320 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨247919904743914, 249057152013381⟩ 97559226927913369600 :=
  splitCell outer316 outer319

private theorem outer321 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249057152013381, 249341463830748⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer322 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249341463830748, 249625775648115⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer323 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249057152013381, 249625775648115⟩ 97559226927913369600 :=
  splitCell outer321 outer322

private theorem outer324 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249625775648115, 249767931556798⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer325 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249767931556798, 249910087465482⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer326 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249625775648115, 249910087465482⟩ 97559226927913369600 :=
  splitCell outer324 outer325

private theorem outer327 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249910087465482, 250052243374165⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer328 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250052243374165, 250194399282849⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer329 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249910087465482, 250194399282849⟩ 97559226927913369600 :=
  splitCell outer327 outer328

private theorem outer330 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249625775648115, 250194399282849⟩ 97559226927913369600 :=
  splitCell outer326 outer329

private theorem outer331 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨249057152013381, 250194399282849⟩ 97559226927913369600 :=
  splitCell outer323 outer330

private theorem outer332 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨247919904743914, 250194399282849⟩ 97559226927913369600 :=
  splitCell outer320 outer331

private theorem outer333 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨245645410204979, 250194399282849⟩ 97559226927913369600 :=
  splitCell outer313 outer332

private theorem outer334 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250194399282849, 250336555191532⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer335 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250336555191532, 250478711100215⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer336 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250194399282849, 250478711100215⟩ 97559226927913369600 :=
  splitCell outer334 outer335

private theorem outer337 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250478711100215, 250620867008898⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer338 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250620867008898, 250763022917582⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer339 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250478711100215, 250763022917582⟩ 97559226927913369600 :=
  splitCell outer337 outer338

private theorem outer340 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250194399282849, 250763022917582⟩ 97559226927913369600 :=
  splitCell outer336 outer339

private theorem outer341 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250763022917582, 250905178826265⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer342 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250905178826265, 251047334734949⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer343 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250763022917582, 251047334734949⟩ 97559226927913369600 :=
  splitCell outer341 outer342

private theorem outer344 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251047334734949, 251118412689290⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer345 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251118412689290, 251189490643632⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer346 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251047334734949, 251189490643632⟩ 97559226927913369600 :=
  splitCell outer344 outer345

private theorem outer347 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251189490643632, 251260568597974⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer348 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251260568597974, 251331646552316⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer349 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251189490643632, 251331646552316⟩ 97559226927913369600 :=
  splitCell outer347 outer348

private theorem outer350 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251047334734949, 251331646552316⟩ 97559226927913369600 :=
  splitCell outer346 outer349

private theorem outer351 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250763022917582, 251331646552316⟩ 97559226927913369600 :=
  splitCell outer343 outer350

private theorem outer352 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250194399282849, 251331646552316⟩ 97559226927913369600 :=
  splitCell outer340 outer351

private theorem outer353 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251331646552316, 251402724506657⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer354 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251402724506657, 251473802460999⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer355 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251331646552316, 251473802460999⟩ 97559226927913369600 :=
  splitCell outer353 outer354

private theorem outer356 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251473802460999, 251544880415341⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer357 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251544880415341, 251615958369683⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer358 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251473802460999, 251615958369683⟩ 97559226927913369600 :=
  splitCell outer356 outer357

private theorem outer359 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251331646552316, 251615958369683⟩ 97559226927913369600 :=
  splitCell outer355 outer358

private theorem outer360 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251615958369683, 251687036324024⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer361 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251687036324024, 251758114278366⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer362 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251615958369683, 251758114278366⟩ 97559226927913369600 :=
  splitCell outer360 outer361

private theorem outer363 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251758114278366, 251829192232708⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer364 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251829192232708, 251900270187050⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer365 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251758114278366, 251900270187050⟩ 97559226927913369600 :=
  splitCell outer363 outer364

private theorem outer366 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251615958369683, 251900270187050⟩ 97559226927913369600 :=
  splitCell outer362 outer365

private theorem outer367 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251331646552316, 251900270187050⟩ 97559226927913369600 :=
  splitCell outer359 outer366

private theorem outer368 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251900270187050, 251971348141391⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer369 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251971348141391, 252042426095733⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer370 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251900270187050, 252042426095733⟩ 97559226927913369600 :=
  splitCell outer368 outer369

private theorem outer371 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252042426095733, 252113504050075⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer372 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252113504050075, 252184582004417⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer373 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252042426095733, 252184582004417⟩ 97559226927913369600 :=
  splitCell outer371 outer372

private theorem outer374 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251900270187050, 252184582004417⟩ 97559226927913369600 :=
  splitCell outer370 outer373

private theorem outer375 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252184582004417, 252255659958758⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer376 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252255659958758, 252326737913100⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer377 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252184582004417, 252326737913100⟩ 97559226927913369600 :=
  splitCell outer375 outer376

private theorem outer378 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252326737913100, 252397815867442⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer379 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252397815867442, 252433354844613⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer380 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252433354844613, 252468893821784⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer381 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252397815867442, 252468893821784⟩ 97559226927913369600 :=
  splitCell outer379 outer380

private theorem outer382 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252326737913100, 252468893821784⟩ 97559226927913369600 :=
  splitCell outer378 outer381

private theorem outer383 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252184582004417, 252468893821784⟩ 97559226927913369600 :=
  splitCell outer377 outer382

private theorem outer384 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251900270187050, 252468893821784⟩ 97559226927913369600 :=
  splitCell outer374 outer383

private theorem outer385 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨251331646552316, 252468893821784⟩ 97559226927913369600 :=
  splitCell outer367 outer384

private theorem outer386 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250194399282849, 252468893821784⟩ 97559226927913369600 :=
  splitCell outer352 outer385

private theorem outer387 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252468893821784, 252504432798954⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer388 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252504432798954, 252539971776125⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer389 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252468893821784, 252539971776125⟩ 97559226927913369600 :=
  splitCell outer387 outer388

private theorem outer390 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252539971776125, 252575510753296⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer391 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252575510753296, 252611049730467⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer392 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252539971776125, 252611049730467⟩ 97559226927913369600 :=
  splitCell outer390 outer391

private theorem outer393 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252468893821784, 252611049730467⟩ 97559226927913369600 :=
  splitCell outer389 outer392

private theorem outer394 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252611049730467, 252646588707637⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer395 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252646588707637, 252682127684808⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer396 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252611049730467, 252682127684808⟩ 97559226927913369600 :=
  splitCell outer394 outer395

private theorem outer397 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252682127684808, 252717666661979⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer398 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252717666661979, 252753205639150⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer399 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252682127684808, 252753205639150⟩ 97559226927913369600 :=
  splitCell outer397 outer398

private theorem outer400 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252611049730467, 252753205639150⟩ 97559226927913369600 :=
  splitCell outer396 outer399

private theorem outer401 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252468893821784, 252753205639150⟩ 97559226927913369600 :=
  splitCell outer393 outer400

private theorem outer402 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252753205639150, 252788744616320⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer403 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252788744616320, 252824283593491⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer404 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252753205639150, 252824283593491⟩ 97559226927913369600 :=
  splitCell outer402 outer403

private theorem outer405 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252824283593491, 252859822570662⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer406 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252859822570662, 252895361547833⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer407 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252824283593491, 252895361547833⟩ 97559226927913369600 :=
  splitCell outer405 outer406

private theorem outer408 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252753205639150, 252895361547833⟩ 97559226927913369600 :=
  splitCell outer404 outer407

private theorem outer409 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252895361547833, 252930900525004⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer410 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252930900525004, 252966439502175⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer411 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252895361547833, 252966439502175⟩ 97559226927913369600 :=
  splitCell outer409 outer410

private theorem outer412 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252966439502175, 253001978479346⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer413 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253001978479346, 253037517456517⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer414 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252966439502175, 253037517456517⟩ 97559226927913369600 :=
  splitCell outer412 outer413

private theorem outer415 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252895361547833, 253037517456517⟩ 97559226927913369600 :=
  splitCell outer411 outer414

private theorem outer416 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252753205639150, 253037517456517⟩ 97559226927913369600 :=
  splitCell outer408 outer415

private theorem outer417 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252468893821784, 253037517456517⟩ 97559226927913369600 :=
  splitCell outer401 outer416

private theorem outer418 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253037517456517, 253073056433687⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer419 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253073056433687, 253108595410858⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer420 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253037517456517, 253108595410858⟩ 97559226927913369600 :=
  splitCell outer418 outer419

private theorem outer421 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253108595410858, 253144134388029⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer422 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253144134388029, 253179673365200⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer423 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253108595410858, 253179673365200⟩ 97559226927913369600 :=
  splitCell outer421 outer422

private theorem outer424 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253037517456517, 253179673365200⟩ 97559226927913369600 :=
  splitCell outer420 outer423

private theorem outer425 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253179673365200, 253215212342371⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer426 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253215212342371, 253250751319542⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer427 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253179673365200, 253250751319542⟩ 97559226927913369600 :=
  splitCell outer425 outer426

private theorem outer428 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253250751319542, 253286290296713⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer429 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253286290296713, 253321829273884⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer430 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253250751319542, 253321829273884⟩ 97559226927913369600 :=
  splitCell outer428 outer429

private theorem outer431 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253179673365200, 253321829273884⟩ 97559226927913369600 :=
  splitCell outer427 outer430

private theorem outer432 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253037517456517, 253321829273884⟩ 97559226927913369600 :=
  splitCell outer424 outer431

private theorem outer433 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253321829273884, 253357368251054⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer434 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253357368251054, 253392907228225⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer435 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253321829273884, 253392907228225⟩ 97559226927913369600 :=
  splitCell outer433 outer434

private theorem outer436 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253392907228225, 253428446205396⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer437 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253428446205396, 253463985182567⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer438 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253392907228225, 253463985182567⟩ 97559226927913369600 :=
  splitCell outer436 outer437

private theorem outer439 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253321829273884, 253463985182567⟩ 97559226927913369600 :=
  splitCell outer435 outer438

private theorem outer440 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253463985182567, 253499524159738⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer441 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253499524159738, 253535063136909⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer442 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253463985182567, 253535063136909⟩ 97559226927913369600 :=
  splitCell outer440 outer441

private theorem outer443 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253535063136909, 253570602114080⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer444 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253570602114080, 253606141091251⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer445 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253535063136909, 253606141091251⟩ 97559226927913369600 :=
  splitCell outer443 outer444

private theorem outer446 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253463985182567, 253606141091251⟩ 97559226927913369600 :=
  splitCell outer442 outer445

private theorem outer447 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253321829273884, 253606141091251⟩ 97559226927913369600 :=
  splitCell outer439 outer446

private theorem outer448 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253037517456517, 253606141091251⟩ 97559226927913369600 :=
  splitCell outer432 outer447

private theorem outer449 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252468893821784, 253606141091251⟩ 97559226927913369600 :=
  splitCell outer417 outer448

private theorem outer450 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253606141091251, 253641680068421⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer451 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253641680068421, 253677219045592⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer452 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253606141091251, 253677219045592⟩ 97559226927913369600 :=
  splitCell outer450 outer451

private theorem outer453 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253677219045592, 253748296999934⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer454 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253606141091251, 253748296999934⟩ 97559226927913369600 :=
  splitCell outer452 outer453

private theorem outer455 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253748296999934, 253819374954276⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer456 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253819374954276, 253890452908618⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer457 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253748296999934, 253890452908618⟩ 97559226927913369600 :=
  splitCell outer455 outer456

private theorem outer458 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253606141091251, 253890452908618⟩ 97559226927913369600 :=
  splitCell outer454 outer457

private theorem outer459 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253890452908618, 253961530862959⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer460 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253961530862959, 254032608817301⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer461 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253890452908618, 254032608817301⟩ 97559226927913369600 :=
  splitCell outer459 outer460

private theorem outer462 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254032608817301, 254103686771643⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer463 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254103686771643, 254174764725985⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer464 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254032608817301, 254174764725985⟩ 97559226927913369600 :=
  splitCell outer462 outer463

private theorem outer465 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253890452908618, 254174764725985⟩ 97559226927913369600 :=
  splitCell outer461 outer464

private theorem outer466 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253606141091251, 254174764725985⟩ 97559226927913369600 :=
  splitCell outer458 outer465

private theorem outer467 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254174764725985, 254245842680326⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer468 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254245842680326, 254316920634668⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer469 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254174764725985, 254316920634668⟩ 97559226927913369600 :=
  splitCell outer467 outer468

private theorem outer470 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254316920634668, 254387998589010⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer471 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254387998589010, 254459076543352⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer472 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254316920634668, 254459076543352⟩ 97559226927913369600 :=
  splitCell outer470 outer471

private theorem outer473 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254174764725985, 254459076543352⟩ 97559226927913369600 :=
  splitCell outer469 outer472

private theorem outer474 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254459076543352, 254530154497693⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer475 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254530154497693, 254601232452035⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer476 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254459076543352, 254601232452035⟩ 97559226927913369600 :=
  splitCell outer474 outer475

private theorem outer477 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254601232452035, 254672310406377⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer478 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254672310406377, 254743388360719⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer479 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254601232452035, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer477 outer478

private theorem outer480 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254459076543352, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer476 outer479

private theorem outer481 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254174764725985, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer473 outer480

private theorem outer482 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨253606141091251, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer466 outer481

private theorem outer483 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨252468893821784, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer449 outer482

private theorem outer484 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨250194399282849, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer386 outer483

private theorem outer485 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨245645410204979, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer333 outer484

private theorem outer486 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨236547432049239, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer306 outer485

private theorem outer487 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 254743388360719⟩ 97559226927913369600 :=
  splitCell outer299 outer486

private theorem outer488 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 254814466315060⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer489 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254814466315060, 254885544269402⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer490 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 254885544269402⟩ 97559226927913369600 :=
  splitCell outer488 outer489

private theorem outer491 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254885544269402, 254956622223743⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer492 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254956622223743, 255027700178085⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer493 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254885544269402, 255027700178085⟩ 97559226927913369600 :=
  splitCell outer491 outer492

private theorem outer494 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 255027700178085⟩ 97559226927913369600 :=
  splitCell outer490 outer493

private theorem outer495 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255027700178085, 255098778132426⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer496 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255098778132426, 255169856086768⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer497 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255027700178085, 255169856086768⟩ 97559226927913369600 :=
  splitCell outer495 outer496

private theorem outer498 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255169856086768, 255312011995452⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer499 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255027700178085, 255312011995452⟩ 97559226927913369600 :=
  splitCell outer497 outer498

private theorem outer500 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 255312011995452⟩ 97559226927913369600 :=
  splitCell outer494 outer499

private theorem outer501 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255312011995452, 255454167904135⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer502 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255454167904135, 255596323812819⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer503 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255312011995452, 255596323812819⟩ 97559226927913369600 :=
  splitCell outer501 outer502

private theorem outer504 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255596323812819, 255738479721502⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer505 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255738479721502, 255880635630186⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer506 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255596323812819, 255880635630186⟩ 97559226927913369600 :=
  splitCell outer504 outer505

private theorem outer507 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255312011995452, 255880635630186⟩ 97559226927913369600 :=
  splitCell outer503 outer506

private theorem outer508 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 255880635630186⟩ 97559226927913369600 :=
  splitCell outer500 outer507

private theorem outer509 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255880635630186, 256022791538869⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer510 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256022791538869, 256164947447553⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer511 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255880635630186, 256164947447553⟩ 97559226927913369600 :=
  splitCell outer509 outer510

private theorem outer512 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256164947447553, 256307103356236⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer513 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256307103356236, 256449259264920⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer514 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256164947447553, 256449259264920⟩ 97559226927913369600 :=
  splitCell outer512 outer513

private theorem outer515 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255880635630186, 256449259264920⟩ 97559226927913369600 :=
  splitCell outer511 outer514

private theorem outer516 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256449259264920, 256591415173603⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer517 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256591415173603, 256733571082287⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer518 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256449259264920, 256733571082287⟩ 97559226927913369600 :=
  splitCell outer516 outer517

private theorem outer519 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256733571082287, 256875726990970⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer520 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256875726990970, 257017882899654⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer521 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256733571082287, 257017882899654⟩ 97559226927913369600 :=
  splitCell outer519 outer520

private theorem outer522 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨256449259264920, 257017882899654⟩ 97559226927913369600 :=
  splitCell outer518 outer521

private theorem outer523 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨255880635630186, 257017882899654⟩ 97559226927913369600 :=
  splitCell outer515 outer522

private theorem outer524 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 257017882899654⟩ 97559226927913369600 :=
  splitCell outer508 outer523

private theorem outer525 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257017882899654, 257160038808337⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer526 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257160038808337, 257302194717020⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer527 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257017882899654, 257302194717020⟩ 97559226927913369600 :=
  splitCell outer525 outer526

private theorem outer528 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257302194717020, 257586506534387⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer529 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257017882899654, 257586506534387⟩ 97559226927913369600 :=
  splitCell outer527 outer528

private theorem outer530 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257586506534387, 257870818351754⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer531 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257870818351754, 258155130169121⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer532 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257586506534387, 258155130169121⟩ 97559226927913369600 :=
  splitCell outer530 outer531

private theorem outer533 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257017882899654, 258155130169121⟩ 97559226927913369600 :=
  splitCell outer529 outer532

private theorem outer534 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨258155130169121, 258439441986488⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer535 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨258439441986488, 258723753803855⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer536 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨258155130169121, 258723753803855⟩ 97559226927913369600 :=
  splitCell outer534 outer535

private theorem outer537 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨258723753803855, 259008065621222⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer538 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259008065621222, 259292377438589⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer539 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨258723753803855, 259292377438589⟩ 97559226927913369600 :=
  splitCell outer537 outer538

private theorem outer540 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨258155130169121, 259292377438589⟩ 97559226927913369600 :=
  splitCell outer536 outer539

private theorem outer541 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨257017882899654, 259292377438589⟩ 97559226927913369600 :=
  splitCell outer533 outer540

private theorem outer542 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 259292377438589⟩ 97559226927913369600 :=
  splitCell outer524 outer541

private theorem outer543 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259292377438589, 259576689255955⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer544 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259576689255955, 259861001073322⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer545 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259292377438589, 259861001073322⟩ 97559226927913369600 :=
  splitCell outer543 outer544

private theorem outer546 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259861001073322, 260145312890689⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer547 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨260145312890689, 260429624708056⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer548 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259861001073322, 260429624708056⟩ 97559226927913369600 :=
  splitCell outer546 outer547

private theorem outer549 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259292377438589, 260429624708056⟩ 97559226927913369600 :=
  splitCell outer545 outer548

private theorem outer550 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨260429624708056, 260713936525423⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer551 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨260713936525423, 260998248342790⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer552 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨260429624708056, 260998248342790⟩ 97559226927913369600 :=
  splitCell outer550 outer551

private theorem outer553 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨260998248342790, 261282560160157⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer554 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨261282560160157, 261566871977524⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer555 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨260998248342790, 261566871977524⟩ 97559226927913369600 :=
  splitCell outer553 outer554

private theorem outer556 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨260429624708056, 261566871977524⟩ 97559226927913369600 :=
  splitCell outer552 outer555

private theorem outer557 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259292377438589, 261566871977524⟩ 97559226927913369600 :=
  splitCell outer549 outer556

private theorem outer558 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨261566871977524, 262135495612257⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer559 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨262135495612257, 262704119246991⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer560 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨261566871977524, 262704119246991⟩ 97559226927913369600 :=
  splitCell outer558 outer559

private theorem outer561 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨262704119246991, 263272742881725⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer562 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨263272742881725, 263841366516459⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer563 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨262704119246991, 263841366516459⟩ 97559226927913369600 :=
  splitCell outer561 outer562

private theorem outer564 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨261566871977524, 263841366516459⟩ 97559226927913369600 :=
  splitCell outer560 outer563

private theorem outer565 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨259292377438589, 263841366516459⟩ 97559226927913369600 :=
  splitCell outer557 outer564

private theorem outer566 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 263841366516459⟩ 97559226927913369600 :=
  splitCell outer542 outer565

private theorem outer567 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨263841366516459, 264409990151192⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer568 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨264409990151192, 264978613785926⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer569 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨263841366516459, 264978613785926⟩ 97559226927913369600 :=
  splitCell outer567 outer568

private theorem outer570 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨264978613785926, 265547237420660⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer571 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨265547237420660, 266115861055394⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer572 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨264978613785926, 266115861055394⟩ 97559226927913369600 :=
  splitCell outer570 outer571

private theorem outer573 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨263841366516459, 266115861055394⟩ 97559226927913369600 :=
  splitCell outer569 outer572

private theorem outer574 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨266115861055394, 266684484690127⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer575 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨266684484690127, 267253108324861⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer576 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨266115861055394, 267253108324861⟩ 97559226927913369600 :=
  splitCell outer574 outer575

private theorem outer577 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨267253108324861, 267821731959595⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer578 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨267821731959595, 268390355594329⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer579 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨267253108324861, 268390355594329⟩ 97559226927913369600 :=
  splitCell outer577 outer578

private theorem outer580 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨266115861055394, 268390355594329⟩ 97559226927913369600 :=
  splitCell outer576 outer579

private theorem outer581 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨263841366516459, 268390355594329⟩ 97559226927913369600 :=
  splitCell outer573 outer580

private theorem outer582 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨268390355594329, 268958979229062⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer583 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨268958979229062, 269243291046429⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer584 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨269243291046429, 269527602863796⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer585 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨268958979229062, 269527602863796⟩ 97559226927913369600 :=
  splitCell outer583 outer584

private theorem outer586 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨268390355594329, 269527602863796⟩ 97559226927913369600 :=
  splitCell outer582 outer585

private theorem outer587 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨269527602863796, 269811914681163⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer588 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨269811914681163, 270096226498530⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer589 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨269527602863796, 270096226498530⟩ 97559226927913369600 :=
  splitCell outer587 outer588

private theorem outer590 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270096226498530, 270238382407213⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer591 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270238382407213, 270380538315897⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer592 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270096226498530, 270380538315897⟩ 97559226927913369600 :=
  splitCell outer590 outer591

private theorem outer593 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270380538315897, 270522694224580⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer594 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270522694224580, 270664850133264⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer595 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270380538315897, 270664850133264⟩ 97559226927913369600 :=
  splitCell outer593 outer594

private theorem outer596 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270096226498530, 270664850133264⟩ 97559226927913369600 :=
  splitCell outer592 outer595

private theorem outer597 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨269527602863796, 270664850133264⟩ 97559226927913369600 :=
  splitCell outer589 outer596

private theorem outer598 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨268390355594329, 270664850133264⟩ 97559226927913369600 :=
  splitCell outer586 outer597

private theorem outer599 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270664850133264, 270807006041947⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer600 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270807006041947, 270949161950630⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer601 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270664850133264, 270949161950630⟩ 97559226927913369600 :=
  splitCell outer599 outer600

private theorem outer602 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270949161950630, 271091317859313⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer603 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271091317859313, 271233473767997⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer604 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270949161950630, 271233473767997⟩ 97559226927913369600 :=
  splitCell outer602 outer603

private theorem outer605 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270664850133264, 271233473767997⟩ 97559226927913369600 :=
  splitCell outer601 outer604

private theorem outer606 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271233473767997, 271375629676680⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer607 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271375629676680, 271517785585364⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer608 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271233473767997, 271517785585364⟩ 97559226927913369600 :=
  splitCell outer606 outer607

private theorem outer609 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271517785585364, 271659941494047⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer610 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271659941494047, 271802097402731⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer611 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271517785585364, 271802097402731⟩ 97559226927913369600 :=
  splitCell outer609 outer610

private theorem outer612 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271233473767997, 271802097402731⟩ 97559226927913369600 :=
  splitCell outer608 outer611

private theorem outer613 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270664850133264, 271802097402731⟩ 97559226927913369600 :=
  splitCell outer605 outer612

private theorem outer614 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271802097402731, 271944253311414⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer615 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271944253311414, 272086409220098⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer616 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271802097402731, 272086409220098⟩ 97559226927913369600 :=
  splitCell outer614 outer615

private theorem outer617 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272086409220098, 272228565128781⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer618 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272228565128781, 272370721037465⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer619 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272086409220098, 272370721037465⟩ 97559226927913369600 :=
  splitCell outer617 outer618

private theorem outer620 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271802097402731, 272370721037465⟩ 97559226927913369600 :=
  splitCell outer616 outer619

private theorem outer621 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272370721037465, 272655032854832⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer622 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272655032854832, 272939344672199⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer623 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272370721037465, 272939344672199⟩ 97559226927913369600 :=
  splitCell outer621 outer622

private theorem outer624 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨271802097402731, 272939344672199⟩ 97559226927913369600 :=
  splitCell outer620 outer623

private theorem outer625 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨270664850133264, 272939344672199⟩ 97559226927913369600 :=
  splitCell outer613 outer624

private theorem outer626 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨268390355594329, 272939344672199⟩ 97559226927913369600 :=
  splitCell outer598 outer625

private theorem outer627 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨263841366516459, 272939344672199⟩ 97559226927913369600 :=
  splitCell outer581 outer626

private theorem outer628 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 272939344672199⟩ 97559226927913369600 :=
  splitCell outer566 outer627

private theorem outer629 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272939344672199, 273223656489565⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer630 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273223656489565, 273365812398248⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer631 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273365812398248, 273507968306932⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer632 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273223656489565, 273507968306932⟩ 97559226927913369600 :=
  splitCell outer630 outer631

private theorem outer633 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272939344672199, 273507968306932⟩ 97559226927913369600 :=
  splitCell outer629 outer632

private theorem outer634 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273507968306932, 273650124215615⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer635 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273650124215615, 273792280124299⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer636 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273507968306932, 273792280124299⟩ 97559226927913369600 :=
  splitCell outer634 outer635

private theorem outer637 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273792280124299, 273934436032982⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer638 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273934436032982, 274076591941666⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer639 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273792280124299, 274076591941666⟩ 97559226927913369600 :=
  splitCell outer637 outer638

private theorem outer640 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨273507968306932, 274076591941666⟩ 97559226927913369600 :=
  splitCell outer636 outer639

private theorem outer641 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272939344672199, 274076591941666⟩ 97559226927913369600 :=
  splitCell outer633 outer640

private theorem outer642 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274076591941666, 274218747850349⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer643 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274218747850349, 274360903759033⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer644 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274076591941666, 274360903759033⟩ 97559226927913369600 :=
  splitCell outer642 outer643

private theorem outer645 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274360903759033, 274503059667716⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer646 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274503059667716, 274645215576400⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer647 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274360903759033, 274645215576400⟩ 97559226927913369600 :=
  splitCell outer645 outer646

private theorem outer648 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274076591941666, 274645215576400⟩ 97559226927913369600 :=
  splitCell outer644 outer647

private theorem outer649 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274645215576400, 274787371485083⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer650 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274787371485083, 274929527393767⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer651 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274645215576400, 274929527393767⟩ 97559226927913369600 :=
  splitCell outer649 outer650

private theorem outer652 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274929527393767, 275071683302450⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer653 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275071683302450, 275213839211134⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer654 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274929527393767, 275213839211134⟩ 97559226927913369600 :=
  splitCell outer652 outer653

private theorem outer655 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274645215576400, 275213839211134⟩ 97559226927913369600 :=
  splitCell outer651 outer654

private theorem outer656 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨274076591941666, 275213839211134⟩ 97559226927913369600 :=
  splitCell outer648 outer655

private theorem outer657 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272939344672199, 275213839211134⟩ 97559226927913369600 :=
  splitCell outer641 outer656

private theorem outer658 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275213839211134, 275355995119817⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer659 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275355995119817, 275498151028500⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer660 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275213839211134, 275498151028500⟩ 97559226927913369600 :=
  splitCell outer658 outer659

private theorem outer661 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275498151028500, 275640306937183⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer662 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275640306937183, 275782462845867⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer663 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275498151028500, 275782462845867⟩ 97559226927913369600 :=
  splitCell outer661 outer662

private theorem outer664 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275213839211134, 275782462845867⟩ 97559226927913369600 :=
  splitCell outer660 outer663

private theorem outer665 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275782462845867, 275924618754550⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer666 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275924618754550, 276066774663234⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer667 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275782462845867, 276066774663234⟩ 97559226927913369600 :=
  splitCell outer665 outer666

private theorem outer668 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276066774663234, 276208930571917⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer669 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276208930571917, 276351086480601⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer670 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276066774663234, 276351086480601⟩ 97559226927913369600 :=
  splitCell outer668 outer669

private theorem outer671 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275782462845867, 276351086480601⟩ 97559226927913369600 :=
  splitCell outer667 outer670

private theorem outer672 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275213839211134, 276351086480601⟩ 97559226927913369600 :=
  splitCell outer664 outer671

private theorem outer673 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276351086480601, 276493242389284⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer674 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276493242389284, 276635398297968⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer675 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276351086480601, 276635398297968⟩ 97559226927913369600 :=
  splitCell outer673 outer674

private theorem outer676 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276635398297968, 276777554206651⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer677 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276777554206651, 276919710115335⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer678 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276635398297968, 276919710115335⟩ 97559226927913369600 :=
  splitCell outer676 outer677

private theorem outer679 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276351086480601, 276919710115335⟩ 97559226927913369600 :=
  splitCell outer675 outer678

private theorem outer680 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276919710115335, 277061866024018⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer681 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277061866024018, 277204021932702⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer682 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276919710115335, 277204021932702⟩ 97559226927913369600 :=
  splitCell outer680 outer681

private theorem outer683 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277204021932702, 277346177841385⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer684 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277346177841385, 277488333750069⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer685 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277204021932702, 277488333750069⟩ 97559226927913369600 :=
  splitCell outer683 outer684

private theorem outer686 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276919710115335, 277488333750069⟩ 97559226927913369600 :=
  splitCell outer682 outer685

private theorem outer687 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨276351086480601, 277488333750069⟩ 97559226927913369600 :=
  splitCell outer679 outer686

private theorem outer688 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨275213839211134, 277488333750069⟩ 97559226927913369600 :=
  splitCell outer672 outer687

private theorem outer689 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272939344672199, 277488333750069⟩ 97559226927913369600 :=
  splitCell outer657 outer688

private theorem outer690 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277488333750069, 277630489658752⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer691 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277630489658752, 277772645567435⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer692 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277488333750069, 277772645567435⟩ 97559226927913369600 :=
  splitCell outer690 outer691

private theorem outer693 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277772645567435, 277914801476118⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer694 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277914801476118, 278056957384802⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer695 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277772645567435, 278056957384802⟩ 97559226927913369600 :=
  splitCell outer693 outer694

private theorem outer696 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277488333750069, 278056957384802⟩ 97559226927913369600 :=
  splitCell outer692 outer695

private theorem outer697 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨278056957384802, 278341269202169⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer698 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨278341269202169, 278625581019536⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer699 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨278056957384802, 278625581019536⟩ 97559226927913369600 :=
  splitCell outer697 outer698

private theorem outer700 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277488333750069, 278625581019536⟩ 97559226927913369600 :=
  splitCell outer696 outer699

private theorem outer701 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨278625581019536, 279194204654270⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer702 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨279194204654270, 279762828289004⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer703 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨278625581019536, 279762828289004⟩ 97559226927913369600 :=
  splitCell outer701 outer702

private theorem outer704 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277488333750069, 279762828289004⟩ 97559226927913369600 :=
  splitCell outer700 outer703

private theorem outer705 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨279762828289004, 280900075558471⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer706 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨280900075558471, 282037322827939⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer707 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨279762828289004, 282037322827939⟩ 97559226927913369600 :=
  splitCell outer705 outer706

private theorem outer708 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨277488333750069, 282037322827939⟩ 97559226927913369600 :=
  splitCell outer704 outer707

private theorem outer709 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272939344672199, 282037322827939⟩ 97559226927913369600 :=
  splitCell outer689 outer708

private theorem outer710 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨282037322827939, 284311817366874⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer711 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨284311817366874, 286586311905809⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer712 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨282037322827939, 286586311905809⟩ 97559226927913369600 :=
  splitCell outer710 outer711

private theorem outer713 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨286586311905809, 291135300983679⟩ 97559226927913369600 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer714 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨282037322827939, 291135300983679⟩ 97559226927913369600 :=
  splitCell outer712 outer713

private theorem outer715 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨272939344672199, 291135300983679⟩ 97559226927913369600 :=
  splitCell outer709 outer714

private theorem outer716 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨254743388360719, 291135300983679⟩ 97559226927913369600 :=
  splitCell outer628 outer715

private theorem outer717 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨218351475737759, 291135300983679⟩ 97559226927913369600 :=
  splitCell outer487 outer716

private theorem outer718 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨145567650491839, 291135300983679⟩ 97559226927913369600 :=
  splitCell outer272 outer717

private theorem outer719 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨0, 291135300983679⟩ 97559226927913369600 :=
  splitCell outer201 outer718

private theorem outer720 : CellCap .two ⟨301127171123229, 301127171123230⟩ ⟨-291135300983679, 291135300983679⟩ 97559226927913369600 :=
  splitCell outer140 outer719

private theorem rowNodup : ((rowWeights .two).map Prod.fst).Nodup := by decide

private theorem rowWeight (p : ℕ × ℕ) (hp : p ∈ rowWeights .two) :
    p.2 = weight .two p.1 := by
  have h : ((rowWeights .two).all fun q => decide (q.2 = weight .two q.1)) = true := by decide
  exact of_decide_eq_true ((List.all_eq_true.mp h) p hp)

theorem row2_unit :
    LogCircleCap .two 1 BoydNine.ScalarRow.two.discBound := by
  apply rowCap unit406 ?_ ?_ ?_ rowNodup rowWeight
  · norm_num [Box.Holds, point, scale]
  · norm_num [point, scale]
  · norm_num [point, scale, BoydNine.ScalarRow.discBound]

theorem row2_outer :
    LogCircleCap .two (Real.exp (BoydNine.C * BoydNine.ScalarRow.two.radius)) BoydNine.ScalarRow.two.circleBound := by
  apply rowCap outer720 ?_ ?_ ?_ rowNodup rowWeight
  · rw [← Real.exp_nat_mul]
    change point 301127171123229 ≤ Real.exp _ ∧ Real.exp _ ≤ point 301127171123230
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

theorem row2_log_caps :
    LogCircleCap .two 1 BoydNine.ScalarRow.two.discBound ∧
      LogCircleCap .two (Real.exp (BoydNine.C * BoydNine.ScalarRow.two.radius))
        BoydNine.ScalarRow.two.circleBound :=
  ⟨row2_unit, row2_outer⟩

end BoydClean.Nine
