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

def rl12 : RawL := ⟨3, 1, [(1, (165057, 50000)), (2, (31, 50000)), (3, (165059, 50000)), (4, (22461, 100000)), (5, (1, 25000)), (6, (2, 3125)), (8, (489, 4000)), (10, (2823, 4000)), (12, (1123, 5000)), (14, (51823, 100000)), (18, (136239, 100000)), (20, (3, 100000)), (22, (4897, 50000)), (23, (1, 100000)), (24, (6113, 50000)), (25, (3, 100000)), (26, (2211, 25000)), (27, (1991, 20000)), (30, (17643, 25000)), (35, (1, 50000)), (36, (77, 25000)), (42, (51831, 100000)), (45, (6731, 25000)), (48, (1, 50000)), (54, (47, 12500)), (63, (12323, 100000)), (66, (306, 3125)), (78, (8841, 100000)), (99, (2873, 100000))], (-143953, 25000), (663219, 100000), (331601, 50000), (-1141317, 100000)⟩
#eval IO.println s!"PLAN 12 c0 {plan (cfg0L rl12 (1, 8))}"
#eval IO.println s!"PLAN 12 c1 {plan (cfg1L rl12 R1_56 kap_56_3 (0, 0))}"
#eval IO.println s!"PLAN 12 c2 {plan (cfg2L rl12 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
