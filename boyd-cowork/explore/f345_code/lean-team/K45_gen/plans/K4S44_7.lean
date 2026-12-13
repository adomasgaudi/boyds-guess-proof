import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S44

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl7 : RawL := ⟨2, 1, [(1, (191681, 100000)), (2, (191681, 100000)), (3, (3587, 100000)), (4, (6251, 100000)), (5, (621, 100000)), (6, (3587, 100000)), (8, (639, 6250)), (9, (1417, 50000)), (10, (621, 100000)), (12, (17657, 20000)), (15, (2807, 10000)), (16, (4891, 100000)), (18, (1417, 50000)), (20, (24539, 50000)), (21, (1401, 10000)), (28, (7247, 20000)), (30, (2807, 10000)), (32, (47, 50000)), (33, (1809, 50000)), (42, (1401, 10000)), (44, (4429, 50000)), (52, (9291, 100000)), (66, (1809, 50000))], (-353989, 100000), (411427, 100000), (205707, 50000), (-554193, 100000)⟩
#eval IO.println s!"PLAN 7 c0 {plan (cfg0L rl7 (1, 8))}"
#eval IO.println s!"PLAN 7 c1 {plan (cfg1L rl7 R1_44 kap_44_2 (0, 0))}"
#eval IO.println s!"PLAN 7 c2 {plan (cfg2L rl7 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
