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

def rl11 : RawL := ⟨3, -1, [(1, (7749, 50000)), (2, (159629, 50000)), (3, (7749, 50000)), (5, (15117, 100000)), (6, (319261, 100000)), (7, (17953, 100000)), (8, (22031, 100000)), (9, (99309, 100000)), (10, (1951, 100000)), (11, (1, 50000)), (15, (3023, 20000)), (21, (8977, 50000)), (24, (4407, 20000)), (30, (1949, 100000)), (31, (1, 100000)), (36, (5691, 25000)), (52, (1, 50000)), (54, (22923, 100000)), (70, (1, 100000)), (90, (24857, 100000)), (126, (1491, 10000))], (-168141, 100000), (70931, 20000), (70931, 20000), (-551067, 100000)⟩
#eval IO.println s!"PLAN 11 c0 {plan (cfg0L rl11 (1, 8))}"
#eval IO.println s!"PLAN 11 c1 {plan (cfg1L rl11 R1_35 kap_35_3 (0, 0))}"
#eval IO.println s!"PLAN 11 c2 {plan (cfg2L rl11 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S35
