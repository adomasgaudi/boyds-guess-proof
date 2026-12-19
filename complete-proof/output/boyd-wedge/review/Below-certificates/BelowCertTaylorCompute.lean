import Lean

namespace BoydClean.BelowCert.Taylor

def ceilDiv (a b : Int) : Int := -((-a) / b)

def unit : Int := 2^112

def absInt (x : Int) : Int := x.natAbs

structure Coeffs where
  c0 : Int
  c1 : Int
  c2 : Int
  c3 : Int
  c4 : Int
  c5 : Int

def Coeffs.constant (x : Int) : Coeffs := ⟨x,0,0,0,0,0⟩

def Coeffs.map (f : Int → Int) (p : Coeffs) : Coeffs :=
  ⟨f p.c0, f p.c1, f p.c2, f p.c3, f p.c4, f p.c5⟩

def Coeffs.add (p q : Coeffs) : Coeffs :=
  ⟨p.c0+q.c0, p.c1+q.c1, p.c2+q.c2, p.c3+q.c3, p.c4+q.c4, p.c5+q.c5⟩

def Coeffs.size (p : Coeffs) : Int :=
  absInt p.c0 + absInt p.c1 + absInt p.c2 + absInt p.c3 + absInt p.c4 + absInt p.c5

def Coeffs.low (p q : Coeffs) : Coeffs :=
  ⟨p.c0*q.c0,
   p.c0*q.c1+p.c1*q.c0,
   p.c0*q.c2+p.c1*q.c1+p.c2*q.c0,
   p.c0*q.c3+p.c1*q.c2+p.c2*q.c1+p.c3*q.c0,
   p.c0*q.c4+p.c1*q.c3+p.c2*q.c2+p.c3*q.c1+p.c4*q.c0,
   p.c0*q.c5+p.c1*q.c4+p.c2*q.c3+p.c3*q.c2+p.c4*q.c1+p.c5*q.c0⟩

def Coeffs.high (p q : Coeffs) : Coeffs :=
  ⟨p.c1*q.c5+p.c2*q.c4+p.c3*q.c3+p.c4*q.c2+p.c5*q.c1,
   p.c2*q.c5+p.c3*q.c4+p.c4*q.c3+p.c5*q.c2,
   p.c3*q.c5+p.c4*q.c4+p.c5*q.c3,
   p.c4*q.c5+p.c5*q.c4,
   p.c5*q.c5,0⟩

structure Model where
  coeff : Coeffs
  err : Int

def Model.point (a : Int) : Model := ⟨Coeffs.constant a,0⟩

def Model.add (a b : Model) : Model := ⟨a.coeff.add b.coeff,a.err+b.err⟩

def Model.scale (a : Model) (k : Int) : Model :=
  ⟨a.coeff.map (k * ·),absInt k*a.err⟩

def Model.div (a : Model) (d : Int) : Model :=
  ⟨a.coeff.map (· / d),ceilDiv a.err d + 6⟩

def Model.mul (a b : Model) : Model :=
  let hi := a.coeff.high b.coeff
  let lo := a.coeff.low b.coeff
  let err := hi.size + a.err*b.coeff.size + b.err*a.coeff.size + a.err*b.err
  ⟨lo.map (· / unit),ceilDiv err unit + 6⟩

def Model.mag (a : Model) : Int := a.coeff.size+a.err

def Model.upper (a : Model) : Int :=
  let p := a.coeff
  p.c0 + absInt p.c1 + max 0 p.c2 + absInt p.c3 + max 0 p.c4 + absInt p.c5 + a.err

def Model.linear (a : Model) (c h : Int) : Model :=
  let p := a.coeff
  ⟨⟨c*p.c0/unit, (c*p.c1+h*p.c0)/unit, (c*p.c2+h*p.c1)/unit,
    (c*p.c3+h*p.c2)/unit, (c*p.c4+h*p.c3)/unit, (c*p.c5+h*p.c4)/unit⟩,
    ceilDiv (absInt (h*p.c5) + a.err*(absInt c+absInt h)) unit + 6⟩

/-- Coefficients in decreasing order, each with a certified error at scale `unit`. -/
abbrev FixedPoly := List (Int × Int)

def translated (p : FixedPoly) (c h : Int) : Model :=
  p.foldl (fun m (a,e) => (m.linear c h).add ⟨Coeffs.constant a,e⟩) (Model.point 0)

def logFraction (w : Int) : Int × Int :=
  let k := w.toNat.log2
  let e := (k : Int) - 112
  let p := (2 : Int)^k
  let a := w - p
  let b := w + p
  let gap := b^2 - a^2
  let c := if 0 ≤ e then 6931471808 else 6931471803
  let den := 45045 * b^15 * gap
  let series := 45045*a*b^14 + 15015*a^3*b^12 + 9009*a^5*b^10 +
    6435*a^7*b^8 + 5005*a^9*b^6 + 4095*a^11*b^4 + 3465*a^13*b^2
  let num := 2 * (series * gap + 45045 * a^15 * b^2)
  (10000000000 * num + e * c * den, 10000000000 * den)

def logUpper (a : Int) : Int :=
  let nd := logFraction a
  ceilDiv (nd.1*unit) nd.2

def logPoly (m : Model) : Model :=
  let s := m.mul m
  let t := s.mul m
  let u := t.mul m
  let v := u.mul m
  (((m.add ((s.div 2).scale (-1))).add (t.div 3)).add ((u.div 4).scale (-1))).add (v.div 5)

def logModel (m : Model) : Model :=
  let a := m.coeff.c0
  if a ≤ 0 then Model.point (logUpper (max 1 m.upper)) else
    let eta := ((m.scale unit).div a).add (Model.point (-unit))
    let rho := eta.mag
    if rho*4 ≤ unit then
      let p := (Model.point (logUpper a)).add (logPoly eta)
      ⟨p.coeff,p.err+ceilDiv (2*rho^6) (unit^5)⟩
    else Model.point (logUpper (max 1 m.upper))

def estimate (harmonic : FixedPoly) (weights : List (FixedPoly × Nat)) (c h : Int) : Int :=
  (weights.foldl (fun m (p,w) => m.add ((logModel (translated p c h)).scale w))
    (translated harmonic c h)).upper

def cellsOK (harmonic : FixedPoly) (weights : List (FixedPoly × Nat)) (target : Int)
    (cells : List (Int × Int)) : Bool :=
  cells.all fun (l,u) =>
    let c := (l+u)/2
    let h := u-c
    decide (l ≤ u) && decide (estimate harmonic weights c h ≤ target)

end BoydClean.BelowCert.Taylor
