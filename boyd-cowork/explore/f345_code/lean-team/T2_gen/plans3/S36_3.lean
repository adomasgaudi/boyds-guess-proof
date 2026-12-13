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

def rl3 : RawL := ⟨1, -1, [(1, (401, 6250)), (2, (85199, 100000)), (3, (3719, 10000)), (4, (1937, 100000)), (5, (5121, 50000)), (6, (243, 25000)), (7, (7449, 100000)), (8, (121, 5000)), (9, (29, 10000)), (10, (161, 12500)), (11, (547, 25000)), (12, (2339, 25000)), (13, (1803, 50000)), (15, (17, 50000)), (17, (33, 10000)), (18, (997, 20000)), (20, (513, 20000)), (30, (11651, 100000)), (42, (3589, 50000)), (66, (3487, 100000)), (70, (373, 100000)), (78, (1649, 100000))], (-2524, 3125), (63179, 50000), (63179, 50000), (-23051, 25000)⟩
#eval IO.println s!"PLAN 3 c0 {plan (cfg0L rl3 (1, 8))}"
#eval IO.println s!"PLAN 3 c1 {plan (cfg1L rl3 R1_36 kap_36_1 (0, 0))}"
#eval IO.println s!"PLAN 3 c2 {plan (cfg2L rl3 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
