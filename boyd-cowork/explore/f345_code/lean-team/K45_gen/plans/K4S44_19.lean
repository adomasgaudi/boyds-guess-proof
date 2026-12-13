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

def rl19 : RawL := ⟨4, 1, [(1, (242739, 50000)), (2, (242739, 50000)), (4, (242739, 50000)), (8, (4279, 50000)), (9, (24889, 100000)), (15, (44889, 100000)), (16, (17719, 50000)), (18, (24889, 100000)), (21, (4961, 100000)), (24, (12633, 6250)), (30, (44889, 100000)), (36, (24889, 100000)), (40, (86793, 100000)), (42, (4961, 100000)), (56, (39893, 100000)), (60, (44889, 100000)), (84, (4961, 100000))], (-24381, 4000), (770153, 100000), (770131, 100000), (-364061, 25000)⟩
#eval IO.println s!"PLAN 19 c0 {plan (cfg0L rl19 (1, 8))}"
#eval IO.println s!"PLAN 19 c1 {plan (cfg1L rl19 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 19 c2 {plan (cfg2L rl19 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
