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

def rl6 : RawL := ⟨2, 1, [(1, (3849, 2000)), (2, (3849, 2000)), (3, (4927, 100000)), (4, (91, 5000)), (5, (49, 3125)), (6, (4927, 100000)), (8, (1477, 12500)), (9, (4157, 100000)), (10, (49, 3125)), (12, (44871, 50000)), (15, (13393, 50000)), (16, (293, 10000)), (18, (4157, 100000)), (20, (49357, 100000)), (21, (11453, 100000)), (24, (2739, 100000)), (28, (2159, 6250)), (30, (13393, 50000)), (32, (1973, 100000)), (33, (519, 10000)), (36, (207, 50000)), (39, (121, 25000)), (42, (11453, 100000)), (44, (5373, 50000)), (52, (4691, 50000)), (66, (519, 10000)), (68, (471, 100000)), (78, (121, 25000)), (116, (501, 50000))], (-12087, 3125), (218607, 50000), (109301, 25000), (-607917, 100000)⟩
#eval IO.println s!"PLAN 6 c0 {plan (cfg0L rl6 (1, 8))}"
#eval IO.println s!"PLAN 6 c1 {plan (cfg1L rl6 R1_56 kap_56_2 (0, 0))}"
#eval IO.println s!"PLAN 6 c2 {plan (cfg2L rl6 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
