/-
T6 (AI-only, unrefereed, 13 Dec 2026).  A LIGHT copy of the certificate fields used by the kernel program
(no Mathlib-wide imports), so that the heavy `decide +kernel` checks run in small processes.  The heavy files
`S22/Cert*.lean` prove by `rfl` that these configurations are exactly `Raw.cfg0/1/2` of T2's `CertRaw` data.
-/
import GodelMonodromy.BoydTeam.T6.CellCheck

namespace BoydTeam.T6.Raw

/-- The fields of a certificate that the program reads (each rational a pair `(num, den)`). -/
structure RawL where
  n : ℕ
  sig : ℤ
  c : List (ℕ × (ℤ × ℕ))
  lam : ℤ × ℕ
  a : ℤ × ℕ
  w0 : ℤ × ℕ
  w1 : ℤ × ℕ

def toSZ (z : ℤ) : SZ := ⟨z.toNat, (-z).toNat⟩
def qadd (a b : ℤ × ℕ) : ℤ × ℕ := (a.1 * b.2 + b.1 * a.2, a.2 * b.2)
def qmul (a b : ℤ × ℕ) : ℤ × ℕ := (a.1 * b.1, a.2 * b.2)
def qmin (a b : ℤ × ℕ) : ℤ × ℕ := if a.1 * b.2 ≤ b.1 * a.2 then a else b
def r2N : ℕ × ℕ := (655859, 1000000)
def LamQ : ℤ × ℕ := (4218095, 10000000)

/-- Radius `R1` for `d0 = 22` and the factors `kap` for `n = 1, 2` (their properties: `Side.lean`). -/
def R1_22 : ℕ × ℕ := (101935803, 100000000)
def kap_22_1 : ℕ × ℕ := (100006127, 100000000)
def kap_22_2 : ℕ × ℕ := (100024510, 100000000)
def R1_31 : ℕ × ℕ := (10136997, 10000000)
def kap_31_1 : ℕ × ℕ := (10000309, 10000000)
def kap_31_2 : ℕ × ℕ := (10001235, 10000000)
def R1_41 : ℕ × ℕ := (10103411, 10000000)
def kap_41_1 : ℕ × ℕ := (10000177, 10000000)
def kap_41_2 : ℕ × ℕ := (10000706, 10000000)

def cwOfL (r : RawL) : CertW := r.c.map (fun e => (e.1, e.2.1.toNat, e.2.2))
def cfg0L (r : RawL) (K : ℕ × ℕ) : Cfg :=
  ⟨cwOfL r, 1, 1, toSZ (qmin r.a r.w0).1, (qmin r.a r.w0).2, none, K.1, K.2⟩
def cfg1L (r : RawL) (R1 kap : ℕ × ℕ) (K : ℕ × ℕ) : Cfg :=
  ⟨cwOfL r, R1.1, R1.2, toSZ (qadd r.a r.lam).1, (qadd r.a r.lam).2,
    some (r.n, decide (r.sig = -1), kap.1, kap.2), K.1, K.2⟩
def cfg2L (r : RawL) (K : ℕ × ℕ) : Cfg :=
  ⟨cwOfL r, r2N.1, r2N.2, toSZ (qadd r.w0 (qmul r.w1 LamQ)).1, (qadd r.w0 (qmul r.w1 LamQ)).2, none, K.1, K.2⟩

end BoydTeam.T6.Raw
