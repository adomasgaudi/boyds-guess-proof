import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S37

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl4 : RawL := ⟨2, 1, [(1, (108727, 50000)), (2, (108727, 50000)), (4, (123, 100000)), (8, (901, 6250)), (9, (381, 6250)), (12, (9, 10)), (15, (1883, 10000)), (16, (3997, 50000)), (18, (381, 6250)), (20, (47109, 100000)), (21, (8579, 100000)), (28, (35049, 100000)), (30, (1883, 10000)), (33, (539, 25000)), (42, (8579, 100000)), (44, (6631, 100000)), (52, (1531, 25000)), (66, (539, 25000))], (-381527, 100000), (440121, 100000), (88023, 20000), (-121547, 20000)⟩
#eval IO.println s!"PLAN 4 c0 {plan (cfg0L rl4 (1, 8))}"
#eval IO.println s!"PLAN 4 c1 {plan (cfg1L rl4 R1_37 kap_37_2 (0, 0))}"
#eval IO.println s!"PLAN 4 c2 {plan (cfg2L rl4 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
