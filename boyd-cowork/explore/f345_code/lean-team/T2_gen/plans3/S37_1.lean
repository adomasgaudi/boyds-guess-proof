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

def rl1 : RawL := ⟨1, 1, [(1, (2677, 3125)), (2, (6411, 100000)), (3, (263, 25000)), (4, (981, 50000)), (5, (171, 10000)), (6, (35663, 100000)), (7, (457, 100000)), (8, (1319, 50000)), (9, (2567, 50000)), (10, (10393, 100000)), (12, (2223, 25000)), (14, (7827, 100000)), (15, (491, 4000)), (18, (141, 100000)), (20, (511, 20000)), (21, (377, 5000)), (22, (427, 20000)), (26, (3663, 100000)), (30, (11, 25000)), (33, (873, 25000)), (34, (659, 100000)), (35, (99, 25000)), (39, (49, 3125)), (55, (31, 25000)), (62, (1, 10000)), (77, (7, 6250))], (-81263, 100000), (31641, 25000), (31641, 25000), (-92773, 100000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_37 kap_37_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
