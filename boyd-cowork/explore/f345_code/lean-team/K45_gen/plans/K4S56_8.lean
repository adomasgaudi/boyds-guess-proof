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

def rl8 : RawL := ⟨2, 1, [(1, (42893, 25000)), (2, (42893, 25000)), (3, (1017, 100000)), (4, (4771, 50000)), (5, (1301, 50000)), (6, (1017, 100000)), (8, (2989, 100000)), (9, (9883, 100000)), (10, (1301, 50000)), (12, (14477, 20000)), (15, (13563, 50000)), (16, (4177, 100000)), (18, (9883, 100000)), (20, (793, 4000)), (21, (1871, 12500)), (24, (17249, 100000)), (28, (7887, 50000)), (30, (13563, 50000)), (33, (661, 10000)), (36, (163, 100000)), (39, (1301, 50000)), (40, (327, 10000)), (42, (1871, 12500)), (44, (941, 25000)), (52, (371, 5000)), (66, (661, 10000)), (68, (19, 10000)), (78, (1301, 50000))], (-41891, 25000), (64773, 25000), (129543, 50000), (-157529, 50000)⟩
#eval IO.println s!"PLAN 8 c0 {plan (cfg0L rl8 (1, 8))}"
#eval IO.println s!"PLAN 8 c1 {plan (cfg1L rl8 R1_56 kap_56_2 (0, 0))}"
#eval IO.println s!"PLAN 8 c2 {plan (cfg2L rl8 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
