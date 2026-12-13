import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S54

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl4 : RawL := ⟨1, -1, [(1, (1187, 20000)), (2, (91287, 100000)), (3, (21747, 50000)), (4, (5127, 100000)), (5, (3061, 12500)), (6, (4813, 100000)), (7, (15347, 100000)), (8, (309, 25000)), (9, (11, 4000)), (10, (2283, 100000)), (11, (6341, 100000)), (12, (1129, 100000)), (13, (1351, 25000)), (17, (173, 6250)), (18, (1233, 100000)), (19, (413, 100000)), (20, (27, 25000)), (24, (153, 12500)), (30, (16899, 100000)), (42, (157, 2000)), (50, (581, 50000)), (56, (17, 5000)), (66, (107, 3125)), (70, (419, 50000)), (78, (411, 100000))], (-89351, 50000), (201167, 100000), (201167, 100000), (-168011, 100000)⟩
#eval IO.println s!"PLAN 4 c0 {plan (cfg0L rl4 (1, 8))}"
#eval IO.println s!"PLAN 4 c1 {plan (cfg1L rl4 R1_54 kap_54_1 (0, 0))}"
#eval IO.println s!"PLAN 4 c2 {plan (cfg2L rl4 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
