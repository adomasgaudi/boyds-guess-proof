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

def rl15 : RawL := ⟨3, -1, [(1, (63, 50000)), (2, (336987, 100000)), (3, (31, 25000)), (4, (12203, 50000)), (5, (68491, 100000)), (6, (168499, 50000)), (7, (3137, 6250)), (8, (14731, 100000)), (9, (1097, 800)), (11, (9559, 100000)), (12, (24407, 100000)), (13, (8053, 100000)), (15, (68497, 100000)), (17, (1, 50000)), (21, (50191, 100000)), (24, (1841, 12500)), (27, (883, 100000)), (30, (3, 100000)), (33, (2389, 25000)), (39, (8049, 100000)), (48, (1, 100000)), (50, (1, 100000)), (54, (5699, 50000)), (70, (7, 100000)), (90, (13349, 50000)), (126, (13403, 100000))], (-574401, 100000), (663167, 100000), (132627, 20000), (-285233, 25000)⟩
#eval IO.println s!"PLAN 15 c0 {plan (cfg0L rl15 (1, 8))}"
#eval IO.println s!"PLAN 15 c1 {plan (cfg1L rl15 R1_54 kap_54_3 (0, 0))}"
#eval IO.println s!"PLAN 15 c2 {plan (cfg2L rl15 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
