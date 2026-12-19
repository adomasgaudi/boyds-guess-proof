import NineData
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Complex.ExponentialBounds

namespace BoydClean.Nine.CircleGrid

/-- All fixed-point endpoints are integer multiples of 2⁻⁴⁸. -/
def scale : ℤ := 281474976710656
noncomputable def point (a : ℤ) : ℝ := (a : ℝ) / (scale : ℝ)

theorem scale_pos : (0 : ℝ) < (scale : ℝ) := by norm_num [scale]
theorem point_mono {a b : ℤ} (h : a ≤ b) : point a ≤ point b := by
  exact div_le_div_of_nonneg_right (by exact_mod_cast h) scale_pos.le
theorem le_of_point_le {a b : ℤ} (h : point a ≤ point b) : a ≤ b := by
  have := (div_le_div_iff_of_pos_right scale_pos).mp h
  exact_mod_cast this
@[simp] theorem point_add (a b : ℤ) : point (a + b) = point a + point b := by
  simp [point, add_div]
@[simp] theorem point_neg (a : ℤ) : point (-a) = -point a := by
  simp [point, neg_div]
@[simp] theorem point_sub (a b : ℤ) : point (a - b) = point a - point b := by
  simp [point, sub_div]
@[simp] theorem point_int (a : ℤ) : point (a * scale) = a := by
  simp [point, Int.cast_mul, mul_div_cancel_right₀ _ scale_pos.ne']
@[simp] theorem point_zero : point 0 = 0 := by simp [point]

structure Box where
  lo : ℤ
  hi : ℤ
  deriving Repr

def Box.Holds (b : Box) (x : ℝ) : Prop := point b.lo ≤ x ∧ x ≤ point b.hi

def Box.at (x : ℤ) : Box := ⟨x, x⟩
def Box.ofInt (x : ℤ) : Box := Box.at (x * scale)
def Box.add (a b : Box) : Box := ⟨a.lo + b.lo, a.hi + b.hi⟩
def Box.neg (a : Box) : Box := ⟨-a.hi, -a.lo⟩
def Box.sub (a b : Box) : Box := a.add b.neg
def ceilDiv (a b : ℤ) : ℤ := -((-a) / b)

def Box.mul (a b : Box) : Box :=
  let p := a.lo * b.lo
  let q := a.lo * b.hi
  let r := a.hi * b.lo
  let s := a.hi * b.hi
  ⟨min (min p q) (min r s) / scale, ceilDiv (max (max p q) (max r s)) scale⟩

/-- Enclose the reciprocal of a positive fixed-point endpoint. -/
def invPoint (a : ℤ) : Box := ⟨scale ^ 2 / a, ceilDiv (scale ^ 2) a⟩

theorem floor_le (a b : ℤ) (hb : 0 < b) : ((a / b : ℤ) : ℝ) ≤ (a : ℝ) / b := by
  apply (le_div_iff₀ (by exact_mod_cast hb : (0 : ℝ) < b)).2
  exact_mod_cast Int.ediv_mul_le a hb.ne'

theorem le_ceilDiv (a b : ℤ) (hb : 0 < b) : (a : ℝ) / b ≤ (ceilDiv a b : ℤ) := by
  have hh := neg_le_neg (floor_le (-a) b hb)
  simpa [ceilDiv, neg_div] using hh

theorem at_holds (a : ℤ) : (Box.at a).Holds (point a) := ⟨le_rfl, le_rfl⟩
theorem int_holds (a : ℤ) : (Box.ofInt a).Holds a := by
  simpa [Box.ofInt] using at_holds (a * scale)

theorem add_holds {a b : Box} {x y : ℝ} (hx : a.Holds x) (hy : b.Holds y) :
    (a.add b).Holds (x + y) := by
  simpa [Box.add, Box.Holds] using And.intro (add_le_add hx.1 hy.1) (add_le_add hx.2 hy.2)

theorem neg_holds {a : Box} {x : ℝ} (hx : a.Holds x) : a.neg.Holds (-x) := by
  simpa [Box.neg, Box.Holds] using And.intro (neg_le_neg hx.2) (neg_le_neg hx.1)

theorem sub_holds {a b : Box} {x y : ℝ} (hx : a.Holds x) (hy : b.Holds y) :
    (a.sub b).Holds (x - y) := add_holds hx (neg_holds hy)

private theorem affine_bounds {a b x y : ℝ} (ha : a ≤ x) (hb : x ≤ b) :
    min (a * y) (b * y) ≤ x * y ∧ x * y ≤ max (a * y) (b * y) := by
  rcases le_total 0 y with h | h
  · exact ⟨(min_le_left ..).trans (mul_le_mul_of_nonneg_right ha h),
      (mul_le_mul_of_nonneg_right hb h).trans (le_max_right ..)⟩
  · exact ⟨(min_le_right ..).trans (mul_le_mul_of_nonpos_right hb h),
      (mul_le_mul_of_nonpos_right ha h).trans (le_max_left ..)⟩

theorem mul_holds {a b : Box} {x y : ℝ} (hx : a.Holds x) (hy : b.Holds y) :
    (a.mul b).Holds (x * y) := by
  let p := a.lo * b.lo
  let q := a.lo * b.hi
  let r := a.hi * b.lo
  let s := a.hi * b.hi
  let L := min (min p q) (min r s)
  let U := max (max p q) (max r s)
  let f (z : ℤ) := (z : ℝ) / (scale : ℝ) / (scale : ℝ)
  have fmono : Monotone f := fun _ _ h => div_le_div_of_nonneg_right
    (div_le_div_of_nonneg_right (by exact_mod_cast h) scale_pos.le) scale_pos.le
  have fm (u v : ℤ) : f (u * v) = point u * point v := by
    simp only [f, point, Int.cast_mul]
    ring
  have down (m : ℤ) : point (m / scale) ≤ f m :=
    div_le_div_of_nonneg_right (floor_le m scale (by decide)) scale_pos.le
  have up (m : ℤ) : f m ≤ point (ceilDiv m scale) :=
    div_le_div_of_nonneg_right (le_ceilDiv m scale (by decide)) scale_pos.le
  have hlp : f L ≤ point a.lo * point b.lo :=
    (fmono ((min_le_left ..).trans (min_le_left ..) : L ≤ p)).trans (fm ..).le
  have hlq : f L ≤ point a.lo * point b.hi :=
    (fmono ((min_le_left ..).trans (min_le_right ..) : L ≤ q)).trans (fm ..).le
  have hlr : f L ≤ point a.hi * point b.lo :=
    (fmono ((min_le_right ..).trans (min_le_left ..) : L ≤ r)).trans (fm ..).le
  have hls : f L ≤ point a.hi * point b.hi :=
    (fmono ((min_le_right ..).trans (min_le_right ..) : L ≤ s)).trans (fm ..).le
  have hup : point a.lo * point b.lo ≤ f U :=
    (fm ..).ge.trans (fmono ((le_max_left ..).trans (le_max_left ..) : p ≤ U))
  have huq : point a.lo * point b.hi ≤ f U :=
    (fm ..).ge.trans (fmono ((le_max_right ..).trans (le_max_left ..) : q ≤ U))
  have hur : point a.hi * point b.lo ≤ f U :=
    (fm ..).ge.trans (fmono ((le_max_left ..).trans (le_max_right ..) : r ≤ U))
  have hus : point a.hi * point b.hi ≤ f U :=
    (fm ..).ge.trans (fmono ((le_max_right ..).trans (le_max_right ..) : s ≤ U))
  have hL := affine_bounds hy.1 hy.2 (y := point a.lo)
  have hR := affine_bounds hy.1 hy.2 (y := point a.hi)
  have hX := affine_bounds hx.1 hx.2 (y := y)
  simp only [mul_comm _ (point a.lo), mul_comm _ (point a.hi)] at hL hR
  change point (L / scale) ≤ x * y ∧ x * y ≤ point (ceilDiv U scale)
  exact ⟨(down _).trans ((le_min ((le_min hlp hlq).trans hL.1)
    ((le_min hlr hls).trans hR.1)).trans hX.1),
    hX.2.trans ((max_le (hL.2.trans (max_le hup huq))
    (hR.2.trans (max_le hur hus))).trans (up _))⟩

theorem inv_holds {a : ℤ} (ha : 0 < a) : (invPoint a).Holds (point a)⁻¹ := by
  simp only [Box.Holds, invPoint, point]
  have hh : (a : ℝ) ≠ 0 := by exact_mod_cast ha.ne'
  have eq : ((scale ^ 2 : ℤ) : ℝ) / (a : ℝ) / (scale : ℝ) =
      ((a : ℝ) / (scale : ℝ))⁻¹ := by
    push_cast
    field_simp
  rw [← eq]
  exact ⟨div_le_div_of_nonneg_right (floor_le _ _ ha) scale_pos.le,
    div_le_div_of_nonneg_right (le_ceilDiv _ _ ha) scale_pos.le⟩

structure Ops (A : Type) where
  int : ℤ → A
  add : A → A → A
  neg : A → A
  mul : A → A → A

/-- Horner reduction modulo Z² - 2xZ + s. The result represents a + bZ. -/
def hornerStep {A : Type} (o : Ops A) (s xx : A) (p : A × A) (k : ℤ) : A × A :=
  (o.add (o.int k) (o.neg (o.mul s p.2)), o.add p.1 (o.mul xx p.2))

def horner {A : Type} (o : Ops A) (s xx : A) : List ℤ → A × A :=
  List.foldl (hornerStep o s xx) (o.int 0, o.int 0)

/-- If Q(Z) = a + bZ, its squared norm is a² + 2xab + sb². -/
def sqEval {A : Type} (o : Ops A) (s x : A) (ks : List ℤ) : A :=
  let xx := o.mul (o.int 2) x
  let (a, b) := horner o s xx ks
  o.add (o.add (o.mul a a) (o.mul xx (o.mul a b))) (o.mul s (o.mul b b))

theorem sqEval_rel {A B : Type} (o : Ops A) (p : Ops B) (rel : A → B → Prop)
    (hi : ∀ k, rel (o.int k) (p.int k))
    (ha : ∀ {a b u v}, rel a u → rel b v → rel (o.add a b) (p.add u v))
    (hn : ∀ {a u}, rel a u → rel (o.neg a) (p.neg u))
    (hm : ∀ {a b u v}, rel a u → rel b v → rel (o.mul a b) (p.mul u v))
    {s x t y} (hs : rel s t) (hx : rel x y) (ks : List ℤ) :
    rel (sqEval o s x ks) (sqEval p t y ks) := by
  let xx := o.mul (o.int 2) x
  let yy := p.mul (p.int 2) y
  have hh : rel xx yy := hm (hi _) hx
  have hfold (cs : List ℤ) (ab : A × A) (uv : B × B)
      (h₁ : rel ab.1 uv.1) (h₂ : rel ab.2 uv.2) :
      let a := cs.foldl (hornerStep o s xx) ab
      let b := cs.foldl (hornerStep p t yy) uv
      rel a.1 b.1 ∧ rel a.2 b.2 := by
    induction cs generalizing ab uv with
    | nil => exact ⟨h₁, h₂⟩
    | cons k ks ih =>
      exact ih _ _ (ha (hi k) (hn (hm hs h₂))) (ha h₁ (hm hh h₂))
  obtain ⟨hu, hv⟩ := hfold ks (o.int 0, o.int 0) (p.int 0, p.int 0) (hi 0) (hi 0)
  exact ha (ha (hm hu hu) (hm hh (hm hu hv))) (hm hs (hm hv hv))

noncomputable def realOps : Ops ℝ := ⟨Int.cast, (· + ·), Neg.neg, (· * ·)⟩

noncomputable def realPairOps : Ops (ℝ × ℝ) :=
  ⟨fun k => (k, k), fun a b => (a.1 + b.1, a.2 + b.2),
    fun a => (-a.1, -a.2), fun a b => (a.1 * b.1, a.2 * b.2)⟩

theorem pairSq (s x : ℝ × ℝ) (ks : List ℤ) :
    sqEval realPairOps s x ks =
      (sqEval realOps s.1 x.1 ks, sqEval realOps s.2 x.2 ks) := by
  apply Prod.ext
  · exact sqEval_rel realPairOps realOps (fun a b => a.1 = b)
      (by intros; rfl) (by intros; dsimp [realPairOps, realOps]; congr)
      (by intros; dsimp [realPairOps, realOps]; congr)
      (by intros; dsimp [realPairOps, realOps]; congr) rfl rfl ks
  · exact sqEval_rel realPairOps realOps (fun a b => a.2 = b)
      (by intros; rfl) (by intros; dsimp [realPairOps, realOps]; congr)
      (by intros; dsimp [realPairOps, realOps]; congr)
      (by intros; dsimp [realPairOps, realOps]; congr) rfl rfl ks

structure Jet where
  base : Box
  current : Box
  slope : Box

def jetOps : Ops Jet :=
  ⟨fun k => ⟨Box.ofInt k, Box.ofInt k, Box.ofInt 0⟩,
   fun a b => ⟨a.base.add b.base, a.current.add b.current, a.slope.add b.slope⟩,
   fun a => ⟨a.base.neg, a.current.neg, a.slope.neg⟩,
   fun a b => ⟨a.base.mul b.base, a.current.mul b.current,
     (a.slope.mul b.current).add (a.base.mul b.slope)⟩⟩

def Jet.Holds (d : ℝ) (q : Jet) (v : ℝ × ℝ) : Prop :=
  q.base.Holds v.1 ∧ q.current.Holds v.2 ∧
    ∃ a : ℝ, q.slope.Holds a ∧ v.2 = v.1 + a * d

theorem jetSq {d : ℝ} {S X : Jet} {s x : ℝ × ℝ} (hs : S.Holds d s) (hx : X.Holds d x)
    (ks : List ℤ) : (sqEval jetOps S X ks).Holds d
      (sqEval realOps s.1 x.1 ks, sqEval realOps s.2 x.2 ks) := by
  rw [← pairSq]
  refine sqEval_rel jetOps realPairOps (Jet.Holds d) ?_ ?_ ?_ ?_ hs hx ks
  · intro k
    exact ⟨int_holds _, int_holds _, 0, int_holds 0, by simp [realPairOps]⟩
  · rintro a b u v ⟨h₁, h₂, p, hp, he⟩ ⟨g₁, g₂, q, hq, ge⟩
    exact ⟨add_holds h₁ g₁, add_holds h₂ g₂, p + q, add_holds hp hq,
      by dsimp [realPairOps]; rw [he, ge]; ring⟩
  · rintro a u ⟨h₁, h₂, p, hp, he⟩
    exact ⟨neg_holds h₁, neg_holds h₂, -p, neg_holds hp,
      by dsimp [realPairOps]; rw [he]; ring⟩
  · rintro a b u v ⟨h₁, h₂, p, hp, he⟩ ⟨g₁, g₂, q, hq, ge⟩
    refine ⟨mul_holds h₁ g₁, mul_holds h₂ g₂, p * v.2 + u.1 * q,
      add_holds (mul_holds hp g₂) (mul_holds h₁ hq), ?_⟩
    dsimp [realPairOps]
    rw [he, ge]
    ring

private theorem z_quadratic (z : ℂ) :
    z * z = (2 * (z.re : ℂ)) * z - (‖z‖ ^ 2 : ℝ) := by
  rw [Complex.sq_norm]
  apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, Complex.normSq_apply] <;> ring

private theorem horner_eval (z : ℂ) (ks : List ℤ) (ab : ℝ × ℝ) :
    let p := ks.foldl (hornerStep realOps (‖z‖ ^ 2) (2 * z.re)) ab
    (p.1 : ℂ) + (p.2 : ℂ) * z =
      ks.foldl (fun (w : ℂ) (k : ℤ) => w * z + (k : ℂ)) ((ab.1 : ℂ) + (ab.2 : ℂ) * z) := by
  induction ks generalizing ab with
  | nil => rfl
  | cons k ks ih =>
    simp only [List.foldl_cons]
    rw [ih]
    congr 1
    dsimp [hornerStep, realOps]
    push_cast
    calc
      _ = (ab.1 : ℂ) * z + (ab.2 : ℂ) * ((2 * (z.re : ℂ)) * z - (‖z‖ : ℂ) ^ 2) +
          (k : ℂ) := by ring
      _ = _ := by rw [← Complex.ofReal_pow, ← z_quadratic]; ring

private theorem eval_fold (z : ℂ) (ks : List ℤ) (p : Polynomial ℤ) :
    NineTrace.evalAux (ks.foldl (fun q k => q * Polynomial.X + Polynomial.C k) p) z =
      ks.foldl (fun (w : ℂ) (k : ℤ) => w * z + (k : ℂ)) (NineTrace.evalAux p z) := by
  induction ks generalizing p with
  | nil => rfl
  | cons k ks ih =>
    simp only [List.foldl_cons, ih]
    congr 1
    simp [NineTrace.evalAux]

theorem sqEval_eq (j : ℕ) (z : ℂ) :
    sqEval realOps (‖z‖ ^ 2) z.re (auxiliaryCoeffs j) =
      ‖NineTrace.evalAux (auxiliary j) z‖ ^ 2 := by
  let p := horner realOps (‖z‖ ^ 2) (2 * z.re) (auxiliaryCoeffs j)
  have he : NineTrace.evalAux (auxiliary j) z = (p.1 : ℂ) + (p.2 : ℂ) * z := by
    rw [auxiliary, eval_fold]
    simpa [p, horner, realOps, NineTrace.evalAux] using (horner_eval z (auxiliaryCoeffs j) (0, 0)).symm
  rw [he, Complex.sq_norm ((p.1 : ℂ) + (p.2 : ℂ) * z), Complex.normSq_apply]
  simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, add_zero, zero_add]
  change p.1 * p.1 + (2 * z.re) * (p.1 * p.2) + ‖z‖ ^ 2 * (p.2 * p.2) = _
  rw [Complex.sq_norm, Complex.normSq_apply]
  ring

/-- Seven terms of the atanh series and the geometric bound on its tail. -/
def mantissaLog (m : ℚ) : ℚ :=
  let t := (m - 1) / (m + 1)
  2 * (t + t^3/3 + t^5/5 + t^7/7 + t^9/9 + t^11/11 + t^13/13 +
    t^15 / (1 - t^2))

private theorem mantissaLog_sound {m : ℚ} (hm : 1 ≤ m) :
    Real.log (m : ℝ) ≤ (mantissaLog m : ℝ) := by
  have h₁ : (1 : ℝ) ≤ m := by exact_mod_cast hm
  let t : ℝ := ((m : ℝ) - 1) / ((m : ℝ) + 1)
  have ht0 : 0 ≤ t := div_nonneg (by linarith) (by linarith)
  have ht1 : t < 1 := (div_lt_one (by linarith)).2 (by linarith)
  have he : (1 + t) / (1 - t) = (m : ℝ) := by
    dsimp [t]
    field_simp; ring
  have hh := Real.log_div_le_sum_range_add ht0 ht1 7
  rw [he] at hh
  norm_num [Finset.sum_range_succ] at hh
  unfold mantissaLog
  push_cast
  change Real.log (m : ℝ) ≤
    2 * (t + t^3/3 + t^5/5 + t^7/7 + t^9/9 + t^11/11 + t^13/13 +
      t^15 / (1 - t^2))
  linarith only [hh]

def ratLog (a : ℤ) : ℚ :=
  let e : ℤ := (a.toNat.log2 : ℤ) - 48
  let u : ℚ := (a : ℚ) / (scale : ℚ)
  let m := u / (2 : ℚ) ^ e
  if 1 ≤ m then
    mantissaLog m + e * (if 0 ≤ e then 6931471808/10000000000 else 6931471803/10000000000)
  else u - 1

def upLog (a : ℤ) : ℤ := ⌈ratLog a * (scale : ℚ)⌉

theorem upLog_sound {a : ℤ} (ha : 0 < a) : Real.log (point a) ≤ point (upLog a) := by
  suffices hh : Real.log (point a) ≤ (ratLog a : ℝ) by
    apply hh.trans
    apply (le_div_iff₀ scale_pos).2
    have hc := Int.le_ceil (ratLog a * (scale : ℚ))
    exact_mod_cast hc
  unfold ratLog
  dsimp only
  split_ifs with hm he
  all_goals
    push_cast
  · have hb := mantissaLog_sound hm
    push_cast at hb
    have hp : 0 < point a := div_pos (by exact_mod_cast ha) scale_pos
    rw [Real.log_div (show (a : ℝ) / (scale : ℝ) ≠ 0 from hp.ne') (by positivity), Real.log_zpow] at hb
    have he' : (0 : ℝ) ≤ ((a.toNat.log2 : ℤ) - 48 : ℤ) := by exact_mod_cast he
    have hc := mul_le_mul_of_nonneg_left Real.log_two_lt_d9.le he'
    rw [show (a : ℝ) / (scale : ℝ) = point a from rfl] at hb
    push_cast at hc
    push_cast at hb
    linarith only [hb, hc]
  · have hb := mantissaLog_sound hm
    push_cast at hb
    have hp : 0 < point a := div_pos (by exact_mod_cast ha) scale_pos
    rw [Real.log_div (show (a : ℝ) / (scale : ℝ) ≠ 0 from hp.ne') (by positivity), Real.log_zpow] at hb
    have he' : (((a.toNat.log2 : ℤ) - 48 : ℤ) : ℝ) ≤ 0 := by exact_mod_cast (le_of_not_ge he)
    have hc := mul_le_mul_of_nonpos_left Real.log_two_gt_d9.le he'
    rw [show (a : ℝ) / (scale : ℝ) = point a from rfl] at hb
    push_cast at hc
    push_cast at hb
    linarith only [hb, hc]
  · exact Real.log_le_sub_one_of_pos (div_pos (by exact_mod_cast ha) scale_pos)


structure Aff where
  top : ℤ
  slope : Box

def Aff.Holds (d : ℝ) (a : Aff) (x : ℝ) : Prop :=
  ∃ k : ℝ, a.slope.Holds k ∧ x ≤ point a.top + k * d

def Aff.zero : Aff := ⟨0, Box.at 0⟩
def Aff.add (a b : Aff) : Aff := ⟨a.top + b.top, a.slope.add b.slope⟩
def Aff.weight (k : ℕ) (a : Aff) : Aff := ⟨(k : ℤ) * a.top, (Box.ofInt k).mul a.slope⟩
def Aff.finish (d : Box) (a : Aff) : ℤ := a.top + (a.slope.mul d).hi

theorem aff_zero (d : ℝ) : Aff.zero.Holds d 0 := by
  refine ⟨0, ?_, by simp [Aff.zero]⟩
  simpa [Aff.zero] using at_holds 0

theorem aff_add {a b : Aff} {d x y : ℝ} (ha : a.Holds d x) (hb : b.Holds d y) :
    (a.add b).Holds d (x + y) := by
  obtain ⟨u, hu, h₁⟩ := ha
  obtain ⟨v, hv, h₂⟩ := hb
  refine ⟨u + v, add_holds hu hv, ?_⟩
  simp only [Aff.add, point_add, add_mul]
  linarith

theorem aff_weight (k : ℕ) {a : Aff} {d x : ℝ} (ha : a.Holds d x) :
    (a.weight k).Holds d ((k : ℝ) * x) := by
  obtain ⟨u, hu, h₁⟩ := ha
  refine ⟨(k : ℝ) * u, mul_holds (int_holds (k : ℤ)) hu, ?_⟩
  simp only [Aff.weight, point, Int.cast_mul, Int.cast_natCast] at *
  convert mul_le_mul_of_nonneg_left h₁ (Nat.cast_nonneg k) using 1
  ring

theorem aff_finish {a : Aff} {D : Box} {d x : ℝ} (hd : D.Holds d) (ha : a.Holds d x) :
    x ≤ point (a.finish D) := by
  obtain ⟨k, hk, h⟩ := ha
  simpa [Aff.finish] using h.trans (add_le_add_right (mul_holds hk hd).2 (point a.top))

def logAff (centered : Bool) (q : Jet) : Aff :=
  let a := max 1 (if centered then q.base.hi else q.current.hi)
  ⟨upLog a, if centered then q.slope.mul (invPoint a) else Box.at 0⟩

private theorem logAff_sound {q : Jet} {d : ℝ} {v : ℝ × ℝ} (h : q.Holds d v)
    (hv : 0 < v.2) (centered : Bool) : (logAff centered q).Holds d (Real.log v.2) := by
  cases centered
  · let a := max 1 q.current.hi
    have ha : 0 < a := lt_of_lt_of_le Int.zero_lt_one (le_max_left ..)
    have hab : v.2 ≤ point a := h.2.1.2.trans (point_mono (le_max_right ..))
    refine ⟨0, ?_, ?_⟩
    · simpa [logAff] using at_holds 0
    · simpa [logAff, a] using (Real.log_le_log hv hab).trans (upLog_sound ha)
  · let a := max 1 q.base.hi
    have ha : 0 < a := lt_of_lt_of_le Int.zero_lt_one (le_max_left ..)
    have hp : 0 < point a := div_pos (by exact_mod_cast ha) scale_pos
    have hab : v.1 ≤ point a := h.1.2.trans (point_mono (le_max_right ..))
    obtain ⟨p, hp', he⟩ := h.2.2
    refine ⟨p * (point a)⁻¹, mul_holds hp' (inv_holds ha), ?_⟩
    have ht := Real.log_le_sub_one_of_pos (div_pos hv hp)
    rw [Real.log_div hv.ne' hp.ne'] at ht
    have hdiff : v.2 / point a - 1 ≤ (p * (point a)⁻¹) * d := by
      rw [he, add_div, div_eq_mul_inv (p * d)]
      have := (div_le_one hp).2 hab
      linarith only [show p * d * (point a)⁻¹ = p * (point a)⁻¹ * d by ring, this]
    change Real.log v.2 ≤ point (upLog a) + _
    linarith only [ht, hdiff, upLog_sound ha]

/-- Logarithmic affine enclosure for a squared norm with interval data. -/
theorem log_aff_bound {q : Jet} {d : ℝ} {v : ℝ × ℝ} (h : q.Holds d v)
    (hv : 0 < v.2) (centered : Bool) : (logAff centered q).Holds d (Real.log v.2) :=
  logAff_sound h hv centered

open BoydNine (ScalarRow)

def midpoint (X : Box) : ℤ := (X.lo + X.hi) / 2

def estimate (S X : Box) (centered : Bool) (weights : List (ℕ × ℕ)) : Aff :=
  let C := Box.at (midpoint X)
  let Jx : Jet := ⟨C, X, Box.ofInt 1⟩
  let Js : Jet := ⟨S, S, Box.ofInt 0⟩
  weights.foldr (fun (j, w) a =>
    ((logAff centered (sqEval jetOps Js Jx (auxiliaryCoeffs j))).weight w).add a) Aff.zero

noncomputable def logTerms (weights : List (ℕ × ℕ)) (z : ℂ) : ℝ :=
  (weights.map (fun (j, w) => (w : ℝ) * Real.log (‖NineTrace.evalAux (auxiliary j) z‖ ^ 2))).sum

theorem estimate_sound (S X : Box) (centered : Bool) (weights : List (ℕ × ℕ))
    (z : ℂ) (hs : S.Holds (‖z‖ ^ 2)) (hx : X.Holds z.re)
    (hz : ∀ p ∈ weights, NineTrace.evalAux (auxiliary p.1) z ≠ 0) :
    (estimate S X centered weights).Holds (z.re - point (midpoint X)) (logTerms weights z) := by
  induction weights with
  | nil => exact aff_zero _
  | cons p ps ih =>
    have hX : (⟨Box.at (midpoint X), X, Box.ofInt 1⟩ : Jet).Holds
        (z.re - point (midpoint X)) (point (midpoint X), z.re) :=
      ⟨at_holds _, hx, 1, int_holds 1, by simp⟩
    have hS : (⟨S, S, Box.ofInt 0⟩ : Jet).Holds
        (z.re - point (midpoint X)) (‖z‖ ^ 2, ‖z‖ ^ 2) :=
      ⟨hs, hs, 0, int_holds 0, by simp⟩
    have hq := jetSq hS hX (auxiliaryCoeffs p.1)
    rw [sqEval_eq] at hq
    have hp := norm_pos_iff.mpr (hz p (by simp))
    exact aff_add (aff_weight p.2 (logAff_sound hq (by exact pow_pos hp 2) centered))
      (ih (fun q hq => hz q (List.mem_cons_of_mem _ hq)))

def cellBound (r : ScalarRow) (S X : Box) (centered : Bool) : ℤ :=
  let a : Aff := ⟨midpoint X, Box.ofInt 1⟩
  ((a.weight 2000000).add (estimate S X centered (rowWeights r))).finish
    (X.sub (Box.at (midpoint X)))

def CellCap (r : ScalarRow) (S X : Box) (b : ℤ) : Prop :=
  ∀ z : ℂ, S.Holds (‖z‖ ^ 2) → X.Holds z.re →
    (∀ p ∈ rowWeights r, NineTrace.evalAux (auxiliary p.1) z ≠ 0) →
    (2000000 : ℝ) * z.re + logTerms (rowWeights r) z ≤ point b

theorem certify (r : ScalarRow) (S X : Box) (b : ℤ) (centered : Bool)
    (h : cellBound r S X centered ≤ b) : CellCap r S X b := by
  intro z hs hx hz
  have h₁ : (⟨midpoint X, Box.ofInt 1⟩ : Aff).Holds
      (z.re - point (midpoint X)) z.re := ⟨1, int_holds 1, by simp⟩
  have h₂ := estimate_sound S X centered (rowWeights r) z hs hx hz
  have hd := sub_holds hx (at_holds (midpoint X))
  have hh := aff_finish hd (aff_add (aff_weight 2000000 h₁) h₂)
  exact hh.trans (point_mono h)

theorem splitCell {r : ScalarRow} {S : Box} {b l m u : ℤ}
    (h₁ : CellCap r S ⟨l,m⟩ b) (h₂ : CellCap r S ⟨m,u⟩ b) :
    CellCap r S ⟨l,u⟩ b := by
  intro z hs hx hz
  rcases le_total z.re (point m) with h | h
  · exact h₁ z hs ⟨hx.1, h⟩ hz
  · exact h₂ z hs ⟨h, hx.2⟩ hz

theorem row_mem_active {r : ScalarRow} {p : ℕ × ℕ} (h : p ∈ rowWeights r) : p.1 ∈ active r :=
  List.mem_toFinset.mpr (List.mem_map_of_mem h)

theorem logTerms_eq (r : ScalarRow) (z : ℂ)
    (hd : ((rowWeights r).map Prod.fst).Nodup)
    (hw : ∀ p ∈ rowWeights r, p.2 = weight r p.1) :
    logTerms (rowWeights r) z =
      2 * ∑ j ∈ active r, (weight r j : ℝ) * Real.log ‖NineTrace.evalAux (auxiliary j) z‖ := by
  let f (j : ℕ) : ℝ := (weight r j : ℝ) * Real.log (‖NineTrace.evalAux (auxiliary j) z‖ ^ 2)
  calc
    _ = ((rowWeights r).map (fun p => f p.1)).sum := by
      unfold logTerms
      congr 1
      apply List.map_congr_left
      intro p hp
      dsimp [f]
      rw [hw p hp]
    _ = ∑ j ∈ active r, f j := by
      change ((rowWeights r).map (f ∘ Prod.fst)).sum = _
      rw [← List.map_map]
      exact (List.sum_toFinset f hd).symm
    _ = _ := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      simp [f, Real.log_pow]
      ring

theorem rowCap {r : ScalarRow} {S : Box} {b u : ℤ} {R B : ℝ}
    (h : CellCap r S ⟨-u,u⟩ b) (hs : S.Holds (R ^ 2))
    (hr : R ≤ point u) (hb : point b ≤ 2000000 * B)
    (hd : ((rowWeights r).map Prod.fst).Nodup)
    (hw : ∀ p ∈ rowWeights r, p.2 = weight r p.1) :
    LogCircleCap r R B := by
  intro z hz hne
  have hab := (abs_le.mp ((Complex.abs_re_le_norm z).trans (hz ▸ hr)))
  have xx : (⟨-u,u⟩ : Box).Holds z.re := ⟨by simpa only [point_neg] using hab.1, hab.2⟩
  have hh := h z (by simpa only [hz] using hs) xx (fun p hp => hne p.1 (row_mem_active hp))
  rw [logTerms_eq r z hd hw] at hh
  linarith only [hh, hb]


end BoydClean.Nine.CircleGrid
