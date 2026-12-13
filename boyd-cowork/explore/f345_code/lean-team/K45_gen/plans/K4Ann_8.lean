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

def rl8 : RawL := ⟨4, 1, [(1, (537229, 100000)), (2, (537229, 100000)), (4, (537229, 100000)), (9, (10813, 50000)), (15, (18251, 100000)), (16, (5687, 10000)), (18, (10813, 50000)), (21, (299, 50000)), (24, (51807, 25000)), (30, (18251, 100000)), (32, (1101, 5000)), (36, (10813, 50000)), (40, (43089, 50000)), (42, (299, 50000)), (48, (769, 12500)), (56, (3251, 6250)), (60, (18251, 100000)), (84, (299, 50000)), (88, (347, 12500))], (-94657, 12500), (225341, 25000), (56333, 6250), (-2607987, 100000)⟩
#eval IO.println s!"PLAN 8 c0 {plan (cfgA0L rl8 (1, 8))}"
#eval IO.println s!"PLAN 8 c1 {plan (cfg1L rl8 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 8 c2 {plan (cfgA2L rl8 annR_8 annL_8 (1, 8))}"
#eval IO.println s!"PLAN 8 c3 {plan (cfgA2L rl8 annR_9 annL_9 (1, 8))}"

end BoydTeam.K45.Plan.K4Ann
