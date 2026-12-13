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

def rl7 : RawL := ⟨2, 1, [(1, (12319, 6250)), (2, (12319, 6250)), (3, (193, 3125)), (4, (909, 12500)), (5, (303, 10000)), (6, (193, 3125)), (8, (5171, 50000)), (9, (297, 6250)), (10, (303, 10000)), (12, (8801, 10000)), (15, (29609, 100000)), (16, (399, 20000)), (18, (297, 6250)), (20, (2653, 5000)), (21, (12231, 100000)), (28, (2181, 6250)), (30, (29609, 100000)), (32, (283, 100000)), (33, (5143, 100000)), (39, (11, 2500)), (42, (12231, 100000)), (44, (4541, 50000)), (52, (7491, 100000)), (66, (5143, 100000)), (78, (11, 2500))], (-176819, 50000), (409111, 100000), (204551, 50000), (-109519, 20000)⟩
#eval IO.println s!"PLAN 7 c0 {plan (cfg0L rl7 (1, 8))}"
#eval IO.println s!"PLAN 7 c1 {plan (cfg1L rl7 R1_49 kap_49_2 (0, 0))}"
#eval IO.println s!"PLAN 7 c2 {plan (cfg2L rl7 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
