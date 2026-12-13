import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S49

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl0 : RawL := ⟨1, 1, [(1, (89707, 100000)), (2, (91, 5000)), (3, (4427, 100000)), (4, (1357, 25000)), (5, (1629, 100000)), (6, (43147, 100000)), (8, (667, 50000)), (9, (661, 50000)), (10, (23707, 100000)), (12, (137, 6250)), (14, (8091, 50000)), (15, (1997, 12500)), (18, (123, 20000)), (21, (453, 6250)), (22, (3413, 50000)), (24, (373, 50000)), (25, (461, 50000)), (26, (6287, 100000)), (30, (167, 100000)), (33, (3329, 100000)), (34, (2671, 100000)), (35, (89, 100000)), (38, (3, 50000)), (39, (721, 100000)), (55, (181, 100000)), (56, (21, 5000))], (-195591, 100000), (216937, 100000), (216929, 100000), (-6102, 3125)⟩
#eval IO.println s!"PLAN 0 c0 {plan (cfg0L rl0 (1, 8))}"
#eval IO.println s!"PLAN 0 c1 {plan (cfg1L rl0 R1_49 kap_49_1 (0, 0))}"
#eval IO.println s!"PLAN 0 c2 {plan (cfg2L rl0 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
