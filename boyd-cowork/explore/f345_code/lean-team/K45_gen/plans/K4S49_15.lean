import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S49

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl15 : RawL := ⟨3, -1, [(1, (211, 100000)), (2, (341381, 100000)), (3, (53, 25000)), (4, (1563, 6250)), (5, (69001, 100000)), (6, (170681, 50000)), (7, (4741, 10000)), (8, (14593, 100000)), (9, (35071, 25000)), (10, (3, 100000)), (11, (2277, 25000)), (12, (25001, 100000)), (13, (3439, 50000)), (14, (1, 100000)), (15, (69, 100)), (16, (1, 50000)), (19, (1, 50000)), (20, (1, 100000)), (21, (11853, 25000)), (24, (14587, 100000)), (27, (23, 5000)), (33, (1139, 12500)), (34, (3, 50000)), (39, (3441, 50000)), (54, (5243, 50000)), (90, (1293, 5000)), (126, (6647, 50000)), (150, (1, 100000))], (-142011, 25000), (330207, 50000), (330199, 50000), (-1133037, 100000)⟩
#eval IO.println s!"PLAN 15 c0 {plan (cfg0L rl15 (1, 8))}"
#eval IO.println s!"PLAN 15 c1 {plan (cfg1L rl15 R1_49 kap_49_3 (0, 0))}"
#eval IO.println s!"PLAN 15 c2 {plan (cfg2L rl15 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
