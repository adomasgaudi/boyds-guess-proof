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

def rl3 : RawL := ⟨1, -1, [(1, (13, 500)), (2, (22703, 25000)), (3, (21867, 50000)), (4, (5687, 100000)), (5, (11877, 50000)), (6, (501, 10000)), (7, (16069, 100000)), (8, (1473, 100000)), (9, (193, 20000)), (10, (7, 400)), (11, (857, 12500)), (12, (1089, 50000)), (13, (1243, 20000)), (14, (47, 50000)), (15, (31, 10000)), (17, (2909, 100000)), (18, (1593, 100000)), (19, (63, 100000)), (20, (63, 100000)), (24, (619, 100000)), (30, (16051, 100000)), (42, (3697, 50000)), (50, (561, 50000)), (56, (439, 100000)), (66, (3257, 100000)), (70, (1, 3125)), (78, (789, 100000))], (-19609, 10000), (216739, 100000), (216739, 100000), (-97259, 50000)⟩
#eval IO.println s!"PLAN 3 c0 {plan (cfg0L rl3 (1, 8))}"
#eval IO.println s!"PLAN 3 c1 {plan (cfg1L rl3 R1_56 kap_56_1 (0, 0))}"
#eval IO.println s!"PLAN 3 c2 {plan (cfg2L rl3 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
