import Boyd.LowTrace.Check

/-! Untrusted search. Floating point only suggests cuts and gaps. The proof
checks the entire resulting integer tree, including every skipped interval. -/
namespace BoydClean.LowTrace.Regen

private def fl (z : ℤ) := z.toInt64.toFloat
private abbrev Vec := Array Float

-- Minimize the convolution difference with x₀ = 1. The minimizing tail
-- depends affinely on the new numerator coefficient u, so solve two RHSs.
private def tests (c : Params) (s : State) (a b : Vec) (an : Float) (v : ℤ) :
    ℤ × ℤ × List ℤ × List ℤ := Id.run do
  let n := a.size
  let A := a.push 0
  let entry (i j : Nat) := Id.run do
    let mut t : Float := 0
    for k in [max i j : n+1] do
      t := t + (b[k-i]! * b[k-j]! - A[k-i]! * A[k-j]!)
    return t
  let mut mat : Array Vec := #[]
  for i in [1:n+1] do
    let row := (Array.range n).map fun j => entry i (j+1)
    mat := mat.push ((row.push (-entry i 0)).push (an * a[n-i]!))
  for i in [:n] do
    let r := mat[i]!
    let pivot := r.map (· / r[i]!)
    for j in [:n] do
      let y := mat[j]!
      mat := mat.set! j (if i == j then pivot else y.zipWith (fun x z => x-y[i]!*z) pivot)
  let vector (u : Float) : List Float := 1 :: mat.toList.map fun r => r[n]! + u*r[n+1]!
  let slope (u : Float) := ((a.push (an*u)).reverse.toList.zipWith (· * ·) (vector u)).foldl (· + ·) 0
  let t := slope 0
  let mid := (-t / (slope 1 - t)).ceil.toInt64.toInt
  let ray (up : Bool) : ℤ × List ℤ := Id.run do
    let mut u := if up then mid else mid-1
    for _ in [:4] do
      let x := vector (fl u)
      for k in ([1,10,100,1000,10000,1000000,1000000000] : List Float) do
        let y := x.map fun z => (k*z).round.toInt64.toInt
        if cut c n s v u up y then return (u,y)
      u := if up then u+1 else u-1
    return (u,[])
  let (l,x) := ray false
  let (h,y) := ray true
  return (l+1,h,x,y)

-- The cubic and quartic central gaps use the same series division.
private def gapRange (a b : Vec) (an bn : Float) (lo hi : ℤ) : ℤ × ℤ := Id.run do
  let mut r := a
  for i in [1:a.size] do
    for j in [:i] do r := r.set! i (r[i]! - r[j]!*b[i-j]!)
  let mut h : Float := 0
  for j in [1:a.size] do h := h + r[j]!*b[a.size-j]!
  let z := a[0]!
  let mut l := lo
  let mut u := lo
  for i in [:(hi-lo).toNat] do
    let t := (an-z*bn)*fl (lo+i)
    if t+an-h ≤ 1-z*z+1e-10 then l := l+1
    if t-an-h < -(1-z*z)-1e-10 then u := u+1
  return (l,max l u)

private def interval (c : Params) (s : State) (n : ℕ) : ℤ × ℤ :=
  let cap : ℤ := (s.rem / c.w n).toNat.sqrt
  let off := dot s.vs s.ts.reverse
  (-((cap+off)/n), (cap-off)/n + 1)

private def visit (c : Params) (R : Float) : ℕ → State → Vec → Vec → Tree
  | 0, _, _, _ => .node 0 []
  | f+1, s, a, b =>
    let n := a.size
    let an := R.pow (fl n - fl c.d)
    let bn := R.pow (-fl n)
    let (lo,hi) := interval c s n
    let (l,u) := if n == c.m && 3 ≤ n then gapRange a b an bn lo hi else (lo,lo)
    let rows (p q : ℤ) := (List.range (q-p).toNat).map fun i =>
      let v := p+i
      let B := b.push (fl v*bn)
      let next (w : ℤ) := if allowed c n s v w then
        visit c R f (advance c n s v w) (a.push (fl w*an)) B else .node 0 []
      if n < c.m then (0,[],[],[next v]) else
        let (x,y,left,right) := tests c s a B an v
        (x,left,right,(List.range (y-x).toNat).map fun j => next (x+j))
    if l < u then .node lo [(u,[],[],[.node 0 (rows lo l),.node 0 (rows u hi)])]
    else .node lo (rows lo hi)

def generate (c : Params) : Tree :=
  let R := fl c.p / fl c.q
  visit c R 16 (start c) #[R.pow (-fl c.d)] #[1]

def branches (c : Params) : List Tree :=
  let R := fl c.p / fl c.q
  let s := start c
  (List.range (interval c s 1).2.toNat).map fun v =>
    visit c R 15 (advance c 1 s v v) #[R.pow (-fl c.d), fl v*R.pow (1-fl c.d)]
      #[1, fl v*R.pow (-1)]

end BoydClean.LowTrace.Regen
