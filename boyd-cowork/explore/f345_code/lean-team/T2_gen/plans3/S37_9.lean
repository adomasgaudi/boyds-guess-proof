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

def rl9 : RawL := ⟨3, 1, [(1, (316093, 100000)), (2, (1307, 10000)), (3, (316097, 100000)), (4, (1, 100000)), (5, (467, 20000)), (6, (6533, 50000)), (8, (1077, 5000)), (10, (1483, 10000)), (14, (3647, 20000)), (15, (1167, 50000)), (17, (1, 100000)), (18, (49377, 50000)), (20, (1, 100000)), (24, (21541, 100000)), (27, (23149, 100000)), (30, (14829, 100000)), (36, (22033, 100000)), (42, (2279, 12500)), (44, (1, 100000)), (45, (5433, 20000)), (55, (3, 100000)), (63, (3191, 20000))], (-21983, 12500), (22379, 6250), (22379, 6250), (-557821, 100000)⟩
#eval IO.println s!"PLAN 9 c0 {plan (cfg0L rl9 (1, 8))}"
#eval IO.println s!"PLAN 9 c1 {plan (cfg1L rl9 R1_37 kap_37_3 (0, 0))}"
#eval IO.println s!"PLAN 9 c2 {plan (cfg2L rl9 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
