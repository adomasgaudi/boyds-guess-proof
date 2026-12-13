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

def rl14 : RawL := ⟨3, 1, [(1, (129969, 50000)), (2, (9, 100)), (3, (12997, 5000)), (4, (613, 25000)), (5, (4563, 100000)), (6, (901, 10000)), (8, (5387, 100000)), (9, (99, 25000)), (10, (27703, 100000)), (12, (613, 25000)), (14, (23289, 100000)), (15, (571, 12500)), (16, (1, 100000)), (18, (26653, 25000)), (20, (1201, 100000)), (22, (537, 10000)), (24, (5383, 100000)), (26, (1139, 10000)), (27, (15569, 100000)), (30, (6927, 25000)), (35, (1, 50000)), (36, (291, 1250)), (37, (3, 100000)), (42, (23297, 100000)), (44, (1, 20000)), (45, (9477, 20000)), (54, (23, 100000)), (58, (1, 25000)), (60, (603, 50000)), (63, (941, 4000)), (66, (1073, 20000)), (77, (3, 100000)), (78, (11399, 100000)), (99, (8537, 100000)), (117, (577, 20000))], (-127197, 50000), (99829, 25000), (99829, 25000), (-79109, 12500)⟩
#eval IO.println s!"PLAN 14 c0 {plan (cfg0L rl14 (1, 8))}"
#eval IO.println s!"PLAN 14 c1 {plan (cfg1L rl14 R1_56 kap_56_3 (0, 0))}"
#eval IO.println s!"PLAN 14 c2 {plan (cfg2L rl14 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
