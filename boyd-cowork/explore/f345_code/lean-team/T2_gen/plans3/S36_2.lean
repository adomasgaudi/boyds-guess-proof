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

def rl2 : RawL := ⟨1, -1, [(1, (117, 10000)), (2, (92601, 100000)), (3, (10573, 25000)), (4, (5431, 100000)), (5, (1251, 5000)), (6, (4009, 100000)), (7, (8201, 50000)), (8, (773, 100000)), (9, (123, 100000)), (10, (759, 50000)), (11, (3447, 50000)), (12, (1739, 100000)), (13, (5493, 100000)), (16, (11, 3125)), (17, (1643, 100000)), (18, (1911, 100000)), (30, (15311, 100000)), (42, (3421, 50000)), (50, (81, 100000)), (66, (63, 2000)), (78, (217, 25000))], (-194419, 100000), (10883, 5000), (108829, 50000), (-97167, 50000)⟩
#eval IO.println s!"PLAN 2 c0 {plan (cfg0L rl2 (1, 8))}"
#eval IO.println s!"PLAN 2 c1 {plan (cfg1L rl2 R1_36 kap_36_1 (0, 0))}"
#eval IO.println s!"PLAN 2 c2 {plan (cfg2L rl2 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
