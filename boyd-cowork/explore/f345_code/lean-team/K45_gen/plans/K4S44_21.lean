import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S44

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl21 : RawL := ⟨4, -1, [(1, (259, 100000)), (2, (259, 100000)), (3, (41199, 20000)), (4, (259, 100000)), (5, (87489, 100000)), (6, (41199, 20000)), (7, (6483, 12500)), (8, (66453, 12500)), (10, (87489, 100000)), (11, (127, 4000)), (12, (41199, 20000)), (14, (6483, 12500)), (16, (27367, 50000)), (20, (87489, 100000)), (22, (127, 4000)), (28, (6483, 12500)), (32, (10887, 50000)), (44, (127, 4000)), (48, (5123, 100000)), (72, (841, 4000)), (120, (2411, 12500)), (168, (79, 3125))], (-375701, 50000), (447963, 50000), (179179, 20000), (-1731929, 100000)⟩
#eval IO.println s!"PLAN 21 c0 {plan (cfg0L rl21 (1, 8))}"
#eval IO.println s!"PLAN 21 c1 {plan (cfg1L rl21 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 21 c2 {plan (cfg2L rl21 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
