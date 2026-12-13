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

def rl11 : RawL := ⟨2, -1, [(1, (4007, 50000)), (2, (4007, 50000)), (3, (37023, 50000)), (4, (91903, 50000)), (5, (2779, 25000)), (6, (37023, 50000)), (7, (12917, 100000)), (8, (759, 50000)), (9, (1561, 50000)), (10, (2779, 25000)), (11, (94, 3125)), (12, (177, 20000)), (13, (2751, 50000)), (14, (12917, 100000)), (16, (4333, 50000)), (18, (1561, 50000)), (20, (317, 12500)), (22, (94, 3125)), (24, (15171, 100000)), (26, (2751, 50000)), (31, (109, 100000)), (36, (14867, 100000)), (40, (23, 50000)), (60, (28953, 100000)), (62, (109, 100000)), (84, (8397, 50000)), (88, (113, 25000))], (-159727, 100000), (319, 125), (319, 125), (-156281, 50000)⟩
#eval IO.println s!"PLAN 11 c0 {plan (cfg0L rl11 (1, 8))}"
#eval IO.println s!"PLAN 11 c1 {plan (cfg1L rl11 R1_56 kap_56_2 (0, 0))}"
#eval IO.println s!"PLAN 11 c2 {plan (cfg2L rl11 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
