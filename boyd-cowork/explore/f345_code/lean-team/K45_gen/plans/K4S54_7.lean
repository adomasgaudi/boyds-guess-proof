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

def rl7 : RawL := ⟨2, 1, [(1, (24601, 12500)), (2, (24601, 12500)), (3, (851, 12500)), (4, (7583, 100000)), (5, (1589, 50000)), (6, (851, 12500)), (8, (5101, 50000)), (9, (4943, 100000)), (10, (1589, 50000)), (12, (5477, 6250)), (15, (3721, 12500)), (16, (1767, 100000)), (18, (4943, 100000)), (20, (2671, 5000)), (21, (12843, 100000)), (28, (17059, 50000)), (30, (3721, 12500)), (32, (87, 100000)), (33, (5229, 100000)), (39, (171, 25000)), (42, (12843, 100000)), (44, (9283, 100000)), (52, (3649, 50000)), (66, (5229, 100000)), (68, (77, 12500)), (78, (171, 25000)), (116, (33, 50000))], (-70837, 20000), (101989, 25000), (203977, 50000), (-545529, 100000)⟩
#eval IO.println s!"PLAN 7 c0 {plan (cfg0L rl7 (1, 8))}"
#eval IO.println s!"PLAN 7 c1 {plan (cfg1L rl7 R1_54 kap_54_2 (0, 0))}"
#eval IO.println s!"PLAN 7 c2 {plan (cfg2L rl7 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
