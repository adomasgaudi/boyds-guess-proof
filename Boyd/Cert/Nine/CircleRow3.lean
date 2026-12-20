import Boyd.Nine.CircleExpanded

namespace BoydClean.Nine.Circle34
open CircleGrid

set_option maxHeartbeats 0
set_option maxRecDepth 8192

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
  | 19 => [[64], [], [-96, 0], [8, 0, 0, 8], [36, 0, 0], [-6, 0, 0, -6, 0], [1, 0, 0, -1, 0, 0, 1]]
  | _ => []

private theorem expanded_eq (z : ℂ) (p : ℕ × ℕ) (hp : p ∈ rowWeights .three) :
    expandedReal (‖z‖ ^ 2) z.re (expandedCoeffs p.1) =
      ‖NineTrace.evalAux (auxiliary p.1) z‖ ^ 2 := by
  simp only [rowWeights, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    rw [← sqEval_eq]
    norm_num [expandedReal, evalCoeffs, realOps, sqEval, horner, hornerStep,
      expandedCoeffs, auxiliaryCoeffs, List.foldl_cons, List.foldl_nil]
    ring

private theorem unit0 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -281200098803712⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit1 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281200098803712, -280925220896768⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit2 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -280925220896768⟩ 91530032926771118080 :=
  splitCell unit0 unit1

private theorem unit3 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-280925220896768, -280650342989824⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit4 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-280650342989824, -280375465082880⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit5 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-280925220896768, -280375465082880⟩ 91530032926771118080 :=
  splitCell unit3 unit4

private theorem unit6 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -280375465082880⟩ 91530032926771118080 :=
  splitCell unit2 unit5

private theorem unit7 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -280100587175936⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit8 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-280100587175936, -279825709268992⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit9 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -279825709268992⟩ 91530032926771118080 :=
  splitCell unit7 unit8

private theorem unit10 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-279825709268992, -279275953455104⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit11 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-280375465082880, -279275953455104⟩ 91530032926771118080 :=
  splitCell unit9 unit10

private theorem unit12 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -279275953455104⟩ 91530032926771118080 :=
  splitCell unit6 unit11

private theorem unit13 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-279275953455104, -278176441827328⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit14 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-278176441827328, -277076930199552⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit15 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-279275953455104, -277076930199552⟩ 91530032926771118080 :=
  splitCell unit13 unit14

private theorem unit16 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -277076930199552⟩ 91530032926771118080 :=
  splitCell unit12 unit15

private theorem unit17 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -275977418571776⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit18 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-275977418571776, -275427662757888⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit19 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-275427662757888, -274877906944000⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit20 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-275977418571776, -274877906944000⟩ 91530032926771118080 :=
  splitCell unit18 unit19

private theorem unit21 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -274877906944000⟩ 91530032926771118080 :=
  splitCell unit17 unit20

private theorem unit22 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-274877906944000, -272678883688448⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit23 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-277076930199552, -272678883688448⟩ 91530032926771118080 :=
  splitCell unit21 unit22

private theorem unit24 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -272678883688448⟩ 91530032926771118080 :=
  splitCell unit16 unit23

private theorem unit25 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-272678883688448, -268280837177344⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit26 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-268280837177344, -266081813921792⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit27 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-266081813921792, -264982302294016⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit28 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-264982302294016, -264432546480128⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit29 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-264432546480128, -263882790666240⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit30 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-264982302294016, -263882790666240⟩ 91530032926771118080 :=
  splitCell unit28 unit29

private theorem unit31 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-266081813921792, -263882790666240⟩ 91530032926771118080 :=
  splitCell unit27 unit30

private theorem unit32 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-268280837177344, -263882790666240⟩ 91530032926771118080 :=
  splitCell unit26 unit31

private theorem unit33 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-272678883688448, -263882790666240⟩ 91530032926771118080 :=
  splitCell unit25 unit32

private theorem unit34 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -263882790666240⟩ 91530032926771118080 :=
  splitCell unit24 unit33

private theorem unit35 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -261683767410688⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit36 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-261683767410688, -259484744155136⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit37 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -259484744155136⟩ 91530032926771118080 :=
  splitCell unit35 unit36

private theorem unit38 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -258385232527360⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit39 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-258385232527360, -257285720899584⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit40 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -257285720899584⟩ 91530032926771118080 :=
  splitCell unit38 unit39

private theorem unit41 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-257285720899584, -256186209271808⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit42 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-256186209271808, -255086697644032⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit43 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-257285720899584, -255086697644032⟩ 91530032926771118080 :=
  splitCell unit41 unit42

private theorem unit44 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-259484744155136, -255086697644032⟩ 91530032926771118080 :=
  splitCell unit40 unit43

private theorem unit45 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -255086697644032⟩ 91530032926771118080 :=
  splitCell unit37 unit44

private theorem unit46 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -253987186016256⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit47 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-253987186016256, -252887674388480⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit48 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -252887674388480⟩ 91530032926771118080 :=
  splitCell unit46 unit47

private theorem unit49 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-252887674388480, -250688651132928⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit50 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -250688651132928⟩ 91530032926771118080 :=
  splitCell unit48 unit49

private theorem unit51 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-250688651132928, -248489627877376⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit52 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-248489627877376, -246290604621824⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit53 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-250688651132928, -246290604621824⟩ 91530032926771118080 :=
  splitCell unit51 unit52

private theorem unit54 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-255086697644032, -246290604621824⟩ 91530032926771118080 :=
  splitCell unit50 unit53

private theorem unit55 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-263882790666240, -246290604621824⟩ 91530032926771118080 :=
  splitCell unit45 unit54

private theorem unit56 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -246290604621824⟩ 91530032926771118080 :=
  splitCell unit34 unit55

private theorem unit57 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -245191092994048⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit58 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-245191092994048, -244091581366272⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit59 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -244091581366272⟩ 91530032926771118080 :=
  splitCell unit57 unit58

private theorem unit60 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -243816703459328⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit61 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243747983982592⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit62 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-243747983982592, -243679264505856⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit63 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243679264505856⟩ 91530032926771118080 :=
  splitCell unit61 unit62

private theorem unit64 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-243679264505856, -243541825552384⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit65 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-243816703459328, -243541825552384⟩ 91530032926771118080 :=
  splitCell unit63 unit64

private theorem unit66 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -243541825552384⟩ 91530032926771118080 :=
  splitCell unit60 unit65

private theorem unit67 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-243541825552384, -242992069738496⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit68 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -242992069738496⟩ 91530032926771118080 :=
  splitCell unit66 unit67

private theorem unit69 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-242992069738496, -241892558110720⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit70 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-244091581366272, -241892558110720⟩ 91530032926771118080 :=
  splitCell unit68 unit69

private theorem unit71 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -241892558110720⟩ 91530032926771118080 :=
  splitCell unit59 unit70

private theorem unit72 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-241892558110720, -239693534855168⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit73 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-239693534855168, -237494511599616⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit74 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-241892558110720, -237494511599616⟩ 91530032926771118080 :=
  splitCell unit72 unit73

private theorem unit75 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -237494511599616⟩ 91530032926771118080 :=
  splitCell unit71 unit74

private theorem unit76 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -235295488344064⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit77 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-235295488344064, -233096465088512⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit78 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -233096465088512⟩ 91530032926771118080 :=
  splitCell unit76 unit77

private theorem unit79 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-233096465088512, -230897441832960⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit80 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-230897441832960, -228698418577408⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit81 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-233096465088512, -228698418577408⟩ 91530032926771118080 :=
  splitCell unit79 unit80

private theorem unit82 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-237494511599616, -228698418577408⟩ 91530032926771118080 :=
  splitCell unit78 unit81

private theorem unit83 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -228698418577408⟩ 91530032926771118080 :=
  splitCell unit75 unit82

private theorem unit84 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -226499395321856⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit85 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-226499395321856, -224300372066304⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit86 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -224300372066304⟩ 91530032926771118080 :=
  splitCell unit84 unit85

private theorem unit87 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-224300372066304, -222101348810752⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit88 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-222101348810752, -219902325555200⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit89 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-224300372066304, -219902325555200⟩ 91530032926771118080 :=
  splitCell unit87 unit88

private theorem unit90 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -219902325555200⟩ 91530032926771118080 :=
  splitCell unit86 unit89

private theorem unit91 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-219902325555200, -215504279044096⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit92 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-215504279044096, -211106232532992⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit93 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-219902325555200, -211106232532992⟩ 91530032926771118080 :=
  splitCell unit91 unit92

private theorem unit94 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-228698418577408, -211106232532992⟩ 91530032926771118080 :=
  splitCell unit90 unit93

private theorem unit95 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-246290604621824, -211106232532992⟩ 91530032926771118080 :=
  splitCell unit83 unit94

private theorem unit96 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -211106232532992⟩ 91530032926771118080 :=
  splitCell unit56 unit95

private theorem unit97 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -202310139510784⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit98 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -200111116255232⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit99 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-200111116255232, -199011604627456⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit100 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-199011604627456, -197912092999680⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit101 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-200111116255232, -197912092999680⟩ 91530032926771118080 :=
  splitCell unit99 unit100

private theorem unit102 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -197912092999680⟩ 91530032926771118080 :=
  splitCell unit98 unit101

private theorem unit103 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-197912092999680, -193514046488576⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit104 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-202310139510784, -193514046488576⟩ 91530032926771118080 :=
  splitCell unit102 unit103

private theorem unit105 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -193514046488576⟩ 91530032926771118080 :=
  splitCell unit97 unit104

private theorem unit106 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-193514046488576, -184717953466368⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit107 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-184717953466368, -180319906955264⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit108 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-180319906955264, -175921860444160⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit109 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-184717953466368, -175921860444160⟩ 91530032926771118080 :=
  splitCell unit107 unit108

private theorem unit110 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-193514046488576, -175921860444160⟩ 91530032926771118080 :=
  splitCell unit106 unit109

private theorem unit111 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -175921860444160⟩ 91530032926771118080 :=
  splitCell unit105 unit110

private theorem unit112 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -173722837188608⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit113 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-173722837188608, -171523813933056⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit114 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -171523813933056⟩ 91530032926771118080 :=
  splitCell unit112 unit113

private theorem unit115 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-171523813933056, -167125767421952⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit116 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -167125767421952⟩ 91530032926771118080 :=
  splitCell unit114 unit115

private theorem unit117 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-167125767421952, -158329674399744⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit118 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -158329674399744⟩ 91530032926771118080 :=
  splitCell unit116 unit117

private theorem unit119 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-158329674399744, -140737488355328⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit120 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-175921860444160, -140737488355328⟩ 91530032926771118080 :=
  splitCell unit118 unit119

private theorem unit121 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-211106232532992, -140737488355328⟩ 91530032926771118080 :=
  splitCell unit111 unit120

private theorem unit122 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, -140737488355328⟩ 91530032926771118080 :=
  splitCell unit96 unit121

private theorem unit123 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -123145302310912⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit124 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-123145302310912, -105553116266496⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit125 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -105553116266496⟩ 91530032926771118080 :=
  splitCell unit123 unit124

private theorem unit126 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-105553116266496, -87960930222080⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit127 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-87960930222080, -79164837199872⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit128 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-79164837199872, -70368744177664⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit129 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-87960930222080, -70368744177664⟩ 91530032926771118080 :=
  splitCell unit127 unit128

private theorem unit130 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-105553116266496, -70368744177664⟩ 91530032926771118080 :=
  splitCell unit126 unit129

private theorem unit131 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, -70368744177664⟩ 91530032926771118080 :=
  splitCell unit125 unit130

private theorem unit132 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, -52776558133248⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit133 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-52776558133248, -35184372088832⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit134 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, -35184372088832⟩ 91530032926771118080 :=
  splitCell unit132 unit133

private theorem unit135 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -30786325577728⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit136 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-30786325577728, -26388279066624⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit137 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -26388279066624⟩ 91530032926771118080 :=
  splitCell unit135 unit136

private theorem unit138 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-26388279066624, -17592186044416⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit139 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, -17592186044416⟩ 91530032926771118080 :=
  splitCell unit137 unit138

private theorem unit140 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-17592186044416, -8796093022208⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit141 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-8796093022208, 0⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit142 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-17592186044416, 0⟩ 91530032926771118080 :=
  splitCell unit140 unit141

private theorem unit143 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-35184372088832, 0⟩ 91530032926771118080 :=
  splitCell unit139 unit142

private theorem unit144 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-70368744177664, 0⟩ 91530032926771118080 :=
  splitCell unit134 unit143

private theorem unit145 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-140737488355328, 0⟩ 91530032926771118080 :=
  splitCell unit131 unit144

private theorem unit146 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, 0⟩ 91530032926771118080 :=
  splitCell unit122 unit145

private theorem unit147 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨0, 8796093022208⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit148 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨8796093022208, 17592186044416⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit149 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨0, 17592186044416⟩ 91530032926771118080 :=
  splitCell unit147 unit148

private theorem unit150 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨17592186044416, 35184372088832⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit151 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨0, 35184372088832⟩ 91530032926771118080 :=
  splitCell unit149 unit150

private theorem unit152 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 43980465111040⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit153 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨43980465111040, 48378511622144⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit154 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨48378511622144, 52776558133248⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit155 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨43980465111040, 52776558133248⟩ 91530032926771118080 :=
  splitCell unit153 unit154

private theorem unit156 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 52776558133248⟩ 91530032926771118080 :=
  splitCell unit152 unit155

private theorem unit157 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨52776558133248, 61572651155456⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit158 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨61572651155456, 65970697666560⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit159 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨65970697666560, 70368744177664⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit160 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨61572651155456, 70368744177664⟩ 91530032926771118080 :=
  splitCell unit158 unit159

private theorem unit161 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨52776558133248, 70368744177664⟩ 91530032926771118080 :=
  splitCell unit157 unit160

private theorem unit162 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨35184372088832, 70368744177664⟩ 91530032926771118080 :=
  splitCell unit156 unit161

private theorem unit163 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨0, 70368744177664⟩ 91530032926771118080 :=
  splitCell unit151 unit162

private theorem unit164 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 87960930222080⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit165 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨87960930222080, 105553116266496⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit166 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 105553116266496⟩ 91530032926771118080 :=
  splitCell unit164 unit165

private theorem unit167 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨105553116266496, 123145302310912⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit168 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨123145302310912, 140737488355328⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit169 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨105553116266496, 140737488355328⟩ 91530032926771118080 :=
  splitCell unit167 unit168

private theorem unit170 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨70368744177664, 140737488355328⟩ 91530032926771118080 :=
  splitCell unit166 unit169

private theorem unit171 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨0, 140737488355328⟩ 91530032926771118080 :=
  splitCell unit163 unit170

private theorem unit172 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 158329674399744⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit173 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨158329674399744, 175921860444160⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit174 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 175921860444160⟩ 91530032926771118080 :=
  splitCell unit172 unit173

private theorem unit175 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 184717953466368⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit176 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 186916976721920⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit177 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨186916976721920, 188016488349696⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit178 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨188016488349696, 188566244163584⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit179 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨188566244163584, 189115999977472⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit180 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨188016488349696, 189115999977472⟩ 91530032926771118080 :=
  splitCell unit178 unit179

private theorem unit181 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨186916976721920, 189115999977472⟩ 91530032926771118080 :=
  splitCell unit177 unit180

private theorem unit182 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 189115999977472⟩ 91530032926771118080 :=
  splitCell unit176 unit181

private theorem unit183 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨189115999977472, 193514046488576⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit184 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨184717953466368, 193514046488576⟩ 91530032926771118080 :=
  splitCell unit182 unit183

private theorem unit185 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 193514046488576⟩ 91530032926771118080 :=
  splitCell unit175 unit184

private theorem unit186 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 197912092999680⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit187 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨197912092999680, 199011604627456⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit188 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨199011604627456, 200111116255232⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit189 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨197912092999680, 200111116255232⟩ 91530032926771118080 :=
  splitCell unit187 unit188

private theorem unit190 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨200111116255232, 202310139510784⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit191 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨197912092999680, 202310139510784⟩ 91530032926771118080 :=
  splitCell unit189 unit190

private theorem unit192 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 202310139510784⟩ 91530032926771118080 :=
  splitCell unit186 unit191

private theorem unit193 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨202310139510784, 211106232532992⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit194 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨193514046488576, 211106232532992⟩ 91530032926771118080 :=
  splitCell unit192 unit193

private theorem unit195 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨175921860444160, 211106232532992⟩ 91530032926771118080 :=
  splitCell unit185 unit194

private theorem unit196 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 211106232532992⟩ 91530032926771118080 :=
  splitCell unit174 unit195

private theorem unit197 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 215504279044096⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit198 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨215504279044096, 219902325555200⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit199 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 219902325555200⟩ 91530032926771118080 :=
  splitCell unit197 unit198

private theorem unit200 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨219902325555200, 224300372066304⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit201 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨224300372066304, 226499395321856⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit202 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨226499395321856, 227598906949632⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit203 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨227598906949632, 228698418577408⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit204 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨226499395321856, 228698418577408⟩ 91530032926771118080 :=
  splitCell unit202 unit203

private theorem unit205 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨224300372066304, 228698418577408⟩ 91530032926771118080 :=
  splitCell unit201 unit204

private theorem unit206 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨219902325555200, 228698418577408⟩ 91530032926771118080 :=
  splitCell unit200 unit205

private theorem unit207 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 228698418577408⟩ 91530032926771118080 :=
  splitCell unit199 unit206

private theorem unit208 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 233096465088512⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit209 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨233096465088512, 235295488344064⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit210 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨235295488344064, 237494511599616⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit211 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨233096465088512, 237494511599616⟩ 91530032926771118080 :=
  splitCell unit209 unit210

private theorem unit212 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 237494511599616⟩ 91530032926771118080 :=
  splitCell unit208 unit211

private theorem unit213 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 238594023227392⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit214 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨238594023227392, 239693534855168⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit215 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 239693534855168⟩ 91530032926771118080 :=
  splitCell unit213 unit214

private theorem unit216 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨239693534855168, 240793046482944⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit217 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨240793046482944, 241342802296832⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit218 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨241342802296832, 241892558110720⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit219 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨240793046482944, 241892558110720⟩ 91530032926771118080 :=
  splitCell unit217 unit218

private theorem unit220 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨239693534855168, 241892558110720⟩ 91530032926771118080 :=
  splitCell unit216 unit219

private theorem unit221 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 241892558110720⟩ 91530032926771118080 :=
  splitCell unit215 unit220

private theorem unit222 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242167436017664⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit223 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242167436017664, 242442313924608⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit224 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242442313924608⟩ 91530032926771118080 :=
  splitCell unit222 unit223

private theorem unit225 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242442313924608, 242717191831552⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit226 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242717191831552, 242854630785024⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit227 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242854630785024, 242992069738496⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit228 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242717191831552, 242992069738496⟩ 91530032926771118080 :=
  splitCell unit226 unit227

private theorem unit229 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242442313924608, 242992069738496⟩ 91530032926771118080 :=
  splitCell unit225 unit228

private theorem unit230 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 242992069738496⟩ 91530032926771118080 :=
  splitCell unit224 unit229

private theorem unit231 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243129508691968⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit232 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243129508691968, 243266947645440⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit233 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243266947645440⟩ 91530032926771118080 :=
  splitCell unit231 unit232

private theorem unit234 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243266947645440, 243404386598912⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit235 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243404386598912, 243541825552384⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit236 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243266947645440, 243541825552384⟩ 91530032926771118080 :=
  splitCell unit234 unit235

private theorem unit237 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 243541825552384⟩ 91530032926771118080 :=
  splitCell unit233 unit236

private theorem unit238 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 243679264505856⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit239 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243679264505856, 243816703459328⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit240 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 243816703459328⟩ 91530032926771118080 :=
  splitCell unit238 unit239

private theorem unit241 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243816703459328, 243954142412800⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit242 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243954142412800, 244091581366272⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit243 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243816703459328, 244091581366272⟩ 91530032926771118080 :=
  splitCell unit241 unit242

private theorem unit244 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨243541825552384, 244091581366272⟩ 91530032926771118080 :=
  splitCell unit240 unit243

private theorem unit245 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨242992069738496, 244091581366272⟩ 91530032926771118080 :=
  splitCell unit237 unit244

private theorem unit246 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 244091581366272⟩ 91530032926771118080 :=
  splitCell unit230 unit245

private theorem unit247 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244229020319744⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit248 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244229020319744, 244366459273216⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit249 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244366459273216⟩ 91530032926771118080 :=
  splitCell unit247 unit248

private theorem unit250 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244366459273216, 244503898226688⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit251 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244503898226688, 244641337180160⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit252 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244366459273216, 244641337180160⟩ 91530032926771118080 :=
  splitCell unit250 unit251

private theorem unit253 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 244641337180160⟩ 91530032926771118080 :=
  splitCell unit249 unit252

private theorem unit254 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 244778776133632⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit255 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244778776133632, 244916215087104⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit256 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 244916215087104⟩ 91530032926771118080 :=
  splitCell unit254 unit255

private theorem unit257 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244916215087104, 245191092994048⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit258 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244641337180160, 245191092994048⟩ 91530032926771118080 :=
  splitCell unit256 unit257

private theorem unit259 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 245191092994048⟩ 91530032926771118080 :=
  splitCell unit253 unit258

private theorem unit260 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 245465970900992⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit261 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨245465970900992, 245740848807936⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit262 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 245740848807936⟩ 91530032926771118080 :=
  splitCell unit260 unit261

private theorem unit263 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨245740848807936, 246015726714880⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit264 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246015726714880, 246290604621824⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit265 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨245740848807936, 246290604621824⟩ 91530032926771118080 :=
  splitCell unit263 unit264

private theorem unit266 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨245191092994048, 246290604621824⟩ 91530032926771118080 :=
  splitCell unit262 unit265

private theorem unit267 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨244091581366272, 246290604621824⟩ 91530032926771118080 :=
  splitCell unit259 unit266

private theorem unit268 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨241892558110720, 246290604621824⟩ 91530032926771118080 :=
  splitCell unit246 unit267

private theorem unit269 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨237494511599616, 246290604621824⟩ 91530032926771118080 :=
  splitCell unit221 unit268

private theorem unit270 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨228698418577408, 246290604621824⟩ 91530032926771118080 :=
  splitCell unit212 unit269

private theorem unit271 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 246290604621824⟩ 91530032926771118080 :=
  splitCell unit207 unit270

private theorem unit272 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 246565482528768⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit273 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246565482528768, 246840360435712⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit274 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 246840360435712⟩ 91530032926771118080 :=
  splitCell unit272 unit273

private theorem unit275 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246840360435712, 247390116249600⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit276 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 247390116249600⟩ 91530032926771118080 :=
  splitCell unit274 unit275

private theorem unit277 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨247390116249600, 247939872063488⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit278 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨247939872063488, 248489627877376⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit279 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨247390116249600, 248489627877376⟩ 91530032926771118080 :=
  splitCell unit277 unit278

private theorem unit280 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 248489627877376⟩ 91530032926771118080 :=
  splitCell unit276 unit279

private theorem unit281 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 249039383691264⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit282 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨249039383691264, 249589139505152⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit283 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 249589139505152⟩ 91530032926771118080 :=
  splitCell unit281 unit282

private theorem unit284 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨249589139505152, 250138895319040⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit285 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨250138895319040, 250688651132928⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit286 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨249589139505152, 250688651132928⟩ 91530032926771118080 :=
  splitCell unit284 unit285

private theorem unit287 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨248489627877376, 250688651132928⟩ 91530032926771118080 :=
  splitCell unit283 unit286

private theorem unit288 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 250688651132928⟩ 91530032926771118080 :=
  splitCell unit280 unit287

private theorem unit289 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 251238406946816⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit290 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨251238406946816, 251513284853760⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit291 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨251513284853760, 251788162760704⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit292 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨251238406946816, 251788162760704⟩ 91530032926771118080 :=
  splitCell unit290 unit291

private theorem unit293 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 251788162760704⟩ 91530032926771118080 :=
  splitCell unit289 unit292

private theorem unit294 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252063040667648⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit295 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252063040667648, 252337918574592⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit296 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252337918574592⟩ 91530032926771118080 :=
  splitCell unit294 unit295

private theorem unit297 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252337918574592, 252612796481536⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit298 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252612796481536, 252750235435008⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit299 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252750235435008, 252887674388480⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit300 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252612796481536, 252887674388480⟩ 91530032926771118080 :=
  splitCell unit298 unit299

private theorem unit301 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252337918574592, 252887674388480⟩ 91530032926771118080 :=
  splitCell unit297 unit300

private theorem unit302 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨251788162760704, 252887674388480⟩ 91530032926771118080 :=
  splitCell unit296 unit301

private theorem unit303 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 252887674388480⟩ 91530032926771118080 :=
  splitCell unit293 unit302

private theorem unit304 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253025113341952⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit305 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253025113341952, 253162552295424⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit306 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253162552295424⟩ 91530032926771118080 :=
  splitCell unit304 unit305

private theorem unit307 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253162552295424, 253299991248896⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit308 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253299991248896, 253437430202368⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit309 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253162552295424, 253437430202368⟩ 91530032926771118080 :=
  splitCell unit307 unit308

private theorem unit310 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253437430202368⟩ 91530032926771118080 :=
  splitCell unit306 unit309

private theorem unit311 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253574869155840⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit312 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253574869155840, 253712308109312⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit313 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253712308109312⟩ 91530032926771118080 :=
  splitCell unit311 unit312

private theorem unit314 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253712308109312, 253849747062784⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit315 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253849747062784, 253987186016256⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ false expanded_eq (by decide +kernel)

private theorem unit316 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253712308109312, 253987186016256⟩ 91530032926771118080 :=
  splitCell unit314 unit315

private theorem unit317 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253437430202368, 253987186016256⟩ 91530032926771118080 :=
  splitCell unit313 unit316

private theorem unit318 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 253987186016256⟩ 91530032926771118080 :=
  splitCell unit310 unit317

private theorem unit319 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254124624969728⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit320 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨254124624969728, 254262063923200⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit321 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254262063923200⟩ 91530032926771118080 :=
  splitCell unit319 unit320

private theorem unit322 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨254262063923200, 254536941830144⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit323 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 254536941830144⟩ 91530032926771118080 :=
  splitCell unit321 unit322

private theorem unit324 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨254536941830144, 254811819737088⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit325 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨254811819737088, 255086697644032⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit326 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨254536941830144, 255086697644032⟩ 91530032926771118080 :=
  splitCell unit324 unit325

private theorem unit327 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨253987186016256, 255086697644032⟩ 91530032926771118080 :=
  splitCell unit323 unit326

private theorem unit328 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨252887674388480, 255086697644032⟩ 91530032926771118080 :=
  splitCell unit318 unit327

private theorem unit329 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨250688651132928, 255086697644032⟩ 91530032926771118080 :=
  splitCell unit303 unit328

private theorem unit330 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 255086697644032⟩ 91530032926771118080 :=
  splitCell unit288 unit329

private theorem unit331 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 255636453457920⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit332 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨255636453457920, 256186209271808⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit333 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 256186209271808⟩ 91530032926771118080 :=
  splitCell unit331 unit332

private theorem unit334 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨256186209271808, 256735965085696⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit335 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨256735965085696, 257010842992640⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit336 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨257010842992640, 257148281946112⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit337 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨257148281946112, 257285720899584⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit338 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨257010842992640, 257285720899584⟩ 91530032926771118080 :=
  splitCell unit336 unit337

private theorem unit339 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨256735965085696, 257285720899584⟩ 91530032926771118080 :=
  splitCell unit335 unit338

private theorem unit340 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨256186209271808, 257285720899584⟩ 91530032926771118080 :=
  splitCell unit334 unit339

private theorem unit341 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 257285720899584⟩ 91530032926771118080 :=
  splitCell unit333 unit340

private theorem unit342 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 257835476713472⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit343 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨257835476713472, 258385232527360⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit344 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 258385232527360⟩ 91530032926771118080 :=
  splitCell unit342 unit343

private theorem unit345 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨258385232527360, 259484744155136⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit346 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨257285720899584, 259484744155136⟩ 91530032926771118080 :=
  splitCell unit344 unit345

private theorem unit347 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 259484744155136⟩ 91530032926771118080 :=
  splitCell unit341 unit346

private theorem unit348 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨259484744155136, 261683767410688⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit349 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨261683767410688, 263882790666240⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit350 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨259484744155136, 263882790666240⟩ 91530032926771118080 :=
  splitCell unit348 unit349

private theorem unit351 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨255086697644032, 263882790666240⟩ 91530032926771118080 :=
  splitCell unit347 unit350

private theorem unit352 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 263882790666240⟩ 91530032926771118080 :=
  splitCell unit330 unit351

private theorem unit353 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 266081813921792⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit354 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨266081813921792, 268280837177344⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit355 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 268280837177344⟩ 91530032926771118080 :=
  splitCell unit353 unit354

private theorem unit356 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨268280837177344, 272678883688448⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit357 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 272678883688448⟩ 91530032926771118080 :=
  splitCell unit355 unit356

private theorem unit358 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨272678883688448, 277076930199552⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit359 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨277076930199552, 281474976710656⟩ 91530032926771118080 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem unit360 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨272678883688448, 281474976710656⟩ 91530032926771118080 :=
  splitCell unit358 unit359

private theorem unit361 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨263882790666240, 281474976710656⟩ 91530032926771118080 :=
  splitCell unit357 unit360

private theorem unit362 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨246290604621824, 281474976710656⟩ 91530032926771118080 :=
  splitCell unit352 unit361

private theorem unit363 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨211106232532992, 281474976710656⟩ 91530032926771118080 :=
  splitCell unit271 unit362

private theorem unit364 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨140737488355328, 281474976710656⟩ 91530032926771118080 :=
  splitCell unit196 unit363

private theorem unit365 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨0, 281474976710656⟩ 91530032926771118080 :=
  splitCell unit171 unit364

private theorem unit366 : CellCap .three ⟨281474976710656, 281474976710656⟩ ⟨-281474976710656, 281474976710656⟩ 91530032926771118080 :=
  splitCell unit146 unit365

private theorem outer0 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, -289014220845799⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer1 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-289014220845799, -284426693530786⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer2 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, -284426693530786⟩ 108367866033602560000 :=
  splitCell outer0 outer1

private theorem outer3 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-284426693530786, -275251638900761⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer4 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, -275251638900761⟩ 108367866033602560000 :=
  splitCell outer2 outer3

private theorem outer5 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-275251638900761, -270664111585749⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer6 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-270664111585749, -266076584270736⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer7 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-275251638900761, -266076584270736⟩ 108367866033602560000 :=
  splitCell outer5 outer6

private theorem outer8 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-266076584270736, -261489056955723⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer9 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-261489056955723, -256901529640710⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer10 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-266076584270736, -256901529640710⟩ 108367866033602560000 :=
  splitCell outer8 outer9

private theorem outer11 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-275251638900761, -256901529640710⟩ 108367866033602560000 :=
  splitCell outer7 outer10

private theorem outer12 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, -256901529640710⟩ 108367866033602560000 :=
  splitCell outer4 outer11

private theorem outer13 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-256901529640710, -252314002325698⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer14 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-252314002325698, -247726475010685⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer15 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-256901529640710, -247726475010685⟩ 108367866033602560000 :=
  splitCell outer13 outer14

private theorem outer16 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-247726475010685, -245432711353179⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer17 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-245432711353179, -243138947695673⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer18 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-247726475010685, -243138947695673⟩ 108367866033602560000 :=
  splitCell outer16 outer17

private theorem outer19 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-243138947695673, -240845184038167⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer20 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-240845184038167, -238551420380660⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer21 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-243138947695673, -238551420380660⟩ 108367866033602560000 :=
  splitCell outer19 outer20

private theorem outer22 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-247726475010685, -238551420380660⟩ 108367866033602560000 :=
  splitCell outer18 outer21

private theorem outer23 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-256901529640710, -238551420380660⟩ 108367866033602560000 :=
  splitCell outer15 outer22

private theorem outer24 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-238551420380660, -237404538551907⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer25 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-237404538551907, -236257656723154⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer26 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-238551420380660, -236257656723154⟩ 108367866033602560000 :=
  splitCell outer24 outer25

private theorem outer27 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-236257656723154, -235110774894401⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer28 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-235110774894401, -233963893065648⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer29 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-236257656723154, -233963893065648⟩ 108367866033602560000 :=
  splitCell outer27 outer28

private theorem outer30 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-238551420380660, -233963893065648⟩ 108367866033602560000 :=
  splitCell outer26 outer29

private theorem outer31 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-233963893065648, -232817011236895⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer32 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-232817011236895, -231670129408142⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer33 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-233963893065648, -231670129408142⟩ 108367866033602560000 :=
  splitCell outer31 outer32

private theorem outer34 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-231670129408142, -230523247579389⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer35 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-230523247579389, -229376365750635⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer36 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-231670129408142, -229376365750635⟩ 108367866033602560000 :=
  splitCell outer34 outer35

private theorem outer37 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-233963893065648, -229376365750635⟩ 108367866033602560000 :=
  splitCell outer33 outer36

private theorem outer38 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-238551420380660, -229376365750635⟩ 108367866033602560000 :=
  splitCell outer30 outer37

private theorem outer39 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-229376365750635, -227082602093129⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer40 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-227082602093129, -224788838435622⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer41 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-229376365750635, -224788838435622⟩ 108367866033602560000 :=
  splitCell outer39 outer40

private theorem outer42 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-224788838435622, -220201311120609⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer43 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-229376365750635, -220201311120609⟩ 108367866033602560000 :=
  splitCell outer41 outer42

private theorem outer44 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-238551420380660, -220201311120609⟩ 108367866033602560000 :=
  splitCell outer38 outer43

private theorem outer45 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-256901529640710, -220201311120609⟩ 108367866033602560000 :=
  splitCell outer23 outer44

private theorem outer46 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, -220201311120609⟩ 108367866033602560000 :=
  splitCell outer12 outer45

private theorem outer47 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-220201311120609, -215613783805597⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer48 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-215613783805597, -211026256490584⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer49 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-220201311120609, -211026256490584⟩ 108367866033602560000 :=
  splitCell outer47 outer48

private theorem outer50 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-211026256490584, -201851201860559⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer51 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-220201311120609, -201851201860559⟩ 108367866033602560000 :=
  splitCell outer49 outer50

private theorem outer52 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-201851201860559, -192676147230534⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer53 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-192676147230534, -183501092600508⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer54 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-201851201860559, -183501092600508⟩ 108367866033602560000 :=
  splitCell outer52 outer53

private theorem outer55 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-220201311120609, -183501092600508⟩ 108367866033602560000 :=
  splitCell outer51 outer54

private theorem outer56 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-183501092600508, -174326037970483⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer57 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-174326037970483, -165150983340457⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer58 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-183501092600508, -165150983340457⟩ 108367866033602560000 :=
  splitCell outer56 outer57

private theorem outer59 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-165150983340457, -155975928710432⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer60 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-155975928710432, -151388401395419⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer61 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-151388401395419, -149094637737913⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer62 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-149094637737913, -146800874080406⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer63 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-151388401395419, -146800874080406⟩ 108367866033602560000 :=
  splitCell outer61 outer62

private theorem outer64 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-155975928710432, -146800874080406⟩ 108367866033602560000 :=
  splitCell outer60 outer63

private theorem outer65 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-165150983340457, -146800874080406⟩ 108367866033602560000 :=
  splitCell outer59 outer64

private theorem outer66 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-183501092600508, -146800874080406⟩ 108367866033602560000 :=
  splitCell outer58 outer65

private theorem outer67 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-220201311120609, -146800874080406⟩ 108367866033602560000 :=
  splitCell outer55 outer66

private theorem outer68 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, -146800874080406⟩ 108367866033602560000 :=
  splitCell outer46 outer67

private theorem outer69 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-146800874080406, -144507110422900⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer70 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-144507110422900, -142213346765394⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer71 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-146800874080406, -142213346765394⟩ 108367866033602560000 :=
  splitCell outer69 outer70

private theorem outer72 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-142213346765394, -137625819450381⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer73 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-146800874080406, -137625819450381⟩ 108367866033602560000 :=
  splitCell outer71 outer72

private theorem outer74 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-137625819450381, -128450764820356⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer75 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-146800874080406, -128450764820356⟩ 108367866033602560000 :=
  splitCell outer73 outer74

private theorem outer76 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-128450764820356, -119275710190331⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer77 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-119275710190331, -110100655560305⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer78 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-128450764820356, -110100655560305⟩ 108367866033602560000 :=
  splitCell outer76 outer77

private theorem outer79 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-146800874080406, -110100655560305⟩ 108367866033602560000 :=
  splitCell outer75 outer78

private theorem outer80 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-110100655560305, -91750546300254⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer81 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-91750546300254, -73400437040203⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer82 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-110100655560305, -73400437040203⟩ 108367866033602560000 :=
  splitCell outer80 outer81

private theorem outer83 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-146800874080406, -73400437040203⟩ 108367866033602560000 :=
  splitCell outer79 outer82

private theorem outer84 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-73400437040203, -64225382410178⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer85 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-64225382410178, -55050327780153⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer86 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-73400437040203, -55050327780153⟩ 108367866033602560000 :=
  splitCell outer84 outer85

private theorem outer87 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-55050327780153, -50462800465141⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer88 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-50462800465141, -45875273150128⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer89 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-55050327780153, -45875273150128⟩ 108367866033602560000 :=
  splitCell outer87 outer88

private theorem outer90 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-45875273150128, -43581509492622⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer91 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-43581509492622, -41287745835115⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer92 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-45875273150128, -41287745835115⟩ 108367866033602560000 :=
  splitCell outer90 outer91

private theorem outer93 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-41287745835115, -38993982177609⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer94 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-38993982177609, -36700218520102⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer95 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-41287745835115, -36700218520102⟩ 108367866033602560000 :=
  splitCell outer93 outer94

private theorem outer96 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-45875273150128, -36700218520102⟩ 108367866033602560000 :=
  splitCell outer92 outer95

private theorem outer97 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-55050327780153, -36700218520102⟩ 108367866033602560000 :=
  splitCell outer89 outer96

private theorem outer98 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-73400437040203, -36700218520102⟩ 108367866033602560000 :=
  splitCell outer86 outer97

private theorem outer99 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-36700218520102, -32112691205090⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer100 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-32112691205090, -27525163890077⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer101 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-36700218520102, -27525163890077⟩ 108367866033602560000 :=
  splitCell outer99 outer100

private theorem outer102 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-27525163890077, -18350109260051⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer103 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-36700218520102, -18350109260051⟩ 108367866033602560000 :=
  splitCell outer101 outer102

private theorem outer104 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-18350109260051, -9175054630026⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer105 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-9175054630026, 0⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer106 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-18350109260051, 0⟩ 108367866033602560000 :=
  splitCell outer104 outer105

private theorem outer107 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-36700218520102, 0⟩ 108367866033602560000 :=
  splitCell outer103 outer106

private theorem outer108 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-73400437040203, 0⟩ 108367866033602560000 :=
  splitCell outer98 outer107

private theorem outer109 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-146800874080406, 0⟩ 108367866033602560000 :=
  splitCell outer83 outer108

private theorem outer110 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, 0⟩ 108367866033602560000 :=
  splitCell outer68 outer109

private theorem outer111 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨0, 9175054630025⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer112 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨9175054630025, 13762581945037⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer113 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨13762581945037, 18350109260050⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer114 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨9175054630025, 18350109260050⟩ 108367866033602560000 :=
  splitCell outer112 outer113

private theorem outer115 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨0, 18350109260050⟩ 108367866033602560000 :=
  splitCell outer111 outer114

private theorem outer116 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨18350109260050, 20643872917556⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer117 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨20643872917556, 21790754746309⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer118 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨21790754746309, 22937636575062⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer119 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨20643872917556, 22937636575062⟩ 108367866033602560000 :=
  splitCell outer117 outer118

private theorem outer120 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨18350109260050, 22937636575062⟩ 108367866033602560000 :=
  splitCell outer116 outer119

private theorem outer121 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨22937636575062, 24084518403815⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer122 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨24084518403815, 25231400232568⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer123 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨22937636575062, 25231400232568⟩ 108367866033602560000 :=
  splitCell outer121 outer122

private theorem outer124 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨25231400232568, 26378282061321⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer125 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨26378282061321, 27525163890075⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer126 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨25231400232568, 27525163890075⟩ 108367866033602560000 :=
  splitCell outer124 outer125

private theorem outer127 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨22937636575062, 27525163890075⟩ 108367866033602560000 :=
  splitCell outer123 outer126

private theorem outer128 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨18350109260050, 27525163890075⟩ 108367866033602560000 :=
  splitCell outer120 outer127

private theorem outer129 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨27525163890075, 28672045718828⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer130 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨28672045718828, 29818927547581⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer131 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨27525163890075, 29818927547581⟩ 108367866033602560000 :=
  splitCell outer129 outer130

private theorem outer132 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨29818927547581, 30965809376334⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer133 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨30965809376334, 32112691205088⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer134 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨29818927547581, 32112691205088⟩ 108367866033602560000 :=
  splitCell outer132 outer133

private theorem outer135 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨27525163890075, 32112691205088⟩ 108367866033602560000 :=
  splitCell outer131 outer134

private theorem outer136 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨32112691205088, 33259573033841⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer137 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨33259573033841, 34406454862594⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer138 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨32112691205088, 34406454862594⟩ 108367866033602560000 :=
  splitCell outer136 outer137

private theorem outer139 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨34406454862594, 36700218520101⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer140 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨32112691205088, 36700218520101⟩ 108367866033602560000 :=
  splitCell outer138 outer139

private theorem outer141 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨27525163890075, 36700218520101⟩ 108367866033602560000 :=
  splitCell outer135 outer140

private theorem outer142 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨18350109260050, 36700218520101⟩ 108367866033602560000 :=
  splitCell outer128 outer141

private theorem outer143 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨0, 36700218520101⟩ 108367866033602560000 :=
  splitCell outer115 outer142

private theorem outer144 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨36700218520101, 38993982177607⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer145 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨38993982177607, 41287745835113⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer146 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨36700218520101, 41287745835113⟩ 108367866033602560000 :=
  splitCell outer144 outer145

private theorem outer147 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨41287745835113, 45875273150126⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer148 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨36700218520101, 45875273150126⟩ 108367866033602560000 :=
  splitCell outer146 outer147

private theorem outer149 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨45875273150126, 55050327780151⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer150 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨36700218520101, 55050327780151⟩ 108367866033602560000 :=
  splitCell outer148 outer149

private theorem outer151 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨55050327780151, 64225382410176⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer152 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨64225382410176, 73400437040202⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer153 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨55050327780151, 73400437040202⟩ 108367866033602560000 :=
  splitCell outer151 outer152

private theorem outer154 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨36700218520101, 73400437040202⟩ 108367866033602560000 :=
  splitCell outer150 outer153

private theorem outer155 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨0, 73400437040202⟩ 108367866033602560000 :=
  splitCell outer143 outer154

private theorem outer156 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨73400437040202, 77987964355214⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer157 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨77987964355214, 82575491670227⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer158 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨73400437040202, 82575491670227⟩ 108367866033602560000 :=
  splitCell outer156 outer157

private theorem outer159 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨82575491670227, 84869255327733⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer160 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨84869255327733, 86016137156486⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer161 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨86016137156486, 87163018985239⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer162 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨84869255327733, 87163018985239⟩ 108367866033602560000 :=
  splitCell outer160 outer161

private theorem outer163 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨82575491670227, 87163018985239⟩ 108367866033602560000 :=
  splitCell outer159 outer162

private theorem outer164 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨87163018985239, 88309900813992⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer165 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨88309900813992, 89456782642745⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer166 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨87163018985239, 89456782642745⟩ 108367866033602560000 :=
  splitCell outer164 outer165

private theorem outer167 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨89456782642745, 91750546300252⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer168 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨87163018985239, 91750546300252⟩ 108367866033602560000 :=
  splitCell outer166 outer167

private theorem outer169 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨82575491670227, 91750546300252⟩ 108367866033602560000 :=
  splitCell outer163 outer168

private theorem outer170 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨73400437040202, 91750546300252⟩ 108367866033602560000 :=
  splitCell outer158 outer169

private theorem outer171 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨91750546300252, 96338073615264⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer172 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨96338073615264, 100925600930277⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer173 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨91750546300252, 100925600930277⟩ 108367866033602560000 :=
  splitCell outer171 outer172

private theorem outer174 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨100925600930277, 110100655560303⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer175 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨91750546300252, 110100655560303⟩ 108367866033602560000 :=
  splitCell outer173 outer174

private theorem outer176 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨73400437040202, 110100655560303⟩ 108367866033602560000 :=
  splitCell outer170 outer175

private theorem outer177 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨110100655560303, 128450764820354⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer178 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨128450764820354, 146800874080405⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer179 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨110100655560303, 146800874080405⟩ 108367866033602560000 :=
  splitCell outer177 outer178

private theorem outer180 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨73400437040202, 146800874080405⟩ 108367866033602560000 :=
  splitCell outer176 outer179

private theorem outer181 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨0, 146800874080405⟩ 108367866033602560000 :=
  splitCell outer155 outer180

private theorem outer182 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨146800874080405, 165150983340455⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer183 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨165150983340455, 174326037970480⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer184 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨174326037970480, 183501092600506⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer185 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨165150983340455, 183501092600506⟩ 108367866033602560000 :=
  splitCell outer183 outer184

private theorem outer186 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨146800874080405, 183501092600506⟩ 108367866033602560000 :=
  splitCell outer182 outer185

private theorem outer187 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨183501092600506, 188088619915518⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer188 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨188088619915518, 192676147230531⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer189 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨183501092600506, 192676147230531⟩ 108367866033602560000 :=
  splitCell outer187 outer188

private theorem outer190 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨192676147230531, 194969910888037⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer191 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨194969910888037, 197263674545544⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer192 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨192676147230531, 197263674545544⟩ 108367866033602560000 :=
  splitCell outer190 outer191

private theorem outer193 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨197263674545544, 199557438203050⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer194 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨199557438203050, 201851201860557⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer195 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨197263674545544, 201851201860557⟩ 108367866033602560000 :=
  splitCell outer193 outer194

private theorem outer196 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨192676147230531, 201851201860557⟩ 108367866033602560000 :=
  splitCell outer192 outer195

private theorem outer197 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨183501092600506, 201851201860557⟩ 108367866033602560000 :=
  splitCell outer189 outer196

private theorem outer198 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨201851201860557, 202998083689310⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer199 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨202998083689310, 204144965518063⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer200 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨201851201860557, 204144965518063⟩ 108367866033602560000 :=
  splitCell outer198 outer199

private theorem outer201 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨204144965518063, 205291847346816⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer202 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨205291847346816, 206438729175569⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer203 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨204144965518063, 206438729175569⟩ 108367866033602560000 :=
  splitCell outer201 outer202

private theorem outer204 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨201851201860557, 206438729175569⟩ 108367866033602560000 :=
  splitCell outer200 outer203

private theorem outer205 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨206438729175569, 207585611004322⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer206 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨207585611004322, 208159051918698⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer207 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨208159051918698, 208732492833075⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer208 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨207585611004322, 208732492833075⟩ 108367866033602560000 :=
  splitCell outer206 outer207

private theorem outer209 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨206438729175569, 208732492833075⟩ 108367866033602560000 :=
  splitCell outer205 outer208

private theorem outer210 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨208732492833075, 209305933747451⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer211 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨209305933747451, 209879374661828⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer212 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨208732492833075, 209879374661828⟩ 108367866033602560000 :=
  splitCell outer210 outer211

private theorem outer213 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨209879374661828, 210452815576205⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer214 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨210452815576205, 211026256490582⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer215 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨209879374661828, 211026256490582⟩ 108367866033602560000 :=
  splitCell outer213 outer214

private theorem outer216 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨208732492833075, 211026256490582⟩ 108367866033602560000 :=
  splitCell outer212 outer215

private theorem outer217 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨206438729175569, 211026256490582⟩ 108367866033602560000 :=
  splitCell outer209 outer216

private theorem outer218 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨201851201860557, 211026256490582⟩ 108367866033602560000 :=
  splitCell outer204 outer217

private theorem outer219 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211026256490582, 211599697404958⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer220 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211599697404958, 211886417862146⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer221 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211886417862146, 212173138319335⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer222 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211599697404958, 212173138319335⟩ 108367866033602560000 :=
  splitCell outer220 outer221

private theorem outer223 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211026256490582, 212173138319335⟩ 108367866033602560000 :=
  splitCell outer219 outer222

private theorem outer224 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨212173138319335, 212459858776523⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer225 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨212459858776523, 212746579233711⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer226 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨212173138319335, 212746579233711⟩ 108367866033602560000 :=
  splitCell outer224 outer225

private theorem outer227 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨212746579233711, 213033299690899⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer228 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨213033299690899, 213320020148088⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer229 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨212746579233711, 213320020148088⟩ 108367866033602560000 :=
  splitCell outer227 outer228

private theorem outer230 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨212173138319335, 213320020148088⟩ 108367866033602560000 :=
  splitCell outer226 outer229

private theorem outer231 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211026256490582, 213320020148088⟩ 108367866033602560000 :=
  splitCell outer223 outer230

private theorem outer232 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨213320020148088, 213606740605276⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer233 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨213606740605276, 213893461062464⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer234 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨213320020148088, 213893461062464⟩ 108367866033602560000 :=
  splitCell outer232 outer233

private theorem outer235 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨213893461062464, 214466901976841⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer236 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨213320020148088, 214466901976841⟩ 108367866033602560000 :=
  splitCell outer234 outer235

private theorem outer237 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨214466901976841, 215040342891218⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer238 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨215040342891218, 215613783805595⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer239 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨214466901976841, 215613783805595⟩ 108367866033602560000 :=
  splitCell outer237 outer238

private theorem outer240 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨213320020148088, 215613783805595⟩ 108367866033602560000 :=
  splitCell outer236 outer239

private theorem outer241 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211026256490582, 215613783805595⟩ 108367866033602560000 :=
  splitCell outer231 outer240

private theorem outer242 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨215613783805595, 216760665634348⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer243 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨216760665634348, 217907547463101⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer244 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨215613783805595, 217907547463101⟩ 108367866033602560000 :=
  splitCell outer242 outer243

private theorem outer245 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨217907547463101, 219054429291854⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer246 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨219054429291854, 220201311120608⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer247 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨217907547463101, 220201311120608⟩ 108367866033602560000 :=
  splitCell outer245 outer246

private theorem outer248 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨215613783805595, 220201311120608⟩ 108367866033602560000 :=
  splitCell outer244 outer247

private theorem outer249 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨211026256490582, 220201311120608⟩ 108367866033602560000 :=
  splitCell outer241 outer248

private theorem outer250 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨201851201860557, 220201311120608⟩ 108367866033602560000 :=
  splitCell outer218 outer249

private theorem outer251 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨183501092600506, 220201311120608⟩ 108367866033602560000 :=
  splitCell outer197 outer250

private theorem outer252 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨146800874080405, 220201311120608⟩ 108367866033602560000 :=
  splitCell outer186 outer251

private theorem outer253 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨220201311120608, 221348192949361⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer254 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨221348192949361, 222495074778114⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer255 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨220201311120608, 222495074778114⟩ 108367866033602560000 :=
  splitCell outer253 outer254

private theorem outer256 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨222495074778114, 224788838435620⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer257 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨220201311120608, 224788838435620⟩ 108367866033602560000 :=
  splitCell outer255 outer256

private theorem outer258 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨224788838435620, 227082602093126⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer259 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨227082602093126, 229376365750633⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer260 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨224788838435620, 229376365750633⟩ 108367866033602560000 :=
  splitCell outer258 outer259

private theorem outer261 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨220201311120608, 229376365750633⟩ 108367866033602560000 :=
  splitCell outer257 outer260

private theorem outer262 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨229376365750633, 233963893065645⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer263 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨233963893065645, 238551420380658⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer264 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨229376365750633, 238551420380658⟩ 108367866033602560000 :=
  splitCell outer262 outer263

private theorem outer265 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨220201311120608, 238551420380658⟩ 108367866033602560000 :=
  splitCell outer261 outer264

private theorem outer266 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨238551420380658, 243138947695670⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer267 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨243138947695670, 245432711353176⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer268 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨245432711353176, 246579593181929⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer269 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨246579593181929, 247726475010683⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer270 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨245432711353176, 247726475010683⟩ 108367866033602560000 :=
  splitCell outer268 outer269

private theorem outer271 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨243138947695670, 247726475010683⟩ 108367866033602560000 :=
  splitCell outer267 outer270

private theorem outer272 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨238551420380658, 247726475010683⟩ 108367866033602560000 :=
  splitCell outer266 outer271

private theorem outer273 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨247726475010683, 248873356839436⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer274 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨248873356839436, 249446797753812⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer275 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨249446797753812, 250020238668189⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer276 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨248873356839436, 250020238668189⟩ 108367866033602560000 :=
  splitCell outer274 outer275

private theorem outer277 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨247726475010683, 250020238668189⟩ 108367866033602560000 :=
  splitCell outer273 outer276

private theorem outer278 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨250020238668189, 250593679582565⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer279 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨250593679582565, 251167120496942⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer280 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨250020238668189, 251167120496942⟩ 108367866033602560000 :=
  splitCell outer278 outer279

private theorem outer281 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨251167120496942, 251453840954130⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer282 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨251453840954130, 251740561411319⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer283 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨251167120496942, 251740561411319⟩ 108367866033602560000 :=
  splitCell outer281 outer282

private theorem outer284 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨251740561411319, 252027281868507⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer285 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252027281868507, 252314002325696⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer286 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨251740561411319, 252314002325696⟩ 108367866033602560000 :=
  splitCell outer284 outer285

private theorem outer287 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨251167120496942, 252314002325696⟩ 108367866033602560000 :=
  splitCell outer283 outer286

private theorem outer288 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨250020238668189, 252314002325696⟩ 108367866033602560000 :=
  splitCell outer280 outer287

private theorem outer289 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨247726475010683, 252314002325696⟩ 108367866033602560000 :=
  splitCell outer277 outer288

private theorem outer290 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252314002325696, 252600722782884⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer291 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252600722782884, 252887443240072⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer292 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252314002325696, 252887443240072⟩ 108367866033602560000 :=
  splitCell outer290 outer291

private theorem outer293 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252887443240072, 253030803468666⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer294 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253030803468666, 253174163697260⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer295 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252887443240072, 253174163697260⟩ 108367866033602560000 :=
  splitCell outer293 outer294

private theorem outer296 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253174163697260, 253317523925854⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer297 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253317523925854, 253460884154449⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer298 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253174163697260, 253460884154449⟩ 108367866033602560000 :=
  splitCell outer296 outer297

private theorem outer299 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252887443240072, 253460884154449⟩ 108367866033602560000 :=
  splitCell outer295 outer298

private theorem outer300 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252314002325696, 253460884154449⟩ 108367866033602560000 :=
  splitCell outer292 outer299

private theorem outer301 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253460884154449, 253604244383043⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer302 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253604244383043, 253747604611637⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer303 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253460884154449, 253747604611637⟩ 108367866033602560000 :=
  splitCell outer301 outer302

private theorem outer304 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253747604611637, 253890964840231⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer305 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253890964840231, 254034325068825⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer306 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253747604611637, 254034325068825⟩ 108367866033602560000 :=
  splitCell outer304 outer305

private theorem outer307 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253460884154449, 254034325068825⟩ 108367866033602560000 :=
  splitCell outer303 outer306

private theorem outer308 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254034325068825, 254177685297419⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer309 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254177685297419, 254321045526013⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer310 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254034325068825, 254321045526013⟩ 108367866033602560000 :=
  splitCell outer308 outer309

private theorem outer311 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254321045526013, 254392725640310⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer312 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254392725640310, 254464405754607⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer313 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254321045526013, 254464405754607⟩ 108367866033602560000 :=
  splitCell outer311 outer312

private theorem outer314 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254464405754607, 254536085868904⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer315 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254536085868904, 254607765983202⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer316 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254464405754607, 254607765983202⟩ 108367866033602560000 :=
  splitCell outer314 outer315

private theorem outer317 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254321045526013, 254607765983202⟩ 108367866033602560000 :=
  splitCell outer313 outer316

private theorem outer318 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254034325068825, 254607765983202⟩ 108367866033602560000 :=
  splitCell outer310 outer317

private theorem outer319 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨253460884154449, 254607765983202⟩ 108367866033602560000 :=
  splitCell outer307 outer318

private theorem outer320 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252314002325696, 254607765983202⟩ 108367866033602560000 :=
  splitCell outer300 outer319

private theorem outer321 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254607765983202, 254679446097499⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer322 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254679446097499, 254751126211796⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer323 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254607765983202, 254751126211796⟩ 108367866033602560000 :=
  splitCell outer321 outer322

private theorem outer324 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254751126211796, 254822806326093⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer325 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254822806326093, 254894486440390⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer326 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254751126211796, 254894486440390⟩ 108367866033602560000 :=
  splitCell outer324 outer325

private theorem outer327 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254607765983202, 254894486440390⟩ 108367866033602560000 :=
  splitCell outer323 outer326

private theorem outer328 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254894486440390, 254966166554687⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer329 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254966166554687, 255037846668984⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer330 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254894486440390, 255037846668984⟩ 108367866033602560000 :=
  splitCell outer328 outer329

private theorem outer331 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255037846668984, 255109526783281⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer332 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255109526783281, 255181206897578⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer333 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255037846668984, 255181206897578⟩ 108367866033602560000 :=
  splitCell outer331 outer332

private theorem outer334 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254894486440390, 255181206897578⟩ 108367866033602560000 :=
  splitCell outer330 outer333

private theorem outer335 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254607765983202, 255181206897578⟩ 108367866033602560000 :=
  splitCell outer327 outer334

private theorem outer336 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255181206897578, 255252887011875⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer337 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255252887011875, 255324567126172⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer338 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255181206897578, 255324567126172⟩ 108367866033602560000 :=
  splitCell outer336 outer337

private theorem outer339 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255324567126172, 255396247240469⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer340 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255396247240469, 255467927354766⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer341 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255324567126172, 255467927354766⟩ 108367866033602560000 :=
  splitCell outer339 outer340

private theorem outer342 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255181206897578, 255467927354766⟩ 108367866033602560000 :=
  splitCell outer338 outer341

private theorem outer343 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255467927354766, 255539607469063⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer344 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255539607469063, 255611287583360⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer345 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255467927354766, 255611287583360⟩ 108367866033602560000 :=
  splitCell outer343 outer344

private theorem outer346 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255611287583360, 255682967697657⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer347 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255682967697657, 255754647811955⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer348 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255611287583360, 255754647811955⟩ 108367866033602560000 :=
  splitCell outer346 outer347

private theorem outer349 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255467927354766, 255754647811955⟩ 108367866033602560000 :=
  splitCell outer345 outer348

private theorem outer350 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255181206897578, 255754647811955⟩ 108367866033602560000 :=
  splitCell outer342 outer349

private theorem outer351 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254607765983202, 255754647811955⟩ 108367866033602560000 :=
  splitCell outer335 outer350

private theorem outer352 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255754647811955, 255826327926252⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer353 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255826327926252, 255898008040549⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer354 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255754647811955, 255898008040549⟩ 108367866033602560000 :=
  splitCell outer352 outer353

private theorem outer355 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255898008040549, 255969688154846⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer356 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255969688154846, 256041368269143⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer357 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255898008040549, 256041368269143⟩ 108367866033602560000 :=
  splitCell outer355 outer356

private theorem outer358 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255754647811955, 256041368269143⟩ 108367866033602560000 :=
  splitCell outer354 outer357

private theorem outer359 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256041368269143, 256113048383440⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer360 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256113048383440, 256184728497737⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer361 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256041368269143, 256184728497737⟩ 108367866033602560000 :=
  splitCell outer359 outer360

private theorem outer362 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256184728497737, 256256408612034⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer363 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256256408612034, 256328088726332⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer364 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256184728497737, 256328088726332⟩ 108367866033602560000 :=
  splitCell outer362 outer363

private theorem outer365 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256041368269143, 256328088726332⟩ 108367866033602560000 :=
  splitCell outer361 outer364

private theorem outer366 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255754647811955, 256328088726332⟩ 108367866033602560000 :=
  splitCell outer358 outer365

private theorem outer367 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256328088726332, 256399768840629⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer368 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256399768840629, 256471448954926⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer369 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256328088726332, 256471448954926⟩ 108367866033602560000 :=
  splitCell outer367 outer368

private theorem outer370 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256471448954926, 256543129069223⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer371 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256543129069223, 256614809183520⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer372 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256471448954926, 256614809183520⟩ 108367866033602560000 :=
  splitCell outer370 outer371

private theorem outer373 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256328088726332, 256614809183520⟩ 108367866033602560000 :=
  splitCell outer369 outer372

private theorem outer374 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256614809183520, 256686489297817⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer375 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256686489297817, 256758169412114⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer376 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256614809183520, 256758169412114⟩ 108367866033602560000 :=
  splitCell outer374 outer375

private theorem outer377 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256758169412114, 256829849526411⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer378 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256829849526411, 256901529640709⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer379 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256758169412114, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer377 outer378

private theorem outer380 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256614809183520, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer376 outer379

private theorem outer381 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256328088726332, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer373 outer380

private theorem outer382 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨255754647811955, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer366 outer381

private theorem outer383 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨254607765983202, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer351 outer382

private theorem outer384 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨252314002325696, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer320 outer383

private theorem outer385 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨247726475010683, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer289 outer384

private theorem outer386 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨238551420380658, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer272 outer385

private theorem outer387 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨220201311120608, 256901529640709⟩ 108367866033602560000 :=
  splitCell outer265 outer386

private theorem outer388 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 256973209755006⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer389 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256973209755006, 257044889869303⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer390 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 257044889869303⟩ 108367866033602560000 :=
  splitCell outer388 outer389

private theorem outer391 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257044889869303, 257188250097897⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer392 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 257188250097897⟩ 108367866033602560000 :=
  splitCell outer390 outer391

private theorem outer393 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257188250097897, 257331610326491⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer394 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257331610326491, 257474970555085⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer395 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257188250097897, 257474970555085⟩ 108367866033602560000 :=
  splitCell outer393 outer394

private theorem outer396 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 257474970555085⟩ 108367866033602560000 :=
  splitCell outer392 outer395

private theorem outer397 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257474970555085, 257618330783679⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer398 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257618330783679, 257761691012273⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer399 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257474970555085, 257761691012273⟩ 108367866033602560000 :=
  splitCell outer397 outer398

private theorem outer400 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257761691012273, 257905051240867⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer401 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257905051240867, 258048411469462⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer402 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257761691012273, 258048411469462⟩ 108367866033602560000 :=
  splitCell outer400 outer401

private theorem outer403 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨257474970555085, 258048411469462⟩ 108367866033602560000 :=
  splitCell outer399 outer402

private theorem outer404 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 258048411469462⟩ 108367866033602560000 :=
  splitCell outer396 outer403

private theorem outer405 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258048411469462, 258191771698056⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer406 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258191771698056, 258335131926650⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer407 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258048411469462, 258335131926650⟩ 108367866033602560000 :=
  splitCell outer405 outer406

private theorem outer408 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258335131926650, 258478492155244⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer409 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258478492155244, 258621852383838⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer410 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258335131926650, 258621852383838⟩ 108367866033602560000 :=
  splitCell outer408 outer409

private theorem outer411 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258048411469462, 258621852383838⟩ 108367866033602560000 :=
  splitCell outer407 outer410

private theorem outer412 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258621852383838, 258765212612432⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer413 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258765212612432, 258908572841026⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer414 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258621852383838, 258908572841026⟩ 108367866033602560000 :=
  splitCell outer412 outer413

private theorem outer415 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258908572841026, 259195293298215⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer416 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258621852383838, 259195293298215⟩ 108367866033602560000 :=
  splitCell outer414 outer415

private theorem outer417 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨258048411469462, 259195293298215⟩ 108367866033602560000 :=
  splitCell outer411 outer416

private theorem outer418 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 259195293298215⟩ 108367866033602560000 :=
  splitCell outer404 outer417

private theorem outer419 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨259195293298215, 259482013755403⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer420 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨259482013755403, 259768734212591⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer421 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨259195293298215, 259768734212591⟩ 108367866033602560000 :=
  splitCell outer419 outer420

private theorem outer422 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨259768734212591, 260055454669779⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer423 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨260055454669779, 260342175126968⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer424 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨259768734212591, 260342175126968⟩ 108367866033602560000 :=
  splitCell outer422 outer423

private theorem outer425 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨259195293298215, 260342175126968⟩ 108367866033602560000 :=
  splitCell outer421 outer424

private theorem outer426 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨260342175126968, 260628895584156⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer427 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨260628895584156, 260915616041344⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer428 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨260342175126968, 260915616041344⟩ 108367866033602560000 :=
  splitCell outer426 outer427

private theorem outer429 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨260915616041344, 261202336498532⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer430 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨261202336498532, 261489056955721⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer431 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨260915616041344, 261489056955721⟩ 108367866033602560000 :=
  splitCell outer429 outer430

private theorem outer432 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨260342175126968, 261489056955721⟩ 108367866033602560000 :=
  splitCell outer428 outer431

private theorem outer433 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨259195293298215, 261489056955721⟩ 108367866033602560000 :=
  splitCell outer425 outer432

private theorem outer434 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 261489056955721⟩ 108367866033602560000 :=
  splitCell outer418 outer433

private theorem outer435 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨261489056955721, 261775777412909⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer436 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨261775777412909, 262062497870097⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer437 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨261489056955721, 262062497870097⟩ 108367866033602560000 :=
  splitCell outer435 outer436

private theorem outer438 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨262062497870097, 262349218327285⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer439 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨262349218327285, 262635938784474⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer440 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨262062497870097, 262635938784474⟩ 108367866033602560000 :=
  splitCell outer438 outer439

private theorem outer441 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨261489056955721, 262635938784474⟩ 108367866033602560000 :=
  splitCell outer437 outer440

private theorem outer442 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨262635938784474, 263209379698850⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer443 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨263209379698850, 263782820613227⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer444 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨262635938784474, 263782820613227⟩ 108367866033602560000 :=
  splitCell outer442 outer443

private theorem outer445 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨261489056955721, 263782820613227⟩ 108367866033602560000 :=
  splitCell outer441 outer444

private theorem outer446 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨263782820613227, 264356261527603⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer447 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨264356261527603, 264929702441980⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer448 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨263782820613227, 264929702441980⟩ 108367866033602560000 :=
  splitCell outer446 outer447

private theorem outer449 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨264929702441980, 265503143356357⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer450 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨265503143356357, 266076584270734⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer451 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨264929702441980, 266076584270734⟩ 108367866033602560000 :=
  splitCell outer449 outer450

private theorem outer452 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨263782820613227, 266076584270734⟩ 108367866033602560000 :=
  splitCell outer448 outer451

private theorem outer453 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨261489056955721, 266076584270734⟩ 108367866033602560000 :=
  splitCell outer445 outer452

private theorem outer454 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 266076584270734⟩ 108367866033602560000 :=
  splitCell outer434 outer453

private theorem outer455 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨266076584270734, 266650025185110⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer456 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨266650025185110, 267223466099487⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer457 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨266076584270734, 267223466099487⟩ 108367866033602560000 :=
  splitCell outer455 outer456

private theorem outer458 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨267223466099487, 267796907013863⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer459 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨267796907013863, 268370347928240⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer460 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨267223466099487, 268370347928240⟩ 108367866033602560000 :=
  splitCell outer458 outer459

private theorem outer461 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨266076584270734, 268370347928240⟩ 108367866033602560000 :=
  splitCell outer457 outer460

private theorem outer462 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨268370347928240, 268943788842616⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer463 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨268943788842616, 269517229756993⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer464 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨268370347928240, 269517229756993⟩ 108367866033602560000 :=
  splitCell outer462 outer463

private theorem outer465 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨269517229756993, 270090670671370⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer466 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨270090670671370, 270664111585747⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer467 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨269517229756993, 270664111585747⟩ 108367866033602560000 :=
  splitCell outer465 outer466

private theorem outer468 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨268370347928240, 270664111585747⟩ 108367866033602560000 :=
  splitCell outer464 outer467

private theorem outer469 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨266076584270734, 270664111585747⟩ 108367866033602560000 :=
  splitCell outer461 outer468

private theorem outer470 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨270664111585747, 270950832042935⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer471 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨270950832042935, 271237552500123⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer472 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨270664111585747, 271237552500123⟩ 108367866033602560000 :=
  splitCell outer470 outer471

private theorem outer473 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271237552500123, 271524272957311⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer474 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271524272957311, 271810993414500⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer475 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271237552500123, 271810993414500⟩ 108367866033602560000 :=
  splitCell outer473 outer474

private theorem outer476 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨270664111585747, 271810993414500⟩ 108367866033602560000 :=
  splitCell outer472 outer475

private theorem outer477 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271810993414500, 271954353643094⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer478 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271954353643094, 272097713871688⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer479 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271810993414500, 272097713871688⟩ 108367866033602560000 :=
  splitCell outer477 outer478

private theorem outer480 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272097713871688, 272241074100282⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer481 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272241074100282, 272384434328876⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer482 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272097713871688, 272384434328876⟩ 108367866033602560000 :=
  splitCell outer480 outer481

private theorem outer483 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271810993414500, 272384434328876⟩ 108367866033602560000 :=
  splitCell outer479 outer482

private theorem outer484 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272384434328876, 272527794557470⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer485 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272527794557470, 272671154786064⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer486 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272384434328876, 272671154786064⟩ 108367866033602560000 :=
  splitCell outer484 outer485

private theorem outer487 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272671154786064, 272814515014658⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer488 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272814515014658, 272957875243253⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer489 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272671154786064, 272957875243253⟩ 108367866033602560000 :=
  splitCell outer487 outer488

private theorem outer490 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272384434328876, 272957875243253⟩ 108367866033602560000 :=
  splitCell outer486 outer489

private theorem outer491 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨271810993414500, 272957875243253⟩ 108367866033602560000 :=
  splitCell outer483 outer490

private theorem outer492 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨270664111585747, 272957875243253⟩ 108367866033602560000 :=
  splitCell outer476 outer491

private theorem outer493 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272957875243253, 273101235471847⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer494 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨273101235471847, 273244595700441⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer495 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272957875243253, 273244595700441⟩ 108367866033602560000 :=
  splitCell outer493 outer494

private theorem outer496 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨273244595700441, 273387955929035⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer497 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨273387955929035, 273531316157629⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer498 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨273244595700441, 273531316157629⟩ 108367866033602560000 :=
  splitCell outer496 outer497

private theorem outer499 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272957875243253, 273531316157629⟩ 108367866033602560000 :=
  splitCell outer495 outer498

private theorem outer500 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨273531316157629, 273818036614817⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer501 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨273818036614817, 274104757072006⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer502 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨273531316157629, 274104757072006⟩ 108367866033602560000 :=
  splitCell outer500 outer501

private theorem outer503 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272957875243253, 274104757072006⟩ 108367866033602560000 :=
  splitCell outer499 outer502

private theorem outer504 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨274104757072006, 274391477529194⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer505 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨274391477529194, 274678197986383⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer506 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨274104757072006, 274678197986383⟩ 108367866033602560000 :=
  splitCell outer504 outer505

private theorem outer507 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨274678197986383, 274964918443571⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer508 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨274964918443571, 275251638900760⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer509 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨274678197986383, 275251638900760⟩ 108367866033602560000 :=
  splitCell outer507 outer508

private theorem outer510 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨274104757072006, 275251638900760⟩ 108367866033602560000 :=
  splitCell outer506 outer509

private theorem outer511 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨272957875243253, 275251638900760⟩ 108367866033602560000 :=
  splitCell outer503 outer510

private theorem outer512 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨270664111585747, 275251638900760⟩ 108367866033602560000 :=
  splitCell outer492 outer511

private theorem outer513 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨266076584270734, 275251638900760⟩ 108367866033602560000 :=
  splitCell outer469 outer512

private theorem outer514 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 275251638900760⟩ 108367866033602560000 :=
  splitCell outer454 outer513

private theorem outer515 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275251638900760, 275538359357948⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer516 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275538359357948, 275825079815136⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer517 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275251638900760, 275825079815136⟩ 108367866033602560000 :=
  splitCell outer515 outer516

private theorem outer518 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275825079815136, 276111800272324⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer519 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276111800272324, 276398520729513⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer520 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275825079815136, 276398520729513⟩ 108367866033602560000 :=
  splitCell outer518 outer519

private theorem outer521 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275251638900760, 276398520729513⟩ 108367866033602560000 :=
  splitCell outer517 outer520

private theorem outer522 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276398520729513, 276541880958107⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer523 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276541880958107, 276685241186701⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer524 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276398520729513, 276685241186701⟩ 108367866033602560000 :=
  splitCell outer522 outer523

private theorem outer525 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276685241186701, 276828601415295⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer526 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276828601415295, 276971961643889⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer527 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276685241186701, 276971961643889⟩ 108367866033602560000 :=
  splitCell outer525 outer526

private theorem outer528 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276398520729513, 276971961643889⟩ 108367866033602560000 :=
  splitCell outer524 outer527

private theorem outer529 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276971961643889, 277115321872483⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer530 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277115321872483, 277258682101077⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer531 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276971961643889, 277258682101077⟩ 108367866033602560000 :=
  splitCell outer529 outer530

private theorem outer532 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277258682101077, 277402042329671⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer533 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277402042329671, 277545402558266⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer534 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277258682101077, 277545402558266⟩ 108367866033602560000 :=
  splitCell outer532 outer533

private theorem outer535 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276971961643889, 277545402558266⟩ 108367866033602560000 :=
  splitCell outer531 outer534

private theorem outer536 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨276398520729513, 277545402558266⟩ 108367866033602560000 :=
  splitCell outer528 outer535

private theorem outer537 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275251638900760, 277545402558266⟩ 108367866033602560000 :=
  splitCell outer521 outer536

private theorem outer538 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277545402558266, 277688762786860⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer539 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277688762786860, 277832123015454⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer540 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277545402558266, 277832123015454⟩ 108367866033602560000 :=
  splitCell outer538 outer539

private theorem outer541 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277832123015454, 277975483244048⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer542 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277975483244048, 278118843472642⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer543 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277832123015454, 278118843472642⟩ 108367866033602560000 :=
  splitCell outer541 outer542

private theorem outer544 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277545402558266, 278118843472642⟩ 108367866033602560000 :=
  splitCell outer540 outer543

private theorem outer545 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278118843472642, 278405563929830⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer546 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278405563929830, 278548924158424⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer547 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278548924158424, 278692284387019⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer548 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278405563929830, 278692284387019⟩ 108367866033602560000 :=
  splitCell outer546 outer547

private theorem outer549 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278118843472642, 278692284387019⟩ 108367866033602560000 :=
  splitCell outer545 outer548

private theorem outer550 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277545402558266, 278692284387019⟩ 108367866033602560000 :=
  splitCell outer544 outer549

private theorem outer551 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278692284387019, 278835644615613⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer552 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278835644615613, 278979004844207⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer553 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278692284387019, 278979004844207⟩ 108367866033602560000 :=
  splitCell outer551 outer552

private theorem outer554 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278979004844207, 279122365072801⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer555 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279122365072801, 279265725301395⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer556 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278979004844207, 279265725301395⟩ 108367866033602560000 :=
  splitCell outer554 outer555

private theorem outer557 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278692284387019, 279265725301395⟩ 108367866033602560000 :=
  splitCell outer553 outer556

private theorem outer558 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279265725301395, 279409085529989⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer559 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279409085529989, 279552445758583⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer560 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279265725301395, 279552445758583⟩ 108367866033602560000 :=
  splitCell outer558 outer559

private theorem outer561 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279552445758583, 279695805987177⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer562 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279695805987177, 279839166215772⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer563 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279552445758583, 279839166215772⟩ 108367866033602560000 :=
  splitCell outer561 outer562

private theorem outer564 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279265725301395, 279839166215772⟩ 108367866033602560000 :=
  splitCell outer560 outer563

private theorem outer565 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨278692284387019, 279839166215772⟩ 108367866033602560000 :=
  splitCell outer557 outer564

private theorem outer566 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨277545402558266, 279839166215772⟩ 108367866033602560000 :=
  splitCell outer550 outer565

private theorem outer567 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275251638900760, 279839166215772⟩ 108367866033602560000 :=
  splitCell outer537 outer566

private theorem outer568 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279839166215772, 279982526444366⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer569 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279982526444366, 280125886672960⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer570 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279839166215772, 280125886672960⟩ 108367866033602560000 :=
  splitCell outer568 outer569

private theorem outer571 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨280125886672960, 280412607130148⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer572 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279839166215772, 280412607130148⟩ 108367866033602560000 :=
  splitCell outer570 outer571

private theorem outer573 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨280412607130148, 280699327587336⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer574 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨280699327587336, 280986048044525⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer575 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨280412607130148, 280986048044525⟩ 108367866033602560000 :=
  splitCell outer573 outer574

private theorem outer576 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279839166215772, 280986048044525⟩ 108367866033602560000 :=
  splitCell outer572 outer575

private theorem outer577 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨280986048044525, 281559488958901⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer578 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨281559488958901, 282132929873278⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer579 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨280986048044525, 282132929873278⟩ 108367866033602560000 :=
  splitCell outer577 outer578

private theorem outer580 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279839166215772, 282132929873278⟩ 108367866033602560000 :=
  splitCell outer576 outer579

private theorem outer581 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨282132929873278, 283279811702031⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer582 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨283279811702031, 284426693530785⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer583 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨282132929873278, 284426693530785⟩ 108367866033602560000 :=
  splitCell outer581 outer582

private theorem outer584 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨279839166215772, 284426693530785⟩ 108367866033602560000 :=
  splitCell outer580 outer583

private theorem outer585 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275251638900760, 284426693530785⟩ 108367866033602560000 :=
  splitCell outer567 outer584

private theorem outer586 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨284426693530785, 289014220845798⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer587 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨289014220845798, 293601748160811⟩ 108367866033602560000 :=
  certifyExpanded expandedCoeffs _ _ _ _ true expanded_eq (by decide +kernel)

private theorem outer588 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨284426693530785, 293601748160811⟩ 108367866033602560000 :=
  splitCell outer586 outer587

private theorem outer589 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨275251638900760, 293601748160811⟩ 108367866033602560000 :=
  splitCell outer585 outer588

private theorem outer590 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨256901529640709, 293601748160811⟩ 108367866033602560000 :=
  splitCell outer514 outer589

private theorem outer591 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨220201311120608, 293601748160811⟩ 108367866033602560000 :=
  splitCell outer387 outer590

private theorem outer592 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨146800874080405, 293601748160811⟩ 108367866033602560000 :=
  splitCell outer252 outer591

private theorem outer593 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨0, 293601748160811⟩ 108367866033602560000 :=
  splitCell outer181 outer592

private theorem outer594 : CellCap .three ⟨306250976660336, 306250976660337⟩ ⟨-293601748160811, 293601748160811⟩ 108367866033602560000 :=
  splitCell outer110 outer593

private theorem rowNodup : ((rowWeights .three).map Prod.fst).Nodup := by decide

private theorem rowWeight (p : ℕ × ℕ) (hp : p ∈ rowWeights .three) :
    p.2 = weight .three p.1 := by
  have h : ((rowWeights .three).all fun q => decide (q.2 = weight .three q.1)) = true := by decide
  exact of_decide_eq_true ((List.all_eq_true.mp h) p hp)

theorem row3_unit :
    LogCircleCap .three 1 BoydNine.ScalarRow.three.discBound := by
  apply rowCap unit366 ?_ ?_ ?_ rowNodup rowWeight
  · norm_num [Box.Holds, point, scale]
  · norm_num [point, scale]
  · norm_num [point, scale, BoydNine.ScalarRow.discBound]

theorem row3_outer :
    LogCircleCap .three (Real.exp (BoydNine.C * BoydNine.ScalarRow.three.radius)) BoydNine.ScalarRow.three.circleBound := by
  apply rowCap outer594 ?_ ?_ ?_ rowNodup rowWeight
  · rw [← Real.exp_nat_mul]
    change point 306250976660336 ≤ Real.exp _ ∧ Real.exp _ ≤ point 306250976660337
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

theorem row3_caps :
    LogCircleCap .three 1 BoydNine.ScalarRow.three.discBound ∧
      LogCircleCap .three (Real.exp (BoydNine.C * BoydNine.ScalarRow.three.radius))
        BoydNine.ScalarRow.three.circleBound :=
  ⟨row3_unit, row3_outer⟩

end BoydClean.Nine.Circle34
