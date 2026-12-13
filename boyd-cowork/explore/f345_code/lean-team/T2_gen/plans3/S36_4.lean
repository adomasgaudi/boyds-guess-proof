import GodelMonodromy.BoydTeam.T2.K3C.Consts2
import GodelMonodromy.BoydTeam.K45.ProgP

namespace BoydTeam.T2.K3P.Plan.S36

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.T2.K3C

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl4 : RawL := ⟨2, 1, [(1, (54987, 25000)), (2, (54987, 25000)), (4, (59, 50000)), (8, (3719, 25000)), (9, (791, 12500)), (12, (90733, 100000)), (15, (18011, 100000)), (16, (2087, 25000)), (18, (791, 12500)), (20, (47323, 100000)), (21, (2237, 25000)), (28, (33827, 100000)), (30, (18011, 100000)), (33, (209, 12500)), (36, (21, 20000)), (42, (2237, 25000)), (44, (1619, 25000)), (52, (5949, 100000)), (66, (209, 12500))], (-381317, 100000), (440507, 100000), (440503, 100000), (-607887, 100000)⟩
#eval IO.println s!"PLAN 4 c0 {plan (cfg0L rl4 (1, 8))}"
#eval IO.println s!"PLAN 4 c1 {plan (cfg1L rl4 R1_36 kap_36_2 (0, 0))}"
#eval IO.println s!"PLAN 4 c2 {plan (cfg2L rl4 (1, 8))}"

end BoydTeam.T2.K3P.Plan.S36
