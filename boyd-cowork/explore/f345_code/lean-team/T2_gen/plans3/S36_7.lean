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

def rl7 : RawL := ⟨2, -1, [(1, (2513, 50000)), (2, (2513, 50000)), (3, (3101, 5000)), (4, (46513, 25000)), (5, (334, 3125)), (6, (3101, 5000)), (7, (1529, 10000)), (9, (59, 100000)), (10, (334, 3125)), (11, (1287, 50000)), (12, (891, 100000)), (13, (1097, 50000)), (14, (1529, 10000)), (16, (11373, 100000)), (18, (59, 100000)), (20, (3469, 100000)), (22, (1287, 50000)), (24, (6751, 50000)), (26, (1097, 50000)), (36, (4013, 25000)), (40, (2803, 100000)), (60, (28737, 100000)), (84, (15281, 100000))], (-33917, 25000), (15297, 6250), (244747, 100000), (-150761, 50000)⟩
#eval IO.println s!"PLAN 7 c0 {plan (cfg0L rl7 (1, 8))}"
#eval IO.println s!"PLAN 7 c1 {plan (cfg1L rl7 R1_36 kap_36_2 (0, 0))}"
#eval IO.println s!"PLAN 7 c2 {plan (cfg2L rl7 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
