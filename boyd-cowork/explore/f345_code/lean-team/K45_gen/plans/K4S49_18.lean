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

def rl18 : RawL := ⟨4, 1, [(1, (249307, 50000)), (2, (249307, 50000)), (4, (249307, 50000)), (8, (83, 100000)), (9, (18057, 100000)), (15, (1321, 5000)), (16, (10719, 25000)), (18, (18057, 100000)), (21, (4451, 50000)), (24, (101427, 50000)), (30, (1321, 5000)), (32, (9139, 50000)), (36, (18057, 100000)), (40, (91347, 100000)), (42, (4451, 50000)), (48, (1661, 100000)), (56, (26503, 50000)), (60, (1321, 5000)), (84, (4451, 50000)), (88, (8371, 100000))], (-741913, 100000), (35227, 4000), (220161, 25000), (-1700903, 100000)⟩
#eval IO.println s!"PLAN 18 c0 {plan (cfg0L rl18 (1, 8))}"
#eval IO.println s!"PLAN 18 c1 {plan (cfg1L rl18 R1_49 kap_49_4 (0, 0))}"
#eval IO.println s!"PLAN 18 c2 {plan (cfg2L rl18 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
