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

def rl8 : RawL := ⟨2, 1, [(1, (172189, 100000)), (2, (172189, 100000)), (3, (411, 25000)), (4, (9481, 100000)), (5, (537, 20000)), (6, (411, 25000)), (8, (599, 20000)), (9, (5017, 50000)), (10, (537, 20000)), (12, (72659, 100000)), (15, (13463, 50000)), (16, (9, 200)), (18, (5017, 50000)), (20, (4827, 25000)), (21, (609, 4000)), (24, (17589, 100000)), (28, (15347, 100000)), (30, (13463, 50000)), (33, (6409, 100000)), (36, (189, 100000)), (39, (2593, 100000)), (40, (1697, 50000)), (42, (609, 4000)), (44, (713, 20000)), (52, (7347, 100000)), (66, (6409, 100000)), (78, (2593, 100000))], (-32883, 20000), (257443, 100000), (257443, 100000), (-9776, 3125)⟩
#eval IO.println s!"PLAN 8 c0 {plan (cfg0L rl8 (1, 8))}"
#eval IO.println s!"PLAN 8 c1 {plan (cfg1L rl8 R1_54 kap_54_2 (0, 0))}"
#eval IO.println s!"PLAN 8 c2 {plan (cfg2L rl8 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
