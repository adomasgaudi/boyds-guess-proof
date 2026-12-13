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

def rl21 : RawL := ⟨4, -1, [(1, (77, 100000)), (2, (77, 100000)), (3, (20489, 10000)), (4, (77, 100000)), (5, (2828, 3125)), (6, (20489, 10000)), (7, (54481, 100000)), (8, (500829, 100000)), (9, (689, 50000)), (10, (2828, 3125)), (11, (2299, 25000)), (12, (20489, 10000)), (14, (54481, 100000)), (16, (43789, 100000)), (18, (689, 50000)), (20, (2828, 3125)), (22, (2299, 25000)), (28, (54481, 100000)), (32, (907, 5000)), (36, (689, 50000)), (44, (2299, 25000)), (48, (2827, 100000)), (72, (3927, 20000)), (120, (1241, 5000)), (168, (3287, 50000))], (-378709, 50000), (890017, 100000), (889981, 100000), (-430507, 25000)⟩
#eval IO.println s!"PLAN 21 c0 {plan (cfg0L rl21 (1, 8))}"
#eval IO.println s!"PLAN 21 c1 {plan (cfg1L rl21 R1_54 kap_54_4 (0, 0))}"
#eval IO.println s!"PLAN 21 c2 {plan (cfg2L rl21 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
