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

def rl18 : RawL := ⟨4, 1, [(1, (66453, 12500)), (2, (66453, 12500)), (4, (66453, 12500)), (8, (259, 100000)), (9, (841, 4000)), (15, (2411, 12500)), (16, (27367, 50000)), (18, (841, 4000)), (21, (79, 3125)), (24, (41199, 20000)), (30, (2411, 12500)), (32, (10887, 50000)), (36, (841, 4000)), (40, (87489, 100000)), (42, (79, 3125)), (48, (5123, 100000)), (56, (6483, 12500)), (60, (2411, 12500)), (84, (79, 3125)), (88, (127, 4000))], (-375701, 50000), (447963, 50000), (179179, 20000), (-1731929, 100000)⟩
#eval IO.println s!"PLAN 18 c0 {plan (cfg0L rl18 (1, 8))}"
#eval IO.println s!"PLAN 18 c1 {plan (cfg1L rl18 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 18 c2 {plan (cfg2L rl18 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
