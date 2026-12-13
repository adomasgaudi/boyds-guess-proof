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

def rl3 : RawL := ⟨1, -1, [(1, (2567, 100000)), (2, (9001, 10000)), (3, (1311, 3125)), (4, (5013, 100000)), (5, (24597, 100000)), (6, (2123, 50000)), (7, (8241, 50000)), (8, (821, 100000)), (10, (383, 25000)), (11, (7061, 100000)), (12, (203, 12500)), (13, (2969, 50000)), (15, (21, 50000)), (17, (1143, 50000)), (18, (921, 100000)), (24, (211, 100000)), (30, (4013, 25000)), (42, (1889, 25000)), (50, (131, 20000)), (56, (131, 50000)), (66, (693, 20000)), (78, (977, 100000))], (-190039, 100000), (106189, 50000), (106187, 50000), (-46543, 25000)⟩
#eval IO.println s!"PLAN 3 c0 {plan (cfg0L rl3 (1, 8))}"
#eval IO.println s!"PLAN 3 c1 {plan (cfg1L rl3 R1_44 kap_44_1 (0, 0))}"
#eval IO.println s!"PLAN 3 c2 {plan (cfg2L rl3 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
