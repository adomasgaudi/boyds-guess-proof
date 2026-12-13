import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S54

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl12 : RawL := ⟨3, 1, [(1, (331961, 100000)), (2, (143, 100000)), (3, (82989, 25000)), (4, (11371, 50000)), (5, (3, 50000)), (6, (7, 5000)), (8, (401, 3125)), (10, (70711, 100000)), (12, (22737, 100000)), (14, (51101, 100000)), (17, (1, 50000)), (18, (136619, 100000)), (20, (1, 12500)), (22, (4693, 50000)), (24, (6417, 50000)), (26, (1047, 12500)), (27, (10103, 100000)), (28, (1, 100000)), (30, (70707, 100000)), (35, (3, 100000)), (42, (1597, 3125)), (45, (5307, 20000)), (48, (1, 100000)), (54, (29, 6250)), (63, (16, 125)), (66, (1877, 20000)), (78, (1047, 12500)), (99, (307, 12500))], (-286567, 50000), (132367, 20000), (26473, 4000), (-568991, 50000)⟩
#eval IO.println s!"PLAN 12 c0 {plan (cfg0L rl12 (1, 8))}"
#eval IO.println s!"PLAN 12 c1 {plan (cfg1L rl12 R1_54 kap_54_3 (0, 0))}"
#eval IO.println s!"PLAN 12 c2 {plan (cfg2L rl12 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
