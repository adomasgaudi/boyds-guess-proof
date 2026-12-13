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

def rl13 : RawL := ⟨3, 1, [(1, (154897, 50000)), (2, (1921, 25000)), (3, (38723, 12500)), (4, (9143, 50000)), (5, (3, 100000)), (6, (7687, 100000)), (8, (1361, 12500)), (9, (3169, 100000)), (10, (73977, 100000)), (12, (9143, 50000)), (14, (12, 25)), (16, (1, 20000)), (18, (144171, 100000)), (22, (10507, 100000)), (24, (5443, 50000)), (26, (2969, 50000)), (27, (119, 2500)), (30, (2959, 4000)), (42, (12, 25)), (45, (8843, 25000)), (60, (1, 25000)), (63, (3901, 20000)), (66, (10507, 100000)), (78, (5949, 100000)), (99, (1149, 50000))], (-262141, 50000), (61749, 10000), (617459, 100000), (-1041241, 100000)⟩
#eval IO.println s!"PLAN 13 c0 {plan (cfg0L rl13 (1, 8))}"
#eval IO.println s!"PLAN 13 c1 {plan (cfg1L rl13 R1_54 kap_54_3 (0, 0))}"
#eval IO.println s!"PLAN 13 c2 {plan (cfg2L rl13 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
