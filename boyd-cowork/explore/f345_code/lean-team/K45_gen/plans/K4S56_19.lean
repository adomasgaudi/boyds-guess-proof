import GodelMonodromy.BoydTeam.K45.Consts
import GodelMonodromy.BoydTeam.K45.ProgP
import GodelMonodromy.BoydTeam.K45.AnnLight

namespace BoydTeam.K45.Plan.K4S56

open BoydTeam.T6 BoydTeam.T6.Raw BoydTeam.T6.P BoydTeam.K45

partial def lv (c : Cfg) (f a k : ℕ) : Option (List (ℕ × ℕ)) :=
  if cellOKP c a k then some [(a, k)] else if f = 0 then none else
  match lv c (f - 1) (2 * a) (k + 1), lv c (f - 1) (2 * a + 1) (k + 1) with
  | some l1, some l2 => some (l1 ++ l2)
  | _, _ => none
def plan (c : Cfg) : Option (List (ℕ × ℕ)) := ((List.range (2 ^ 3)).mapM (fun a => lv c 20 a 3)).map List.flatten

def rl19 : RawL := ⟨4, 1, [(1, (90007, 20000)), (2, (90007, 20000)), (3, (2877, 50000)), (4, (90007, 20000)), (6, (2877, 50000)), (8, (9689, 100000)), (9, (2871, 20000)), (12, (2877, 50000)), (15, (4061, 10000)), (16, (27673, 100000)), (18, (2871, 20000)), (21, (23333, 100000)), (24, (6356, 3125)), (30, (4061, 10000)), (32, (12057, 100000)), (36, (2871, 20000)), (40, (24741, 25000)), (42, (23333, 100000)), (56, (1043, 2000)), (60, (4061, 10000)), (84, (23333, 100000)), (88, (2439, 25000))], (-336417, 50000), (16233, 2000), (811617, 100000), (-193677, 12500)⟩
#eval IO.println s!"PLAN 19 c0 {plan (cfg0L rl19 (1, 8))}"
#eval IO.println s!"PLAN 19 c1 {plan (cfg1L rl19 R1_56 kap_56_4 (0, 0))}"
#eval IO.println s!"PLAN 19 c2 {plan (cfg2L rl19 (1, 8))}"

end BoydTeam.K45.Plan.K4S56
