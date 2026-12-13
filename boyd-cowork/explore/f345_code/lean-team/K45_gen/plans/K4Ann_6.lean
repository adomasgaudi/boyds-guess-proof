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

def rl6 : RawL := ⟨4, 1, [(1, (266253, 50000)), (2, (266253, 50000)), (4, (266253, 50000)), (9, (2031, 10000)), (15, (19151, 100000)), (16, (55943, 100000)), (18, (2031, 10000)), (21, (1767, 100000)), (24, (41507, 20000)), (30, (19151, 100000)), (32, (22151, 100000)), (36, (2031, 10000)), (40, (86777, 100000)), (42, (1767, 100000)), (48, (5979, 100000)), (56, (649, 1250)), (60, (19151, 100000)), (84, (1767, 100000)), (88, (3731, 100000))], (-946, 125), (900947, 100000), (221983, 25000), (-1278937, 50000)⟩
#eval IO.println s!"PLAN 6 c0 {plan (cfgA0L rl6 (1, 8))}"
#eval IO.println s!"PLAN 6 c1 {plan (cfg1L rl6 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 6 c2 {plan (cfgA2L rl6 annR_6 annL_6 (1, 8))}"
#eval IO.println s!"PLAN 6 c3 {plan (cfgA2L rl6 annR_7 annL_7 (1, 8))}"

end BoydTeam.K45.Plan.K4Ann
