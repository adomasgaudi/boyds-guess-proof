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

def rl10 : RawL := ⟨2, -1, [(1, (7277, 100000)), (2, (7277, 100000)), (3, (89801, 100000)), (4, (2459, 1250)), (5, (1891, 4000)), (6, (89801, 100000)), (7, (17567, 50000)), (8, (2351, 20000)), (10, (1891, 4000)), (11, (294, 3125)), (12, (119, 5000)), (13, (1013, 12500)), (14, (17567, 50000)), (16, (8229, 100000)), (22, (294, 3125)), (26, (1013, 12500)), (32, (9, 20000)), (36, (1721, 50000)), (60, (5351, 20000)), (84, (15883, 100000))], (-352627, 100000), (8211, 2000), (410543, 100000), (-552067, 100000)⟩
#eval IO.println s!"PLAN 10 c0 {plan (cfg0L rl10 (1, 8))}"
#eval IO.println s!"PLAN 10 c1 {plan (cfg1L rl10 R1_44 kap_44_2 (0, 0))}"
#eval IO.println s!"PLAN 10 c2 {plan (cfg2L rl10 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
