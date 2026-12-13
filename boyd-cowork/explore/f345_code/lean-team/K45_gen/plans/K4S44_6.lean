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

def rl6 : RawL := ⟨2, 1, [(1, (191469, 100000)), (2, (191469, 100000)), (3, (3, 200)), (4, (383, 25000)), (6, (3, 200)), (8, (1327, 12500)), (9, (793, 25000)), (12, (17389, 20000)), (15, (26479, 100000)), (16, (6237, 100000)), (18, (793, 25000)), (20, (1917, 4000)), (21, (6427, 50000)), (28, (2317, 6250)), (30, (26479, 100000)), (32, (993, 100000)), (33, (383, 12500)), (42, (6427, 50000)), (44, (9297, 100000)), (52, (8551, 100000)), (66, (383, 12500))], (-4643, 1250), (427357, 100000), (427351, 100000), (-588207, 100000)⟩
#eval IO.println s!"PLAN 6 c0 {plan (cfg0L rl6 (1, 8))}"
#eval IO.println s!"PLAN 6 c1 {plan (cfg1L rl6 R1_44 kap_44_2 (0, 0))}"
#eval IO.println s!"PLAN 6 c2 {plan (cfg2L rl6 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
