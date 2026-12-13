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

def rl0 : RawL := ⟨1, 1, [(1, (92413, 100000)), (2, (601, 50000)), (3, (3901, 100000)), (4, (5419, 100000)), (5, (149, 10000)), (6, (5267, 12500)), (8, (803, 100000)), (9, (1851, 100000)), (10, (24941, 100000)), (12, (1693, 100000)), (14, (16459, 100000)), (15, (3847, 25000)), (16, (373, 100000)), (18, (107, 100000)), (21, (1369, 20000)), (22, (1733, 25000)), (25, (39, 50000)), (26, (2771, 50000)), (33, (31, 1000)), (34, (847, 50000)), (39, (169, 20000))], (-48683, 25000), (27199, 12500), (217589, 100000), (-97153, 50000)⟩
#eval IO.println s!"PLAN 0 c0 {plan (cfg0L rl0 (1, 8))}"
#eval IO.println s!"PLAN 0 c1 {plan (cfg1L rl0 R1_38 kap_38_1 (0, 0))}"
#eval IO.println s!"PLAN 0 c2 {plan (cfg2L rl0 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S38
