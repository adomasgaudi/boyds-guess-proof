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

def rl5 : RawL := ⟨2, 1, [(1, (90319, 50000)), (2, (90319, 50000)), (3, (1319, 100000)), (4, (1591, 25000)), (5, (177, 5000)), (6, (1319, 100000)), (9, (14593, 100000)), (10, (177, 5000)), (12, (31761, 50000)), (15, (29283, 100000)), (16, (1741, 20000)), (18, (14593, 100000)), (20, (13311, 100000)), (21, (15513, 100000)), (24, (7207, 50000)), (28, (3831, 25000)), (30, (29283, 100000)), (33, (1073, 50000)), (40, (83, 3125)), (42, (15513, 100000)), (44, (3369, 100000)), (52, (4143, 100000)), (66, (1073, 50000))], (-139393, 100000), (123551, 50000), (247097, 100000), (-151663, 50000)⟩
#eval IO.println s!"PLAN 5 c0 {plan (cfg0L rl5 (1, 8))}"
#eval IO.println s!"PLAN 5 c1 {plan (cfg1L rl5 R1_36 kap_36_2 (0, 0))}"
#eval IO.println s!"PLAN 5 c2 {plan (cfg2L rl5 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
