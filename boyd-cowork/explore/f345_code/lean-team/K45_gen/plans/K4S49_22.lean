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

def rl22 : RawL := ⟨4, -1, [(1, (11693, 100000)), (2, (11693, 100000)), (3, (51519, 25000)), (4, (11693, 100000)), (5, (95239, 100000)), (6, (51519, 25000)), (7, (3017, 6250)), (8, (465073, 100000)), (10, (95239, 100000)), (11, (1121, 12500)), (12, (51519, 25000)), (14, (3017, 6250)), (16, (5839, 20000)), (20, (95239, 100000)), (22, (1121, 12500)), (24, (1919, 25000)), (28, (3017, 6250)), (32, (7951, 100000)), (44, (1121, 12500)), (72, (801, 4000)), (120, (41401, 100000)), (168, (9581, 50000))], (-65301, 10000), (801857, 100000), (400917, 50000), (-190747, 12500)⟩
#eval IO.println s!"PLAN 22 c0 {plan (cfg0L rl22 (1, 8))}"
#eval IO.println s!"PLAN 22 c1 {plan (cfg1L rl22 R1_49 kap_49_4 (0, 0))}"
#eval IO.println s!"PLAN 22 c2 {plan (cfg2L rl22 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
