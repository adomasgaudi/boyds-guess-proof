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

def rl20 : RawL := ⟨4, 1, [(1, (414897, 100000)), (2, (414897, 100000)), (4, (414897, 100000)), (5, (1939, 50000)), (8, (12839, 100000)), (9, (31267, 100000)), (10, (1939, 50000)), (15, (10267, 25000)), (18, (31267, 100000)), (20, (1939, 50000)), (21, (5839, 25000)), (24, (3269, 2500)), (30, (10267, 25000)), (32, (27677, 100000)), (36, (31267, 100000)), (40, (1203, 6250)), (42, (5839, 25000)), (48, (27919, 100000)), (56, (6243, 25000)), (60, (10267, 25000)), (84, (5839, 25000)), (168, (3, 10000))], (-50083, 20000), (242297, 50000), (242297, 50000), (-442079, 50000)⟩
#eval IO.println s!"PLAN 20 c0 {plan (cfg0L rl20 (1, 8))}"
#eval IO.println s!"PLAN 20 c1 {plan (cfg1L rl20 R1_54 kap_54_4 (0, 0))}"
#eval IO.println s!"PLAN 20 c2 {plan (cfg2L rl20 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
