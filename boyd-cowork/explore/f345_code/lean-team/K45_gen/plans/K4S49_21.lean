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

def rl21 : RawL := ⟨4, -1, [(1, (83, 100000)), (2, (83, 100000)), (3, (101427, 50000)), (4, (83, 100000)), (5, (91347, 100000)), (6, (101427, 50000)), (7, (26503, 50000)), (8, (249307, 50000)), (10, (91347, 100000)), (11, (8371, 100000)), (12, (101427, 50000)), (14, (26503, 50000)), (16, (10719, 25000)), (20, (91347, 100000)), (22, (8371, 100000)), (28, (26503, 50000)), (32, (9139, 50000)), (44, (8371, 100000)), (48, (1661, 100000)), (72, (18057, 100000)), (120, (1321, 5000)), (168, (4451, 50000))], (-741913, 100000), (35227, 4000), (220161, 25000), (-1700903, 100000)⟩
#eval IO.println s!"PLAN 21 c0 {plan (cfg0L rl21 (1, 8))}"
#eval IO.println s!"PLAN 21 c1 {plan (cfg1L rl21 R1_49 kap_49_4 (0, 0))}"
#eval IO.println s!"PLAN 21 c2 {plan (cfg2L rl21 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
