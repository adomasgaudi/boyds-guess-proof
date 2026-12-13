import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S35

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl10 : RawL := ⟨3, -1, [(1, (17, 50000)), (2, (379787, 100000)), (3, (7, 20000)), (4, (1097, 3125)), (5, (16983, 25000)), (6, (379793, 100000)), (7, (7821, 20000)), (8, (7489, 50000)), (9, (76903, 50000)), (11, (1139, 20000)), (12, (35103, 100000)), (15, (2123, 3125)), (21, (39103, 100000)), (24, (7489, 50000)), (27, (1, 25000)), (28, (1, 100000)), (33, (1423, 25000)), (36, (2253, 100000)), (50, (1, 100000)), (54, (1297, 10000)), (70, (1, 25000)), (90, (18323, 100000)), (126, (73, 1250))], (-4479, 800), (665859, 100000), (83231, 12500), (-1135479, 100000)⟩
#eval IO.println s!"PLAN 10 c0 {plan (cfg0L rl10 (1, 8))}"
#eval IO.println s!"PLAN 10 c1 {plan (cfg1L rl10 R1_35 kap_35_3 (0, 0))}"
#eval IO.println s!"PLAN 10 c2 {plan (cfg2L rl10 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S35
