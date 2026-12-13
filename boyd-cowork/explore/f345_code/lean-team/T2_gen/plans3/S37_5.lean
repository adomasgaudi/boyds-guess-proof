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

def rl5 : RawL := ⟨2, 1, [(1, (36123, 20000)), (2, (36123, 20000)), (3, (583, 50000)), (4, (3269, 50000)), (5, (3563, 100000)), (6, (583, 50000)), (8, (291, 25000)), (9, (1781, 12500)), (10, (3563, 100000)), (12, (66333, 100000)), (15, (30113, 100000)), (16, (46, 625)), (18, (1781, 12500)), (20, (893, 6250)), (21, (15751, 100000)), (24, (3713, 25000)), (28, (15753, 100000)), (30, (30113, 100000)), (33, (623, 20000)), (39, (157, 100000)), (40, (547, 25000)), (42, (15751, 100000)), (44, (883, 25000)), (52, (4997, 100000)), (66, (623, 20000)), (78, (157, 100000))], (-37753, 25000), (254209, 100000), (254209, 100000), (-312077, 100000)⟩
#eval IO.println s!"PLAN 5 c0 {plan (cfg0L rl5 (1, 8))}"
#eval IO.println s!"PLAN 5 c1 {plan (cfg1L rl5 R1_37 kap_37_2 (0, 0))}"
#eval IO.println s!"PLAN 5 c2 {plan (cfg2L rl5 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S37
