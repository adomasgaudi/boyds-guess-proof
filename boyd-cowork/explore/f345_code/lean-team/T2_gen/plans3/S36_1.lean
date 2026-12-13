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

def rl1 : RawL := ⟨1, 1, [(1, (42677, 50000)), (2, (1591, 25000)), (3, (1159, 100000)), (4, (1921, 100000)), (5, (1579, 100000)), (6, (35989, 100000)), (7, (133, 50000)), (8, (1339, 50000)), (9, (5081, 100000)), (10, (10239, 100000)), (12, (569, 6250)), (14, (1533, 20000)), (15, (12027, 100000)), (18, (39, 25000)), (20, (2631, 100000)), (21, (7501, 100000)), (22, (1063, 50000)), (26, (1811, 50000)), (30, (31, 100000)), (33, (3477, 100000)), (34, (139, 25000)), (35, (337, 100000)), (39, (321, 20000)), (55, (69, 50000)), (77, (71, 100000))], (-4007, 5000), (31487, 25000), (31487, 25000), (-46113, 50000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_36 kap_36_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
