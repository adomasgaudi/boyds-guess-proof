import Mathlib
import GodelMonodromy.Defs.ProductLiar

/-!
# The doubled liar in product semantics (explore/MANDELBROT-LIAR.md, Theorem A)

Sentence: `σ ≡ ¬(coin_p ∧ Tσ ∧ Tσ)` read in product semantics (strong conjunction
`x ⊗ y = x * y`, negation `1 - x`, a constant `coin_p` of value `p`).
One revision step sends the value `x` of `σ` to `f p x = 1 - p * x ^ 2`.

What is checked here, for `0 ≤ p ≤ 1` and every start value `x₀ ∈ [0,1]`:
* `f p` is affinely conjugate to `z ↦ z ^ 2 + c` with `c = -p` (`conj`);
* two revision steps factor as `f (f x) - x = -(A x) * (B x)` (`two_step`),
  `A x = p x² + x - 1` (fixed points), `B x = p² x² - p x + 1 - p` (the 2-cycle);
* the even revision stages converge, to a fixed point of `f ∘ f` (`even_converge`);
* if `p ≤ 3/4` the limit is a fixed point of `f` (`below_threshold`);
* if `3/4 < p ≤ 1` and `x₀` is not the fixed point, the limit lies on the
  genuine 2-cycle, never on the fixed point (`above_threshold`);
* at `p = 1` (the doubled classical liar) the stages converge to the Boolean
  oscillation `0, 1, 0, 1, …`, phase decided by `x₀² + x₀ < 1` or `> 1`
  (`classical_liar_low`, `classical_liar_high`).
No `sorry`, no new axioms. Definitions live in `GodelMonodromy/Defs/ProductLiar.lean`;
the frozen statements of the headline theorems are in `Challenge/ProductLiar.lean`.
-/

namespace GodelMonodromy.ProductLiar

open Filter Topology Set

/-- Conjugacy with the Mandelbrot family: with `z = -p x`, one revision step is `z ↦ z² + c`, `c = -p`. -/
theorem conj (p x : ℝ) : -p * f p x = (-p * x) ^ 2 + (-p) := by unfold f; ring

/-- Two-step identity. -/
theorem two_step (p x : ℝ) : g p x - x = -(A p x) * (B p x) := by unfold g f A B; ring

/-- Fixed points of `f` are exactly the zeros of `A`. -/
theorem f_fixed_iff (p x : ℝ) : f p x = x ↔ A p x = 0 := by
  unfold f A; constructor <;> intro h <;> linarith

/-- At `p = 1` the Boolean values form a 2-cycle `0 ↦ 1 ↦ 0`, superattracting
because the derivative `-2 p x` of `f` vanishes at `0`. -/
theorem boolean_cycle : f 1 0 = 1 ∧ f 1 1 = 0 := by unfold f; norm_num

/-- For `0 ≤ p ≤ 1`, one revision step maps `[0,1]` into `[0,1]`. -/
theorem f_mem {p x : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hx : x ∈ Icc (0:ℝ) 1) :
    f p x ∈ Icc (0:ℝ) 1 := by
  obtain ⟨h0, h1⟩ := hx
  unfold f
  have hx2 : x ^ 2 ≤ 1 := by nlinarith
  constructor <;> nlinarith [sq_nonneg x]

/-- For `0 ≤ p ≤ 1`, two revision steps map `[0,1]` into `[0,1]`. -/
theorem g_mem {p x : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hx : x ∈ Icc (0:ℝ) 1) :
    g p x ∈ Icc (0:ℝ) 1 := f_mem hp0 hp1 (f_mem hp0 hp1 hx)

/-- `f p` is antitone on `[0, ∞)`. -/
theorem f_anti {p x y : ℝ} (hp0 : 0 ≤ p) (hx : 0 ≤ x) (hxy : x ≤ y) : f p y ≤ f p x := by
  unfold f; nlinarith [mul_le_mul hxy hxy hx (le_trans hx hxy)]

/-- `f p` is strictly antitone on `[0, ∞)` when `p > 0`. -/
theorem f_strictAnti {p x y : ℝ} (hp : 0 < p) (hx : 0 ≤ x) (hxy : x < y) : f p y < f p x := by
  unfold f
  have : x ^ 2 < y ^ 2 := by nlinarith
  nlinarith

/-- For `0 ≤ p ≤ 1`, two revision steps form an increasing map on `[0,1]`. -/
theorem g_mono {p x y : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hx : x ∈ Icc (0:ℝ) 1)
    (hy : y ∈ Icc (0:ℝ) 1) (hxy : x ≤ y) : g p x ≤ g p y :=
  f_anti hp0 (f_mem hp0 hp1 hy).1 (f_anti hp0 hx.1 hxy)

/-- For `0 < p ≤ 1`, two revision steps form a strictly increasing map on `[0,1]`. -/
theorem g_strictMono {p x y : ℝ} (hp : 0 < p) (hp1 : p ≤ 1) (hx : x ∈ Icc (0:ℝ) 1)
    (hy : y ∈ Icc (0:ℝ) 1) (hxy : x < y) : g p x < g p y :=
  f_strictAnti hp (f_mem hp.le hp1 hy).1 (f_strictAnti hp hx.1 hxy)

/-- Two revision steps form a continuous map `ℝ → ℝ`. -/
theorem g_continuous (p : ℝ) : Continuous (g p) := by unfold g f; fun_prop

/-- The `(n+1)`-st even stage is `g` applied to the `n`-th. -/
theorem ev_succ (p x₀ : ℝ) (n : ℕ) : ev p x₀ (n + 1) = g p (ev p x₀ n) := by
  unfold ev; rw [Function.iterate_succ_apply']

/-- For `0 ≤ p ≤ 1` and `x₀ ∈ [0,1]`, every even stage lies in `[0,1]`. -/
theorem ev_mem {p x₀ : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hx : x₀ ∈ Icc (0:ℝ) 1) (n : ℕ) :
    ev p x₀ n ∈ Icc (0:ℝ) 1 := by
  induction n with
  | zero => simpa [ev] using hx
  | succ n ih => rw [ev_succ]; exact g_mem hp0 hp1 ih

/-- The even stages are monotone (one way or the other). -/
theorem ev_monotone_or_antitone {p x₀ : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1)
    (hx : x₀ ∈ Icc (0:ℝ) 1) : Monotone (ev p x₀) ∨ Antitone (ev p x₀) := by
  rcases le_total x₀ (g p x₀) with h | h
  · left
    apply monotone_nat_of_le_succ
    intro n
    induction n with
    | zero => simpa [ev] using h
    | succ n ih =>
      calc ev p x₀ (n + 1) = g p (ev p x₀ n) := ev_succ p x₀ n
        _ ≤ g p (ev p x₀ (n + 1)) := g_mono hp0 hp1 (ev_mem hp0 hp1 hx n) (ev_mem hp0 hp1 hx (n+1)) ih
        _ = ev p x₀ (n + 1 + 1) := (ev_succ p x₀ (n + 1)).symm
  · right
    apply antitone_nat_of_succ_le
    intro n
    induction n with
    | zero => simpa [ev] using h
    | succ n ih =>
      calc ev p x₀ (n + 1 + 1) = g p (ev p x₀ (n + 1)) := ev_succ p x₀ (n + 1)
        _ ≤ g p (ev p x₀ n) := g_mono hp0 hp1 (ev_mem hp0 hp1 hx (n+1)) (ev_mem hp0 hp1 hx n) ih
        _ = ev p x₀ (n + 1) := (ev_succ p x₀ n).symm

/-- **Convergence.** For `0 ≤ p ≤ 1` and `x₀ ∈ [0,1]`, the even revision stages converge,
monotonically, to a point `L ∈ [0,1]` with `A L * B L = 0`. -/
theorem even_converge {p x₀ : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hx : x₀ ∈ Icc (0:ℝ) 1) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ g p L = L ∧ A p L * B p L = 0 := by
  have hmem := ev_mem hp0 hp1 hx
  have hlim : ∃ L, Tendsto (ev p x₀) atTop (𝓝 L) := by
    rcases ev_monotone_or_antitone hp0 hp1 hx with hm | ha
    · exact ⟨_, tendsto_atTop_ciSup hm ⟨1, by rintro _ ⟨n, rfl⟩; exact (hmem n).2⟩⟩
    · exact ⟨_, tendsto_atTop_ciInf ha ⟨0, by rintro _ ⟨n, rfl⟩; exact (hmem n).1⟩⟩
  obtain ⟨L, hL⟩ := hlim
  have hLmem : L ∈ Icc (0:ℝ) 1 := isClosed_Icc.mem_of_tendsto hL (Eventually.of_forall hmem)
  have h1 : Tendsto (fun n => ev p x₀ (n + 1)) atTop (𝓝 L) := hL.comp (tendsto_add_atTop_nat 1)
  have h2 : Tendsto (fun n => ev p x₀ (n + 1)) atTop (𝓝 (g p L)) := by
    simp only [ev_succ]; exact ((g_continuous p).tendsto L).comp hL
  have hfix : g p L = L := tendsto_nhds_unique h2 h1
  refine ⟨L, hLmem, hL, hfix, ?_⟩
  have := two_step p L
  rw [hfix, sub_self] at this
  linarith

/-- **Below the threshold `p ≤ 3/4`:** the limit is a fixed point of `f` itself, so all
revision stages (even and odd) converge to the unique consistent value. -/
theorem below_threshold {p x₀ : ℝ} (hp0 : 0 ≤ p) (hp : p ≤ 3/4) (hx : x₀ ∈ Icc (0:ℝ) 1) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ f p L = L := by
  obtain ⟨L, hLm, hL, -, hAB⟩ := even_converge hp0 (by linarith) hx
  refine ⟨L, hLm, hL, (f_fixed_iff p L).2 ?_⟩
  rcases mul_eq_zero.1 hAB with h | h
  · exact h
  · -- B L = (p L - 1/2)² + (3/4 - p) = 0 forces p = 3/4 and p L = 1/2, i.e. L = 2/3
    have hB : B p L = (p * L - 1/2) ^ 2 + (3/4 - p) := by unfold B; ring
    have hp' : p = 3/4 := by nlinarith [sq_nonneg (p * L - 1/2)]
    have hL' : p * L = 1/2 := by
      have : (p * L - 1/2) ^ 2 = 0 := by nlinarith [sq_nonneg (p * L - 1/2)]
      have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
      linarith
    subst hp'
    have : L = 2/3 := by linarith
    subst this; unfold A; norm_num

/-- **Above the threshold `3/4 < p ≤ 1`:** unless `x₀` *is* the fixed point, the even stages
converge to a point of the genuine 2-cycle (`B L = 0`, `A L ≠ 0`), so the odd stages converge
to the other point `f L ≠ L`: the sentence oscillates forever. -/
theorem above_threshold {p x₀ : ℝ} (hp : 3/4 < p) (hp1 : p ≤ 1) (hx : x₀ ∈ Icc (0:ℝ) 1)
    (hx₀ : A p x₀ ≠ 0) :
    ∃ L ∈ Icc (0:ℝ) 1, Tendsto (ev p x₀) atTop (𝓝 L) ∧ B p L = 0 ∧ A p L ≠ 0 ∧ f p L ≠ L ∧
      f p (f p L) = L := by
  have hp0 : 0 ≤ p := by linarith
  obtain ⟨L, hLm, hL, hfix, hAB⟩ := even_converge hp0 hp1 hx
  have hmem := ev_mem hp0 hp1 hx
  -- A is strictly increasing on [0, ∞)
  have Amono : ∀ {x y : ℝ}, 0 ≤ x → x < y → A p x < A p y := by
    intro x y hx hxy; unfold A; nlinarith [mul_le_mul hxy.le hxy.le hx (le_trans hx hxy.le)]
  have hAL : A p L ≠ 0 := by
    intro hA0
    -- at a fixed point, B = 1 - 2 p L, and 2 p L > 1 because p > 3/4
    have hBL : B p L < 0 := by
      have hB : B p L = 1 - 2 * p * L := by unfold A at hA0; unfold B; nlinarith
      rw [hB]
      by_contra hcon
      have hc : 2 * p * L ≤ 1 := by linarith [not_lt.1 hcon]
      unfold A at hA0
      have h1 : p * L ^ 2 ≤ L / 2 := by nlinarith [hLm.1]
      have h2 : 2/3 ≤ L := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left h2 (by linarith : (0:ℝ) ≤ p - 3/4)]
    -- no stage ever equals L (g is injective on [0,1])
    have hne : ∀ n, ev p x₀ n ≠ L := by
      intro n
      induction n with
      | zero => intro h; apply hx₀; simp only [ev, Function.iterate_zero, id] at h; rw [h]; exact hA0
      | succ n ih =>
        intro h; rw [ev_succ] at h; apply ih
        rcases lt_trichotomy (ev p x₀ n) L with hlt | heq | hgt
        · exact absurd (h ▸ hfix ▸ g_strictMono (by linarith) hp1 (hmem n) hLm hlt) (lt_irrefl _)
        · exact heq
        · exact absurd (hfix ▸ h ▸ g_strictMono (by linarith) hp1 hLm (hmem n) hgt) (lt_irrefl _)
    -- along the orbit B ≥ 0, hence B L ≥ 0: contradiction
    have hBn : ∀ n, 0 ≤ B p (ev p x₀ n) := by
      intro n
      have hs := two_step p (ev p x₀ n)
      rw [← ev_succ] at hs
      rcases ev_monotone_or_antitone hp0 hp1 hx with hm | ha
      · have hle : ev p x₀ n < L := lt_of_le_of_ne (hm.ge_of_tendsto hL n) (hne n)
        have hA : A p (ev p x₀ n) < 0 := hA0 ▸ Amono (hmem n).1 hle
        have hinc : ev p x₀ n ≤ ev p x₀ (n+1) := hm (Nat.le_succ n)
        nlinarith
      · have hge : L < ev p x₀ n := lt_of_le_of_ne (ha.le_of_tendsto hL n) (Ne.symm (hne n))
        have hA : 0 < A p (ev p x₀ n) := hA0 ▸ Amono hLm.1 hge
        have hdec : ev p x₀ (n+1) ≤ ev p x₀ n := ha (Nat.le_succ n)
        nlinarith
    have hBcont : Continuous (B p) := by unfold B; fun_prop
    have : 0 ≤ B p L := ge_of_tendsto' ((hBcont.tendsto L).comp hL) hBn
    linarith
  refine ⟨L, hLm, hL, ?_, hAL, fun h => hAL ((f_fixed_iff p L).1 h), hfix⟩
  rcases mul_eq_zero.1 hAB with h | h
  · exact absurd h hAL
  · exact h

/-- **The doubled classical liar (`p = 1`), low phase.** If `x₀² + x₀ < 1` (i.e. `x₀ < 1/φ`),
the even stages tend to `0` (false) and the odd stages to `1` (true). -/
theorem classical_liar_low {x₀ : ℝ} (hx : x₀ ∈ Icc (0:ℝ) 1) (hlow : x₀ ^ 2 + x₀ < 1) :
    Tendsto (ev 1 x₀) atTop (𝓝 0) ∧ Tendsto (f 1 ∘ ev 1 x₀) atTop (𝓝 1) := by
  obtain ⟨L, hLm, hL, -, hAB⟩ := even_converge (p := 1) (by norm_num) le_rfl hx
  have hdec : g 1 x₀ ≤ x₀ := by
    have := two_step 1 x₀; unfold A B at this
    nlinarith [hx.1, hx.2, mul_nonneg hx.1 (sub_nonneg.2 hx.2)]
  have ha : Antitone (ev 1 x₀) := by
    rcases ev_monotone_or_antitone (p := 1) (by norm_num) le_rfl hx with hm | ha
    · -- monotone and g x₀ ≤ x₀ means constant; constant sequences are antitone
      intro m n hmn
      have hc : ∀ k, ev 1 x₀ k = x₀ := by
        intro k; induction k with
        | zero => simp [ev]
        | succ k ih =>
          rw [ev_succ, ih]
          exact le_antisymm hdec (by simpa [ev] using hm (Nat.zero_le 1))
      rw [hc m, hc n]
    · exact ha
  have hLle : L ≤ x₀ := by simpa [ev] using ha.le_of_tendsto hL 0
  have hL0 : L = 0 := by
    have hA : A 1 L ≠ 0 := by unfold A; nlinarith [hLm.1]
    have hB : B 1 L = 0 := (mul_eq_zero.1 hAB).resolve_left hA
    unfold B at hB
    have : L * (L - 1) = 0 := by nlinarith
    rcases mul_eq_zero.1 this with h | h
    · exact h
    · nlinarith
  subst hL0
  refine ⟨hL, ?_⟩
  have hfc : Continuous (f 1) := by unfold f; fun_prop
  have h := (hfc.tendsto 0).comp hL
  have e : f 1 0 = 1 := by norm_num [f]
  rw [e] at h; exact h

/-- **The doubled classical liar (`p = 1`), high phase.** If `x₀² + x₀ > 1`,
the even stages tend to `1` (true) and the odd stages to `0` (false). -/
theorem classical_liar_high {x₀ : ℝ} (hx : x₀ ∈ Icc (0:ℝ) 1) (hhigh : 1 < x₀ ^ 2 + x₀) :
    Tendsto (ev 1 x₀) atTop (𝓝 1) ∧ Tendsto (f 1 ∘ ev 1 x₀) atTop (𝓝 0) := by
  obtain ⟨L, hLm, hL, -, hAB⟩ := even_converge (p := 1) (by norm_num) le_rfl hx
  have hinc : x₀ ≤ g 1 x₀ := by
    have := two_step 1 x₀; unfold A B at this
    nlinarith [hx.1, hx.2, mul_nonneg hx.1 (sub_nonneg.2 hx.2)]
  have hm : Monotone (ev 1 x₀) := by
    rcases ev_monotone_or_antitone (p := 1) (by norm_num) le_rfl hx with hm | ha
    · exact hm
    · intro m n hmn
      have hc : ∀ k, ev 1 x₀ k = x₀ := by
        intro k; induction k with
        | zero => simp [ev]
        | succ k ih =>
          rw [ev_succ, ih]
          exact le_antisymm (by simpa [ev] using ha (Nat.zero_le 1)) hinc
      rw [hc m, hc n]
  have hLge : x₀ ≤ L := by simpa [ev] using hm.ge_of_tendsto hL 0
  have hL1 : L = 1 := by
    have hA : A 1 L ≠ 0 := by unfold A; nlinarith [hLm.1, hx.1, mul_le_mul hLge hLge hx.1 hLm.1]
    have hB : B 1 L = 0 := (mul_eq_zero.1 hAB).resolve_left hA
    unfold B at hB
    have : L * (L - 1) = 0 := by nlinarith
    rcases mul_eq_zero.1 this with h | h
    · nlinarith [hx.1]
    · linarith
  subst hL1
  refine ⟨hL, ?_⟩
  have hfc : Continuous (f 1) := by unfold f; fun_prop
  have h := (hfc.tendsto 1).comp hL
  have e : f 1 1 = 0 := by norm_num [f]
  rw [e] at h; exact h

end GodelMonodromy.ProductLiar
