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

def rl17 : RawL := ⟨3, -1, [(1, (6471, 100000)), (2, (11123, 4000)), (3, (1293, 20000)), (4, (217, 50000)), (5, (4, 25)), (6, (278071, 100000)), (7, (21909, 100000)), (8, (139, 1000)), (9, (102567, 100000)), (10, (49, 1250)), (11, (4863, 100000)), (12, (109, 25000)), (13, (164, 3125)), (14, (1, 100000)), (15, (15997, 100000)), (18, (11, 20000)), (20, (1, 50000)), (21, (4381, 20000)), (24, (6949, 50000)), (25, (1, 50000)), (27, (1061, 50000)), (30, (3917, 100000)), (31, (3, 100000)), (33, (4867, 100000)), (34, (1, 100000)), (36, (20113, 100000)), (39, (5247, 100000)), (54, (1477, 6250)), (56, (1, 50000)), (90, (46157, 100000)), (126, (12223, 50000))], (-46773, 20000), (193043, 50000), (193043, 50000), (-122561, 20000)⟩
#eval IO.println s!"PLAN 17 c0 {plan (cfg0L rl17 (1, 8))}"
#eval IO.println s!"PLAN 17 c1 {plan (cfg1L rl17 R1_56 kap_56_3 (0, 0))}"
#eval IO.println s!"PLAN 17 c2 {plan (cfg2L rl17 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
