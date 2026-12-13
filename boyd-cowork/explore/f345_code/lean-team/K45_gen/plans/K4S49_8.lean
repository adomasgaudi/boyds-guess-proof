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

def rl8 : RawL := ⟨2, 1, [(1, (8617, 5000)), (2, (8617, 5000)), (3, (1017, 50000)), (4, (10819, 100000)), (5, (549, 20000)), (6, (1017, 50000)), (8, (3389, 100000)), (9, (2577, 25000)), (10, (549, 20000)), (12, (18243, 25000)), (15, (26281, 100000)), (16, (4861, 100000)), (18, (2577, 25000)), (20, (24, 125)), (21, (15251, 100000)), (24, (18221, 100000)), (28, (7693, 50000)), (30, (26281, 100000)), (33, (6281, 100000)), (36, (363, 100000)), (39, (2549, 100000)), (40, (1989, 50000)), (42, (15251, 100000)), (44, (3661, 100000)), (52, (7741, 100000)), (66, (6281, 100000)), (78, (2549, 100000))], (-79767, 50000), (127723, 50000), (255439, 100000), (-309971, 100000)⟩
#eval IO.println s!"PLAN 8 c0 {plan (cfg0L rl8 (1, 8))}"
#eval IO.println s!"PLAN 8 c1 {plan (cfg1L rl8 R1_49 kap_49_2 (0, 0))}"
#eval IO.println s!"PLAN 8 c2 {plan (cfg2L rl8 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
