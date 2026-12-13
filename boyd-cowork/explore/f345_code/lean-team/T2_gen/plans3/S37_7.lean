import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S37

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl7 : RawL := ⟨2, -1, [(1, (4461, 100000)), (2, (4461, 100000)), (3, (16117, 25000)), (4, (93163, 50000)), (5, (10431, 100000)), (6, (16117, 25000)), (7, (15133, 100000)), (8, (123, 20000)), (9, (53, 20000)), (10, (10431, 100000)), (11, (2963, 100000)), (12, (329, 50000)), (13, (641, 25000)), (14, (15133, 100000)), (16, (10869, 100000)), (18, (53, 20000)), (20, (627, 20000)), (22, (2963, 100000)), (24, (1339, 10000)), (26, (641, 25000)), (36, (1621, 10000)), (40, (63, 3125)), (60, (29471, 100000)), (84, (16301, 100000))], (-145759, 100000), (62727, 25000), (31363, 12500), (-77433, 25000)⟩
#eval IO.println s!"PLAN 7 c0 {plan (cfg0L rl7 (1, 8))}"
#eval IO.println s!"PLAN 7 c1 {plan (cfg1L rl7 R1_37 kap_37_2 (0, 0))}"
#eval IO.println s!"PLAN 7 c2 {plan (cfg2L rl7 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
