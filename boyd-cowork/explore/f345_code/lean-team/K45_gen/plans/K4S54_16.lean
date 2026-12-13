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

def rl16 : RawL := ⟨3, -1, [(1, (1963, 25000)), (2, (19287, 6250)), (3, (1963, 25000)), (4, (18387, 100000)), (5, (911, 1250)), (6, (38571, 12500)), (7, (2963, 6250)), (8, (1471, 12500)), (9, (35721, 25000)), (10, (1, 20000)), (11, (1391, 12500)), (12, (18379, 100000)), (13, (1263, 20000)), (15, (72879, 100000)), (18, (3453, 100000)), (20, (3, 50000)), (21, (47417, 100000)), (24, (11769, 100000)), (33, (1391, 12500)), (34, (9, 100000)), (39, (6313, 100000)), (54, (5777, 100000)), (90, (9209, 25000)), (126, (21821, 100000))], (-521397, 100000), (307551, 50000), (307539, 50000), (-32416, 3125)⟩
#eval IO.println s!"PLAN 16 c0 {plan (cfg0L rl16 (1, 8))}"
#eval IO.println s!"PLAN 16 c1 {plan (cfg1L rl16 R1_54 kap_54_3 (0, 0))}"
#eval IO.println s!"PLAN 16 c2 {plan (cfg2L rl16 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
