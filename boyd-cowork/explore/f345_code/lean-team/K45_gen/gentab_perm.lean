-- K45 (AI-only): prints the root tables in the spread-out order of `PermLit` (entries computed by T6's `cisPi`).
-- The output is checked against `cisPi` by the kernel in `K45/ProgP.lean`.  usage: lake env lean --run gentab_perm.lean <out>
import GodelMonodromy.BoydTeam.T6.CellCheck
import GodelMonodromy.BoydTeam.K45.PermLit
open BoydTeam.T6 BoydTeam.T6.P
def szS (a : SZ) : String := s!"⟨{a.p}, {a.n}⟩"
def ivS (i : Iv) : String := s!"⟨{szS i.lo}, {szS i.hi}⟩"
def entS (e : Iv × Iv) : String := s!"({ivS e.1}, {ivS e.2})"
def main (args : List String) : IO Unit := do
  let mut s := ""
  for (q, p) in permLit do
    s := s ++ s!"def tp{q} : List (Iv × Iv) := [" ++ ", ".intercalate (p.map (fun j => entS (cisPi (SZ.ofNat (2 * j)) q))) ++ "]\n"
  IO.FS.writeFile args.head! s
