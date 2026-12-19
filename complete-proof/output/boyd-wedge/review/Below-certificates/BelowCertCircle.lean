import BelowCertArithmetic

namespace BoydClean.BelowCert

open Nine.CircleGrid

def jadd := jetOps.add
def jneg := jetOps.neg
def jmul := jetOps.mul
def jint := jetOps.int
def jsub (x y : Jet) := jadd x (jneg y)

theorem jconst {b : Box} {x d : ℝ} (h : b.Holds x) :
    (⟨b,b,Box.ofInt 0⟩ : Jet).Holds d (x,x) :=
  ⟨h,h,0,int_holds 0,by simp⟩

theorem jint_sound (k : ℤ) (d : ℝ) : (jint k).Holds d ((k : ℝ), (k : ℝ)) :=
  jconst (int_holds k)

theorem jadd_sound {a b : Jet} {x y u v d : ℝ}
    (ha : a.Holds d (x,y)) (hb : b.Holds d (u,v)) :
    (jadd a b).Holds d (x+u,y+v) := by
  obtain ⟨hx,hy,p,hp,he⟩ := ha
  obtain ⟨hu,hv,q,hq,hf⟩ := hb
  refine ⟨add_holds hx hu, add_holds hy hv, p+q, add_holds hp hq, ?_⟩
  simp only [Prod.fst, Prod.snd] at he hf ⊢
  rw [he,hf]
  ring

theorem jneg_sound {a : Jet} {x y d : ℝ} (ha : a.Holds d (x,y)) :
    (jneg a).Holds d (-x,-y) := by
  obtain ⟨hx,hy,p,hp,he⟩ := ha
  refine ⟨neg_holds hx, neg_holds hy, -p, neg_holds hp, ?_⟩
  simp only [Prod.fst, Prod.snd] at he ⊢
  rw [he]
  ring

theorem jmul_sound {a b : Jet} {x y u v d : ℝ}
    (ha : a.Holds d (x,y)) (hb : b.Holds d (u,v)) :
    (jmul a b).Holds d (x*u,y*v) := by
  obtain ⟨hx,hy,p,hp,he⟩ := ha
  obtain ⟨hu,hv,q,hq,hf⟩ := hb
  refine ⟨mul_holds hx hu, mul_holds hy hv, p*v+x*q,
    add_holds (mul_holds hp hv) (mul_holds hx hq), ?_⟩
  simp only [Prod.fst, Prod.snd] at he hf ⊢
  rw [he,hf]
  ring

theorem jsub_sound {a b : Jet} {x y u v d : ℝ}
    (ha : a.Holds d (x,y)) (hb : b.Holds d (u,v)) :
    (jsub a b).Holds d (x-u,y-v) := by
  simpa only [jsub, sub_eq_add_neg] using jadd_sound ha (jneg_sound hb)

def jinv (a : Jet) : Jet :=
  ⟨Box.inv a.base, Box.inv a.current, ((a.slope.neg.mul (Box.inv a.base)).mul (Box.inv a.current))⟩

theorem jinv_sound {a : Jet} {x y d : ℝ} (ha : a.Holds d (x,y))
    (h₁ : 0 < a.base.lo) (h₂ : 0 < a.current.lo) :
    (jinv a).Holds d (x⁻¹,y⁻¹) := by
  obtain ⟨hx,hy,p,hp,he⟩ := ha
  have hx' := ((point_pos h₁).trans_le hx.1).ne'
  have hy' := ((point_pos h₂).trans_le hy.1).ne'
  have hix := box_inv hx h₁
  have hiy := box_inv hy h₂
  refine ⟨hix, hiy, (-p * x⁻¹) * y⁻¹,
    mul_holds (mul_holds (neg_holds hp) hix) hiy, ?_⟩
  simp only [Prod.fst, Prod.snd] at he ⊢
  field_simp [hx', hy']
  linarith only [he]

def jscale (a : Jet) (k : ℤ) : Jet :=
  let b := Box.ofInt k
  ⟨a.base.mul b, a.current.mul b, a.slope.mul b⟩

theorem jscale_sound {a : Jet} {x y d : ℝ} (ha : a.Holds d (x,y)) (k : ℤ) :
    (jscale a k).Holds d (x*k,y*k) := by
  obtain ⟨hx,hy,p,hp,he⟩ := ha
  refine ⟨mul_holds hx (int_holds k), mul_holds hy (int_holds k), p*k,
    mul_holds hp (int_holds k), ?_⟩
  simp only [Prod.fst, Prod.snd] at he ⊢
  rw [he]
  ring

abbrev CJet := Jet × Jet

def CHolds (a : CJet) (d : ℝ) (x y : ℂ) : Prop :=
  a.1.Holds d (x.re,y.re) ∧ a.2.Holds d (x.im,y.im)

def cadd (a b : CJet) : CJet := (jadd a.1 b.1,jadd a.2 b.2)
def cscale (a : CJet) (k : ℤ) : CJet := (jscale a.1 k,jscale a.2 k)
def cmul (a b : CJet) : CJet :=
  (jsub (jmul a.1 b.1) (jmul a.2 b.2),jadd (jmul a.1 b.2) (jmul a.2 b.1))
def csquare (a : CJet) : CJet :=
  (jsub (jmul a.1 a.1) (jmul a.2 a.2),jscale (jmul a.1 a.2) 2)
def czero : CJet := (jint 0,jint 0)
def cone : CJet := (jint 1,jint 0)

theorem czero_sound (d : ℝ) : CHolds czero d 0 0 := by
  exact ⟨by simpa [czero] using jint_sound 0 d,by simpa [czero] using jint_sound 0 d⟩

theorem cone_sound (d : ℝ) : CHolds cone d 1 1 := by
  exact ⟨by simpa [cone] using jint_sound 1 d,by simpa [cone] using jint_sound 0 d⟩

theorem cadd_sound {a b : CJet} {x y u v : ℂ} {d : ℝ}
    (ha : CHolds a d x y) (hb : CHolds b d u v) : CHolds (cadd a b) d (x+u) (y+v) :=
  ⟨jadd_sound ha.1 hb.1,jadd_sound ha.2 hb.2⟩

theorem cscale_sound {a : CJet} {x y : ℂ} {d : ℝ}
    (ha : CHolds a d x y) (k : ℤ) : CHolds (cscale a k) d (x*k) (y*k) := by
  refine ⟨?_, ?_⟩
  · simpa [cscale, Complex.mul_re] using jscale_sound ha.1 k
  · simpa [cscale, Complex.mul_im] using jscale_sound ha.2 k

theorem cmul_sound {a b : CJet} {x y u v : ℂ} {d : ℝ}
    (ha : CHolds a d x y) (hb : CHolds b d u v) : CHolds (cmul a b) d (x*u) (y*v) :=
  ⟨jsub_sound (jmul_sound ha.1 hb.1) (jmul_sound ha.2 hb.2),
    jadd_sound (jmul_sound ha.1 hb.2) (jmul_sound ha.2 hb.1)⟩

theorem csquare_sound {a : CJet} {x y : ℂ} {d : ℝ}
    (ha : CHolds a d x y) : CHolds (csquare a) d (x^2) (y^2) := by
  have h (z : ℂ) : (z^2).im = z.re * z.im * (2 : ℝ) := by
    simp only [pow_two, Complex.mul_im]
    ring
  exact ⟨by simpa only [csquare, pow_two, Complex.mul_re] using
      jsub_sound (jmul_sound ha.1 ha.1) (jmul_sound ha.2 ha.2),
    by simpa only [csquare, h, Int.cast_ofNat] using jscale_sound (jmul_sound ha.1 ha.2) 2⟩

def cpower (z : CJet) : ℕ → ℕ → CJet
  | 0, _ => cone
  | f+1, n =>
    if n = 0 then cone
    else if n = 1 then z
    else
      let even := csquare (cpower z f (n / 2))
      if n % 2 = 0 then even else cmul even z

theorem cpower_sound {a : CJet} {x y : ℂ} {d : ℝ} (ha : CHolds a d x y)
    (fuel n : ℕ) (hn : n < 2 ^ fuel) : CHolds (cpower a fuel n) d (x^n) (y^n) := by
  induction fuel generalizing n with
  | zero =>
    have : n = 0 := by simpa using hn
    subst n
    simpa [cpower] using cone_sound d
  | succ f ih =>
    by_cases h0 : n = 0
    · subst n
      simp [cpower, cone_sound]
    by_cases h1 : n = 1
    · subst n
      simpa [cpower] using ha
    have hhalf : n / 2 < 2 ^ f := by
      rw [pow_succ] at hn
      omega
    have hpow (z : ℂ) : (z ^ (n / 2)) ^ 2 = z ^ ((n / 2) * 2) := (pow_mul ..).symm
    have hs := csquare_sound (ih _ hhalf)
    rw [hpow,hpow] at hs
    by_cases hm : n % 2 = 0
    · have he : n / 2 * 2 = n := by omega
      simpa only [cpower,h0,h1,hm,if_true,if_false,he] using hs
    · have he : n / 2 * 2 + 1 = n := by omega
      have hh := cmul_sound hs ha
      rw [← pow_succ,← pow_succ,he] at hh
      simpa only [cpower,h0,h1,hm,if_false] using hh

def powers (z : CJet) : Array CJet := (List.range 64 |>.map (cpower z 6)).toArray

theorem powers_sound {a : CJet} {x y : ℂ} {d : ℝ} (ha : CHolds a d x y)
    {n : ℕ} (hn : n < 64) : CHolds ((powers a)[n]?.getD czero) d (x^n) (y^n) := by
  simpa [powers, List.getElem?_map, List.getElem?_range hn] using cpower_sound ha 6 n (by simpa using hn)

def linear (pw : Array CJet) (n : ℕ) : List ℤ → CJet
  | [] => czero
  | k :: ks => if k = 0 then linear pw (n+1) ks
    else cadd (cscale ((pw[n]?).getD czero) k) (linear pw (n+1) ks)

theorem linear_sound {a : CJet} {x y : ℂ} {d : ℝ} (ha : CHolds a d x y)
    (n : ℕ) (ks : List ℤ) (hn : n + ks.length ≤ 64) :
    CHolds (linear (powers a) n ks) d
      (x^n * Polynomial.aeval x (Nine.Schur.poly ks))
      (y^n * Polynomial.aeval y (Nine.Schur.poly ks)) := by
  induction ks generalizing n with
  | nil => simpa [linear, Nine.Schur.poly] using czero_sound d
  | cons k ks ih =>
    have hb := ih (n+1) (by simp only [List.length_cons] at hn; omega)
    have hq (z : ℂ) : z^n * Polynomial.aeval z (Nine.Schur.poly (k::ks)) =
        z^n * k + z^(n+1) * Polynomial.aeval z (Nine.Schur.poly ks) := by
      simp only [Nine.Schur.poly, map_add, map_mul, Polynomial.aeval_X,
        Polynomial.aeval_C, eq_intCast, map_intCast, pow_succ]
      ring
    rw [hq,hq]
    by_cases hk : k = 0
    · simpa [linear,hk] using hb
    · have hp := powers_sound ha (n := n) (by simp only [List.length_cons] at hn; omega)
      simpa only [linear,hk,if_false] using cadd_sound (cscale_sound hp k) hb

def jsqNorm (a : CJet) : Jet := jadd (jmul a.1 a.1) (jmul a.2 a.2)

theorem jsqNorm_sound {a : CJet} {x y : ℂ} {d : ℝ} (ha : CHolds a d x y) :
    (jsqNorm a).Holds d (‖x‖^2, ‖y‖^2) := by
  simpa only [jsqNorm, Complex.sq_norm, Complex.normSq_apply] using
    jadd_sound (jmul_sound ha.1 ha.1) (jmul_sound ha.2 ha.2)

/-- A rational angular chart for each half of a circle. -/
noncomputable def chart (sign : ℤ) (r t : ℝ) : ℂ :=
  ⟨(1-t*t)*(r*(1+t*t)⁻¹)*sign, (t*(r*(1+t*t)⁻¹))*2⟩

def jchart (sign : ℤ) (R X : Box) : CJet :=
  let t : Jet := ⟨Box.at (midpoint X),X,Box.ofInt 1⟩
  let t2 := jmul t t
  let common := jmul ⟨R,R,Box.ofInt 0⟩ (jinv (jadd (jint 1) t2))
  (jscale (jmul (jsub (jint 1) t2) common) sign, jscale (jmul t common) 2)

theorem jchart_sound (sign : ℤ) {R X : Box} {r t : ℝ} (hr : R.Holds r)
    (ht : X.Holds t) (hx : 0 ≤ X.lo) :
    CHolds (jchart sign R X) (t - point (midpoint X))
      (chart sign r (point (midpoint X))) (chart sign r t) := by
  let d := t - point (midpoint X)
  let m := midpoint X
  have ht' : (⟨Box.at m,X,Box.ofInt 1⟩ : Jet).Holds d (point m,t) :=
    ⟨at_holds _,ht,1,int_holds 1,by simp [d,m]⟩
  have ht2 := jmul_sound ht' ht'
  have ha := jadd_sound (jint_sound 1 d) ht2
  have hu : 0 ≤ X.hi := hx.trans (le_of_point_le (ht.1.trans ht.2))
  have hm : 0 ≤ m := Int.ediv_nonneg (add_nonneg hx hu) (by decide)
  have hbase : 0 < (jadd (jint 1) (jmul ⟨Box.at m,X,Box.ofInt 1⟩
      ⟨Box.at m,X,Box.ofInt 1⟩)).base.lo := by
    simp [jadd,jmul,jint,jetOps,Box.add,Box.mul,Box.at,Box.ofInt,scale]
    positivity
  have hcur : 0 < (jadd (jint 1) (jmul ⟨Box.at m,X,Box.ofInt 1⟩
      ⟨Box.at m,X,Box.ofInt 1⟩)).current.lo := by
    simp [jadd,jmul,jint,jetOps,Box.add,Box.mul,Box.at,Box.ofInt,scale]
    positivity
  have hcommon := jmul_sound (jconst (d := d) hr) (jinv_sound ha hbase hcur)
  exact ⟨jscale_sound (jmul_sound (jsub_sound (jint_sound 1 d) ht2) hcommon) sign,
    by simpa only [jchart, chart, m, d, Int.cast_one, Int.cast_ofNat] using
      jscale_sound (jmul_sound ht' hcommon) 2⟩

abbrev Weights := List (List ℤ × ℕ)

noncomputable def polyValue (ks : List ℤ) (z : ℂ) : ℂ :=
  Polynomial.aeval z (Nine.Schur.poly ks)

noncomputable def weightedLogs (ws : Weights) (z : ℂ) : ℝ :=
  (ws.map fun (p,w) => (w : ℝ) * Real.log (‖polyValue p z‖ ^ 2)).sum

noncomputable def potential (gs : List ℤ) (ws : Weights) (z : ℂ) : ℝ :=
  (polyValue gs z).re + weightedLogs ws z

def logEst (pw : Array CJet) (centered : Bool) (ws : Weights) : Aff :=
  ws.foldr (fun (p,w) a =>
    if w = 0 then a
    else ((logAff centered (jsqNorm (linear pw 0 p))).weight w).add a) Aff.zero

theorem logEst_sound {a : CJet} {x y : ℂ} {d : ℝ} (ha : CHolds a d x y)
    (centered : Bool) (ws : Weights)
    (hlen : ∀ p ∈ ws, p.1.length ≤ 64)
    (hne : ∀ p ∈ ws, polyValue p.1 y ≠ 0) :
    (logEst (powers a) centered ws).Holds d (weightedLogs ws y) := by
  induction ws with
  | nil => exact aff_zero _
  | cons p ps ih =>
    have ht := ih (fun q hq => hlen q (List.mem_cons_of_mem _ hq))
      (fun q hq => hne q (List.mem_cons_of_mem _ hq))
    cases p with
    | mk p w =>
      by_cases hw : w = 0
      · simp [hw, logEst, weightedLogs] at ht ⊢
        exact ht
      · have hp : CHolds (linear (powers a) 0 p) d (polyValue p x) (polyValue p y) := by
          simpa [polyValue] using linear_sound ha 0 p (by simpa using hlen (p,w) (by simp))
        have hpos : 0 < ‖polyValue p y‖ ^ 2 :=
          pow_pos (norm_pos_iff.mpr (hne (p,w) (by simp))) _
        simpa [logEst,weightedLogs,hw] using
          aff_add (aff_weight w (log_aff_bound (jsqNorm_sound hp) hpos centered)) ht

def harmonicEst (pw : Array CJet) (gs : List ℤ) : Aff :=
  let j := (linear pw 0 gs).1
  ⟨j.base.hi,j.slope⟩

theorem harmonicEst_sound {a : CJet} {x y : ℂ} {d : ℝ} (ha : CHolds a d x y)
    (gs : List ℤ) (hlen : gs.length ≤ 64) :
    (harmonicEst (powers a) gs).Holds d (polyValue gs y).re := by
  have hp : CHolds (linear (powers a) 0 gs) d (polyValue gs x) (polyValue gs y) := by
    simpa [polyValue] using linear_sound ha 0 gs (by simpa)
  obtain ⟨hx,_,w,hw,he⟩ := hp.1
  exact ⟨w,hw,he.le.trans (add_le_add hx.2 le_rfl)⟩

def cellBound (sign : ℤ) (R X : Box) (gs : List ℤ) (ws : Weights) (centered : Bool) : ℤ :=
  let pw := powers (jchart sign R X)
  ((harmonicEst pw gs).add (logEst pw centered ws)).finish (X.sub (Box.at (midpoint X)))

def Cell (sign : ℤ) (R X : Box) (gs : List ℤ) (ws : Weights) (b : ℤ) : Prop :=
  ∀ r t : ℝ, R.Holds r → X.Holds t → (∀ p ∈ ws, polyValue p.1 (chart sign r t) ≠ 0) →
    potential gs ws (chart sign r t) ≤ point b

theorem cell_certificate {sign : ℤ} {R X : Box} {gs : List ℤ} {ws : Weights}
    {b : ℤ} (hg : gs.length ≤ 64) (hw : ∀ p ∈ ws, p.1.length ≤ 64)
    (hx : 0 ≤ X.lo) (centered : Bool) (h : cellBound sign R X gs ws centered ≤ b) :
    Cell sign R X gs ws b := by
  intro r t hr ht hz
  have hj := jchart_sound sign hr ht hx
  exact (aff_finish (sub_holds ht (at_holds (midpoint X)))
    (aff_add (harmonicEst_sound hj gs hg) (logEst_sound hj centered ws hw hz))).trans
      (point_mono h)

theorem cell_split {sign : ℤ} {R : Box} {gs : List ℤ} {ws : Weights} {b l m u : ℤ}
    (left : Cell sign R ⟨l,m⟩ gs ws b) (right : Cell sign R ⟨m,u⟩ gs ws b) :
    Cell sign R ⟨l,u⟩ gs ws b := by
  intro r t hr ht hz
  rcases le_total t (point m) with h | h
  · exact left r t hr ⟨ht.1,h⟩ hz
  · exact right r t hr ⟨h,ht.2⟩ hz

end BoydClean.BelowCert

namespace BoydClean.BelowCert

open Nine.CircleGrid

theorem polyValue_conj (p : List ℤ) (z : ℂ) :
    polyValue p ((starRingEnd ℂ) z) = (starRingEnd ℂ) (polyValue p z) := by
  induction p with
  | nil => simp [polyValue, Nine.Schur.poly]
  | cons k p ih =>
    unfold polyValue at ih ⊢
    simp [Nine.Schur.poly, ih]

theorem potential_conj (gs : List ℤ) (ws : Weights) (z : ℂ) :
    potential gs ws ((starRingEnd ℂ) z) = potential gs ws z := by
  simp [potential, weightedLogs, polyValue_conj]

theorem exists_chart_of_im_nonneg {z : ℂ} {r : ℝ} (hr : 0 < r)
    (hz : ‖z‖ = r) (hi : 0 ≤ z.im) :
    ∃ (s : ℤ) (t : ℝ), (s = -1 ∨ s = 1) ∧ (0 ≤ t ∧ t ≤ 1) ∧ chart s r t = z := by
  let a := |z.re|
  have ha : 0 ≤ a := abs_nonneg _
  have hn : a^2 + z.im^2 = r^2 := by
    have hh := Complex.sq_norm z
    rw [hz, Complex.normSq_apply] at hh
    simpa [a, sq_abs, pow_two] using hh.symm
  have hr' : 0 < r + a := by linarith
  let t := z.im / (r+a)
  have ht0 : 0 ≤ t := div_nonneg hi hr'.le
  have him_le : z.im ≤ r := by
    rw [← hz]
    exact (le_abs_self z.im).trans (Complex.abs_im_le_norm z)
  have ht1 : t ≤ 1 := (div_le_one hr').2 (by linarith)
  have hd : (1 + t*t)*(r+a) = 2*r := by
    dsimp [t]
    field_simp [hr'.ne']
    first | nlinarith only [hn] | linear_combination (r+a)*hn
  have hr₀ : 0 < 1+t*t := by nlinarith only [sq_nonneg t]
  have hcommon : r * (1+t*t)⁻¹ = (r+a)/2 := by
    rw [← div_eq_mul_inv]
    apply (div_eq_iff hr₀.ne').2
    linarith only [hd]
  have him : (chart 1 r t).im = z.im := by
    change t * (r * (1+t*t)⁻¹) * 2 = z.im
    rw [hcommon]
    dsimp [t]
    field_simp [hr'.ne']
  have hre : (chart 1 r t).re = a := by
    change (1-t*t)*(r*(1+t*t)⁻¹)*((1:ℤ):ℝ) = a
    simp only [Int.cast_one, mul_one, hcommon]
    linarith only [hd]
  rcases le_total 0 z.re with hp | hm
  · refine ⟨1,t,Or.inr rfl,⟨ht0,ht1⟩,Complex.ext ?_ him⟩
    simpa [a,abs_of_nonneg hp] using hre
  · refine ⟨-1,t,Or.inl rfl,⟨ht0,ht1⟩,Complex.ext ?_ him⟩
    change (1-t*t)*(r*(1+t*t)⁻¹)*((-1:ℤ):ℝ) = z.re
    simp only [Int.cast_neg,Int.cast_one,mul_neg,mul_one]
    change (1-t*t)*(r*(1+t*t)⁻¹)*((1:ℤ):ℝ) = _ at hre
    simp only [Int.cast_one,mul_one,a,abs_of_nonpos hm] at hre
    linarith only [hre]

theorem circle_from_cells {R : Box} {gs : List ℤ} {ws : Weights} {b : ℤ} {r : ℝ}
    (hr : R.Holds r) (hpos : 0 < r)
    (hn : Cell (-1) R ⟨0,scale⟩ gs ws b) (hp : Cell 1 R ⟨0,scale⟩ gs ws b) :
    ∀ z : ℂ, ‖z‖ = r → (∀ p ∈ ws, polyValue p.1 z ≠ 0) →
      potential gs ws z ≤ point b := by
  have upper : ∀ z : ℂ, ‖z‖ = r → 0 ≤ z.im → (∀ p ∈ ws, polyValue p.1 z ≠ 0) →
      potential gs ws z ≤ point b := by
    intro z hz hi hne
    obtain ⟨s,t,hs,ht,rfl⟩ := exists_chart_of_im_nonneg hpos hz hi
    have hx : (⟨0,scale⟩ : Box).Holds t := by
      simpa [Box.Holds, point, scale] using ht
    rcases hs with rfl | rfl
    · exact hn r t hr hx hne
    · exact hp r t hr hx hne
  intro z hz hne
  rcases le_total 0 z.im with hi | hi
  · exact upper z hz hi hne
  · rw [← potential_conj gs ws z]
    apply upper
    · simpa using hz
    · simpa using neg_nonneg.mpr hi
    · intro p h
      simpa [polyValue_conj] using hne p h

theorem polyValue_eq (p : List ℤ) (z : ℂ) :
    polyValue p z = NineTrace.evalAux (Nine.Schur.poly p) z := by
  simp [polyValue, NineTrace.evalAux, Polynomial.eval_map, Polynomial.aeval_def]

end BoydClean.BelowCert



