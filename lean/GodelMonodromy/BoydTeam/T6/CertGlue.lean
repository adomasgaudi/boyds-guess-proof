/-
T6 (AI-only, unrefereed, 12 Dec 2026).  From the half-circle check to statements about the entire function
`F(z) = ∏_q Φ_q(z)^{m_q}`, `m_q = N c_q` (`N` a common multiple of the denominators):

* `circle_bound` : if the program accepts the configuration `c` (radius `ρ`, threshold `T`, extra term `Ext`),
  then for EVERY real `θ`:  `‖F(ρ e^{iθ})‖ ≤ exp(N (T - Ext(θ)))`.
  (Reduction of `θ` to `[0, π]` by periodicity and complex conjugation; if some `Φ_q` vanishes at the point,
  `F = 0` there.)
* `norm_F_mono` : `‖F(r e^{iθ})‖ ≤ ‖F(R e^{iθ})‖` for `1 ≤ r ≤ R` (each factor `|re^{iθ} - ζ|` grows with `r`).
* `cyclo_ne_zero_of_norm_ne_one` : `Φ_q(z) ≠ 0` when `‖z‖ ≠ 1`.
-/
import GodelMonodromy.BoydTeam.T6.CellSound
import GodelMonodromy.BoydTeam.T6.Cyclo

namespace BoydTeam.T6

open Complex Polynomial

/-- `F(z) = ∏_{(q,num,den)} Φ_q(z)^{(N/den)·num}`. -/
noncomputable def Fc (N : ℕ) (cw : CertW) (z : ℂ) : ℂ :=
  (cw.map (fun e => (cyclotomic e.1 ℂ).eval z ^ (N / e.2.2 * e.2.1))).prod

/-- `W(z) = Σ c_q log ‖Φ_q(z)‖`. -/
noncomputable def Wlog (cw : CertW) (z : ℂ) : ℝ :=
  (cw.map (fun e => ((e.2.1 : ℝ) / e.2.2) * Real.log ‖(cyclotomic e.1 ℂ).eval z‖)).sum

/-- Data conditions: every `q ≥ 1`, every weight positive, every denominator divides `N`. -/
def CwOK (N : ℕ) (cw : CertW) : Prop := 0 < N ∧ ∀ e ∈ cw, 0 < e.1 ∧ 0 < e.2.1 ∧ 0 < e.2.2 ∧ e.2.2 ∣ N

theorem norm_Fc_of_ne (N : ℕ) (cw : CertW) (hcw : CwOK N cw) (z : ℂ)
    (hne : ∀ e ∈ cw, (cyclotomic e.1 ℂ).eval z ≠ 0) :
    ‖Fc N cw z‖ = Real.exp (N * Wlog cw z) := by
  obtain ⟨hN, hcw⟩ := hcw
  unfold Fc Wlog
  induction cw with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.prod_cons, List.sum_cons, norm_mul, norm_pow]
    rw [ih (fun e' he' => hne e' (List.mem_cons_of_mem _ he')) (fun e' he' => hcw e' (List.mem_cons_of_mem _ he'))]
    obtain ⟨_, _, hd, hdN⟩ := hcw e (by simp)
    have hpos : 0 < ‖(cyclotomic e.1 ℂ).eval z‖ := norm_pos_iff.mpr (hne e (by simp))
    have hm : ((N / e.2.2 * e.2.1 : ℕ) : ℝ) = N * ((e.2.1 : ℝ) / e.2.2) := by
      rw [Nat.cast_mul, Nat.cast_div hdN (by exact_mod_cast hd.ne')]
      field_simp
    rw [← Real.exp_log hpos, ← Real.exp_nat_mul, Real.exp_log hpos, ← Real.exp_add, hm]
    congr 1; ring

theorem Fc_eq_zero (N : ℕ) (cw : CertW) (hcw : CwOK N cw) (z : ℂ) (e : ℕ × ℕ × ℕ) (he : e ∈ cw)
    (h0 : (cyclotomic e.1 ℂ).eval z = 0) : Fc N cw z = 0 := by
  unfold Fc
  apply List.prod_eq_zero
  rw [List.mem_map]
  refine ⟨e, he, ?_⟩
  obtain ⟨hN, hcw⟩ := hcw
  obtain ⟨_, hnum, hd, hdN⟩ := hcw e he
  have : 0 < N / e.2.2 := Nat.div_pos (Nat.le_of_dvd hN hdN) hd
  rw [h0]; exact zero_pow (by positivity)

theorem Fc_conj (N : ℕ) (cw : CertW) (z : ℂ) : ‖Fc N cw ((starRingEnd ℂ) z)‖ = ‖Fc N cw z‖ := by
  unfold Fc
  induction cw with
  | nil => simp
  | cons e l ih => simp only [List.map_cons, List.prod_cons, norm_mul, norm_pow, cyclo_conj, ih]

/-- `Wc` (sum over factors) is `Wlog` (sum of `log ‖Φ_q‖`). -/
theorem Wc_eq_Wlog (cw : CertW) (hcw : ∀ e ∈ cw, 0 < e.1) (ρ θ : ℝ)
    (hpos : ∀ e ∈ cw, ∀ j ∈ coprimes e.1, 0 < fac ρ θ (ang e.1 j)) :
    Wc ρ θ cw = Wlog cw ((ρ : ℂ) * exp (θ * I)) := by
  unfold Wc Wlog
  induction cw with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih (fun e' he' => hcw e' (List.mem_cons_of_mem _ he'))
      (fun e' he' => hpos e' (List.mem_cons_of_mem _ he')), Wq_eq e.1 (hcw e (by simp)) ρ θ (hpos e (by simp))]
    ring

/-- A zero factor at the point makes `Φ_q` vanish there. -/
theorem cyclo_zero_of_fac (q : ℕ) (hq : 0 < q) (ρ θ : ℝ) (j : ℕ) (hj : j ∈ coprimes q)
    (h : ¬ 0 < fac ρ θ (ang q j)) : (cyclotomic q ℂ).eval ((ρ : ℂ) * exp (θ * I)) = 0 := by
  have h0 : fac ρ θ (ang q j) = 0 := by
    have := norm_sq_sub_exp ρ θ (ang q j)
    have : 0 ≤ fac ρ θ (ang q j) := by rw [← this]; positivity
    linarith [not_lt.mp h]
  have hsq := norm_cyclo_sq q hq ρ θ
  have hmem : j ∈ (Finset.range q).filter (fun j => Nat.gcd j q = 1) := by
    unfold coprimes at hj
    simp only [List.mem_filter, List.mem_range, beq_iff_eq] at hj
    simp [hj.1, hj.2]
  rw [Finset.prod_eq_zero hmem h0] at hsq
  have : ‖(cyclotomic q ℂ).eval ((ρ : ℂ) * exp (θ * I))‖ = 0 := by
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hsq; exact this
  exact norm_eq_zero.mp this

/-- Reduction of an angle to `[0, π]`. -/
theorem angle_reduce (θ : ℝ) : ∃ θ' : ℝ, 0 ≤ θ' ∧ θ' ≤ Real.pi ∧
    (exp (θ * I) = exp (θ' * I) ∨ exp (θ * I) = (starRingEnd ℂ) (exp (θ' * I))) ∧
    ∀ n : ℕ, Real.cos (n * θ) = Real.cos (n * θ') := by
  set k : ℤ := ⌊θ / (2 * Real.pi)⌋
  set θ1 := θ - k * (2 * Real.pi)
  have hpi := Real.pi_pos
  have h1 : 0 ≤ θ1 := by
    have := Int.floor_le (θ / (2 * Real.pi))
    rw [le_div_iff₀ (by positivity)] at this
    simp only [θ1]; linarith
  have h2 : θ1 < 2 * Real.pi := by
    have := Int.lt_floor_add_one (θ / (2 * Real.pi))
    rw [div_lt_iff₀ (by positivity)] at this
    simp only [θ1]; nlinarith
  have hexp : exp (θ * I) = exp (θ1 * I) := by
    have : (θ : ℂ) * I = (θ1 : ℂ) * I + (k : ℂ) * (2 * Real.pi * I) := by simp only [θ1]; push_cast; ring
    rw [this, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
  have hcos : ∀ n : ℕ, Real.cos (n * θ) = Real.cos (n * θ1) := by
    intro n
    have : (n : ℝ) * θ = n * θ1 + ((n : ℤ) * k : ℤ) * (2 * Real.pi) := by simp only [θ1]; push_cast; ring
    rw [this, Real.cos_add_int_mul_two_pi]
  rcases le_or_gt θ1 Real.pi with h3 | h3
  · exact ⟨θ1, h1, h3, Or.inl hexp, hcos⟩
  · refine ⟨2 * Real.pi - θ1, by linarith, by linarith, Or.inr ?_, ?_⟩
    · rw [hexp, ← Complex.exp_conj]
      have : (starRingEnd ℂ) (((2 * Real.pi - θ1 : ℝ) : ℂ) * I) = (θ1 : ℂ) * I + (-1 : ℤ) * (2 * Real.pi * I) := by
        rw [map_mul, Complex.conj_ofReal, Complex.conj_I]; push_cast; ring
      rw [this, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]
    · intro n
      rw [hcos n]
      have : (n : ℝ) * (2 * Real.pi - θ1) = -(n * θ1) + (n : ℤ) * (2 * Real.pi) := by push_cast; ring
      rw [this, Real.cos_add_int_mul_two_pi, Real.cos_neg]

theorem Ext_cos (e : ExtP) (θ θ' : ℝ) (h : ∀ n : ℕ, Real.cos (n * θ) = Real.cos (n * θ')) :
    Ext e θ = Ext e θ' := by
  unfold Ext
  rcases e with _ | ⟨n, sg, kn, kd⟩
  · rfl
  · simp only [h n]

/-- **Circle bound.**  If the program accepts `c`, then `‖F(ρ e^{iθ})‖ ≤ exp(N (T - Ext θ))` for all real `θ`. -/
theorem circle_bound (c : Cfg) (hwf : c.wf = true) (fuel k : ℕ) (h : rangeOK c fuel k 0 (2 ^ k) = true)
    (N : ℕ) (hcw : CwOK N c.cw) (θ : ℝ) :
    ‖Fc N c.cw ((c.ρ : ℂ) * exp (θ * I))‖ ≤ Real.exp (N * (c.T - Ext c.ext θ)) := by
  obtain ⟨θ', h0, h1, hexp, hcos⟩ := angle_reduce θ
  have hF : ‖Fc N c.cw ((c.ρ : ℂ) * exp (θ * I))‖ = ‖Fc N c.cw ((c.ρ : ℂ) * exp (θ' * I))‖ := by
    rcases hexp with e | e
    · rw [e]
    · rw [e, ← Fc_conj N c.cw]; congr 2; simp [Complex.conj_ofReal]
  rw [hF, Ext_cos c.ext θ θ' hcos]
  by_cases hpos : ∀ e ∈ c.cw, ∀ j ∈ coprimes e.1, 0 < fac c.ρ θ' (ang e.1 j)
  · have hgood := full_sound c hwf fuel k h θ' h0 h1 hpos
    have hq : ∀ e ∈ c.cw, 0 < e.1 := fun e he => (hcw.2 e he).1
    rw [Wc_eq_Wlog c.cw hq c.ρ θ' hpos] at hgood
    have hne : ∀ e ∈ c.cw, (cyclotomic e.1 ℂ).eval ((c.ρ : ℂ) * exp (θ' * I)) ≠ 0 := by
      intro e he h0'
      have hsq := norm_cyclo_sq e.1 (hq e he) c.ρ θ'
      rw [h0', norm_zero, zero_pow (by norm_num)] at hsq
      have := Finset.prod_pos (fun j (hj : j ∈ (Finset.range e.1).filter (fun j => Nat.gcd j e.1 = 1)) =>
        hpos e he j (by
          unfold coprimes
          simp only [Finset.mem_filter, Finset.mem_range] at hj
          simp [List.mem_filter, List.mem_range, hj.1, hj.2]))
      linarith
    rw [norm_Fc_of_ne N c.cw hcw _ hne]
    apply Real.exp_le_exp.mpr
    have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
    nlinarith
  · push Not at hpos
    obtain ⟨e, he, j, hj, hle⟩ := hpos
    have hz := cyclo_zero_of_fac e.1 (hcw.2 e he).1 c.ρ θ' j hj (not_lt.mpr hle)
    rw [Fc_eq_zero N c.cw hcw _ e he hz, norm_zero]
    exact (Real.exp_pos _).le

/-- Concatenation of cell ranges (lets a check be split into several kernel declarations). -/
theorem rangeOK_append (c : Cfg) (fuel k : ℕ) : ∀ m a n,
    rangeOK c fuel k a (m + n) = (rangeOK c fuel k a m && rangeOK c fuel k (a + m) n) := by
  intro m
  induction m with
  | zero => intro a n; simp [rangeOK]
  | succ m ih =>
    intro a n
    rw [show m + 1 + n = (m + n) + 1 by omega]
    simp only [rangeOK, ih (a + 1) n, Bool.and_assoc]
    rw [show a + 1 + m = a + (m + 1) by omega]

/-- Each factor grows with the radius beyond 1. -/
theorem fac_mono {r R θ α : ℝ} (h1 : 1 ≤ r) (h2 : r ≤ R) : fac r θ α ≤ fac R θ α := by
  unfold fac
  have := Real.cos_le_one (θ - α)
  nlinarith

theorem norm_cyclo_mono (q : ℕ) (hq : 0 < q) {r R : ℝ} (h1 : 1 ≤ r) (h2 : r ≤ R) (θ : ℝ) :
    ‖(cyclotomic q ℂ).eval ((r : ℂ) * exp (θ * I))‖ ≤ ‖(cyclotomic q ℂ).eval ((R : ℂ) * exp (θ * I))‖ := by
  have a := norm_cyclo_sq q hq r θ
  have b := norm_cyclo_sq q hq R θ
  have hle : ‖(cyclotomic q ℂ).eval ((r : ℂ) * exp (θ * I))‖ ^ 2 ≤
      ‖(cyclotomic q ℂ).eval ((R : ℂ) * exp (θ * I))‖ ^ 2 := by
    rw [a, b]
    apply Finset.prod_le_prod₀
    · intro j _; rw [← norm_sq_sub_exp]; positivity
    · intro j _; exact fac_mono h1 h2
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) (norm_nonneg _) (by norm_num)).mp hle

theorem norm_Fc_mono (N : ℕ) (cw : CertW) (hcw : ∀ e ∈ cw, 0 < e.1) {r R : ℝ} (h1 : 1 ≤ r) (h2 : r ≤ R)
    (θ : ℝ) : ‖Fc N cw ((r : ℂ) * exp (θ * I))‖ ≤ ‖Fc N cw ((R : ℂ) * exp (θ * I))‖ := by
  unfold Fc
  induction cw with
  | nil => simp
  | cons e l ih =>
    simp only [List.map_cons, List.prod_cons, norm_mul, norm_pow]
    apply mul_le_mul
    · exact pow_le_pow_left₀ (norm_nonneg _) (norm_cyclo_mono e.1 (hcw e (by simp)) h1 h2 θ) _
    · exact ih (fun e' he' => hcw e' (List.mem_cons_of_mem _ he'))
    · exact norm_nonneg _
    · positivity

/-- Roots of cyclotomic polynomials lie on the unit circle. -/
theorem cyclo_ne_zero_of_norm_ne_one (q : ℕ) (hq : 0 < q) (z : ℂ) (hz : ‖z‖ ≠ 1) :
    (cyclotomic q ℂ).eval z ≠ 0 := by
  rw [cyclo_eval q hq]
  rw [Finset.prod_ne_zero_iff]
  intro j _ h
  apply hz
  rw [sub_eq_zero.mp h]
  have : (2 * Real.pi * I * (j / q) : ℂ) = ((2 * Real.pi * j / q : ℝ) : ℂ) * I := by push_cast; ring
  rw [this, Complex.norm_exp_ofReal_mul_I]

end BoydTeam.T6
