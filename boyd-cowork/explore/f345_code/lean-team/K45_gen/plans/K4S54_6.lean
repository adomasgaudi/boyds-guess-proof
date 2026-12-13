import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S54

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl6 : RawL := ⟨2, 1, [(1, (192863, 100000)), (2, (192863, 100000)), (3, (533, 12500)), (4, (647, 50000)), (5, (1497, 100000)), (6, (533, 12500)), (8, (1461, 12500)), (9, (2037, 50000)), (10, (1497, 100000)), (12, (44757, 50000)), (15, (5433, 20000)), (16, (593, 20000)), (18, (2037, 50000)), (20, (48617, 100000)), (21, (1357, 12500)), (24, (619, 25000)), (28, (7097, 20000)), (30, (5433, 20000)), (32, (1009, 50000)), (33, (5117, 100000)), (36, (69, 25000)), (39, (3, 10000)), (42, (1357, 12500)), (44, (2039, 20000)), (52, (9379, 100000)), (66, (5117, 100000)), (78, (3, 10000)), (116, (567, 50000))], (-2416, 625), (437629, 100000), (437617, 100000), (-608979, 100000)⟩
#eval IO.println s!"PLAN 6 c0 {plan (cfg0L rl6 (1, 8))}"
#eval IO.println s!"PLAN 6 c1 {plan (cfg1L rl6 R1_54 kap_54_2 (0, 0))}"
#eval IO.println s!"PLAN 6 c2 {plan (cfg2L rl6 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
