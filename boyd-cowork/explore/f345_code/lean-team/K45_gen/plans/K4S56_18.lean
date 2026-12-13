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

def rl18 : RawL := ⟨4, 1, [(1, (48549, 10000)), (2, (48549, 10000)), (4, (48549, 10000)), (8, (11, 12500)), (9, (19101, 100000)), (15, (13427, 50000)), (16, (9951, 25000)), (18, (19101, 100000)), (21, (9909, 100000)), (24, (2503, 1250)), (30, (13427, 50000)), (32, (223, 1250)), (36, (19101, 100000)), (40, (18421, 20000)), (42, (9909, 100000)), (48, (2337, 100000)), (56, (57101, 100000)), (60, (13427, 50000)), (72, (387, 20000)), (84, (9909, 100000)), (88, (1449, 12500)), (104, (1499, 50000))], (-762491, 100000), (892971, 100000), (44647, 5000), (-1730909, 100000)⟩
#eval IO.println s!"PLAN 18 c0 {plan (cfg0L rl18 (1, 8))}"
#eval IO.println s!"PLAN 18 c1 {plan (cfg1L rl18 R1_56 kap_56_4 (0, 0))}"
#eval IO.println s!"PLAN 18 c2 {plan (cfg2L rl18 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
