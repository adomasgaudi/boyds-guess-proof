import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S35

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl9 : RawL := ⟨3, 1, [(1, (159629, 50000)), (2, (7749, 50000)), (3, (319261, 100000)), (5, (1951, 100000)), (6, (7749, 50000)), (8, (22031, 100000)), (10, (15117, 100000)), (14, (17953, 100000)), (15, (1949, 100000)), (18, (99309, 100000)), (22, (1, 50000)), (24, (4407, 20000)), (27, (22923, 100000)), (30, (3023, 20000)), (35, (1, 100000)), (36, (5691, 25000)), (42, (8977, 50000)), (45, (24857, 100000)), (52, (1, 50000)), (62, (1, 100000)), (63, (1491, 10000))], (-168141, 100000), (70931, 20000), (70931, 20000), (-551067, 100000)⟩
#eval IO.println s!"PLAN 9 c0 {plan (cfg0L rl9 (1, 8))}"
#eval IO.println s!"PLAN 9 c1 {plan (cfg1L rl9 R1_35 kap_35_3 (0, 0))}"
#eval IO.println s!"PLAN 9 c2 {plan (cfg2L rl9 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S35
