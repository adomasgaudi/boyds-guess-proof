import Mathlib

namespace BoydF345Chain

open Real

noncomputable section

lemma affine_le_max_ends {p q t t1 t2 : ℝ} (h1 : t1 ≤ t) (h2 : t ≤ t2) :
    p + q * t ≤ max (p + q * t1) (p + q * t2) := by
  rcases le_total 0 q with hq | hq
  · exact le_max_of_le_right (by nlinarith)
  · exact le_max_of_le_left (by nlinarith)

lemma max2_affine_le_max_ends {p1 q1 p2 q2 t t1 t2 : ℝ} (h1 : t1 ≤ t) (h2 : t ≤ t2) :
    max (p1 + q1 * t) (p2 + q2 * t) ≤
      max (max (p1 + q1 * t1) (p2 + q2 * t1)) (max (p1 + q1 * t2) (p2 + q2 * t2)) := by
  have a := affine_le_max_ends (p := p1) (q := q1) h1 h2
  have b := affine_le_max_ends (p := p2) (q := q2) h1 h2
  refine max_le ?_ ?_
  · refine le_trans a (max_le ?_ ?_)
    · exact le_max_of_le_left (le_max_left _ _)
    · exact le_max_of_le_right (le_max_left _ _)
  · refine le_trans b (max_le ?_ ?_)
    · exact le_max_of_le_left (le_max_right _ _)
    · exact le_max_of_le_right (le_max_right _ _)

def certBound (lam L0 a w0 w1 k s x : ℝ) : ℝ :=
  lam * x + L0 * max 0 (a * (1 - k * s) + s * (k * w0 + w1 * x))

lemma mul_max0 {L0 y : ℝ} (hL : 0 ≤ L0) : L0 * max 0 y = max 0 (L0 * y) := by
  rcases le_total 0 y with hy | hy
  · rw [max_eq_right hy, max_eq_right (mul_nonneg hL hy)]
  · rw [max_eq_left hy, max_eq_left (mul_nonpos_of_nonneg_of_nonpos hL hy), mul_zero]

lemma certBound_s {lam L0 a w0 w1 k s s1 s2 x : ℝ} (hL : 0 ≤ L0) (h1 : s1 ≤ s) (h2 : s ≤ s2) :
    certBound lam L0 a w0 w1 k s x ≤
      max (certBound lam L0 a w0 w1 k s1 x) (certBound lam L0 a w0 w1 k s2 x) := by
  unfold certBound

  have key : max 0 (a * (1 - k * s) + s * (k * w0 + w1 * x)) ≤
      max (max 0 (a * (1 - k * s1) + s1 * (k * w0 + w1 * x)))
          (max 0 (a * (1 - k * s2) + s2 * (k * w0 + w1 * x))) := by
    have e : ∀ t, a * (1 - k * t) + t * (k * w0 + w1 * x) = a + (k * w0 + w1 * x - a * k) * t := by
      intro t; ring
    rw [e s, e s1, e s2]
    have := affine_le_max_ends (p := a) (q := k * w0 + w1 * x - a * k) h1 h2
    refine max_le ?_ ?_
    · exact le_max_of_le_left (le_max_left _ _)
    · rcases le_total (a + (k * w0 + w1 * x - a * k) * s1) (a + (k * w0 + w1 * x - a * k) * s2) with h | h
      · rw [max_eq_right h] at this; exact le_max_of_le_right (le_trans this (le_max_right _ _))
      · rw [max_eq_left h] at this; exact le_max_of_le_left (le_trans this (le_max_right _ _))
  have := mul_le_mul_of_nonneg_left key hL
  rcases le_total (max 0 (a * (1 - k * s1) + s1 * (k * w0 + w1 * x)))
      (max 0 (a * (1 - k * s2) + s2 * (k * w0 + w1 * x))) with h | h
  · rw [max_eq_right h] at this
    exact le_max_of_le_right (by linarith)
  · rw [max_eq_left h] at this
    exact le_max_of_le_left (by linarith)

lemma certBound_x {lam L0 a w0 w1 k s x x1 x2 : ℝ} (hL : 0 ≤ L0) (h1 : x1 ≤ x) (h2 : x ≤ x2) :
    certBound lam L0 a w0 w1 k s x ≤
      max (certBound lam L0 a w0 w1 k s x1) (certBound lam L0 a w0 w1 k s x2) := by
  have e : ∀ t, certBound lam L0 a w0 w1 k s t =
      max (0 + lam * t) ((L0 * (a * (1 - k * s) + s * k * w0)) + (lam + L0 * s * w1) * t) := by
    intro t; unfold certBound; rw [mul_max0 hL]
    rw [← max_add_add_left]; congr 1 <;> ring
  rw [e x, e x1, e x2]
  have := max2_affine_le_max_ends (p1 := 0) (q1 := lam) (p2 := L0 * (a * (1 - k * s) + s * k * w0))
    (q2 := lam + L0 * s * w1) h1 h2
  exact this

def cornerMax (f : ℝ → ℝ → ℝ) (s1 s2 x1 x2 : ℝ) : ℝ :=
  max (max (f s1 x1) (f s1 x2)) (max (f s2 x1) (f s2 x2))

theorem corner_bound {lam L0 a w0 w1 k s s1 s2 x x1 x2 : ℝ} (hL : 0 ≤ L0)
    (hs1 : s1 ≤ s) (hs2 : s ≤ s2) (hx1 : x1 ≤ x) (hx2 : x ≤ x2) :
    certBound lam L0 a w0 w1 k s x ≤ cornerMax (certBound lam L0 a w0 w1 k) s1 s2 x1 x2 := by
  unfold cornerMax
  have hs := certBound_s (lam := lam) (a := a) (w0 := w0) (w1 := w1) (k := k) (x := x) hL hs1 hs2
  have ha := certBound_x (lam := lam) (a := a) (w0 := w0) (w1 := w1) (k := k) (s := s1) hL hx1 hx2
  have hb := certBound_x (lam := lam) (a := a) (w0 := w0) (w1 := w1) (k := k) (s := s2) hL hx1 hx2
  refine le_trans hs (max_le ?_ ?_)
  · exact le_trans ha (le_max_left _ _)
  · exact le_trans hb (le_max_right _ _)

def pyTrunc (y : ℚ) : ℤ := if 0 ≤ y then ⌊y⌋ else ⌈y⌉

lemma pyTrunc_gt (y : ℚ) : (pyTrunc y : ℚ) > y - 1 := by
  unfold pyTrunc
  split_ifs with h
  · have := Int.sub_one_lt_floor y; linarith
  · have := Int.le_ceil y; linarith

theorem round_up_gt (v : ℚ) (N : ℕ) (hN : 0 < N) :
    v < ((pyTrunc (v * N) : ℚ) + 1) / N := by
  have h := pyTrunc_gt (v * N)
  have hN' : (0 : ℚ) < N := by exact_mod_cast hN
  rw [lt_div_iff₀ hN']; linarith

theorem fold_min_attained (l : List ℝ) (b : ℝ) :
    l.foldl min b = b ∨ l.foldl min b ∈ l := by
  induction l generalizing b with
  | nil => left; rfl
  | cons c l ih =>
    simp only [List.foldl_cons, List.mem_cons]
    rcases ih (min b c) with h | h
    · rcases min_choice b c with h' | h'
      · left; rw [h, h']
      · right; left; rw [h, h']
    · right; right; exact h

theorem cover_index (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (n : ℕ) (hn : 0 < n) :
    ∃ i : ℕ, i < n ∧ (i : ℝ) / n ≤ t ∧ t ≤ ((i : ℝ) + 1) / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  by_cases h : t * n < n
  · refine ⟨⌊t * n⌋₊, ?_, ?_, ?_⟩
    · have := Nat.floor_lt (mul_nonneg ht0 hn'.le) |>.mpr h
      exact_mod_cast this
    · rw [div_le_iff₀ hn']; exact Nat.floor_le (mul_nonneg ht0 hn'.le)
    · rw [le_div_iff₀ hn']; exact (Nat.lt_floor_add_one _).le
  · refine ⟨n - 1, by omega, ?_, ?_⟩
    · rw [div_le_iff₀ hn']
      have : ((n - 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast Nat.sub_le n 1
      push Not at h; nlinarith
    · rw [le_div_iff₀ hn']
      have : ((n - 1 : ℕ) : ℝ) + 1 = n := by
        rw [Nat.cast_sub (by omega)]; simp
      rw [this]; nlinarith

def sCell (slo shi : ℝ) (ns i : ℕ) : ℝ × ℝ :=
  (slo + (shi - slo) * i / ns, slo + (shi - slo) * (i + 1) / ns)

def xTop (L0 k s1 : ℝ) : ℝ := L0 * (1 - k * s1)

def xCell (xtop : ℝ) (nx j : ℕ) : ℝ × ℝ := (xtop * j / nx, xtop * (j + 1) / nx)

theorem cell_of_point {slo shi s x L0 k : ℝ} {ns nx : ℕ} (hns : 0 < ns) (hnx : 0 < nx)
    (hlo : slo ≤ s) (hhi : s ≤ shi) (hx0 : 0 < x) (hxt : x ≤ L0 * (1 - k * s)) (hk : 0 ≤ k) (hL : 0 ≤ L0) :
    ∃ i j : ℕ, i < ns ∧ j < nx ∧
      (sCell slo shi ns i).1 ≤ s ∧ s ≤ (sCell slo shi ns i).2 ∧
      (xCell (xTop L0 k (sCell slo shi ns i).1) nx j).1 ≤ x ∧
      x ≤ (xCell (xTop L0 k (sCell slo shi ns i).1) nx j).2 := by
  have hns' : (0 : ℝ) < ns := by exact_mod_cast hns
  have hnx' : (0 : ℝ) < nx := by exact_mod_cast hnx

  obtain ⟨i, hi, hi1, hi2⟩ : ∃ i : ℕ, i < ns ∧ slo + (shi - slo) * i / ns ≤ s ∧ s ≤ slo + (shi - slo) * (i + 1) / ns := by
    rcases eq_or_lt_of_le (le_trans hlo hhi) with heq | hlt
    · refine ⟨0, hns, ?_, ?_⟩ <;> simp [← heq] <;> linarith [le_antisymm (heq ▸ hhi) hlo]
    · have hd : 0 < shi - slo := by linarith
      obtain ⟨i, hi, h1, h2⟩ := cover_index ((s - slo) / (shi - slo)) (div_nonneg (by linarith) hd.le)
        ((div_le_one hd).mpr (by linarith)) ns hns
      refine ⟨i, hi, ?_, ?_⟩
      · rw [div_le_div_iff₀ hns' hd] at h1
        have : (shi - slo) * i / ns ≤ s - slo := by rw [div_le_iff₀ hns']; nlinarith
        linarith
      · rw [div_le_div_iff₀ hd hns'] at h2
        have : s - slo ≤ (shi - slo) * (i + 1) / ns := by rw [le_div_iff₀ hns']; nlinarith
        linarith

  set s1 := slo + (shi - slo) * i / ns with hs1
  have htop : x ≤ xTop L0 k s1 := by
    unfold xTop
    have : L0 * (1 - k * s) ≤ L0 * (1 - k * s1) := by
      apply mul_le_mul_of_nonneg_left _ hL; nlinarith
    linarith
  have htpos : 0 < xTop L0 k s1 := lt_of_lt_of_le hx0 htop
  obtain ⟨j, hj, h1, h2⟩ := cover_index (x / xTop L0 k s1) (div_nonneg hx0.le htpos.le)
    ((div_le_one htpos).mpr htop) nx hnx
  refine ⟨i, j, hi, hj, hi1, hi2, ?_, ?_⟩
  · show xTop L0 k s1 * j / nx ≤ x
    rw [div_le_iff₀ hnx']; rw [div_le_div_iff₀ hnx' htpos] at h1; nlinarith
  · show x ≤ xTop L0 k s1 * (j + 1) / nx
    rw [le_div_iff₀ hnx']; rw [div_le_div_iff₀ htpos hnx'] at h2; nlinarith

structure Cert where
  n : ℕ
  sig : ℝ
  d0 : ℝ
  a : ℝ
  lam : ℝ
  w0 : ℝ
  w1 : ℝ

def CertBound (L0 k d x : ℝ) (O : ℕ → ℝ) (c : Cert) : Prop :=
  c.d0 ≤ d → c.sig * O c.n ≤ certBound c.lam L0 c.a c.w0 c.w1 k (1 / d) x

theorem cellB_sound {L0 k d x s1 s2 x1 x2 sig Bcell triv : ℝ} {n : ℕ} {O : ℕ → ℝ}
    (hL : 0 ≤ L0) (hd : 0 < d) (hs1 : s1 ≤ 1 / d) (hs2 : 1 / d ≤ s2) (hx1 : x1 ≤ x) (hx2 : x ≤ x2)
    (htriv : sig * O n ≤ triv)
    (hchoice : triv ≤ Bcell ∨ ∃ c : Cert, c.n = n ∧ c.sig = sig ∧ s2 * c.d0 ≤ 1 ∧ CertBound L0 k d x O c ∧
        cornerMax (certBound c.lam L0 c.a c.w0 c.w1 k) s1 s2 x1 x2 ≤ Bcell) :
    sig * O n ≤ Bcell := by
  rcases hchoice with h | ⟨c, hn, hsig, hd0, hc, hle⟩
  · linarith
  · have hdd : c.d0 ≤ d := by
      have h1 : (1 / d) * c.d0 ≤ 1 := by
        rcases le_total 0 c.d0 with h0 | h0
        · exact le_trans (mul_le_mul_of_nonneg_right hs2 h0) hd0
        · have : (1 / d) * c.d0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) h0
          linarith
      rw [one_div, inv_mul_le_iff₀ hd] at h1; linarith
    have := hc hdd
    rw [hn, hsig] at this
    exact le_trans this (le_trans (corner_bound hL hs1 hs2 hx1 hx2) hle)

inductive Mode (m : ℕ) (x sh B Sm Im : ℝ) (sig : ℝ) : Prop
  | skip (h : 4 * sh < 1)
  | direct (rem : ℝ) (hvalid : sig * Im ≤ 2 * m * Real.sinh x + rem) (hcheck : rem < m - B - 2 * m * sh)
  | bb (T : ℝ) (hT : T = m - B - 2 * m * sh) (hbb : sig * Im - 2 * m * Real.sinh x < T ∨ |Sm| < m)

theorem cell_contradiction {m : ℕ} {x sh B Sm Im Om sig : ℝ} (hm1 : 1 ≤ m)
    (hsig : sig = 1 ∨ sig = -1) (hS : Sm = Im + Om) (hSm : (m : ℝ) ≤ sig * Sm)
    (hsh : Real.sinh x ≤ sh) (hB : sig * Om ≤ B) (hS0 : |Sm| ≤ 4 * m * Real.sinh x)
    (hmode : Mode m x sh B Sm Im sig) : False := by
  have habs : sig * Sm ≤ |Sm| := by
    rcases hsig with h | h <;> subst h
    · simp [le_abs_self]
    · simpa using neg_le_abs Sm
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hsplit : sig * Sm = sig * Im + sig * Om := by rw [hS]; ring
  cases hmode with
  | skip h =>
    have : 4 * (m : ℝ) * Real.sinh x ≤ 4 * m * sh := by nlinarith
    have hm1' : (1 : ℝ) ≤ m := by exact_mod_cast hm1
    nlinarith
  | direct rem hv hc =>
    have : 2 * (m : ℝ) * Real.sinh x ≤ 2 * m * sh := by nlinarith
    linarith
  | bb T hT hbb =>
    rcases hbb with h | h
    · have : 2 * (m : ℝ) * Real.sinh x ≤ 2 * m * sh := by nlinarith
      linarith
    · linarith

theorem m2_minus_rem {x x2 I1 I2 Bmax1 : ℝ} (hx : 0 ≤ x) (hxx : x ≤ x2) (hI1 : |I1| ≤ Bmax1)
    (htanh : Real.tanh (x / 2) ≤ x / 2)
    (hM2 : -I2 ≤ 4 * Real.sinh x + Real.tanh (x / 2) * I1 ^ 2) :
    (-1) * I2 ≤ 2 * (2 : ℕ) * Real.sinh x + x2 / 2 * Bmax1 ^ 2 := by
  have hsq : I1 ^ 2 ≤ Bmax1 ^ 2 := by
    have := sq_abs I1; rw [← this]; exact pow_le_pow_left₀ (abs_nonneg _) hI1 2
  have ht0 : 0 ≤ Real.tanh (x / 2) := by
    rw [Real.tanh_eq_sinh_div_cosh]; exact div_nonneg (Real.sinh_nonneg_iff.mpr (by linarith)) (Real.cosh_pos _).le
  have h1 : Real.tanh (x / 2) * I1 ^ 2 ≤ x / 2 * Bmax1 ^ 2 :=
    mul_le_mul htanh hsq (sq_nonneg _) (by linarith)
  have h2 : x / 2 * Bmax1 ^ 2 ≤ x2 / 2 * Bmax1 ^ 2 := by nlinarith [sq_nonneg Bmax1]
  push_cast; linarith

theorem group_sound {m : ℕ} (P : ℝ → (ℕ → ℝ) → ℝ → Prop)
    (hmono : ∀ x I T T', T ≤ T' → P x I T → P x I T')
    {gx1 gx2 Tg x Tc : ℝ} {gBp gBm Bp Bm I : ℕ → ℝ}
    (hBB : ∀ x' I', gx1 ≤ x' → x' ≤ gx2 → (∀ n, 1 ≤ n → n < m → -gBp n ≤ I' n ∧ I' n ≤ gBm n) → P x' I' Tg)
    (hx1 : gx1 ≤ x) (hx2 : x ≤ gx2)
    (hbox : ∀ n, 1 ≤ n → n < m → -Bp n ≤ I n ∧ I n ≤ Bm n)
    (hBp : ∀ n, Bp n ≤ gBp n) (hBm : ∀ n, Bm n ≤ gBm n) (hT : Tg ≤ Tc) :
    P x I Tc := by
  apply hmono x I Tg Tc hT
  apply hBB x I hx1 hx2
  intro n h1 h2
  obtain ⟨a, b⟩ := hbox n h1 h2
  exact ⟨le_trans (neg_le_neg (hBp n)) a, le_trans b (hBm n)⟩

theorem theta_lt {θ p2 : ℝ} (hθ : θ ^ 3 = θ + 1) (hθ1 : 1 ≤ θ) (hp : 1 ≤ p2) (hs : p2 ^ 3 - p2 - 1 > 0) :
    θ < p2 := by
  by_contra h; push Not at h
  have : θ ^ 3 - θ - (p2 ^ 3 - p2) = (θ - p2) * (θ ^ 2 + θ * p2 + p2 ^ 2 - 1) := by ring
  have hpos : 0 ≤ (θ - p2) * (θ ^ 2 + θ * p2 + p2 ^ 2 - 1) := mul_nonneg (by linarith) (by nlinarith)
  nlinarith

theorem L0_gt {θ p2 L0 : ℝ} (hθ : 0 < θ) (hlt : θ < p2) (he : Real.exp (2 * L0) > p2 ^ 3) :
    (3 / 2) * Real.log θ < L0 := by
  have hp : 0 < p2 := lt_trans hθ hlt
  have h1 : Real.log θ < Real.log p2 := Real.log_lt_log hθ hlt
  have h2 : Real.log (p2 ^ 3) < 2 * L0 := by
    rw [← Real.exp_lt_exp, Real.exp_log (by positivity)]; exact he
  rw [Real.log_pow] at h2; push_cast at h2
  linarith

theorem logG_lt {θ G L0 : ℝ} (hθ : 0 < θ) (hG : 0 < G) (hGt : G < θ ^ ((3 : ℝ) / 2))
    (hL : (3 / 2) * Real.log θ < L0) : Real.log G < L0 := by
  have := Real.log_lt_log hG hGt
  rw [Real.log_rpow hθ] at this; linarith

structure Config where
  d : ℝ
  k : ℝ
  m : ℕ
  x : ℝ
  L : ℝ
  sig : ℝ
  Sm : ℝ
  I : ℕ → ℝ
  O : ℕ → ℝ
  hd : 0 < d
  hk : 0 ≤ k

  hm1 : 1 ≤ m
  hsig : sig = 1 ∨ sig = -1

  hS : Sm = I m + O m

  hSm : (m : ℝ) ≤ sig * Sm

  hx0 : 0 < x
  hxL : x ≤ L * (1 - k * (1 / d))

  hS0 : |Sm| ≤ 4 * m * Real.sinh x

theorem chain (c : Config) {L0 slo shi : ℝ} {ns nx : ℕ} (hns : 0 < ns) (hnx : 0 < nx) (hL0 : 0 ≤ L0)
    (hLL : c.L < L0)
    (hlo : slo ≤ 1 / c.d) (hhi : 1 / c.d ≤ shi) (hk1 : c.k * (1 / c.d) ≤ 1)
    (Bfun sh : ℕ → ℕ → ℝ)
    (hshv : ∀ i j, Real.sinh ((xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).2) ≤ sh i j)
    (hBv : ∀ i j, i < ns → j < nx →
        (sCell slo shi ns i).1 ≤ 1 / c.d → 1 / c.d ≤ (sCell slo shi ns i).2 →
        (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).1 ≤ c.x →
        c.x ≤ (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).2 →
        c.sig * c.O c.m ≤ Bfun i j)
    (hacc : ∀ i j, i < ns → j < nx →
        (sCell slo shi ns i).1 ≤ 1 / c.d → 1 / c.d ≤ (sCell slo shi ns i).2 →
        (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).1 ≤ c.x →
        c.x ≤ (xCell (xTop L0 c.k (sCell slo shi ns i).1) nx j).2 →
        Mode c.m c.x (sh i j) (Bfun i j) c.Sm (c.I c.m) c.sig) :
    False := by
  have hxt : c.x ≤ L0 * (1 - c.k * (1 / c.d)) := by
    have : 0 ≤ 1 - c.k * (1 / c.d) := by linarith
    nlinarith [c.hxL]
  obtain ⟨i, j, hi, hj, h1, h2, h3, h4⟩ := cell_of_point hns hnx hlo hhi c.hx0 hxt c.hk hL0
  have hsh : Real.sinh c.x ≤ sh i j :=
    le_trans (Real.sinh_le_sinh.mpr h4) (hshv i j)
  exact cell_contradiction c.hm1 c.hsig c.hS c.hSm hsh (hBv i j hi hj h1 h2 h3 h4) c.hS0
    (hacc i j hi hj h1 h2 h3 h4)

end

end BoydF345Chain

#print axioms BoydF345Chain.corner_bound
#print axioms BoydF345Chain.round_up_gt
#print axioms BoydF345Chain.fold_min_attained
#print axioms BoydF345Chain.cell_of_point
#print axioms BoydF345Chain.cellB_sound
#print axioms BoydF345Chain.cell_contradiction
#print axioms BoydF345Chain.m2_minus_rem
#print axioms BoydF345Chain.group_sound
#print axioms BoydF345Chain.theta_lt
#print axioms BoydF345Chain.L0_gt
#print axioms BoydF345Chain.logG_lt
#print axioms BoydF345Chain.chain
