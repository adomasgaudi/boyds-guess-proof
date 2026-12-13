/-
T6 (AI-only, unrefereed, 12 Dec 2026).  The kernel-checkable test of one inequality of a Smyth-type
certificate on the circle `|z| = ρ`, and its soundness proof.

Real objects.  A weight list `cw = [(q, num, den), …]` gives `c_q = num/den ≥ 0` and
  `W(ρ e^{iθ}) = Σ_q c_q Σ_{j<q, gcd(j,q)=1} log |ρ e^{iθ} - e^{2πij/q}|
              = Σ_q (c_q/2) Σ_j log fac ρ θ (2πj/q)`            (`Wc`).
Optionally an extra term `Ext(θ) = 2n · max(κ c, c)`, `c = sig cos(nθ)` (the `(C1)` term, `κ = kap`).
Statement checked (`rangeOK_sound`, `full_sound`): for every `θ ∈ [0, π]` at which no factor vanishes,
  `W(ρ e^{iθ}) + Ext(θ) ≤ T`.

Method (per cell `θ ∈ [θm - h, θm + h]`, `θm = π(2a+1)/2^(k+1)`, `h = π/2^(k+1)`): for each root,
first-order expansion of `log fac` around `θm` with a second-order remainder (`CellReal.log_fac_good`), or a
crude bound when the factor is small (`fac_le_bad`); the first-order terms are summed over all roots *before*
taking absolute values, so they cancel near the maximum of `W`.  Cells that fail are bisected (`bisect`).
-/
import GodelMonodromy.BoydTeam.T6.Trig
import GodelMonodromy.BoydTeam.T6.LogBound
import GodelMonodromy.BoydTeam.T6.CellReal
import GodelMonodromy.BoydTeam.T6.RootTabLit

namespace BoydTeam.T6

open Real

/-! ## Real objects -/

/-- The exponents `j < q` with `gcd(j, q) = 1`: the primitive `q`-th roots of unity are `e^{2πij/q}`. -/
def coprimes (q : ℕ) : List ℕ := (List.range q).filter (fun j => Nat.gcd j q == 1)

/-- The angle `2πj/q`, written as `π (2j)/q`. -/
noncomputable def ang (q j : ℕ) : ℝ := π * (SZ.ofNat (2 * j)).r / q

/-- `Σ_j log |ρe^{iθ} - e^{2πij/q}|²`. -/
noncomputable def Wq (ρ θ : ℝ) (q : ℕ) : ℝ := ((coprimes q).map (fun j => log (fac ρ θ (ang q j)))).sum

/-- Certificate weights `(q, num, den)`. -/
abbrev CertW := List (ℕ × ℕ × ℕ)

/-- `W(ρ e^{iθ}) = Σ_q (num/den) log|Φ_q(ρ e^{iθ})|`, written through the factors. -/
noncomputable def Wc (ρ θ : ℝ) (cw : CertW) : ℝ :=
  (cw.map (fun e => ((e.2.1 : ℝ) / (2 * e.2.2)) * Wq ρ θ e.1)).sum

/-- The optional `(C1)` term: `(n, sigNeg, kapNum, kapDen)`. -/
abbrev ExtP := Option (ℕ × Bool × ℕ × ℕ)

noncomputable def sigR (b : Bool) : ℝ := if b then -1 else 1

noncomputable def Ext (e : ExtP) (θ : ℝ) : ℝ :=
  match e with
  | none => 0
  | some (n, sg, kn, kd) =>
      2 * n * max (((kn : ℝ) / kd) * (sigR sg * cos (n * θ))) (sigR sg * cos (n * θ))

/-- One inequality of a certificate: radius `ρ = rn/rd`, threshold `T = Tn/Td`, optional extra term. -/
structure Cfg where
  cw : CertW
  rn : ℕ
  rd : ℕ
  Tn : SZ
  Td : ℕ
  ext : ExtP
  /-- tuning only (no effect on soundness), see `facStep` -/
  gK1 : ℕ
  gK2 : ℕ

noncomputable def Cfg.ρ (c : Cfg) : ℝ := (c.rn : ℝ) / c.rd
noncomputable def Cfg.T (c : Cfg) : ℝ := c.Tn.r / c.Td

/-- The statement at the angle `θ`. -/
def Cfg.Good (c : Cfg) (θ : ℝ) : Prop :=
  (∀ e ∈ c.cw, ∀ j ∈ coprimes e.1, 0 < fac c.ρ θ (ang e.1 j)) → Wc c.ρ θ c.cw + Ext c.ext θ ≤ c.T

/-! ## The program -/

structure Acc where
  prod : SZ
  G : Iv
  Q : SZ

/-- One root.  `thr = ⟨K1, K2⟩` is a tuning parameter only: the first-order treatment is used iff
`f > K1 · 2ρ|S|h` and `f > K2 · 2ρh²` (any choice is sound). -/
def facStep (rA rB : Iv) (hh thr : SZ) (cθ sθ : Iv) (acc : Acc) (cs : Iv × Iv) : Acc :=
  let C := (cθ.mul cs.1).add (sθ.mul cs.2)
  let S := (sθ.mul cs.1).sub (cθ.mul cs.2)
  let f := rA.sub (rB.mul C)
  -- `2ρh` and `2ρh²` are the same closed terms for every root of the cell (the kernel caches them)
  let rBh := mulUp rB.hi hh
  let inc1 := mulUp rBh S.absHi
  let inc2 := mulUp rBh hh
  if SZ.lt (inc1.mulRaw (SZ.ofNat thr.p)) f.lo && SZ.lt (inc2.mulRaw (SZ.ofNat thr.n)) f.lo &&
      SZ.lt (SZ.ofNat 0) f.lo then
    let inv := f.recip
    -- `G` collects `Σ S/f`, `Q` collects `Σ |C|/f`; the common factor `2ρ` is applied once per `q` (`cbStep`)
    ⟨mulUp acc.prod f.hi, acc.G.add (S.mul inv), acc.Q.add (mulUp C.absHi inv.hi)⟩
  else
    ⟨mulUp acc.prod (f.hi.add (inc1.add inc2)), acc.G, acc.Q⟩

def acc0 : Acc := ⟨SZ.ofNat D, zeroIv, SZ.ofNat 0⟩

/-- The root table computed from scratch. -/
def rootTabC (q : ℕ) : List (Iv × Iv) := (coprimes q).map (fun j => cisPi (SZ.ofNat (2 * j)) q)

/-- The root table: the checked literal when available (`RootTabOK.rootTab_eq`), else computed. -/
def rootTab (q : ℕ) : List (Iv × Iv) :=
  match litTab q with
  | some l => l
  | none => rootTabC q

def qAcc (rA rB : Iv) (hh thr : SZ) (cθ sθ : Iv) (q : ℕ) : Acc :=
  (rootTab q).foldl (facStep rA rB hh thr cθ sθ) acc0

structure CB where
  M : SZ
  G : Iv
  Q : SZ

def cbStep (rA rB : Iv) (hh thr : SZ) (cθ sθ : Iv) (cb : CB) (e : ℕ × ℕ × ℕ) : CB :=
  let a := qAcc rA rB hh thr cθ sθ e.1
  let w := Iv.ofRat (SZ.ofNat e.2.1) (2 * e.2.2)
  ⟨cb.M.add (w.mul (Iv.pt (logUp a.prod))).hi, cb.G.add (w.mul (rB.mul a.G)),
    cb.Q.add (mulUp w.hi (mulUp rB.hi a.Q))⟩

def cb0 : CB := ⟨SZ.ofNat 0, zeroIv, SZ.ofNat 0⟩

def certAcc (rA rB : Iv) (hh thr : SZ) (cθ sθ : Iv) (cw : CertW) : CB :=
  cw.foldl (cbStep rA rB hh thr cθ sθ) cb0

/-- `M + |G| h + Q h²/2`. -/
def plainBound (cb : CB) (hh : SZ) : SZ :=
  (cb.M.add (mulUp cb.G.absHi hh)).add ((mulUp (mulUp cb.Q hh) hh).cdiv 2)

/-- The bound with the extra term for one value `κ` of the factor. -/
def extBound (cb : CB) (hh : SZ) (n : ℕ) (sg : Bool) (κ cn sn : Iv) : SZ :=
  let sc := if sg then cn.neg else cn
  let ss := if sg then sn.neg else sn
  let base := ((κ.mul sc).mulNat (2 * n)).hi
  let quad := (mulUp (mulUp (mulUp κ.hi cn.absHi) hh) hh).mulRaw (SZ.ofNat (n ^ 3))
  let Hv := ((κ.mul ss).mulNat (2 * n)).neg
  let h3 := (mulUp (mulUp hh hh) hh).cdiv 6
  let lin := (mulUp (cb.G.add (Hv.mulNat n)).absHi hh).add
    (mulUp (cb.G.absHi.add (Hv.absHi.mulRaw (SZ.ofNat (n ^ 3)))) h3)
  (((cb.M.add base).add quad).add ((mulUp (mulUp cb.Q hh) hh).cdiv 2)).add lin

def Cfg.rA (c : Cfg) : Iv := Iv.ofRat (SZ.ofNat (c.rn * c.rn + c.rd * c.rd)) (c.rd * c.rd)
def Cfg.rB (c : Cfg) : Iv := Iv.ofRat (SZ.ofNat (2 * c.rn)) c.rd

/-- Tuning ratio passed to `facStep` (any value is sound). -/
def thrOf (c : Cfg) : SZ := ⟨c.gK1, c.gK2⟩

/-- The test of the cell `u ∈ [a/2^k, (a+1)/2^k]` (`θ = π u`). -/
def cellOK (c : Cfg) (a k : ℕ) : Bool :=
  let b := 2 ^ (k + 1)
  let cs := cisPi (SZ.ofNat (2 * a + 1)) b
  let hh := (piIv.divNat b).hi
  let thr := thrOf c
  let cb := certAcc c.rA c.rB hh thr cs.1 cs.2 c.cw
  let T := (Iv.ofRat c.Tn c.Td).lo
  match c.ext with
  | none => SZ.le (plainBound cb hh) T
  | some (n, sg, kn, kd) =>
      let cns := cisPi (SZ.ofNat (n * (2 * a + 1))) b
      SZ.le (extBound cb hh n sg (Iv.ofRat (SZ.ofNat kn) kd) cns.1 cns.2) T &&
        SZ.le (extBound cb hh n sg Iv.one cns.1 cns.2) T

def bisect (c : Cfg) : ℕ → ℕ → ℕ → Bool
  | 0, a, k => cellOK c a k
  | f + 1, a, k => cellOK c a k || (bisect c f (2 * a) (k + 1) && bisect c f (2 * a + 1) (k + 1))

def rangeOK (c : Cfg) (fuel k : ℕ) : ℕ → ℕ → Bool
  | _, 0 => true
  | a, m + 1 => bisect c fuel a k && rangeOK c fuel k (a + 1) m

/-- Sanity conditions on the data, checked by the program. -/
def Cfg.wf (c : Cfg) : Bool :=
  Nat.blt 0 c.rd && Nat.blt 0 c.Td && c.cw.all (fun e => Nat.blt 0 e.2.2) &&
    (match c.ext with
     | none => true
     | some (_, _, kn, kd) => Nat.blt 0 kd && Nat.ble kd kn)

end BoydTeam.T6
