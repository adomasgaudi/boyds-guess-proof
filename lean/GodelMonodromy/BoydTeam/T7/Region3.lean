/-
T7 (Lean team, AI-written, 12 Dec 2026, unrefereed).  The cell data of the region check, computed in Lean
exactly as `unified/spec_region.py` computes it (exact rationals), so that the Schur branch-and-bound tasks of a
stage can be listed and certified in Lean.

* `cellBQ certs k s1 s2 x1 x2 n sg` = `spec_region.cell_B`:  R( min( trivial, corner maxima of the matching
  certificates ) ), trivial = 2 n shc_up(n L0 s2) x2, matching = same (n, sig) and s2·d0 ≤ 1.
* `crudeQ m Bs` = `spec_region.crude` (BOYD-F Lemma 4).
* `bbTasks k sp certs`: the (i, j, m, sig, x1, x2, I-box, T) for which `cell_ok` calls `prove_remainder`
  (uniform grid, no adaptive split), i.e. the cells whose `Mode` is `bb`.
Nothing here is used in a proof yet except as the source of the numbers in `Inst3Real.lean`; the data
(certificates, stage specs, L0, R, sinh_up) are T2's (`CertDataK3`, `StageData`, `Numerics`).
-/
import GodelMonodromy.BoydTeam.T2.CertDataK3
import GodelMonodromy.BoydTeam.T2.Numerics

namespace BoydTeam.T7.Region3

open BoydTeam.T2 BoydTeam.T2.CertData

def qmax (a b : ℚ) : ℚ := if a ≤ b then b else a
def qmin (a b : ℚ) : ℚ := if a ≤ b then a else b

/-- `shc_up(y)`, the upper bound of sinh(y)/y used by the trivial bound. -/
def shcUpQ (y : ℚ) : ℚ := 1 + y ^ 2 / 6 + y ^ 4 / 120 + 2 * y ^ 6 / 5040

/-- `cert_bound(c, s, x, k)`. -/
def certBoundQ (c : CertRaw) (k : ℕ) (s x : ℚ) : ℚ :=
  qv c.lam * x + L0q * qmax 0 (qv c.a * (1 - k * s) + s * (k * qv c.w0 + qv c.w1 * x))

/-- Max over the 4 corners. -/
def cornerQ (c : CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) : ℚ :=
  qmax (qmax (certBoundQ c k s1 x1) (certBoundQ c k s1 x2)) (qmax (certBoundQ c k s2 x1) (certBoundQ c k s2 x2))

/-- `cell_B[(n, sg)]`. -/
def cellBQ (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (n : ℕ) (sg : ℤ) : ℚ :=
  let triv := 2 * n * shcUpQ (n * L0q * s2) * x2
  Rup ((certs.filter (fun c => decide (c.n = n) && decide (c.sig = sg) && decide (s2 * c.d0 ≤ 1))).foldl
    (fun b c => qmin b (cornerQ c k s1 s2 x1 x2)) triv)

/-- `crude(m, Bs)`: m [z^m] exp(Σ_{n<m} B_n z^n / n). -/
def crudeQ (m : ℕ) (Bs : List ℚ) : ℚ :=
  let e := (List.range m).foldl (fun (e : List ℚ) n =>
    let n1 := n + 1
    e ++ [((List.range (min n1 (m - 1))).map (fun j => Bs.getD j 0 * e.getD (n1 - (j + 1)) 0)).sum / n1]) [1]
  m * e.getD m 0

/-- A branch-and-bound task: cell (i, j), (m, sig), x-range, I-box (n = 1 .. m-1), threshold. -/
structure Task where
  i : ℕ
  j : ℕ
  m : ℕ
  sg : ℤ
  x1 : ℚ
  x2 : ℚ
  lo : List ℚ
  hi : List ℚ
  T : ℚ
deriving Repr

/-- Result of `cell_ok` on one cell: `none` = fails (needs a split or m ≤ 2 fails), `some tasks`. -/
def cellTasks (certs : List CertRaw) (k : ℕ) (s1 s2 x1 x2 : ℚ) (i j : ℕ) : Option (List Task) :=
  let B := cellBQ certs k s1 s2 x1 x2
  let sh := Rup (sinhUpQ x2)
  if 4 * sh < 1 then some [] else
  let Bmax := (List.range k).map (fun n => qmax (B (n + 1) 1) (B (n + 1) (-1)))
  (List.range k).foldl (fun acc m0 =>
    match acc with
    | none => none
    | some ts =>
      let m := m0 + 1
      [1, -1].foldl (fun acc2 (sg : ℤ) =>
        match acc2 with
        | none => none
        | some ts2 =>
          let T := m - B m sg - 2 * m * sh
          let rem : ℚ := if m = 1 ∨ (m = 2 ∧ sg = 1) then 0 else
            if m = 2 then x2 / 2 * (Bmax.getD 0 0) ^ 2 else crudeQ m (Bmax.take (m - 1))
          if rem < T then some ts2
          else if m ≤ 2 ∨ T ≤ 0 then none
          else some (ts2 ++ [⟨i, j, m, sg, x1, x2,
            (List.range (m - 1)).map (fun n => -(B (n + 1) 1)),
            (List.range (m - 1)).map (fun n => B (n + 1) (-1)), T⟩])) (some ts)) (some [])

/-- All B&B tasks of a stage on its uniform grid (`none` if some cell fails without splitting). -/
def bbTasks (k : ℕ) (sp : StageSpec) (certs : List CertRaw) : Option (List Task) :=
  let slo := sp.slo
  let shi := sp.shi
  (List.range sp.ns).foldl (fun acc (i : ℕ) =>
    match acc with
    | none => none
    | some ts =>
      let s1 := slo + (shi - slo) * i / sp.ns
      let s2 := slo + (shi - slo) * (i + 1) / sp.ns
      let xtop := L0q * (1 - k * s1)
      (List.range sp.nx).foldl (fun acc2 (j : ℕ) =>
        match acc2 with
        | none => none
        | some ts2 =>
          match cellTasks certs k s1 s2 (xtop * j / sp.nx) (xtop * (j + 1) / sp.nx) i j with
          | none => none
          | some t => some (ts2 ++ t)) (some ts)) (some [])

end BoydTeam.T7.Region3
