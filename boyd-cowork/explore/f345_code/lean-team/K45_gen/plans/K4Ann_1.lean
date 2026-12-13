import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4Ann

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl1 : RawL := ⟨4, -1, [(3, (103681, 50000)), (5, (21651, 25000)), (6, (103681, 50000)), (7, (26467, 50000)), (8, (527521, 100000)), (10, (21651, 25000)), (11, (2277, 50000)), (12, (103681, 50000)), (14, (26467, 50000)), (16, (27517, 50000)), (20, (21651, 25000)), (22, (2277, 50000)), (28, (26467, 50000)), (32, (22423, 100000)), (44, (2277, 50000)), (48, (1159, 20000)), (72, (19387, 100000)), (120, (103, 500)), (168, (2399, 100000))], (-4727, 625), (225131, 25000), (171721, 20000), (-1215229, 50000)⟩
#eval IO.println s!"PLAN 1 c0 {plan (cfgA0L rl1 (1, 8))}"
#eval IO.println s!"PLAN 1 c1 {plan (cfg1L rl1 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 1 c2 {plan (cfgA2L rl1 annR_0 annL_0 (1, 8))}"
#eval IO.println s!"PLAN 1 c3 {plan (cfgA2L rl1 annR_1 annL_1 (1, 8))}"

end BoydTeam.K45.Plan.K4Ann
