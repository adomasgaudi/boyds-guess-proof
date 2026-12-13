/-
T7 (AI-written, 13 Dec 2026).  Statistics for the k = 4 stages (not imported; not part of a proof):
B&B tasks of `Region3.bbTasks 4` with T2's `certsK4`, and the size of the box trees found by the m = 3 checker
(`Rem3.genT`) and the closed-form m = 4 checker (`Rem4CF.leafCF`).
-/
import GodelMonodromy.BoydTeam.T7.Rem4CF
import GodelMonodromy.BoydTeam.T7.Region3
import GodelMonodromy.BoydTeam.T2.CertDataK4
open BoydTeam.T7 BoydTeam.T7.Rem3 BoydTeam.T7.Region3 BoydTeam.T2 BoydTeam.T2.CertData

def fl (q : ℚ) : ℤ := ⌊q * D⌋
def ce (q : ℚ) : ℤ := ⌈q * D⌉

def widest4 (B : Box) : ℕ :=
  let w := fun i => (B.get i).hi - (B.get i).lo
  [1, 2, 3].foldl (fun b i => if w b < w i then i else b) 0

def genCF4 (sig : ℤ) (T : ℚ) : ℕ → Box → Option BTree
  | 0, B => if Rem4CF.leafCF sig T B then some (.leaf B) else none
  | n + 1, B =>
    if Rem4CF.leafCF sig T B then some (.leaf B) else
      let i := widest4 B
      let c := (B.get i).mid
      match genCF4 sig T n (lhalf B i c) with
      | none => none
      | some l => match genCF4 sig T n (rhalf B i c) with
        | none => none
        | some r => some (.node i c l r)

/-- Budgeted search: number of leaves, or none if more than `budget` leaf tests were needed. -/
def cntB (leaf : Box → Bool) (pick : Box → ℕ) : ℕ → ℕ → Box → Option ℕ × ℕ
  | _, 0, _ => (none, 0)
  | 0, b, B => if leaf B then (some 1, b - 1) else (none, b - 1)
  | n + 1, b, B =>
    if leaf B then (some 1, b - 1) else
      let i := pick B
      let c := (B.get i).mid
      match cntB leaf pick n (b - 1) (lhalf B i c) with
      | (none, b') => (none, b')
      | (some l, b') => match cntB leaf pick n b' (rhalf B i c) with
        | (none, b'') => (none, b'')
        | (some r, b'') => (some (l + r), b'')

def treeSize (t : Task) (budget : ℕ := 20000) : Option ℕ :=
  let lo := fun n => t.lo.getD n 0
  let hi := fun n => t.hi.getD n 0
  let S : Itv := ⟨fl (sinhLo t.x1), ce (sinhHi t.x2)⟩
  let K : Itv := ⟨fl (coshLo t.x1), ce (coshHi t.x2)⟩
  if t.m = 3 then
    (cntB (leafOK t.sg t.T) widest 40 budget (box0 S K ⟨fl (lo 0), ce (hi 0)⟩ ⟨fl (lo 1), ce (hi 1)⟩)).1
  else if t.m = 4 then
    (cntB (Rem4CF.leafCF t.sg t.T) widest4 40 budget (Rem4CF.box6 S K ⟨fl (lo 0), ce (hi 0)⟩ ⟨fl (lo 1), ce (hi 1)⟩
      ⟨fl (lo 2), ce (lo 2)⟩ ⟨fl (hi 2), ce (hi 2)⟩)).1
  else none

def treeSizeOld (t : Task) : Option ℕ :=
  let lo := fun n => t.lo.getD n 0
  let hi := fun n => t.hi.getD n 0
  let S : Itv := ⟨fl (sinhLo t.x1), ce (sinhHi t.x2)⟩
  let K : Itv := ⟨fl (coshLo t.x1), ce (coshHi t.x2)⟩
  if t.m = 3 then
    (genT t.sg t.T 40 (box0 S K ⟨fl (lo 0), ce (hi 0)⟩ ⟨fl (lo 1), ce (hi 1)⟩)).map BTree.size
  else if t.m = 4 then
    (genCF4 t.sg t.T 40 (Rem4CF.box6 S K ⟨fl (lo 0), ce (hi 0)⟩ ⟨fl (lo 1), ce (hi 1)⟩
      ⟨fl (lo 2), ce (lo 2)⟩ ⟨fl (hi 2), ce (hi 2)⟩)).map BTree.size
  else none

def stats4 (idx : ℕ) : IO Unit := do
  let sp := specsK4.getD idx ⟨1, none, 1, 1⟩
  match bbTasks 4 sp (certsK4.getD idx []) with
  | none => IO.println s!"k4 stage {idx} (d0 = {sp.d0}): some cell fails without split"
  | some ts =>
    let t3 := ts.filter (·.m = 3)
    let t4 := ts.filter (·.m = 4)
    let s3 := t3.map treeSize
    let s4 := t4.map treeSize
    let fails := (t4.zip s4).filter (fun p => p.2.isNone) |>.length
    IO.FS.withFile "C:/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad/k4stats2.txt" .append fun h => h.putStrLn s!"k4 stage {idx} (d0 = {sp.d0}, d1 = {sp.d1}): m=3 tasks {t3.length} leaves {(s3.map (·.getD 0)).sum} unfound {(s3.filter Option.isNone).length}; m=4 tasks {t4.length} leaves {(s4.map (·.getD 0)).sum} unfound {fails} (budget 20000 leaf tests each)"
    IO.println s!"k4 stage {idx} (d0 = {sp.d0}, d1 = {sp.d1}): m=3 tasks {t3.length} found {s3.all Option.isSome} leaves {(s3.map (·.getD 0)).sum}; m=4 tasks {t4.length} found {s4.all Option.isSome} leaves {(s4.map (·.getD 0)).sum}"
