import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S38

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl1 : RawL := ⟨1, 1, [(1, (86451, 100000)), (2, (6659, 100000)), (3, (537, 50000)), (4, (2087, 100000)), (5, (999, 50000)), (6, (17363, 50000)), (7, (1, 125)), (8, (2723, 100000)), (9, (2667, 50000)), (10, (66, 625)), (12, (8539, 100000)), (14, (4129, 50000)), (15, (6369, 50000)), (18, (109, 100000)), (20, (1233, 50000)), (21, (7707, 100000)), (22, (219, 10000)), (26, (1877, 50000)), (30, (1, 5000)), (33, (1757, 50000)), (34, (863, 100000)), (35, (83, 20000)), (39, (1509, 100000)), (55, (161, 100000)), (57, (7, 20000)), (62, (1, 6250)), (77, (31, 25000))], (-1033, 1250), (127347, 100000), (127347, 100000), (-23409, 25000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_38 kap_38_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S38
