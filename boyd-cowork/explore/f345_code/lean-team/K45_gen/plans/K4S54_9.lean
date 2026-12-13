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

def rl9 : RawL := ⟨2, -1, [(1, (34, 3125)), (2, (34, 3125)), (3, (45049, 50000)), (4, (197937, 100000)), (5, (22731, 50000)), (6, (45049, 50000)), (7, (6987, 20000)), (8, (13089, 100000)), (9, (1309, 100000)), (10, (22731, 50000)), (11, (11361, 100000)), (12, (1707, 100000)), (13, (8493, 100000)), (14, (6987, 20000)), (16, (7939, 100000)), (18, (1309, 100000)), (22, (11361, 100000)), (24, (1501, 100000)), (26, (8493, 100000)), (29, (271, 100000)), (32, (311, 25000)), (36, (3071, 50000)), (58, (271, 100000)), (60, (6147, 25000)), (84, (6487, 50000))], (-387713, 100000), (109823, 25000), (439283, 100000), (-30643, 5000)⟩
#eval IO.println s!"PLAN 9 c0 {plan (cfg0L rl9 (1, 8))}"
#eval IO.println s!"PLAN 9 c1 {plan (cfg1L rl9 R1_54 kap_54_2 (0, 0))}"
#eval IO.println s!"PLAN 9 c2 {plan (cfg2L rl9 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
