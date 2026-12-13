import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S44

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl4 : RawL := ⟨1, -1, [(1, (5229, 100000)), (2, (90731, 100000)), (3, (42339, 100000)), (4, (4717, 100000)), (5, (12277, 50000)), (6, (6, 125)), (7, (7903, 50000)), (8, (953, 100000)), (10, (137, 6250)), (11, (6237, 100000)), (12, (211, 25000)), (13, (1101, 20000)), (17, (513, 20000)), (18, (69, 6250)), (19, (11, 2500)), (24, (1157, 100000)), (30, (8803, 50000)), (42, (8109, 100000)), (50, (117, 12500)), (56, (163, 100000)), (66, (881, 25000)), (70, (149, 25000)), (78, (249, 100000))], (-178073, 100000), (50411, 25000), (50411, 25000), (-42293, 25000)⟩
#eval IO.println s!"PLAN 4 c0 {plan (cfg0L rl4 (1, 8))}"
#eval IO.println s!"PLAN 4 c1 {plan (cfg1L rl4 R1_44 kap_44_1 (0, 0))}"
#eval IO.println s!"PLAN 4 c2 {plan (cfg2L rl4 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
