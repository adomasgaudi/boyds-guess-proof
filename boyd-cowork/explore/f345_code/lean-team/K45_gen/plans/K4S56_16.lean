import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S56

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl16 : RawL := ⟨3, -1, [(1, (7869, 100000)), (2, (305271, 100000)), (3, (7879, 100000)), (4, (18059, 100000)), (5, (72351, 100000)), (6, (152641, 50000)), (7, (1526, 3125)), (8, (6109, 50000)), (9, (141143, 100000)), (11, (11527, 100000)), (12, (2259, 12500)), (13, (6909, 100000)), (15, (2261, 3125)), (18, (1931, 50000)), (21, (48833, 100000)), (24, (1529, 12500)), (29, (3, 100000)), (33, (1153, 10000)), (34, (1, 100000)), (39, (1381, 20000)), (48, (7, 50000)), (54, (729, 12500)), (90, (37809, 100000)), (126, (22597, 100000))], (-261413, 50000), (307613, 50000), (307601, 50000), (-1038669, 100000)⟩
#eval IO.println s!"PLAN 16 c0 {plan (cfg0L rl16 (1, 8))}"
#eval IO.println s!"PLAN 16 c1 {plan (cfg1L rl16 R1_56 kap_56_3 (0, 0))}"
#eval IO.println s!"PLAN 16 c2 {plan (cfg2L rl16 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
