import BelowCertFormula
import INTERFACES

namespace BoydClean.BelowCert

open BoydClean.Below BoydClean.Nine Nine.CircleGrid

namespace Formula

instance : Add Formula := ⟨.add⟩
instance : Neg Formula := ⟨.neg⟩
instance : Sub Formula := ⟨fun a b => .add a (.neg b)⟩
instance : Mul Formula := ⟨.mul⟩
instance : Div Formula := ⟨fun a b => .mul a (.inv b)⟩
instance (n : ℕ) : OfNat Formula n := ⟨.const n⟩
instance : Coe ℚ Formula := ⟨.const⟩

def sq (a : Formula) : Formula := a*a
def cube (a : Formula) : Formula := a*a*a
def sinh (a : Formula) : Formula := (.exp a - .exp (-a)) / 2
def cosh (a : Formula) : Formula := (.exp a + .exp (-a)) / 2
def Fsum (fs : List Formula) : Formula := fs.foldr (·+·) 0

variable {u y : ℝ}

@[simp] theorem value_add (a b : Formula) : (a+b).value u y = a.value u y + b.value u y := rfl
@[simp] theorem value_neg (a : Formula) : (-a).value u y = -a.value u y := rfl
@[simp] theorem value_sub (a b : Formula) : (a-b).value u y = a.value u y - b.value u y := rfl
@[simp] theorem value_mul (a b : Formula) : (a*b).value u y = a.value u y * b.value u y := rfl
@[simp] theorem value_div (a b : Formula) : (a/b).value u y = a.value u y / b.value u y := rfl
@[simp] theorem value_nat (n : ℕ) : (OfNat.ofNat n : Formula).value u y = n := by
  simp [OfNat.ofNat, Formula.value]
@[simp] theorem value_sq (a : Formula) : a.sq.value u y = a.value u y ^ 2 := by simp [sq,pow_two]
@[simp] theorem value_cube (a : Formula) : a.cube.value u y = a.value u y ^ 3 := by simp [cube,pow_succ]
@[simp] theorem value_sinh (a : Formula) : a.sinh.value u y = Real.sinh (a.value u y) := by
  simp [sinh,Real.sinh_eq,Formula.value]
@[simp] theorem value_cosh (a : Formula) : a.cosh.value u y = Real.cosh (a.value u y) := by
  simp [cosh,Real.cosh_eq,Formula.value]
@[simp] theorem value_Fsum (fs : List Formula) :
    (Fsum fs).value u y = (fs.map (value u y)).sum := by
  induction fs with
  | nil => change ((0 : ℚ) : ℝ) = 0; norm_num
  | cons a fs ih => simpa [Fsum] using congrArg (a.value u y + ·) ih

end Formula

open Formula

def cF : Formula := .const (421807/1000000)
@[simp] theorem cF_value (u y : ℝ) : cF.value u y = C := by
  norm_num [cF,Formula.value,BoydNine.C]
def uF : Formula := .u
def vF : Formula := cF*uF
def kF : Formula := 2*cF * .sinhc vF

theorem kF_value {u : ℝ} (hu : 0 < u) (y : ℝ) : kF.value u y = K u := by
  have hc : 0 < C := by norm_num [BoydNine.C]
  have hC : cF.value u y = C := by norm_num [cF,Formula.value,BoydNine.C]
  simp only [kF, vF, uF, Formula.value_mul, Formula.value_nat, Formula.value, hC, K, v,
    Nine.sinhc, if_neg (mul_pos hc hu).ne']
  field_simp [hc.ne',hu.ne'] <;> ring

def weightF (L : ℕ) (h : ℚ) (t : Formula) : Formula :=
  1 - .const h * t * .pos (1 - t / .const L)

def jF (L : ℕ) (x : Formula) : Formula :=
  let t := .const (2*L : ℚ)*x
  .const (2*L : ℚ)*(t-1 + .exp (-t))/sq t

def headTiltF (r : Row) : Formula :=
  let L : Formula := .const r.width
  let l : Formula := .const r.left
  let U : Formula := .const r.upper
  let h : Formula := .const r.tilt
  l*(4*cF+h*(1-2*U/L)) + sq (cF*l)/(3 * .sinhc (cF*U))

theorem headTiltF_value (r : Row) (u y : ℝ) : (headTiltF r).value u y = r.headTilt := by
  simp [headTiltF,cF,Formula.value,Row.headTilt,BoydNine.C]

def headGapF (r : Row) : Formula :=
  let t : Formula := .y
  let a := headTiltF r
  let q : Formula := .const r.head
  let σ : Formula := .const r.carlson
  q * .exp (a*(1-t)) - t.cube/(1-σ) - t * .pos ((1-t).cube * .exp (-(a*t))/q-1-σ)

theorem headGapF_value (r : Row) (u : ℝ) {t : ℝ} (ht : t < 1/2) :
    (headGapF r).value u t =
      (r.head : ℝ)*Real.exp (r.headTilt*(1-t)) - r.headMultiplier t := by
  have h₁ : ¬ 1-t < (1/2 : ℝ) := by linarith
  have h₂ : (1/2 : ℝ) < 1-t := by linarith
  have hp : r.penalty (1-t) = 1-r.carlson := by
    rw [Row.penalty,if_neg h₁,if_pos h₂]
  have htr : r.transport (1-t) = 0 := by
    rw [Row.transport,if_neg h₁]
  rw [Row.headMultiplier,hp,htr,zero_div,add_zero,Row.transport,if_pos ht]
  simp [headGapF,Formula.value,headTiltF_value]
  ring

def pF (r : Row) : Formula := .const r.head * .exp cF / 2
def ellF (r : Row) : Formula := 1 - 2*pF r*kF * .const r.anchor
def gF (r : Row) : Formula := pF r*kF/ellF r
def dF (r : Row) : Formula :=
  pF r*uF * .exp (4*vF)*sq kF/weightF r.width r.tilt uF
def kappaF (r : Row) : Formula := dF r/(kF*ellF r)
def aF (r : Row) : Formula := .const r.a + .const r.aSlope*(.const r.upper-uF)
def modeF (r : Row) (j : ℕ) : Formula :=
  let jF : Formula := .const j
  .exp (-4*vF*(jF-1))*weightF r.width r.tilt (jF*uF)/(jF*weightF r.width r.tilt uF)
def harmonicCostF (r : Row) (j : ℕ) : Formula :=
  (.const (r.harmonics[j - 2]?.getD 0) : Formula).sq/(4*gF r*modeF r j)
def costF (r : Row) : Formula :=
  gF r * (Formula.const r.anchor).sq +
    Fsum ((List.range' 2 r.harmonics.length).map (harmonicCostF r))
def derivF (r : Row) : Formula := -2/cF + .const r.tilt/(2*cF.sq)
def outsideF (r : Row) : Formula :=
  .const r.F + (.const r.B - .const r.F)*uF / .const r.upper -
    kappaF r * (.const r.tilt / 2*jF r.width cF) + .const r.b*cF
def xPriceF (r : Row) : Formula :=
  .const r.b+(.const r.B - .const r.F)*uF/(cF * .const r.upper)-kappaF r*derivF r
def marginF (r : Row) (right : Bool) : Formula :=
  let s := if right then 1-uF else uF
  .exp vF-2*cF.sinh-dF r*(2*cF + .const r.tilt/2) -
    kF*ellF r*(s*aF r+(1-s)*outsideF r+costF r)

theorem weightF_value (L : ℕ) (h : ℚ) (t : Formula) (u y : ℝ) :
    (weightF L h t).value u y = spectralWeight L h (t.value u y) := by
  simp [weightF,spectralWeight,Formula.value]

theorem jF_value (L : ℕ) (x : Formula) (u y : ℝ) :
    (jF L x).value u y = J L (x.value u y) := by
  simp [jF,J,Formula.value]

theorem pF_value (r : Row) (u y : ℝ) : (pF r).value u y = r.p := by
  simp [pF, Formula.value,cF,Row.p,BoydNine.C]

theorem ellF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) :
    (ellF r).value u y = r.ell u := by
  simp [ellF, Formula.value, pF_value,kF_value hu,Row.ell]

theorem gF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) :
    (gF r).value u y = r.g0 u := by
  simp [gF,pF_value,ellF_value r hu,kF_value hu,Row.g0]

theorem dF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) :
    (dF r).value u y = r.D u := by
  simp [dF,kF_value hu,pF_value,weightF_value,vF,uF,cF,Formula.value,Row.D,Row.W,v,BoydNine.C]

theorem kappaF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) :
    (kappaF r).value u y = r.kappa u := by
  simp [kappaF,dF_value r hu,kF_value hu,ellF_value r hu,Row.kappa]

theorem aF_value (r : Row) (u y : ℝ) : (aF r).value u y = r.A u := by
  simp [aF,uF,Formula.value,Row.A]

theorem modeF_value (r : Row) (j : ℕ) (u y : ℝ) :
    (modeF r j).value u y = r.modeWeight u j := by
  simp [modeF,weightF_value,Formula.value,vF,uF,cF,Row.modeWeight,Row.W,v,BoydNine.C,neg_mul]

theorem costF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) :
    (costF r).value u y = r.cost u := by
  simp only [costF, Formula.value_add, Formula.value_mul, Formula.value_sq, Formula.value,
    Formula.value_Fsum, List.map_map, gF_value r hu, Row.cost]
  congr 1
  have hr : (List.range' 2 r.harmonics.length).toFinset = Finset.Icc 2 r.N := by
    rw [List.toFinset_range'_1]
    ext j
    simp only [Finset.mem_Icc,Finset.mem_Ico,Row.N]
    omega
  have hn : (List.range' 2 r.harmonics.length).Nodup := List.nodup_range' 1
  rw [← hr, List.sum_toFinset
    (fun j => r.gamma j ^ 2 / (4 * r.g0 u * r.modeWeight u j)) hn]
  simp [harmonicCostF, Function.comp_def, Formula.value, gF_value r hu,modeF_value,Row.gamma]

theorem outsideF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) :
    (outsideF r).value u y = r.outAtCap u := by
  have hc : C ≠ 0 := by norm_num [BoydNine.C]
  have h : (2 * C - C) = C := by ring
  have hOut : fOut r.width r.tilt C = (r.tilt : ℝ)/2*J r.width C := by
    simp [fOut,h,hc]
  simp [outsideF,Row.outAtCap,kappaF_value r hu,jF_value,Formula.value,uF,hOut]

theorem xPriceF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) :
    (xPriceF r).value u y = r.xPrice u := by
  simp [xPriceF,derivF,Row.xPrice,Row.derivUpper,Row.outLogPrice,kappaF_value r hu,
    Formula.value,uF,cF,BoydNine.C]

theorem marginF_value (r : Row) {u : ℝ} (hu : 0 < u) (y : ℝ) (right : Bool) :
    (marginF r right).value u y = r.margin u (if right then 1-u else u) := by
  cases right <;>
    simp [marginF,dF_value r hu,kF_value hu,ellF_value r hu,costF_value r hu,outsideF_value r hu,
      aF_value,Formula.value_sinh,Row.margin,Row.affineValue,Formula.value,vF,uF,cF,v,BoydNine.C]

end BoydClean.BelowCert

namespace BoydClean.BelowCert

open BoydClean.Below Nine.CircleGrid

def qspan (l r : ℚ) : Box := ⟨(qbox l).lo,(qbox r).hi⟩

theorem qspan_holds {l r : ℚ} {v : ℝ} (hl : (l : ℝ) ≤ v) (hr : v ≤ (r : ℝ)) :
    (qspan l r).Holds v :=
  ⟨(qbox_sound l).1.trans hl, hr.trans (qbox_sound r).2⟩

def PositiveU (f : Formula) (l r : ℚ) : Prop :=
  ∀ u : ℝ, (l : ℝ) ≤ u → u ≤ (r : ℝ) → 0 < f.value u 0

def PositiveY (f : Formula) (l r : ℚ) : Prop :=
  ∀ y : ℝ, (l : ℝ) ≤ y → y ≤ (r : ℝ) → 0 < f.value 0 y

theorem positiveU_leaf {f : Formula} {l r : ℚ}
    (h : f.positive (qspan l r) (qbox 0) = true) : PositiveU f l r :=
  fun _ hl hr => Formula.positive_sound (qspan_holds hl hr) (by simpa using qbox_sound 0) f h

theorem positiveY_leaf {f : Formula} {l r : ℚ}
    (h : f.positive (qbox 0) (qspan l r) = true) : PositiveY f l r :=
  fun _ hl hr => Formula.positive_sound (by simpa using qbox_sound 0) (qspan_holds hl hr) f h

theorem positiveU_split {f : Formula} {l m r : ℚ}
    (hl : PositiveU f l m) (hr : PositiveU f m r) : PositiveU f l r := by
  intro u h₁ h₂
  rcases le_total u (m : ℝ) with h | h
  · exact hl u h₁ h
  · exact hr u h h₂

theorem positiveY_split {f : Formula} {l m r : ℚ}
    (hl : PositiveY f l m) (hr : PositiveY f m r) : PositiveY f l r := by
  intro y h₁ h₂
  rcases le_total y (m : ℝ) with h | h
  · exact hl y h₁ h
  · exact hr y h h₂

theorem head_of_positive (r : Row)
    (hl : 0 < (r.left : ℝ)) (hu : (r.upper : ℝ) < (r.width : ℝ)/2)
    (hq : (1/8 : ℝ) < r.head) (hs : 0 ≤ r.carlson) (hs' : r.carlson < 1)
    (h : PositiveY (headGapF r) 0 (1/2)) : HeadCertificate r where
  left_pos := hl
  upper_lt := hu
  head_gt := hq
  carlson_nonneg := hs
  carlson_lt := hs'
  first_half := by
    intro t ht ht'
    have hh := h t (by simpa using ht.le) (by simpa using ht'.le)
    rw [headGapF_value r 0 ht'] at hh
    exact (sub_pos.mp hh).le

theorem spectral_of_checked (r : Row) (hL : 0 < r.width) (ht : 0 ≤ (r.tilt : ℝ))
    (ht' : (r.tilt : ℝ) < 4 / (r.width : ℝ))
    (hf : PositiveU (1 - (1 + Formula.exp (- Formula.const r.width * (3*cF))) /
      (Formula.const r.width * (3*cF))) 0 0) : Spectral r.width r.tilt := by
  refine ⟨hL,ht,ht',?_⟩
  have hh := hf 0 (by norm_num) (by norm_num)
  have he : (0 : ℝ) < fejerFactor r.width (3*C) := by
    simpa [Formula.value,cF,BoydNine.C,fejerFactor,mul_assoc,neg_mul] using hh
  exact he.le

theorem scalar_of_positive (r : Row) (hs : Spectral r.width r.tilt) (hh : HeadCertificate r)
    (ho : (r.tilt : ℝ) < 4*C) (hw : ∀ q ∈ r.auxiliary, 0 < q.weight) (hB : r.F ≤ r.B)
    (he : PositiveU (ellF r) r.left r.upper) (hx : PositiveU (xPriceF r) r.left r.upper)
    (hm₁ : PositiveU (marginF r false) r.left r.upper)
    (hm₂ : PositiveU (marginF r true) r.left r.upper) : ScalarCertificates r where
  spectral := hs
  head := hh
  outward_tilt := ho
  weights_pos := hw
  cap_order := hB
  ell_pos := by
    intro u hu
    simpa only [ellF_value r (hh.left_pos.trans_le hu.1)] using he u hu.1 hu.2
  x_price_pos := by
    intro u hu
    simpa only [xPriceF_value r (hh.left_pos.trans_le hu.1)] using hx u hu.1 hu.2
  margin_left := by
    intro u hu
    simpa [marginF_value r (hh.left_pos.trans_le hu.1)] using hm₁ u hu.1 hu.2
  margin_right := by
    intro u hu
    simpa [marginF_value r (hh.left_pos.trans_le hu.1)] using hm₂ u hu.1 hu.2

end BoydClean.BelowCert

