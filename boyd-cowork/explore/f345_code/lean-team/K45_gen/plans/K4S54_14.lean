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

def rl14 : RawL := ⟨3, 1, [(1, (270757, 100000)), (2, (7859, 100000)), (3, (270763, 100000)), (4, (899, 100000)), (5, (4993, 100000)), (6, (1571, 20000)), (8, (521, 5000)), (9, (291, 50000)), (10, (5241, 25000)), (12, (903, 100000)), (14, (1183, 5000)), (15, (4991, 100000)), (16, (1, 25000)), (18, (49839, 50000)), (20, (203, 12500)), (22, (5719, 100000)), (24, (1303, 12500)), (26, (7319, 100000)), (27, (5297, 25000)), (30, (20963, 100000)), (36, (2113, 10000)), (42, (23657, 100000)), (45, (23573, 50000)), (60, (13, 800)), (62, (1, 25000)), (63, (1187, 5000)), (65, (1, 100000)), (66, (5717, 100000)), (78, (7323, 100000)), (99, (4093, 100000)), (105, (1, 100000)), (117, (9, 4000))], (-233967, 100000), (38683, 10000), (38683, 10000), (-613403, 100000)⟩
#eval IO.println s!"PLAN 14 c0 {plan (cfg0L rl14 (1, 8))}"
#eval IO.println s!"PLAN 14 c1 {plan (cfg1L rl14 R1_54 kap_54_3 (0, 0))}"
#eval IO.println s!"PLAN 14 c2 {plan (cfg2L rl14 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
