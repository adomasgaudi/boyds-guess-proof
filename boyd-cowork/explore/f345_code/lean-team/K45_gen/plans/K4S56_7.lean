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

def rl7 : RawL := ⟨2, 1, [(1, (195569, 100000)), (2, (195569, 100000)), (3, (8067, 100000)), (4, (2293, 25000)), (5, (107, 3125)), (6, (8067, 100000)), (8, (5263, 50000)), (9, (5089, 100000)), (10, (107, 3125)), (12, (86873, 100000)), (15, (15601, 50000)), (16, (929, 50000)), (18, (5089, 100000)), (20, (26089, 50000)), (21, (3413, 25000)), (24, (16, 3125)), (28, (34159, 100000)), (30, (15601, 50000)), (32, (13, 50000)), (33, (2773, 50000)), (39, (521, 100000)), (42, (3413, 25000)), (44, (5011, 50000)), (52, (333, 4000)), (66, (2773, 50000)), (68, (167, 10000)), (78, (521, 100000)), (116, (19, 10000))], (-88459, 25000), (12721, 3125), (407069, 100000), (-13617, 2500)⟩
#eval IO.println s!"PLAN 7 c0 {plan (cfg0L rl7 (1, 8))}"
#eval IO.println s!"PLAN 7 c1 {plan (cfg1L rl7 R1_56 kap_56_2 (0, 0))}"
#eval IO.println s!"PLAN 7 c2 {plan (cfg2L rl7 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
