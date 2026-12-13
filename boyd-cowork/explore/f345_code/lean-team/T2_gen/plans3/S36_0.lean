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

def rl0 : RawL := ⟨1, 1, [(1, (92601, 100000)), (2, (117, 10000)), (3, (4009, 100000)), (4, (5431, 100000)), (5, (759, 50000)), (6, (10573, 25000)), (8, (773, 100000)), (9, (1911, 100000)), (10, (1251, 5000)), (12, (1739, 100000)), (14, (8201, 50000)), (15, (15311, 100000)), (16, (11, 3125)), (18, (123, 100000)), (21, (3421, 50000)), (22, (3447, 50000)), (25, (81, 100000)), (26, (5493, 100000)), (33, (63, 2000)), (34, (1643, 100000)), (39, (217, 25000))], (-194419, 100000), (10883, 5000), (108829, 50000), (-97167, 50000)⟩
#eval IO.println s!"PLAN 0 c0 {plan (cfg0L rl0 (1, 8))}"
#eval IO.println s!"PLAN 0 c1 {plan (cfg1L rl0 R1_36 kap_36_1 (0, 0))}"
#eval IO.println s!"PLAN 0 c2 {plan (cfg2L rl0 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
