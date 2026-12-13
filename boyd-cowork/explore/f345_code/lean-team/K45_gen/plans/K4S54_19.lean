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

def rl19 : RawL := ⟨4, 1, [(1, (112661, 25000)), (2, (112661, 25000)), (3, (6001, 100000)), (4, (112661, 25000)), (6, (6001, 100000)), (8, (9723, 100000)), (9, (14493, 100000)), (12, (6001, 100000)), (15, (40733, 100000)), (16, (27939, 100000)), (18, (14493, 100000)), (21, (1171, 5000)), (24, (101743, 50000)), (30, (40733, 100000)), (32, (3057, 25000)), (36, (14493, 100000)), (40, (24673, 25000)), (42, (1171, 5000)), (56, (52133, 100000)), (60, (40733, 100000)), (84, (1171, 5000)), (88, (2461, 25000))], (-83893, 12500), (812091, 100000), (812061, 100000), (-387571, 25000)⟩
#eval IO.println s!"PLAN 19 c0 {plan (cfg0L rl19 (1, 8))}"
#eval IO.println s!"PLAN 19 c1 {plan (cfg1L rl19 R1_54 kap_54_4 (0, 0))}"
#eval IO.println s!"PLAN 19 c2 {plan (cfg2L rl19 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
