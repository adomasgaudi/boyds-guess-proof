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

def rl0 : RawL := ⟨4, 1, [(1, (527521, 100000)), (2, (527521, 100000)), (4, (527521, 100000)), (9, (19387, 100000)), (15, (103, 500)), (16, (27517, 50000)), (18, (19387, 100000)), (21, (2399, 100000)), (24, (103681, 50000)), (30, (103, 500)), (32, (22423, 100000)), (36, (19387, 100000)), (40, (21651, 25000)), (42, (2399, 100000)), (48, (1159, 20000)), (56, (26467, 50000)), (60, (103, 500)), (84, (2399, 100000)), (88, (2277, 50000))], (-4727, 625), (225131, 25000), (171721, 20000), (-1215229, 50000)⟩
#eval IO.println s!"PLAN 0 c0 {plan (cfgA0L rl0 (1, 8))}"
#eval IO.println s!"PLAN 0 c1 {plan (cfg1L rl0 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 0 c2 {plan (cfgA2L rl0 annR_0 annL_0 (1, 8))}"
#eval IO.println s!"PLAN 0 c3 {plan (cfgA2L rl0 annR_1 annL_1 (1, 8))}"

end BoydTeam.K45.Plan.K4Ann
