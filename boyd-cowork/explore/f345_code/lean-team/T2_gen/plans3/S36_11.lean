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

def rl11 : RawL := ⟨3, -1, [(1, (14093, 100000)), (2, (317529, 100000)), (3, (881, 6250)), (4, (1, 50000)), (5, (1493, 10000)), (6, (79381, 25000)), (7, (4513, 25000)), (8, (21799, 100000)), (9, (19807, 20000)), (10, (531, 25000)), (15, (14931, 100000)), (21, (18051, 100000)), (24, (21801, 100000)), (30, (1061, 50000)), (34, (1, 50000)), (36, (22351, 100000)), (39, (1, 100000)), (44, (3, 100000)), (52, (1, 100000)), (54, (23043, 100000)), (90, (5211, 20000)), (126, (3891, 25000))], (-8619, 5000), (44573, 12500), (44573, 12500), (-27743, 5000)⟩
#eval IO.println s!"PLAN 11 c0 {plan (cfg0L rl11 (1, 8))}"
#eval IO.println s!"PLAN 11 c1 {plan (cfg1L rl11 R1_36 kap_36_3 (0, 0))}"
#eval IO.println s!"PLAN 11 c2 {plan (cfg2L rl11 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
