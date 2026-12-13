import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S37

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl3 : RawL := ⟨1, -1, [(1, (6511, 100000)), (2, (42877, 50000)), (3, (36457, 100000)), (4, (2009, 100000)), (5, (653, 6250)), (6, (177, 20000)), (7, (7783, 100000)), (8, (599, 25000)), (9, (61, 25000)), (10, (739, 50000)), (11, (571, 25000)), (12, (8991, 100000)), (13, (3747, 100000)), (14, (61, 20000)), (15, (3, 20000)), (17, (29, 6250)), (18, (5053, 100000)), (20, (2389, 100000)), (30, (12157, 100000)), (42, (927, 12500)), (66, (703, 20000)), (70, (23, 6250)), (78, (319, 20000))], (-8277, 10000), (127543, 100000), (63769, 50000), (-46727, 50000)⟩
#eval IO.println s!"PLAN 3 c0 {plan (cfg0L rl3 (1, 8))}"
#eval IO.println s!"PLAN 3 c1 {plan (cfg1L rl3 R1_37 kap_37_1 (0, 0))}"
#eval IO.println s!"PLAN 3 c2 {plan (cfg2L rl3 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
