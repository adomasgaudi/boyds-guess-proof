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

def rl9 : RawL := ⟨3, 1, [(1, (317529, 100000)), (2, (14093, 100000)), (3, (79381, 25000)), (4, (1, 50000)), (5, (531, 25000)), (6, (881, 6250)), (8, (21799, 100000)), (10, (1493, 10000)), (14, (4513, 25000)), (15, (1061, 50000)), (17, (3, 100000)), (18, (19807, 20000)), (24, (21801, 100000)), (27, (23043, 100000)), (30, (14931, 100000)), (36, (22351, 100000)), (42, (18051, 100000)), (44, (3, 100000)), (45, (5211, 20000)), (52, (1, 100000)), (63, (3891, 25000)), (78, (1, 100000))], (-172381, 100000), (44573, 12500), (44573, 12500), (-27743, 5000)⟩
#eval IO.println s!"PLAN 9 c0 {plan (cfg0L rl9 (1, 8))}"
#eval IO.println s!"PLAN 9 c1 {plan (cfg1L rl9 R1_36 kap_36_3 (0, 0))}"
#eval IO.println s!"PLAN 9 c2 {plan (cfg2L rl9 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
