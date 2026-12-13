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

def rl8 : RawL := ⟨2, 1, [(1, (34761, 20000)), (2, (34761, 20000)), (3, (769, 25000)), (4, (334, 3125)), (5, (353, 10000)), (6, (769, 25000)), (8, (3193, 100000)), (9, (10921, 100000)), (10, (353, 10000)), (12, (35407, 50000)), (15, (26209, 100000)), (16, (571, 10000)), (18, (10921, 100000)), (20, (4691, 25000)), (21, (1911, 12500)), (24, (18177, 100000)), (28, (14991, 100000)), (30, (26209, 100000)), (33, (6237, 100000)), (36, (27, 20000)), (39, (2077, 100000)), (40, (991, 20000)), (42, (1911, 12500)), (44, (89, 3125)), (52, (7291, 100000)), (66, (6237, 100000)), (78, (2077, 100000))], (-149183, 100000), (250279, 100000), (250279, 100000), (-303759, 100000)⟩
#eval IO.println s!"PLAN 8 c0 {plan (cfg0L rl8 (1, 8))}"
#eval IO.println s!"PLAN 8 c1 {plan (cfg1L rl8 R1_44 kap_44_2 (0, 0))}"
#eval IO.println s!"PLAN 8 c2 {plan (cfg2L rl8 (1, 8))}"

end BoydTeam.K45.Plan.K4S44
