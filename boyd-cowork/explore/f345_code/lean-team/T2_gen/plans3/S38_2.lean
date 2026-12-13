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

def rl2 : RawL := ⟨1, -1, [(1, (601, 50000)), (2, (92413, 100000)), (3, (5267, 12500)), (4, (5419, 100000)), (5, (24941, 100000)), (6, (3901, 100000)), (7, (16459, 100000)), (8, (803, 100000)), (9, (107, 100000)), (10, (149, 10000)), (11, (1733, 25000)), (12, (1693, 100000)), (13, (2771, 50000)), (16, (373, 100000)), (17, (847, 50000)), (18, (1851, 100000)), (30, (3847, 25000)), (42, (1369, 20000)), (50, (39, 50000)), (66, (31, 1000)), (78, (169, 20000))], (-48683, 25000), (27199, 12500), (217589, 100000), (-97153, 50000)⟩
#eval IO.println s!"PLAN 2 c0 {plan (cfg0L rl2 (1, 8))}"
#eval IO.println s!"PLAN 2 c1 {plan (cfg1L rl2 R1_38 kap_38_1 (0, 0))}"
#eval IO.println s!"PLAN 2 c2 {plan (cfg2L rl2 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S38
