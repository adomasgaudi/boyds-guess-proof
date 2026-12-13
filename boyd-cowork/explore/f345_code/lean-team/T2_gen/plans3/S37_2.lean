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

def rl2 : RawL := ⟨1, -1, [(1, (1183, 100000)), (2, (92539, 100000)), (3, (42239, 100000)), (4, (5427, 100000)), (5, (6249, 25000)), (6, (493, 12500)), (7, (4109, 25000)), (8, (199, 25000)), (9, (23, 20000)), (10, (1491, 100000)), (11, (1379, 20000)), (12, (427, 25000)), (13, (5499, 100000)), (16, (3, 800)), (17, (83, 5000)), (18, (377, 20000)), (30, (3829, 25000)), (42, (6837, 100000)), (50, (19, 25000)), (66, (3127, 100000)), (78, (171, 20000))], (-24323, 12500), (54407, 25000), (27203, 12500), (-38857, 20000)⟩
#eval IO.println s!"PLAN 2 c0 {plan (cfg0L rl2 (1, 8))}"
#eval IO.println s!"PLAN 2 c1 {plan (cfg1L rl2 R1_37 kap_37_1 (0, 0))}"
#eval IO.println s!"PLAN 2 c2 {plan (cfg2L rl2 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
