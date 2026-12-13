/-
T7 (AI-written, 12 Dec 2026).  Certificate GENERATOR for `Inst3.lean` (not imported by anything; not part of
any proof).  It runs the same leaf check as the kernel (`Rem3.leafOK`) in compiled code, bisecting the widest
coordinate, and prints the box tree as Lean source.  The kernel re-checks every leaf in `Inst3.lean`.
Grid intervals for S, K, I1, I2: floor / ceiling of (sinhLo x1, sinhHi x2, coshLo x1, coshHi x2, lo, hi) · 2^P.
-/
import GodelMonodromy.BoydTeam.T7.Rem3
open BoydTeam.T7 BoydTeam.T7.Rem3

def fl (q : ℚ) : ℤ := ⌊q * D⌋
def ce (q : ℚ) : ℤ := ⌈q * D⌉

/-- Root box of the x-cell [x1, x2] with I-box [lo1, hi1] × [lo2, hi2]. -/
def rootBox (x1 x2 lo1 hi1 lo2 hi2 : ℚ) : Box :=
  box0 ⟨fl (sinhLo x1), ce (sinhHi x2)⟩ ⟨fl (coshLo x1), ce (coshHi x2)⟩ ⟨fl lo1, ce hi1⟩ ⟨fl lo2, ce hi2⟩

def boxLean (B : Box) : String :=
  "[" ++ String.intercalate ", " (B.map fun I => "⟨" ++ intLean I.lo ++ ", " ++ intLean I.hi ++ "⟩") ++ "]"

/-- Print `def <name>Box` and `def <name>Tree`. -/
def emit (name : String) (sig : ℤ) (x1 x2 lo1 hi1 lo2 hi2 T : ℚ) (fuel : ℕ := 40) : IO Unit := do
  let B := rootBox x1 x2 lo1 hi1 lo2 hi2
  match genT sig T fuel B with
  | none => IO.println s!"-- {name}: no tree found"
  | some t =>
    IO.println s!"-- {name}: {t.size} leaves"
    IO.println s!"def {name}Box : Box := {boxLean B}"
    IO.println s!"def {name}Tree : BTree := {t.toLean}"

-- The test cell of schur_rig3.py / unified/test_schur.py (tests.log line 14): m = 3, x ∈ [0.389, 0.39],
-- I1 ∈ [-0.15, 0.15], I2 ∈ [-0.35, 0.35]; float sup of sig·I3 − 6 sinh x ≈ 0.01434 (both signs).
#eval emit "p20" 1 (389/1000) (39/100) (-15/100) (15/100) (-35/100) (35/100) (51/2500)
#eval emit "m20" (-1) (389/1000) (39/100) (-15/100) (15/100) (-35/100) (35/100) (51/2500)
#eval emit "p16" 1 (389/1000) (39/100) (-15/100) (15/100) (-35/100) (35/100) (163/10000)
#eval emit "p15" 1 (389/1000) (39/100) (-15/100) (15/100) (-35/100) (35/100) (153/10000)
