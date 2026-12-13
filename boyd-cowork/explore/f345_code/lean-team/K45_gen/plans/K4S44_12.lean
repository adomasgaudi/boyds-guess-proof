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

def rl12 : RawL := ⟨3, 1, [(1, (345079, 100000)), (2, (239, 50000)), (3, (21567, 6250)), (4, (24511, 100000)), (5, (3, 100000)), (6, (3, 625)), (8, (5949, 50000)), (10, (71561, 100000)), (12, (24509, 100000)), (14, (43283, 100000)), (16, (1, 100000)), (18, (146531, 100000)), (22, (10319, 100000)), (24, (11899, 100000)), (26, (3903, 100000)), (27, (5053, 50000)), (30, (71561, 100000)), (35, (1, 50000)), (36, (63, 25000)), (42, (5411, 12500)), (45, (24427, 100000)), (63, (11709, 100000)), (66, (5157, 50000)), (78, (1953, 50000)), (99, (1073, 100000))], (-560491, 100000), (20539, 3125), (65723, 10000), (-44913, 4000)⟩
#eval IO.println s!"PLAN 12 c0 {plan (cfg0L rl12 (1, 8))}"
#eval IO.println s!"PLAN 12 c1 {plan (cfg1L rl12 R1_44 kap_44_3 (0, 0))}"
#eval IO.println s!"PLAN 12 c2 {plan (cfg2L rl12 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
