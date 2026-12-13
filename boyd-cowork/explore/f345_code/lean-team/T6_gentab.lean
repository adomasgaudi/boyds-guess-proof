import GodelMonodromy.BoydTeam.T6.CellCheck
open BoydTeam.T6
def szS (a : SZ) : String := s!"⟨{a.p}, {a.n}⟩"
def ivS (i : Iv) : String := s!"⟨{szS i.lo}, {szS i.hi}⟩"
def entS (e : Iv × Iv) : String := s!"({ivS e.1}, {ivS e.2})"
def qS (q : ℕ) : String :=
  if q = 0 then "none" else "some [" ++ ", ".intercalate ((rootTabC q).map entS) ++ "]"
def main : IO Unit := do
  let mut s := ""
  for q in List.range 131 do
    s := s ++ (if q = 0 then "  [" else ",\n   ") ++ qS q
  IO.FS.writeFile "C:/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad/t6/tabarr.txt" (s ++ "]\n")
