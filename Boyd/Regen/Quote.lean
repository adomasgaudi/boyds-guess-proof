import Lean.Elab.Term
import Boyd.LowTrace.Check

namespace BoydClean.LowTrace.Regen

/-- Round the target radius up on a fixed grid, then look for a short
fraction above it. The certificate checks the power inequality separately. -/
def radius (d : Nat) : Nat × Nat := Id.run do
  let scale := 10^14
  let target := 23248 * scale^(2*d)
  let mut lo := scale
  let mut hi := 2*scale
  for _ in [:48] do
    let mid := (lo+hi)/2
    if 10000 * mid^(2*d) < target then lo := mid+1 else hi := mid
  for q in [1:10001] do
    let p := (hi*q+scale-1)/scale
    if 100000*d*(p*scale-hi*q) ≤ q*scale then return (p,q)
  return (hi,scale)

def params (m d : Nat) : Params :=
  let (p,q) := radius d
  ⟨d,p,q,m⟩

abbrev Entry := Int × List Int × List Int × List Tree
def entry (l : Int) (x y : List Int) (ts : List Tree) : Entry := (l,x,y,ts)

open Lean Elab Term

private def integer : Int → Expr
  | .ofNat n => mkApp (Lean.mkConst ``Int.ofNat) (mkRawNatLit n)
  | .negSucc n => mkApp (Lean.mkConst ``Int.negSucc) (mkRawNatLit n)

def quoteList (ty : Name) (xs : List Expr) : Expr :=
  let α := Lean.mkConst ty
  xs.foldr (fun x tail => mkApp3 (Lean.mkConst ``List.cons [.zero]) α x tail)
    (mkApp (Lean.mkConst ``List.nil [.zero]) α)

/-- Produce data only. No generator call or proof term is embedded in the
result. A gap node can add two levels to an ordinary coefficient path. -/
def quoteTree : Nat → Tree → TermElabM Expr
  | 0, _ => throwError "tree exceeds the degree-based depth limit"
  | fuel+1, .node l rows => do
    let es ← rows.mapM fun (v,x,y,ts) => do
      let subs ← ts.mapM (quoteTree fuel)
      return mkApp4 (Lean.mkConst ``entry) (integer v)
        (quoteList ``Int (x.map integer)) (quoteList ``Int (y.map integer))
        (quoteList ``Tree subs)
    return mkApp2 (Lean.mkConst ``Tree.node) (integer l) (quoteList ``Entry es)

elab "regenP% " d:num : term => return mkRawNatLit (radius d.getNat).1
elab "regenQ% " d:num : term => return mkRawNatLit (radius d.getNat).2

end BoydClean.LowTrace.Regen
