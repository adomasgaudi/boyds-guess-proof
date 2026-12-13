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

def rl9 : RawL := ⟨2, -1, [(1, (557, 50000)), (2, (557, 50000)), (3, (86151, 100000)), (4, (48833, 25000)), (5, (5553, 12500)), (6, (86151, 100000)), (7, (37337, 100000)), (8, (11699, 100000)), (10, (5553, 12500)), (11, (2769, 25000)), (12, (43, 4000)), (13, (8391, 100000)), (14, (37337, 100000)), (16, (7893, 100000)), (22, (2769, 25000)), (26, (8391, 100000)), (32, (19, 20000)), (36, (509, 10000)), (60, (2749, 10000)), (84, (13137, 100000))], (-3001, 800), (86189, 20000), (21547, 5000), (-596533, 100000)⟩
#eval IO.println s!"PLAN 9 c0 {plan (cfg0L rl9 (1, 8))}"
#eval IO.println s!"PLAN 9 c1 {plan (cfg1L rl9 R1_44 kap_44_2 (0, 0))}"
#eval IO.println s!"PLAN 9 c2 {plan (cfg2L rl9 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
