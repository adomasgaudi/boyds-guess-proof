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

def rl6 : RawL := ⟨2, 1, [(1, (24151, 12500)), (2, (24151, 12500)), (3, (3973, 100000)), (4, (1279, 100000)), (5, (421, 25000)), (6, (3973, 100000)), (8, (6017, 50000)), (9, (381, 10000)), (10, (421, 25000)), (12, (44277, 50000)), (15, (3429, 12500)), (16, (941, 25000)), (18, (381, 10000)), (20, (48989, 100000)), (21, (10999, 100000)), (24, (467, 20000)), (28, (35631, 100000)), (30, (3429, 12500)), (32, (2487, 100000)), (33, (2461, 50000)), (42, (10999, 100000)), (44, (10557, 100000)), (52, (9363, 100000)), (66, (2461, 50000)), (116, (733, 100000))], (-96283, 25000), (219027, 50000), (87609, 20000), (-152439, 25000)⟩
#eval IO.println s!"PLAN 6 c0 {plan (cfg0L rl6 (1, 8))}"
#eval IO.println s!"PLAN 6 c1 {plan (cfg1L rl6 R1_49 kap_49_2 (0, 0))}"
#eval IO.println s!"PLAN 6 c2 {plan (cfg2L rl6 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
