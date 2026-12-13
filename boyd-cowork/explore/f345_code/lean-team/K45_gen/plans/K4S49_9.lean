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

def rl9 : RawL := ⟨2, -1, [(1, (17, 3125)), (2, (17, 3125)), (3, (87713, 100000)), (4, (49193, 25000)), (5, (8993, 20000)), (6, (87713, 100000)), (7, (3659, 10000)), (8, (6463, 50000)), (9, (289, 50000)), (10, (8993, 20000)), (11, (1177, 10000)), (12, (369, 50000)), (13, (1677, 20000)), (14, (3659, 10000)), (16, (4171, 50000)), (18, (289, 50000)), (22, (1177, 10000)), (24, (1049, 100000)), (26, (1677, 20000)), (32, (1319, 100000)), (36, (5537, 100000)), (60, (25647, 100000)), (84, (12309, 100000))], (-24161, 6250), (439751, 100000), (87949, 20000), (-153587, 25000)⟩
#eval IO.println s!"PLAN 9 c0 {plan (cfg0L rl9 (1, 8))}"
#eval IO.println s!"PLAN 9 c1 {plan (cfg1L rl9 R1_49 kap_49_2 (0, 0))}"
#eval IO.println s!"PLAN 9 c2 {plan (cfg2L rl9 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
