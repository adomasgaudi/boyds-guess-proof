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

def rl1 : RawL := ⟨1, 1, [(1, (4493, 5000)), (2, (2483, 50000)), (3, (5011, 100000)), (4, (559, 12500)), (5, (551, 25000)), (6, (10473, 25000)), (8, (191, 25000)), (9, (1113, 100000)), (10, (4873, 20000)), (12, (67, 10000)), (14, (1593, 10000)), (15, (17983, 100000)), (21, (8251, 100000)), (22, (1567, 25000)), (24, (1089, 100000)), (25, (111, 12500)), (26, (1407, 25000)), (33, (3447, 100000)), (34, (271, 10000)), (35, (89, 12500)), (38, (91, 25000)), (39, (147, 50000)), (56, (2, 3125)), (57, (251, 100000)), (69, (1, 100000))], (-88927, 50000), (40291, 20000), (40291, 20000), (-4231, 2500)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfg0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_44 kap_44_1 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfg2L rl1 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
