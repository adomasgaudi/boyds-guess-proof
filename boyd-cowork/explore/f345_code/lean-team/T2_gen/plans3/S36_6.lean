import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S36

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl6 : RawL := ⟨2, -1, [(1, (151, 100000)), (2, (151, 100000)), (3, (9081, 10000)), (4, (222619, 100000)), (5, (567, 1250)), (6, (9081, 10000)), (7, (3371, 10000)), (8, (3217, 20000)), (9, (3, 1000)), (10, (567, 1250)), (11, (1297, 20000)), (13, (184, 3125)), (14, (3371, 10000)), (16, (9891, 100000)), (18, (3, 1000)), (22, (1297, 20000)), (26, (184, 3125)), (36, (853, 12500)), (60, (18657, 100000)), (84, (9339, 100000))], (-76327, 20000), (440891, 100000), (110221, 25000), (-609149, 100000)⟩
#eval IO.println s!"PLAN 6 c0 {plan (cfg0L rl6 (1, 8))}"
#eval IO.println s!"PLAN 6 c1 {plan (cfg1L rl6 R1_36 kap_36_2 (0, 0))}"
#eval IO.println s!"PLAN 6 c2 {plan (cfg2L rl6 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
