import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S49

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl12 : RawL := ⟨3, 1, [(1, (339851, 100000)), (2, (29, 12500)), (3, (2124, 625)), (4, (23889, 100000)), (5, (1, 50000)), (6, (233, 100000)), (8, (12857, 100000)), (10, (71131, 100000)), (12, (11941, 50000)), (14, (47749, 100000)), (16, (3, 100000)), (18, (141351, 100000)), (19, (1, 50000)), (22, (581, 6250)), (24, (12853, 100000)), (26, (297, 5000)), (27, (269, 2500)), (28, (3, 100000)), (30, (7113, 10000)), (42, (11937, 25000)), (44, (1, 50000)), (45, (12423, 50000)), (54, (159, 25000)), (63, (12041, 100000)), (66, (4647, 50000)), (78, (2973, 50000)), (99, (1797, 100000))], (-284237, 50000), (330377, 50000), (330371, 50000), (-1133123, 100000)⟩
#eval IO.println s!"PLAN 12 c0 {plan (cfg0L rl12 (1, 8))}"
#eval IO.println s!"PLAN 12 c1 {plan (cfg1L rl12 R1_49 kap_49_3 (0, 0))}"
#eval IO.println s!"PLAN 12 c2 {plan (cfg2L rl12 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
