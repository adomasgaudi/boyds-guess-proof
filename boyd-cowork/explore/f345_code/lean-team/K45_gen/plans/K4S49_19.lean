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

def rl19 : RawL := ⟨4, 1, [(1, (465073, 100000)), (2, (465073, 100000)), (3, (1919, 25000)), (4, (465073, 100000)), (6, (1919, 25000)), (8, (11693, 100000)), (9, (801, 4000)), (12, (1919, 25000)), (15, (41401, 100000)), (16, (5839, 20000)), (18, (801, 4000)), (21, (9581, 50000)), (24, (51519, 25000)), (30, (41401, 100000)), (32, (7951, 100000)), (36, (801, 4000)), (40, (95239, 100000)), (42, (9581, 50000)), (56, (3017, 6250)), (60, (41401, 100000)), (84, (9581, 50000)), (88, (1121, 12500))], (-65301, 10000), (801857, 100000), (400917, 50000), (-190747, 12500)⟩
#eval IO.println s!"PLAN 19 c0 {plan (cfg0L rl19 (1, 8))}"
#eval IO.println s!"PLAN 19 c1 {plan (cfg1L rl19 R1_49 kap_49_4 (0, 0))}"
#eval IO.println s!"PLAN 19 c2 {plan (cfg2L rl19 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
