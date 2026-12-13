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

def rl11 : RawL := ⟨3, -1, [(1, (13347, 100000)), (2, (79123, 25000)), (3, (6671, 50000)), (4, (3, 100000)), (5, (14839, 100000)), (6, (39561, 12500)), (7, (9087, 50000)), (8, (1349, 6250)), (9, (49409, 50000)), (10, (2287, 100000)), (15, (14837, 100000)), (20, (1, 50000)), (21, (18171, 100000)), (24, (4317, 20000)), (28, (1, 100000)), (30, (457, 20000)), (31, (1, 100000)), (34, (3, 100000)), (36, (4421, 20000)), (39, (1, 100000)), (44, (1, 100000)), (54, (23103, 100000)), (90, (2687, 10000)), (126, (7913, 50000))], (-35029, 20000), (44699, 12500), (44699, 12500), (-556899, 100000)⟩
#eval IO.println s!"PLAN 11 c0 {plan (cfg0L rl11 (1, 8))}"
#eval IO.println s!"PLAN 11 c1 {plan (cfg1L rl11 R1_37 kap_37_3 (0, 0))}"
#eval IO.println s!"PLAN 11 c2 {plan (cfg2L rl11 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
