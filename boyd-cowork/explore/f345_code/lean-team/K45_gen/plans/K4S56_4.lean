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

def rl4 : RawL := ⟨1, -1, [(1, (1199, 20000)), (2, (91169, 100000)), (3, (43429, 100000)), (4, (5149, 100000)), (5, (123, 500)), (6, (4693, 100000)), (7, (7707, 50000)), (8, (153, 12500)), (9, (287, 100000)), (10, (2257, 100000)), (11, (6367, 100000)), (12, (1113, 100000)), (13, (5447, 100000)), (17, (2867, 100000)), (18, (3, 250)), (19, (12, 3125)), (20, (73, 50000)), (24, (107, 10000)), (30, (2087, 12500)), (42, (3899, 50000)), (50, (1219, 100000)), (56, (407, 100000)), (66, (217, 6250)), (70, (203, 25000)), (78, (477, 100000))], (-179257, 100000), (201493, 100000), (201491, 100000), (-168337, 100000)⟩
#eval IO.println s!"PLAN 4 c0 {plan (cfg0L rl4 (1, 8))}"
#eval IO.println s!"PLAN 4 c1 {plan (cfg1L rl4 R1_56 kap_56_1 (0, 0))}"
#eval IO.println s!"PLAN 4 c2 {plan (cfg2L rl4 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
