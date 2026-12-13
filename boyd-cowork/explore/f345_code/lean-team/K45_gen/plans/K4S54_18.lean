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

def rl18 : RawL := ⟨4, 1, [(1, (500829, 100000)), (2, (500829, 100000)), (4, (500829, 100000)), (8, (77, 100000)), (9, (3927, 20000)), (15, (1241, 5000)), (16, (43789, 100000)), (18, (3927, 20000)), (21, (3287, 50000)), (24, (20489, 10000)), (30, (1241, 5000)), (32, (907, 5000)), (36, (3927, 20000)), (40, (2828, 3125)), (42, (3287, 50000)), (48, (2827, 100000)), (56, (54481, 100000)), (60, (1241, 5000)), (72, (689, 50000)), (84, (3287, 50000)), (88, (2299, 25000))], (-378709, 50000), (890017, 100000), (889981, 100000), (-430507, 25000)⟩
#eval IO.println s!"PLAN 18 c0 {plan (cfg0L rl18 (1, 8))}"
#eval IO.println s!"PLAN 18 c1 {plan (cfg1L rl18 R1_54 kap_54_4 (0, 0))}"
#eval IO.println s!"PLAN 18 c2 {plan (cfg2L rl18 (1, 8))}"

end BoydTeam.K45.Plan.K4S54
