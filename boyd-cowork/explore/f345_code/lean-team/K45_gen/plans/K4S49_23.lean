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

def rl23 : RawL := ⟨4, -1, [(1, (721, 4000)), (2, (721, 4000)), (3, (66043, 50000)), (4, (721, 4000)), (5, (9803, 50000)), (6, (66043, 50000)), (7, (23877, 100000)), (8, (105643, 25000)), (10, (9803, 50000)), (12, (66043, 50000)), (14, (23877, 100000)), (20, (9803, 50000)), (28, (23877, 100000)), (32, (29019, 100000)), (40, (1331, 50000)), (48, (7387, 25000)), (72, (30749, 100000)), (120, (17441, 50000)), (168, (4249, 20000)), (208, (11, 20000))], (-232073, 100000), (476127, 100000), (476127, 100000), (-866119, 100000)⟩
#eval IO.println s!"PLAN 23 c0 {plan (cfg0L rl23 (1, 8))}"
#eval IO.println s!"PLAN 23 c1 {plan (cfg1L rl23 R1_49 kap_49_4 (0, 0))}"
#eval IO.println s!"PLAN 23 c2 {plan (cfg2L rl23 (1, 8))}"

end BoydTeam.K45.Plan.K4S49
