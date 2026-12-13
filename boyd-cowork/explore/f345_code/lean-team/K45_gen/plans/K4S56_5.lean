import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S56

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl5 : RawL := ⟨1, -1, [(1, (8817, 100000)), (2, (83781, 100000)), (3, (1999, 6250)), (4, (2447, 100000)), (5, (11219, 100000)), (6, (1011, 100000)), (7, (4897, 50000)), (8, (1197, 50000)), (10, (523, 20000)), (11, (141, 5000)), (12, (7727, 100000)), (13, (2281, 50000)), (14, (67, 4000)), (15, (7, 6250)), (17, (13, 800)), (18, (1263, 25000)), (19, (171, 50000)), (20, (2631, 100000)), (28, (79, 10000)), (30, (2823, 20000)), (31, (103, 25000)), (42, (4091, 50000)), (66, (839, 20000)), (67, (7, 100000)), (70, (967, 100000)), (73, (1, 50000)), (78, (191, 12500))], (-10669, 12500), (63847, 50000), (63847, 50000), (-95691, 100000)⟩
#eval IO.println s!"PLAN 5 c0 {plan (cfg0L rl5 (1, 8))}"
#eval IO.println s!"PLAN 5 c1 {plan (cfg1L rl5 R1_56 kap_56_1 (0, 0))}"
#eval IO.println s!"PLAN 5 c2 {plan (cfg2L rl5 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
