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

def rl0 : RawL := ⟨1, 1, [(1, (89857, 100000)), (2, (1, 32)), (3, (5249, 100000)), (4, (5981, 100000)), (5, (457, 20000)), (6, (4389, 10000)), (7, (149, 25000)), (8, (413, 25000)), (9, (383, 25000)), (10, (4591, 20000)), (12, (2767, 100000)), (14, (1003, 6250)), (15, (7587, 50000)), (18, (779, 100000)), (20, (7, 3125)), (21, (1527, 20000)), (22, (169, 2500)), (24, (1089, 100000)), (25, (267, 20000)), (26, (3243, 50000)), (30, (11, 25000)), (33, (439, 12500)), (34, (587, 20000)), (35, (727, 100000)), (38, (17, 2500)), (39, (1091, 100000)), (46, (97, 25000)), (55, (321, 50000)), (56, (157, 50000)), (57, (67, 100000))], (-6116, 3125), (216363, 100000), (216357, 100000), (-97277, 50000)⟩
#eval IO.println s!"PLAN 0 c0 {plan (cfg0L rl0 (1, 8))}"
#eval IO.println s!"PLAN 0 c1 {plan (cfg1L rl0 R1_56 kap_56_1 (0, 0))}"
#eval IO.println s!"PLAN 0 c2 {plan (cfg2L rl0 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
