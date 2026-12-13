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

def rl23 : RawL := ⟨4, -1, [(1, (5919, 25000)), (2, (5919, 25000)), (3, (33349, 25000)), (4, (5919, 25000)), (5, (5107, 25000)), (6, (33349, 25000)), (7, (11579, 50000)), (8, (21501, 5000)), (10, (5107, 25000)), (12, (33349, 25000)), (14, (11579, 50000)), (20, (5107, 25000)), (28, (11579, 50000)), (32, (15119, 50000)), (40, (971, 50000)), (48, (15619, 50000)), (72, (30143, 100000)), (120, (14901, 50000)), (168, (3783, 20000))], (-42837, 20000), (234409, 50000), (468813, 100000), (-425313, 50000)⟩
#eval IO.println s!"PLAN 23 c0 {plan (cfg0L rl23 (1, 8))}"
#eval IO.println s!"PLAN 23 c1 {plan (cfg1L rl23 R1_44 kap_44_4 (0, 0))}"
#eval IO.println s!"PLAN 23 c2 {plan (cfg2L rl23 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
