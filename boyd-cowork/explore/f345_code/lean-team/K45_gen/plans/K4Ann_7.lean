import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4Ann

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl7 : RawL := ⟨4, -1, [(3, (41507, 20000)), (5, (86777, 100000)), (6, (41507, 20000)), (7, (649, 1250)), (8, (266253, 50000)), (10, (86777, 100000)), (11, (3731, 100000)), (12, (41507, 20000)), (14, (649, 1250)), (16, (55943, 100000)), (20, (86777, 100000)), (22, (3731, 100000)), (28, (649, 1250)), (32, (22151, 100000)), (44, (3731, 100000)), (48, (5979, 100000)), (72, (2031, 10000)), (120, (19151, 100000)), (168, (1767, 100000))], (-946, 125), (900947, 100000), (221983, 25000), (-1278937, 50000)⟩
#eval IO.println s!"PLAN 7 c0 {plan (cfgA0L rl7 (1, 8))}"
#eval IO.println s!"PLAN 7 c1 {plan (cfg1L rl7 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 7 c2 {plan (cfgA2L rl7 annR_6 annL_6 (1, 8))}"
#eval IO.println s!"PLAN 7 c3 {plan (cfgA2L rl7 annR_7 annL_7 (1, 8))}"

end BoydTeam.K45.Plan.K4Ann
