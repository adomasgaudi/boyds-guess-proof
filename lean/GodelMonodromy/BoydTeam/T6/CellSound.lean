/-
T6 (AI-only, unrefereed, 12 Dec 2026).  Soundness of the cell program of `CellCheck.lean`:
if `rangeOK c fuel k 0 (2^k)` evaluates to `true` (and the data are well formed), then
`W(ρ e^{iθ}) + Ext(θ) ≤ T` for every `θ ∈ [0, π]` at which no factor vanishes (`full_sound`).
-/
import GodelMonodromy.BoydTeam.T6.RootTabOK

namespace BoydTeam.T6

open Real

theorem fx_mulRaw_ofNat (a : SZ) (k : ℕ) : fx (a.mulRaw (SZ.ofNat k)) = fx a * k := by
  unfold fx; rw [SZ.r_mulRaw, SZ.r_ofNat]; ring

theorem fx_cdiv_ge (a : SZ) {d : ℕ} (hd : 0 < d) : fx a / d ≤ fx (a.cdiv d) := by
  have h := SZ.le_cdiv a hd
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  unfold fx
  rw [div_div, div_le_div_iff₀ (mul_pos D_pos hdR) D_pos]
  have := D_pos
  nlinarith

/-- `mulUp` is an upper bound for products of nonnegative reals below the two arguments. -/
theorem le_mulUp {x y : ℝ} {a b : SZ} (hx0 : 0 ≤ x) (hy0 : 0 ≤ y) (hx : x ≤ fx a) (hy : y ≤ fx b) :
    x * y ≤ fx (mulUp a b) :=
  le_trans (mul_le_mul hx hy hy0 (le_trans hx0 hx)) (fx_mulUp a b)

/-! ## One factor -/

section Factor

variable (ρ θm δ : ℝ) (rA rB : Iv) (hh thr : SZ) (cθ sθ : Iv)

/-- Invariant of the root loop: the processed part of `Σ log fac` is below
`log P + 2ρ (g sin δ + Qv δ²/2)` (`g = Σ S/f`, `Qv = Σ |C|/f` over the roots treated to first order). -/
def Inv (acc : Acc) (s : ℝ) : Prop :=
  ∃ P g Qv : ℝ, 0 < P ∧ P ≤ fx acc.prod ∧ acc.G.mem g ∧ 0 ≤ Qv ∧ Qv ≤ fx acc.Q ∧
    s ≤ log P + 2 * ρ * (g * sin δ + Qv * (δ ^ 2 / 2))

variable {ρ θm δ rA rB hh thr cθ sθ}

theorem facStep_sound (hρ : 0 ≤ ρ) (hA : rA.mem (ρ ^ 2 + 1)) (hB : rB.mem (2 * ρ)) (hδ : |δ| ≤ fx hh)
    (hc : cθ.mem (cos θm)) (hs : sθ.mem (sin θm)) {acc : Acc} {s : ℝ} (hI : Inv ρ δ acc s)
    {cs : Iv × Iv} {α : ℝ} (hca : cs.1.mem (cos α)) (hsa : cs.2.mem (sin α))
    (hpos : 0 < fac ρ (θm + δ) α) :
    Inv ρ δ (facStep rA rB hh thr cθ sθ acc cs) (s + log (fac ρ (θm + δ) α)) := by
  obtain ⟨P, g, Qv, hP, hPle, hg, hQ0, hQle, hs0⟩ := hI
  have hC : ((cθ.mul cs.1).add (sθ.mul cs.2)).mem (cos (θm - α)) := by
    rw [cos_sub]; exact Iv.mem_add (Iv.mem_mul hc hca) (Iv.mem_mul hs hsa)
  have hS : ((sθ.mul cs.1).sub (cθ.mul cs.2)).mem (sin (θm - α)) := by
    rw [sin_sub]; exact Iv.mem_sub (Iv.mem_mul hs hca) (Iv.mem_mul hc hsa)
  have hF : (rA.sub (rB.mul ((cθ.mul cs.1).add (sθ.mul cs.2)))).mem (fac ρ θm α) := by
    have := Iv.mem_sub hA (Iv.mem_mul hB hC)
    convert this using 1; unfold fac; ring
  have hh0 : 0 ≤ fx hh := le_trans (abs_nonneg _) hδ
  have hB0 : 0 ≤ 2 * ρ := by linarith
  have hBhi : 2 * ρ ≤ fx rB.hi := hB.2
  unfold facStep
  simp only
  set C := (cθ.mul cs.1).add (sθ.mul cs.2)
  set S := (sθ.mul cs.1).sub (cθ.mul cs.2)
  set f := rA.sub (rB.mul C)
  split_ifs with hg'
  · simp only [Bool.and_eq_true] at hg'
    obtain ⟨⟨_, _⟩, g2⟩ := hg'
    have hfpos : 0 < fac ρ θm α := by
      have g2' := g2
      rw [SZ.lt_iff, SZ.r_ofNat] at g2'
      simp only [Nat.cast_zero] at g2'
      have : 0 < fx f.lo := div_pos g2' D_pos
      linarith [hF.1]
    have hinv := Iv.mem_recip hF g2
    have hgood := log_fac_good (δ := δ) hρ hfpos hpos
    refine ⟨P * fac ρ θm α, g + sin (θm - α) * (fac ρ θm α)⁻¹,
      Qv + |cos (θm - α)| * (fac ρ θm α)⁻¹, by positivity, ?_, ?_, by positivity, ?_, ?_⟩
    · exact le_mulUp hP.le hfpos.le hPle hF.2
    · exact Iv.mem_add hg (Iv.mem_mul hS hinv)
    · rw [fx_add]
      have : |cos (θm - α)| * (fac ρ θm α)⁻¹ ≤ fx (mulUp C.absHi f.recip.hi) :=
        le_mulUp (abs_nonneg _) (by positivity) (Iv.abs_le hC) hinv.2
      linarith
    · rw [log_mul hP.ne' hfpos.ne']
      have e1 : 2 * ρ * sin (θm - α) / fac ρ θm α = 2 * ρ * sin (θm - α) * (fac ρ θm α)⁻¹ := by ring
      have e2 : 2 * ρ * |cos (θm - α)| / fac ρ θm α = 2 * ρ * |cos (θm - α)| * (fac ρ θm α)⁻¹ := by ring
      rw [e1, e2] at hgood
      nlinarith
  · have hbad := fac_le_bad (θm := θm) (α := α) hρ hδ
    have hS1 : 2 * ρ * |sin (θm - α)| * fx hh ≤ fx (mulUp (mulUp rB.hi hh) S.absHi) := by
      rw [mul_right_comm]
      exact le_mulUp (by positivity) (abs_nonneg _) (le_mulUp hB0 hh0 hBhi le_rfl) (Iv.abs_le hS)
    have hS2 : 2 * ρ * fx hh ^ 2 ≤ fx (mulUp (mulUp rB.hi hh) hh) := by
      rw [sq, ← mul_assoc]
      exact le_mulUp (by positivity) hh0 (le_mulUp hB0 hh0 hBhi le_rfl) le_rfl
    have hup : fac ρ (θm + δ) α ≤ fx (f.hi.add ((mulUp (mulUp rB.hi hh) S.absHi).add (mulUp (mulUp rB.hi hh) hh))) := by
      rw [fx_add, fx_add]; linarith [hF.2]
    refine ⟨P * fac ρ (θm + δ) α, g, Qv, by positivity, le_mulUp hP.le hpos.le hPle hup, hg, hQ0, hQle, ?_⟩
    rw [log_mul hP.ne' hpos.ne']
    linarith

end Factor

/-! ## One `q` -/

theorem inv_init (ρ δ : ℝ) : Inv ρ δ acc0 0 := by
  refine ⟨1, 0, 0, one_pos, ?_, ?_, le_rfl, ?_, ?_⟩
  · unfold acc0; rw [fx_one]
  · exact mem_zeroIv
  · unfold acc0; simp only; rw [fx_ofNat]; simp
  · simp

theorem qAcc_sound {ρ θm δ : ℝ} {rA rB : Iv} {hh thr : SZ} {cθ sθ : Iv}
    (hρ : 0 ≤ ρ) (hA : rA.mem (ρ ^ 2 + 1)) (hB : rB.mem (2 * ρ)) (hδ : |δ| ≤ fx hh)
    (hc : cθ.mem (cos θm)) (hs : sθ.mem (sin θm)) (q : ℕ)
    (hpos : ∀ j ∈ coprimes q, 0 < fac ρ (θm + δ) (ang q j)) :
    Inv ρ δ (qAcc rA rB hh thr cθ sθ q) (Wq ρ (θm + δ) q) := by
  unfold qAcc Wq
  rw [rootTab_eq]
  unfold rootTabC
  rw [List.foldl_map]
  suffices H : ∀ (l : List ℕ), (∀ j ∈ l, 0 < fac ρ (θm + δ) (ang q j)) → ∀ acc s, Inv ρ δ acc s →
      Inv ρ δ (l.foldl (fun a j => facStep rA rB hh thr cθ sθ a (cisPi (SZ.ofNat (2 * j)) q)) acc)
        (s + (l.map (fun j => log (fac ρ (θm + δ) (ang q j)))).sum) by
    have := H (coprimes q) hpos acc0 0 (inv_init ρ δ)
    simpa using this
  intro l
  induction l with
  | nil => intro _ acc s h; simpa using h
  | cons j l ih =>
    intro hl acc s h
    simp only [List.foldl_cons, List.map_cons, List.sum_cons]
    rw [← add_assoc]
    apply ih (fun j' hj' => hl j' (List.mem_cons_of_mem _ hj'))
    have hcs := cisPi_sound (SZ.ofNat (2 * j)) q
    exact facStep_sound hρ hA hB hδ hc hs h hcs.1 hcs.2 (hl j (by simp))

/-! ## The whole weight list -/

def Inv2 (δ : ℝ) (cb : CB) (s : ℝ) : Prop :=
  ∃ g Qv : ℝ, cb.G.mem g ∧ 0 ≤ Qv ∧ Qv ≤ fx cb.Q ∧ s ≤ fx cb.M + g * sin δ + Qv * (δ ^ 2 / 2)

theorem certAcc_sound {ρ θm δ : ℝ} {rA rB : Iv} {hh thr : SZ} {cθ sθ : Iv}
    (hρ : 0 ≤ ρ) (hA : rA.mem (ρ ^ 2 + 1)) (hB : rB.mem (2 * ρ)) (hδ : |δ| ≤ fx hh)
    (hc : cθ.mem (cos θm)) (hs : sθ.mem (sin θm)) (cw : CertW) (hden : ∀ e ∈ cw, 0 < e.2.2)
    (hpos : ∀ e ∈ cw, ∀ j ∈ coprimes e.1, 0 < fac ρ (θm + δ) (ang e.1 j)) :
    Inv2 δ (certAcc rA rB hh thr cθ sθ cw) (Wc ρ (θm + δ) cw) := by
  unfold certAcc Wc
  suffices H : ∀ (l : CertW), (∀ e ∈ l, 0 < e.2.2) →
      (∀ e ∈ l, ∀ j ∈ coprimes e.1, 0 < fac ρ (θm + δ) (ang e.1 j)) → ∀ cb s, Inv2 δ cb s →
      Inv2 δ (l.foldl (cbStep rA rB hh thr cθ sθ) cb)
        (s + (l.map (fun e => ((e.2.1 : ℝ) / (2 * e.2.2)) * Wq ρ (θm + δ) e.1)).sum) by
    have h0 : Inv2 δ cb0 0 := ⟨0, 0, mem_zeroIv, le_rfl, by unfold cb0; rw [fx_ofNat]; simp,
      by unfold cb0; rw [fx_ofNat]; simp⟩
    simpa using H cw hden hpos cb0 0 h0
  intro l
  induction l with
  | nil => intro _ _ cb s h; simpa using h
  | cons e l ih =>
    intro hd hp cb s h
    simp only [List.foldl_cons, List.map_cons, List.sum_cons]
    rw [← add_assoc]
    apply ih (fun e' he' => hd e' (List.mem_cons_of_mem _ he'))
      (fun e' he' => hp e' (List.mem_cons_of_mem _ he'))
    obtain ⟨g, Qv, hg, hQ0, hQle, hs0⟩ := h
    obtain ⟨P, gq, Qq, hP, hPle, hgq, hQq0, hQqle, hW⟩ :=
      qAcc_sound (thr := thr) hρ hA hB hδ hc hs e.1 (hp e (by simp))
    have hlog := logUp_sound hP hPle
    have hd0 : 0 < 2 * e.2.2 := by have := hd e (by simp); omega
    have hw := Iv.mem_ofRat (SZ.ofNat e.2.1) hd0
    rw [SZ.r_ofNat] at hw
    set w : ℝ := (e.2.1 : ℝ) / ((2 * e.2.2 : ℕ) : ℝ)
    have hw0 : 0 ≤ w := by positivity
    have ew : (e.2.1 : ℝ) / (2 * e.2.2) = w := by simp [w]
    unfold cbStep
    simp only
    set a := qAcc rA rB hh thr cθ sθ e.1
    have hρ2 : 0 ≤ 2 * ρ := by linarith
    refine ⟨g + w * (2 * ρ * gq), Qv + w * (2 * ρ * Qq), Iv.mem_add hg (Iv.mem_mul hw (Iv.mem_mul hB hgq)),
      by positivity, ?_, ?_⟩
    · rw [fx_add]
      have : w * (2 * ρ * Qq) ≤ fx (mulUp (Iv.ofRat (SZ.ofNat e.2.1) (2 * e.2.2)).hi (mulUp rB.hi a.Q)) :=
        le_mulUp hw0 (by positivity) hw.2 (le_mulUp hρ2 hQq0 hB.2 hQqle)
      linarith
    · rw [fx_add, ew]
      have hM := (Iv.mem_mul hw (Iv.mem_pt (logUp a.prod))).2
      have h1 : w * Wq ρ (θm + δ) e.1 ≤
          w * (fx (logUp a.prod) + 2 * ρ * (gq * sin δ + Qq * (δ ^ 2 / 2))) :=
        mul_le_mul_of_nonneg_left (by linarith) hw0
      have e3 : w * (fx (logUp a.prod) + 2 * ρ * (gq * sin δ + Qq * (δ ^ 2 / 2))) =
          w * fx (logUp a.prod) + w * (2 * ρ * gq) * sin δ + w * (2 * ρ * Qq) * (δ ^ 2 / 2) := by ring
      rw [e3] at h1
      have hM' : w * fx (logUp a.prod) ≤ fx (Iv.ofRat (SZ.ofNat e.2.1) (2 * e.2.2) |>.mul
        (Iv.pt (logUp a.prod))).hi := hM
      nlinarith

/-! ## One cell -/

theorem plain_sound {δ s : ℝ} {cb : CB} {hh : SZ} (hδ : |δ| ≤ fx hh) (h : Inv2 δ cb s) :
    s ≤ fx (plainBound cb hh) := by
  obtain ⟨g, Qv, hg, hQ0, hQle, hs⟩ := h
  have hh0 : 0 ≤ fx hh := le_trans (abs_nonneg _) hδ
  unfold plainBound
  rw [fx_add, fx_add]
  have t1 : g * sin δ ≤ fx (mulUp cb.G.absHi hh) := by
    calc g * sin δ ≤ |g| * |sin δ| := by rw [← abs_mul]; exact le_abs_self _
      _ ≤ |g| * fx hh := mul_le_mul_of_nonneg_left (le_trans abs_sin_le_abs hδ) (abs_nonneg _)
      _ ≤ fx (mulUp cb.G.absHi hh) := le_mulUp (abs_nonneg _) hh0 (Iv.abs_le hg) le_rfl
  have t2 : Qv * (δ ^ 2 / 2) ≤ fx ((mulUp (mulUp cb.Q hh) hh).cdiv 2) := by
    have hd2 : δ ^ 2 ≤ fx hh * fx hh := by
      rw [sq]; have := mul_le_mul hδ hδ (abs_nonneg _) hh0; rwa [← abs_mul, abs_mul_self] at this
    have : Qv * (fx hh * fx hh) ≤ fx (mulUp (mulUp cb.Q hh) hh) := by
      rw [← mul_assoc]; exact le_mulUp (by positivity) hh0 (le_mulUp hQ0 hh0 hQle le_rfl) le_rfl
    have h2 := fx_cdiv_ge (mulUp (mulUp cb.Q hh) hh) (d := 2) (by norm_num)
    push_cast at h2
    nlinarith
  linarith

theorem sigR_abs (b : Bool) : |sigR b| = 1 := by cases b <;> simp [sigR]

theorem ext_sound {δ s θm : ℝ} {cb : CB} {hh : SZ} (hδ : |δ| ≤ fx hh) (h : Inv2 δ cb s)
    (n : ℕ) (sg : Bool) {κ : ℝ} {κI cn sn : Iv} (hκ : κI.mem κ) (hκ0 : 0 ≤ κ)
    (hcn : cn.mem (cos (n * θm))) (hsn : sn.mem (sin (n * θm))) :
    s + 2 * n * (κ * (sigR sg * cos (n * (θm + δ)))) ≤ fx (extBound cb hh n sg κI cn sn) := by
  obtain ⟨g, Qv, hg, hQ0, hQle, hs⟩ := h
  have hh0 : 0 ≤ fx hh := le_trans (abs_nonneg _) hδ
  have hx := extra_bound κ (sigR sg) θm δ n hκ0 (sigR_abs sg)
  unfold extBound
  simp only
  set sc := if sg then cn.neg else cn with hsc
  set ss := if sg then sn.neg else sn with hss
  have hsc' : sc.mem (sigR sg * cos (n * θm)) := by
    cases sg
    · simp only [hsc, sigR]; simpa using hcn
    · simp only [hsc, sigR]; simpa using Iv.mem_neg hcn
  have hss' : ss.mem (sigR sg * sin (n * θm)) := by
    cases sg
    · simp only [hss, sigR]; simpa using hsn
    · simp only [hss, sigR]; simpa using Iv.mem_neg hsn
  set H := -(κ * (sigR sg * sin (n * θm)) * (2 * n : ℕ))
  have hHv : (((κI.mul ss).mulNat (2 * n)).neg).mem H := Iv.mem_neg (Iv.mem_mulNat (Iv.mem_mul hκ hss') _)
  set Hv := ((κI.mul ss).mulNat (2 * n)).neg
  have hbase := (Iv.mem_mulNat (Iv.mem_mul hκ hsc') (2 * n)).2
  -- quadratic term of the extra part
  have hd2 : δ ^ 2 ≤ fx hh * fx hh := by
    rw [sq]; have := mul_le_mul hδ hδ (abs_nonneg _) hh0; rwa [← abs_mul, abs_mul_self] at this
  have hquad : 2 * n * (κ * |cos (n * θm)| * (n ^ 2 * (δ ^ 2 / 2))) ≤
      fx ((mulUp (mulUp (mulUp κI.hi cn.absHi) hh) hh).mulRaw (SZ.ofNat (n ^ 3))) := by
    rw [fx_mulRaw_ofNat]
    have : κ * |cos (n * θm)| * (fx hh * fx hh) ≤ fx (mulUp (mulUp (mulUp κI.hi cn.absHi) hh) hh) := by
      rw [← mul_assoc]
      exact le_mulUp (by positivity) hh0 (le_mulUp (by positivity) hh0
        (le_mulUp hκ0 (abs_nonneg _) hκ.2 (Iv.abs_le hcn)) le_rfl) le_rfl
    have hn3 : (0 : ℝ) ≤ (n ^ 3 : ℕ) := Nat.cast_nonneg _
    have e : 2 * (n : ℝ) * (κ * |cos (n * θm)| * (n ^ 2 * (δ ^ 2 / 2))) =
        κ * |cos (n * θm)| * δ ^ 2 * (n ^ 3 : ℕ) := by push_cast; ring
    rw [e]
    have hk : 0 ≤ κ * |cos (n * θm)| := by positivity
    calc κ * |cos (n * θm)| * δ ^ 2 * (n ^ 3 : ℕ) ≤ κ * |cos (n * θm)| * (fx hh * fx hh) * (n ^ 3 : ℕ) := by
          apply mul_le_mul_of_nonneg_right _ hn3; exact mul_le_mul_of_nonneg_left hd2 hk
      _ ≤ _ := mul_le_mul_of_nonneg_right this hn3
  -- quadratic term of W
  have hQ : Qv * (δ ^ 2 / 2) ≤ fx ((mulUp (mulUp cb.Q hh) hh).cdiv 2) := by
    have : Qv * (fx hh * fx hh) ≤ fx (mulUp (mulUp cb.Q hh) hh) := by
      rw [← mul_assoc]; exact le_mulUp (by positivity) hh0 (le_mulUp hQ0 hh0 hQle le_rfl) le_rfl
    have h2 := fx_cdiv_ge (mulUp (mulUp cb.Q hh) hh) (d := 2) (by norm_num)
    push_cast at h2
    nlinarith
  -- linear terms
  have hlin := lin_terms g H δ (fx hh) n hδ
  have hgH : |g + n * H| ≤ fx (cb.G.add (Hv.mulNat n)).absHi := by
    have := Iv.abs_le (Iv.mem_add hg (Iv.mem_mulNat hHv n)); rwa [mul_comm] at this
  have h3 : fx hh ^ 3 / 6 ≤ fx ((mulUp (mulUp hh hh) hh).cdiv 6) := by
    have a1 : fx hh ^ 3 ≤ fx (mulUp (mulUp hh hh) hh) := by
      rw [pow_three, ← mul_assoc]; exact le_mulUp (by positivity) hh0 (le_mulUp hh0 hh0 le_rfl le_rfl) le_rfl
    have a2 := fx_cdiv_ge (mulUp (mulUp hh hh) hh) (d := 6) (by norm_num)
    push_cast at a2; linarith
  have hl1 : |g + n * H| * fx hh ≤ fx (mulUp (cb.G.add (Hv.mulNat n)).absHi hh) :=
    le_mulUp (abs_nonneg _) hh0 hgH le_rfl
  have hl2 : (|g| + n ^ 3 * |H|) * (fx hh ^ 3 / 6) ≤
      fx (mulUp (cb.G.absHi.add (Hv.absHi.mulRaw (SZ.ofNat (n ^ 3)))) ((mulUp (mulUp hh hh) hh).cdiv 6)) := by
    apply le_mulUp (by positivity) (by positivity) _ h3
    rw [fx_add, fx_mulRaw_ofNat]
    have := Iv.abs_le hHv
    have := Iv.abs_le hg
    push_cast
    nlinarith [pow_nonneg (Nat.cast_nonneg n : (0:ℝ) ≤ n) 3]
  rw [fx_add, fx_add, fx_add, fx_add, fx_add]
  -- assemble
  have hsum : s + 2 * n * (κ * (sigR sg * cos (n * (θm + δ)))) ≤
      fx cb.M + (κ * (sigR sg * cos (n * θm)) * (2 * n : ℕ)) + 2 * n * (κ * |cos (n * θm)| * (n ^ 2 * (δ ^ 2 / 2)))
        + Qv * (δ ^ 2 / 2) + (g * sin δ + H * sin (n * δ)) := by
    have hn : (0 : ℝ) ≤ 2 * n := by positivity
    have := mul_le_mul_of_nonneg_left hx hn
    simp only [H]; push_cast
    nlinarith
  linarith

/-! ## Cells, bisection, the full half-circle -/

theorem Cfg.mem_rA (c : Cfg) (hd : 0 < c.rd) : c.rA.mem (c.ρ ^ 2 + 1) := by
  have := Iv.mem_ofRat (SZ.ofNat (c.rn * c.rn + c.rd * c.rd)) (q := c.rd * c.rd) (by positivity)
  rw [SZ.r_ofNat] at this
  unfold Cfg.rA Cfg.ρ
  convert this using 1
  have : (c.rd : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  push_cast; field_simp

theorem Cfg.mem_rB (c : Cfg) (hd : 0 < c.rd) : c.rB.mem (2 * c.ρ) := by
  have := Iv.mem_ofRat (SZ.ofNat (2 * c.rn)) (q := c.rd) hd
  rw [SZ.r_ofNat] at this
  unfold Cfg.rB Cfg.ρ
  convert this using 1
  push_cast; ring

theorem Cfg.ρ_nonneg (c : Cfg) : 0 ≤ c.ρ := by unfold Cfg.ρ; positivity

/-- The cell `u ∈ [a/2^k, (a+1)/2^k]`. -/
theorem cellOK_sound (c : Cfg) (hwf : c.wf = true) (a k : ℕ) (hok : cellOK c a k = true)
    (u : ℝ) (hu1 : (a : ℝ) / 2 ^ k ≤ u) (hu2 : u ≤ (a + 1 : ℝ) / 2 ^ k) : c.Good (π * u) := by
  intro hpos
  unfold Cfg.wf at hwf
  simp only [Bool.and_eq_true, List.all_eq_true] at hwf
  obtain ⟨⟨⟨hrd, hTd⟩, hden⟩, hext⟩ := hwf
  have hrd' : 0 < c.rd := Nat.blt_eq.mp hrd
  have hTd' : 0 < c.Td := Nat.blt_eq.mp hTd
  have hden' : ∀ e ∈ c.cw, 0 < e.2.2 := fun e he => Nat.blt_eq.mp (hden e he)
  set b := 2 ^ (k + 1) with hb
  have hbpos : 0 < b := by positivity
  have hbR : (b : ℝ) = 2 ^ (k + 1) := by rw [hb]; push_cast; ring
  set θm := π * (SZ.ofNat (2 * a + 1)).r / b with hθm
  set δ := π * u - θm
  have hθ : π * u = θm + δ := by ring
  have hcs := cisPi_sound (SZ.ofNat (2 * a + 1)) b
  set hh := (piIv.divNat b).hi
  have hδ : |δ| ≤ fx hh := by
    have hpi := (Iv.mem_divNat mem_pi hbpos).2
    have h2k : (0 : ℝ) < 2 ^ k := by positivity
    have e1 : (SZ.ofNat (2 * a + 1)).r = 2 * a + 1 := by rw [SZ.r_ofNat]; push_cast; ring
    have hdu : |u - (2 * a + 1) / b| ≤ 1 / b := by
      have hu1' : (a : ℝ) ≤ u * 2 ^ k := by rwa [div_le_iff₀ h2k] at hu1
      have hu2' : u * 2 ^ k ≤ a + 1 := by rwa [le_div_iff₀ h2k] at hu2
      have e : u - (2 * a + 1) / b = (2 * (u * 2 ^ k) - (2 * a + 1)) / b := by
        rw [hbR, pow_succ]; field_simp
      have hb0 : (0 : ℝ) < b := by exact_mod_cast hbpos
      rw [e, abs_div, abs_of_pos hb0, div_le_div_iff_of_pos_right hb0, abs_le]
      constructor <;> linarith
    have : δ = π * (u - (2 * a + 1) / b) := by simp only [δ, hθm, e1]; ring
    rw [this, abs_mul, abs_of_pos pi_pos]
    calc π * |u - (2 * a + 1) / b| ≤ π * (1 / b) := mul_le_mul_of_nonneg_left hdu pi_pos.le
      _ = π / b := by ring
      _ ≤ fx hh := hpi
  have hpos' : ∀ e ∈ c.cw, ∀ j ∈ coprimes e.1, 0 < fac c.ρ (θm + δ) (ang e.1 j) := by
    intro e he j hj; rw [← hθ]; exact hpos e he j hj
  set thr := thrOf c
  have hI := certAcc_sound (thr := thr) c.ρ_nonneg (c.mem_rA hrd') (c.mem_rB hrd') hδ hcs.1 hcs.2 c.cw
    hden' hpos'
  have hT := (Iv.mem_ofRat c.Tn hTd').1
  unfold cellOK at hok
  simp only at hok
  rw [hθ]
  unfold Ext
  revert hok hext
  cases hE : c.ext with
  | none =>
    intro hok _
    simp only at hok
    rw [SZ.le_iff, ← fx_le_iff] at hok
    have := plain_sound hδ hI
    unfold Cfg.T; simp only [add_zero]
    linarith
  | some p =>
    obtain ⟨n, sg, kn, kd⟩ := p
    intro hok hext
    simp only [Bool.and_eq_true] at hok hext
    obtain ⟨hk1, hk2⟩ := hok
    rw [SZ.le_iff, ← fx_le_iff] at hk1 hk2
    have hkd : 0 < kd := Nat.blt_eq.mp hext.1
    have hkk : kd ≤ kn := Nat.ble_eq.mp hext.2
    have hcn := cisPi_sound (SZ.ofNat (n * (2 * a + 1))) b
    have e2 : π * (SZ.ofNat (n * (2 * a + 1))).r / b = n * θm := by
      simp only [hθm, SZ.r_ofNat]; push_cast; ring
    rw [e2] at hcn
    have hκ := Iv.mem_ofRat (SZ.ofNat kn) hkd
    rw [SZ.r_ofNat] at hκ
    have hκ1 : (1 : ℝ) ≤ (kn : ℝ) / kd := by
      rw [le_div_iff₀ (by exact_mod_cast hkd)]; simp; exact_mod_cast hkk
    have b1 := ext_sound hδ hI n sg hκ (by linarith) hcn.1 hcn.2
    have b2 := ext_sound hδ hI n sg Iv.mem_one zero_le_one hcn.1 hcn.2
    unfold Cfg.T
    dsimp only
    rw [mul_max_of_nonneg _ _ (by positivity : (0 : ℝ) ≤ 2 * n)]
    simp only [one_mul] at b2
    have hA := le_trans b1 (le_trans hk1 hT)
    have hB := le_trans b2 (le_trans hk2 hT)
    rcases le_total (2 * (n : ℝ) * ((kn : ℝ) / kd * (sigR sg * cos (n * (θm + δ)))))
        (2 * n * (sigR sg * cos (n * (θm + δ)))) with h | h
    · rw [max_eq_right h]; linarith
    · rw [max_eq_left h]; linarith

theorem bisect_sound (c : Cfg) (hwf : c.wf = true) : ∀ fuel a k, bisect c fuel a k = true →
    ∀ u : ℝ, (a : ℝ) / 2 ^ k ≤ u → u ≤ (a + 1 : ℝ) / 2 ^ k → c.Good (π * u) := by
  intro fuel
  induction fuel with
  | zero => intro a k h u h1 h2; exact cellOK_sound c hwf a k h u h1 h2
  | succ f ih =>
    intro a k h u h1 h2
    simp only [bisect, Bool.or_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨hl, hr⟩
    · exact cellOK_sound c hwf a k h u h1 h2
    · have e1 : ((2 * a : ℕ) : ℝ) / 2 ^ (k + 1) = (a : ℝ) / 2 ^ k := by
        push_cast; rw [pow_succ]; field_simp
      have e2 : ((2 * a + 1 : ℕ) + 1 : ℝ) / 2 ^ (k + 1) = (a + 1 : ℝ) / 2 ^ k := by
        push_cast; rw [pow_succ]; field_simp; ring
      rcases le_total u (((2 * a + 1 : ℕ) : ℝ) / 2 ^ (k + 1)) with hu | hu
      · apply ih (2 * a) (k + 1) hl u (by rw [e1]; exact h1)
        have : ((2 * a : ℕ) + 1 : ℝ) = ((2 * a + 1 : ℕ) : ℝ) := by push_cast; ring
        rw [this]; exact hu
      · exact ih (2 * a + 1) (k + 1) hr u hu (by rw [e2]; exact h2)

theorem rangeOK_sound (c : Cfg) (fuel k : ℕ) : ∀ m a, rangeOK c fuel k a m = true →
    ∀ i, a ≤ i → i < a + m → bisect c fuel i k = true := by
  intro m
  induction m with
  | zero => intro a _ i h1 h2; omega
  | succ m ih =>
    intro a h i h1 h2
    simp only [rangeOK, Bool.and_eq_true] at h
    rcases Nat.eq_or_lt_of_le h1 with e | lt
    · rw [← e]; exact h.1
    · exact ih (a + 1) h.2 i lt (by omega)

/-- **Soundness of the half-circle check.**  If the program accepts, the inequality holds at every
`θ ∈ [0, π]` (where no factor vanishes). -/
theorem full_sound (c : Cfg) (hwf : c.wf = true) (fuel k : ℕ) (h : rangeOK c fuel k 0 (2 ^ k) = true)
    (θ : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ π) : c.Good θ := by
  set u := θ / π
  have hθ : θ = π * u := by simp only [u]; field_simp
  have hu0 : 0 ≤ u := div_nonneg h0 pi_pos.le
  have hu1 : u ≤ 1 := by rw [div_le_one pi_pos]; exact h1
  have h2k : (0 : ℝ) < 2 ^ k := by positivity
  have hNk : 0 < 2 ^ k := by positivity
  set i := min (⌊u * 2 ^ k⌋₊) (2 ^ k - 1)
  have hi : i < 2 ^ k := by simp only [i]; omega
  have hb := rangeOK_sound c fuel k (2 ^ k) 0 h i (Nat.zero_le _) (by omega)
  rw [hθ]
  apply bisect_sound c hwf fuel i k hb u
  · rw [div_le_iff₀ h2k]
    have hil : i ≤ ⌊u * 2 ^ k⌋₊ := min_le_left _ _
    calc (i : ℝ) ≤ (⌊u * 2 ^ k⌋₊ : ℕ) := by exact_mod_cast hil
      _ ≤ u * 2 ^ k := Nat.floor_le (by positivity)
  · rw [le_div_iff₀ h2k]
    rcases le_total (⌊u * 2 ^ k⌋₊) (2 ^ k - 1) with hc | hc
    · have : i = ⌊u * 2 ^ k⌋₊ := min_eq_left hc
      rw [this]; exact (Nat.lt_floor_add_one _).le
    · have : i = 2 ^ k - 1 := min_eq_right hc
      rw [this]
      have : ((2 ^ k - 1 : ℕ) : ℝ) + 1 = 2 ^ k := by
        rw [Nat.cast_sub (Nat.one_le_two_pow), Nat.cast_pow]; push_cast; ring
      rw [this]; nlinarith

end BoydTeam.T6
