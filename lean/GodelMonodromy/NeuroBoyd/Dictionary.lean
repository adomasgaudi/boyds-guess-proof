import GodelMonodromy.SchinzelZassenhaus.He

/-!
# Integer recurrent networks and the Boyd machinery: the dictionary

AI-written (12 Dec 2026), unrefereed.  Note: `neuro/STAGE1-NOTE.md`.

An *integer linear recurrent network* on `n` neurons is the map `x ↦ W x` with `W : Matrix (Fin n) (Fin n) ℤ`
(quantised weights, linear units).  Its *modes* are the complex roots (with multiplicity) of the characteristic
polynomial `χ_W ∈ ℤ[X]`, its *growth rate* `ρ(W)` is the largest modulus of a mode (= the house of `χ_W`), and its
*entropy* is `log M(χ_W)` (Mahler measure).

Proved here (no `sorry`, no new axioms):
* `card_modes`              : there are exactly `n` modes.
* `mem_modes_iff`           : `z` is a mode iff some nonzero complex state `v` has `W v = z v`.
* `orbit_norm`              : such a state grows exactly at rate `|z|`: `‖W^t v‖ = |z|^t ‖v‖`.
* `mahler_eq_prod`          : `M(χ_W) = ∏ max(1, |z|)` over the modes.
* `mahler_le_pow_unstable`  : `M(χ_W) ≤ max(1, ρ)^u`, `u` = number of unstable modes (`|z| > 1`).
* `decay_forces_growth`     : `det W ≠ 0` and a decaying mode (`|z| < 1`) ⇒ a growing mode (`|z| > 1`).
* `kronecker_dichotomy`     : `ρ(W) ≤ 1` ⟺ every mode is `0` or a root of unity
                              ⟺ `∃ p > 0, (W (W^p − 1))^n = 0` (eventually periodic up to a unipotent part).
* `rho_pow_two_mul_ge_two`  : (He's theorem, Lean-proved in `SchinzelZassenhaus/He.lean`) a nonzero mode whose
                              minimal polynomial is non-reciprocal forces `ρ(W)^(2n) ≥ 2`.
* `boyd_rnn`                : CONDITIONAL on `BoydBound c d k` for the relevant `(d, k)`: a network that is not
                              eventually periodic has `ρ(W)^n ≥ c` (Boyd's guess: `c = θ^{3/2}`).
-/

namespace NeuroBoyd

open Polynomial Matrix

variable {n : ℕ}

/-- An integer linear recurrent network on `n` neurons. -/
abbrev IntRNN (n : ℕ) := Matrix (Fin n) (Fin n) ℤ

/-- The weight matrix over `ℂ`. -/
noncomputable def Wc (W : IntRNN n) : Matrix (Fin n) (Fin n) ℂ := W.map (Int.castRingHom ℂ)

/-- Characteristic polynomial over `ℂ`. -/
noncomputable def chi (W : IntRNN n) : ℂ[X] := W.charpoly.map (Int.castRingHom ℂ)

/-- The modes (eigenvalues with multiplicity). -/
noncomputable def modes (W : IntRNN n) : Multiset ℂ := (chi W).roots

/-- Growth rate = house of the characteristic polynomial. -/
noncomputable def rho (W : IntRNN n) : ℝ := (((modes W).map (fun z => ‖z‖₊)).sup : NNReal)

/-- Entropy of the network: Mahler measure of `χ_W`. -/
noncomputable def mahler (W : IntRNN n) : ℝ := (chi W).mahlerMeasure

/-- Number of unstable (growing) modes. -/
noncomputable def unstable (W : IntRNN n) : ℕ := ((modes W).filter (fun z => 1 < ‖z‖)).card

/-- Number of stable (decaying) modes: Boyd's `k` when `χ_W` is irreducible. -/
noncomputable def stable (W : IntRNN n) : ℕ := ((modes W).filter (fun z => ‖z‖ < 1)).card

lemma chi_eq (W : IntRNN n) : chi W = (Wc W).charpoly := (Matrix.charpoly_map W (Int.castRingHom ℂ)).symm

lemma chi_monic (W : IntRNN n) : (chi W).Monic := W.charpoly_monic.map _

lemma chi_ne_zero (W : IntRNN n) : chi W ≠ 0 := (chi_monic W).ne_zero

lemma chi_natDegree (W : IntRNN n) : (chi W).natDegree = n := by
  rw [chi, W.charpoly_monic.natDegree_map, Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]

theorem card_modes (W : IntRNN n) : (modes W).card = n := by
  rw [modes, IsAlgClosed.card_roots_eq_natDegree, chi_natDegree]

lemma norm_le_rho {W : IntRNN n} {z : ℂ} (hz : z ∈ modes W) : ‖z‖ ≤ rho W := by
  have : ‖z‖₊ ≤ ((modes W).map (fun z => ‖z‖₊)).sup := Multiset.le_sup (Multiset.mem_map_of_mem _ hz)
  exact_mod_cast this

lemma rho_nonneg (W : IntRNN n) : 0 ≤ rho W := NNReal.coe_nonneg _

lemma rho_le_of_forall {W : IntRNN n} {B : NNReal} (h : ∀ z ∈ modes W, ‖z‖₊ ≤ B) : rho W ≤ B := by
  have : ((modes W).map (fun z => ‖z‖₊)).sup ≤ B := by
    refine Multiset.sup_le.2 ?_
    intro b hb
    obtain ⟨z, hz, rfl⟩ := Multiset.mem_map.1 hb
    exact h z hz
  exact_mod_cast this

/-! ## Modes are eigenvalues; orbits grow at rate `|z|` -/

lemma scalar_sub_mulVec (A : Matrix (Fin n) (Fin n) ℂ) (z : ℂ) (v : Fin n → ℂ) :
    (Matrix.scalar (Fin n) z - A) *ᵥ v = z • v - A *ᵥ v := by
  ext i; simp [Matrix.sub_mulVec, Matrix.scalar_apply]

theorem mem_modes_iff (W : IntRNN n) (z : ℂ) :
    z ∈ modes W ↔ ∃ v : Fin n → ℂ, v ≠ 0 ∧ Wc W *ᵥ v = z • v := by
  rw [modes, mem_roots (chi_ne_zero W), IsRoot.def, chi_eq, Matrix.eval_charpoly,
    ← Matrix.exists_mulVec_eq_zero_iff]
  simp only [scalar_sub_mulVec, sub_eq_zero, eq_comm]

lemma pow_mulVec_of_eigen {A : Matrix (Fin n) (Fin n) ℂ} {v : Fin n → ℂ} {z : ℂ}
    (h : A *ᵥ v = z • v) (t : ℕ) : (A ^ t) *ᵥ v = z ^ t • v := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [pow_succ, ← Matrix.mulVec_mulVec, h, Matrix.mulVec_smul, ih, smul_smul, pow_succ, mul_comm]

/-- **Growth of an orbit.** A mode `z` with eigenstate `v` grows (or decays) exactly at rate `|z|`. -/
theorem orbit_norm {W : IntRNN n} {v : Fin n → ℂ} {z : ℂ} (h : Wc W *ᵥ v = z • v) (t : ℕ) :
    ‖(Wc W ^ t) *ᵥ v‖ = ‖z‖ ^ t * ‖v‖ := by
  rw [pow_mulVec_of_eigen h t, norm_smul, norm_pow]

/-! ## Mahler measure (entropy) and unstable modes -/

theorem mahler_eq_prod (W : IntRNN n) : mahler W = ((modes W).map (fun z => max 1 ‖z‖)).prod := by
  rw [mahler, mahlerMeasure_eq_leadingCoeff_mul_prod_roots, (chi_monic W).leadingCoeff, norm_one,
    one_mul, modes]

lemma prod_max_le_pow_filter (s : Multiset ℂ) {B : ℝ} (hB : 1 ≤ B) (h : ∀ z ∈ s, ‖z‖ ≤ B) :
    (s.map (fun z => max 1 ‖z‖)).prod ≤ B ^ (s.filter (fun z => 1 < ‖z‖)).card := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    have ih' := ih (fun z hz => h z (Multiset.mem_cons_of_mem hz))
    have ha := h a (Multiset.mem_cons_self a s)
    have h0 : 0 ≤ (s.map (fun z => max 1 ‖z‖)).prod :=
      Multiset.prod_nonneg (fun x hx => by
        obtain ⟨z, -, rfl⟩ := Multiset.mem_map.1 hx; exact le_trans zero_le_one (le_max_left _ _))
    rw [Multiset.map_cons, Multiset.prod_cons]
    by_cases h1 : 1 < ‖a‖
    · rw [Multiset.filter_cons, if_pos h1, Multiset.card_add, Multiset.card_singleton, add_comm,
        pow_succ, max_eq_right h1.le]
      calc ‖a‖ * (s.map (fun z => max 1 ‖z‖)).prod = (s.map (fun z => max 1 ‖z‖)).prod * ‖a‖ :=
            mul_comm _ _
        _ ≤ _ := mul_le_mul ih' ha (norm_nonneg _) (pow_nonneg (by linarith) _)
    · rw [Multiset.filter_cons, if_neg h1, zero_add, max_eq_left (not_lt.1 h1), one_mul]
      exact ih'

/-- **Entropy is carried by the unstable modes.** `M(χ_W) ≤ max(1, ρ)^u`. -/
theorem mahler_le_pow_unstable (W : IntRNN n) : mahler W ≤ (max 1 (rho W)) ^ unstable W := by
  rw [mahler_eq_prod, unstable]
  exact prod_max_le_pow_filter _ (le_max_left _ _)
    (fun z hz => le_trans (norm_le_rho hz) (le_max_right _ _))

/-! ## Volume: decay must be paid for by growth -/

lemma norm_prod_le_one (t : Multiset ℂ) (h : ∀ z ∈ t, ‖z‖ ≤ 1) : ‖t.prod‖ ≤ 1 := by
  induction t using Multiset.induction_on with
  | empty => simp
  | cons a t ih =>
    rw [Multiset.prod_cons, norm_mul]
    exact mul_le_one₀ (h a (Multiset.mem_cons_self a t)) (norm_nonneg _)
      (ih (fun z hz => h z (Multiset.mem_cons_of_mem hz)))

lemma prod_norm_le_of_mem (s : Multiset ℂ) (h : ∀ z ∈ s, ‖z‖ ≤ 1) {z₀ : ℂ} (hz₀ : z₀ ∈ s) :
    ‖s.prod‖ ≤ ‖z₀‖ := by
  obtain ⟨t, rfl⟩ := Multiset.exists_cons_of_mem hz₀
  rw [Multiset.prod_cons, norm_mul]
  exact mul_le_of_le_one_right (norm_nonneg _)
    (norm_prod_le_one t (fun z hz => h z (Multiset.mem_cons_of_mem hz)))

lemma det_Wc (W : IntRNN n) : (Wc W).det = ((W.det : ℤ) : ℂ) := by
  rw [Wc, ← RingHom.mapMatrix_apply, ← RingHom.map_det]; rfl

lemma prod_modes (W : IntRNN n) : (modes W).prod = ((W.det : ℤ) : ℂ) := by
  rw [← det_Wc, Matrix.det_eq_prod_roots_charpoly, modes, chi_eq]

/-- **Decay forces growth.** If `W` is nonsingular, the product of the moduli of the modes is the integer
`|det W| ≥ 1`, so a decaying mode (`|z| < 1`) forces a growing one (`|z| > 1`). -/
theorem decay_forces_growth (W : IntRNN n) (hdet : W.det ≠ 0) {z₀ : ℂ} (hz₀ : z₀ ∈ modes W)
    (hdec : ‖z₀‖ < 1) : ∃ z ∈ modes W, 1 < ‖z‖ := by
  by_contra hcon
  push_neg at hcon
  have h1 := prod_norm_le_of_mem (modes W) hcon hz₀
  rw [prod_modes, Complex.norm_intCast] at h1
  have h2 : (1 : ℝ) ≤ |(W.det : ℝ)| := by exact_mod_cast Int.one_le_abs hdet
  linarith

/-! ## Kronecker dichotomy: non-expanding ⟺ eventually periodic -/

/-- A mode is *periodic* if it is `0` or a root of unity. -/
def PeriodicMode (z : ℂ) : Prop := z = 0 ∨ ∃ p, 0 < p ∧ z ^ p = 1

lemma mem_aroots_iff {W : IntRNN n} {z : ℂ} : z ∈ W.charpoly.aroots ℂ ↔ z ∈ modes W := by
  rw [aroots, modes, chi, algebraMap_int_eq]

lemma mahler_eq_one_of_rho_le_one {W : IntRNN n} (h : rho W ≤ 1) : mahler W = 1 := by
  rw [mahler_eq_prod]
  have : (modes W).map (fun z => max 1 ‖z‖) = (modes W).map (fun _ => (1 : ℝ)) :=
    Multiset.map_congr rfl (fun z hz => max_eq_left (le_trans (norm_le_rho hz) h))
  rw [this, Multiset.map_const', Multiset.prod_replicate, one_pow]

theorem periodic_of_rho_le_one {W : IntRNN n} (h : rho W ≤ 1) {z : ℂ} (hz : z ∈ modes W) :
    PeriodicMode z := by
  by_cases h0 : z = 0
  · exact Or.inl h0
  · exact Or.inr (pow_eq_one_of_mahlerMeasure_eq_one (mahler_eq_one_of_rho_le_one h) h0
      (mem_aroots_iff.2 hz))

theorem rho_le_one_of_periodic {W : IntRNN n} (h : ∀ z ∈ modes W, PeriodicMode z) : rho W ≤ 1 := by
  have := rho_le_of_forall (W := W) (B := 1) (fun z hz => by
    rcases h z hz with rfl | ⟨p, hp, hzp⟩
    · simp
    · have h1 : ‖z‖ = 1 := by
        have : ‖z‖ ^ p = 1 := by rw [← norm_pow, hzp, norm_one]
        exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.ne').1 this
      rw [← NNReal.coe_le_coe, coe_nnnorm, h1]; simp)
  simpa using this

lemma exists_common_period (s : Multiset ℂ) (h : ∀ z ∈ s, PeriodicMode z) :
    ∃ p, 0 < p ∧ ∀ z ∈ s, z = 0 ∨ z ^ p = 1 := by
  induction s using Multiset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | cons a s ih =>
    obtain ⟨p, hp, hs⟩ := ih (fun z hz => h z (Multiset.mem_cons_of_mem hz))
    rcases h a (Multiset.mem_cons_self a s) with ha | ⟨q, hq, haq⟩
    · refine ⟨p, hp, fun z hz => ?_⟩
      rcases Multiset.mem_cons.1 hz with rfl | hz
      · exact Or.inl ha
      · exact hs z hz
    · refine ⟨p * q, Nat.mul_pos hp hq, fun z hz => ?_⟩
      rcases Multiset.mem_cons.1 hz with rfl | hz
      · right; rw [mul_comm, pow_mul, haq, one_pow]
      · rcases hs z hz with h0 | h1
        · exact Or.inl h0
        · right; rw [pow_mul, h1, one_pow]

lemma prod_X_sub_C_dvd_pow (s : Multiset ℂ) (Q : ℂ[X]) (h : ∀ z ∈ s, X - C z ∣ Q) :
    (s.map (fun z => X - C z)).prod ∣ Q ^ s.card := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rw [Multiset.map_cons, Multiset.prod_cons, Multiset.card_cons, pow_succ, mul_comm (Q ^ _)]
    exact mul_dvd_mul (h a (Multiset.mem_cons_self a s))
      (ih (fun z hz => h z (Multiset.mem_cons_of_mem hz)))

lemma mapMatrix_injective :
    Function.Injective ((Int.castRingHom ℂ).mapMatrix : Matrix (Fin n) (Fin n) ℤ → _) := by
  intro A B hAB
  ext i j
  have := congrFun (congrFun hAB i) j
  simpa using this

/-- Periodic modes ⇒ the network is eventually periodic up to a unipotent part:
`(W (W^p − 1))^n = 0` for some period `p > 0` (Cayley–Hamilton). -/
theorem eventually_periodic_of_periodic {W : IntRNN n} (h : ∀ z ∈ modes W, PeriodicMode z) :
    ∃ p, 0 < p ∧ (W * (W ^ p - 1)) ^ n = 0 := by
  obtain ⟨p, hp, hz⟩ := exists_common_period (modes W) h
  refine ⟨p, hp, ?_⟩
  set Q : ℂ[X] := X * (X ^ p - 1) with hQ
  have hdvd : chi W ∣ Q ^ n := by
    have hsplit := C_leadingCoeff_mul_prod_multiset_X_sub_C
      (p := chi W) (IsAlgClosed.card_roots_eq_natDegree)
    rw [(chi_monic W).leadingCoeff, C_1, one_mul] at hsplit
    rw [← hsplit]
    have key := prod_X_sub_C_dvd_pow (modes W) Q (fun z hzm => ?_)
    · rw [card_modes] at key; exact key
    rw [dvd_iff_isRoot, IsRoot.def, hQ]
    rcases hz z hzm with h0 | h1
    · simp [h0]
    · simp [h1]
  obtain ⟨r, hr⟩ := hdvd
  have hC : (Wc W * (Wc W ^ p - 1)) ^ n = 0 := by
    have : aeval (Wc W) (Q ^ n) = 0 := by
      rw [hr, map_mul, chi_eq, Matrix.aeval_self_charpoly, zero_mul]
    simpa [hQ] using this
  apply mapMatrix_injective
  rw [map_zero, map_pow, map_mul, map_sub, map_pow, map_one]
  exact hC

/-- Converse: an eventually periodic network has only periodic modes. -/
theorem periodic_of_eventually_periodic {W : IntRNN n} {p m : ℕ} (hp : 0 < p)
    (h : (W * (W ^ p - 1)) ^ m = 0) {z : ℂ} (hz : z ∈ modes W) : PeriodicMode z := by
  obtain ⟨v, hv, hWv⟩ := (mem_modes_iff W z).1 hz
  have hA : (Wc W * (Wc W ^ p - 1)) *ᵥ v = (z * (z ^ p - 1)) • v := by
    rw [← Matrix.mulVec_mulVec, Matrix.sub_mulVec, Matrix.one_mulVec, pow_mulVec_of_eigen hWv,
      Matrix.mulVec_sub, Matrix.mulVec_smul, hWv]
    ext i; simp [smul_eq_mul]; ring
  have hm : (Wc W * (Wc W ^ p - 1)) ^ m = 0 := by
    have := congrArg (Int.castRingHom ℂ).mapMatrix h
    rw [map_zero, map_pow, map_mul, map_sub, map_pow, map_one] at this
    exact this
  have h0 := pow_mulVec_of_eigen hA m
  rw [hm, Matrix.zero_mulVec] at h0
  have hc : (z * (z ^ p - 1)) ^ m = 0 := by
    rcases smul_eq_zero.1 h0.symm with hc | hc
    · exact hc
    · exact absurd hc hv
  have hc0 : z * (z ^ p - 1) = 0 := by
    by_contra hne; exact pow_ne_zero m hne hc
  rcases mul_eq_zero.1 hc0 with h1 | h1
  · exact Or.inl h1
  · exact Or.inr ⟨p, hp, sub_eq_zero.1 h1⟩

/-- **Kronecker dichotomy for integer networks.**  For `W` with integer weights, the following are equivalent:
(i) `ρ(W) ≤ 1` (no exponential growth); (ii) every mode is `0` or a root of unity;
(iii) `(W (W^p − 1))^n = 0` for some period `p > 0` (eventually periodic up to a unipotent part). -/
theorem kronecker_dichotomy (W : IntRNN n) :
    (rho W ≤ 1 ↔ ∀ z ∈ modes W, PeriodicMode z) ∧
    ((∀ z ∈ modes W, PeriodicMode z) ↔ ∃ p, 0 < p ∧ (W * (W ^ p - 1)) ^ n = 0) :=
  ⟨⟨fun h _ hz => periodic_of_rho_le_one h hz, rho_le_one_of_periodic⟩,
   ⟨eventually_periodic_of_periodic,
    fun ⟨_, hp, h⟩ _ hz => periodic_of_eventually_periodic hp h hz⟩⟩

/-! ## The arithmetic of a single mode -/

lemma aeval_charpoly_mode {W : IntRNN n} {z : ℂ} (hz : z ∈ modes W) : aeval z W.charpoly = 0 := by
  have := (mem_roots (chi_ne_zero W)).1 hz
  rw [IsRoot.def, chi, eval_map] at this
  rw [aeval_def, algebraMap_int_eq]
  exact this

lemma isIntegral_of_mode {W : IntRNN n} {z : ℂ} (hz : z ∈ modes W) : IsIntegral ℤ z :=
  ⟨W.charpoly, W.charpoly_monic, by rw [← aeval_def]; exact aeval_charpoly_mode hz⟩

lemma minpoly_dvd_charpoly {W : IntRNN n} {z : ℂ} (hz : z ∈ modes W) : minpoly ℤ z ∣ W.charpoly :=
  minpoly.isIntegrallyClosed_dvd (isIntegral_of_mode hz) (aeval_charpoly_mode hz)

/-- Every conjugate of a mode is a mode. -/
lemma minpoly_aroots_le {W : IntRNN n} {z : ℂ} (hz : z ∈ modes W) :
    (minpoly ℤ z).aroots ℂ ≤ modes W := by
  have h := Polynomial.map_dvd (algebraMap ℤ ℂ) (minpoly_dvd_charpoly hz)
  have hne : W.charpoly.map (algebraMap ℤ ℂ) ≠ 0 := by
    rw [algebraMap_int_eq]; exact chi_ne_zero W
  have := roots.le_of_dvd hne h
  rwa [modes, chi, ← algebraMap_int_eq]

lemma minpoly_natDegree_le {W : IntRNN n} {z : ℂ} (hz : z ∈ modes W) :
    (minpoly ℤ z).natDegree ≤ n := by
  have := natDegree_le_of_dvd (minpoly_dvd_charpoly hz) W.charpoly_monic.ne_zero
  rwa [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin] at this

/-- From a mode `β` with `c ≤ |β|^d`, `c > 1`, `d ≤ N`, get `c ≤ ρ(W)^N`. -/
lemma rho_pow_ge_of_conj {W : IntRNN n} {β : ℂ} (hβ : β ∈ modes W) {c : ℝ} (hc : 1 < c) {d : ℕ}
    {N : ℕ} (hd : d ≤ N) (h : c ≤ ‖β‖ ^ d) : c ≤ rho W ^ N := by
  have h1 : 1 ≤ ‖β‖ := by
    by_contra hlt
    push_neg at hlt
    have : ‖β‖ ^ d ≤ 1 := pow_le_one₀ (norm_nonneg _) hlt.le
    linarith
  calc c ≤ ‖β‖ ^ d := h
    _ ≤ ‖β‖ ^ N := pow_le_pow_right₀ h1 hd
    _ ≤ rho W ^ N := pow_le_pow_left₀ (norm_nonneg _) (norm_le_rho hβ) _

/-! ## Unconditional quantised growth (He's theorem, Lean-proved in `SchinzelZassenhaus/He.lean`) -/

/-- **Time-irreversible modes force growth.**  If an integer network has a nonzero mode `z` whose minimal
polynomial is non-reciprocal (its conjugates are not closed under `z ↦ 1/z`), then `ρ(W)^(2n) ≥ 2`: over `n` steps
the network grows by at least `√2`. -/
theorem rho_pow_two_mul_ge_two {W : IntRNN n} {z : ℂ} (hz : z ∈ modes W) (h0 : z ≠ 0)
    (hrec : (minpoly ℤ z).reverse ≠ minpoly ℤ z ∧ (minpoly ℤ z).reverse ≠ -minpoly ℤ z) :
    2 ≤ rho W ^ (2 * n) := by
  obtain ⟨β, hβ, h2⟩ := GodelMonodromy.He.exists_root_pow_ge_two (isIntegral_of_mode hz) h0 hrec
  exact rho_pow_ge_of_conj (Multiset.mem_of_le (minpoly_aroots_le hz) hβ) one_lt_two
    (Nat.mul_le_mul_left 2 (minpoly_natDegree_le hz)) h2

/-! ## Boyd's guess, read for networks (CONDITIONAL) -/

/-- `BoydBound c d k`: every nonzero algebraic integer that is not a root of unity, of degree `d`, with exactly `k`
conjugates strictly inside the unit circle, has a conjugate `β` with `|β|^d ≥ c`.  Boyd's guess (1985) is
`BoydBound (θ^{3/2}) d k` for all `d, k`, `θ³ = θ + 1`.  Status of each `(d, k)`: `neuro/STAGE1-NOTE.md`. -/
def BoydBound (c : ℝ) (d k : ℕ) : Prop :=
  ∀ z : ℂ, IsIntegral ℤ z → z ≠ 0 → (¬ ∃ p, 0 < p ∧ z ^ p = 1) → (minpoly ℤ z).natDegree = d →
    (((minpoly ℤ z).aroots ℂ).filter (fun β => ‖β‖ < 1)).card = k →
    ∃ β ∈ (minpoly ℤ z).aroots ℂ, c ≤ ‖β‖ ^ d

/-- One mode, with its own `(d, k)`: `d` = size of the smallest rational invariant sub-network carrying it,
`k` = number of decaying modes of that sub-network. -/
theorem boyd_mode {W : IntRNN n} {c : ℝ} (hc : 1 < c) {z : ℂ} (hz : z ∈ modes W) (h0 : z ≠ 0)
    (hnp : ¬ ∃ p, 0 < p ∧ z ^ p = 1)
    (hB : BoydBound c (minpoly ℤ z).natDegree
      (((minpoly ℤ z).aroots ℂ).filter (fun β => ‖β‖ < 1)).card) :
    c ≤ rho W ^ n := by
  obtain ⟨β, hβ, h⟩ := hB z (isIntegral_of_mode hz) h0 hnp rfl rfl
  exact rho_pow_ge_of_conj (Multiset.mem_of_le (minpoly_aroots_le hz) hβ) hc
    (minpoly_natDegree_le hz) h

/-- **Quantised growth law (conditional on Boyd for degrees `≤ n`).**  An `n`-neuron integer network that is not
eventually periodic grows by at least `c` every `n` steps: `ρ(W)^n ≥ c`.  With `c = θ^{3/2}` this is Boyd's guess. -/
theorem boyd_rnn {W : IntRNN n} {c : ℝ} (hc : 1 < c) (hB : ∀ d ≤ n, ∀ k, BoydBound c d k)
    (hW : ¬ ∃ p, 0 < p ∧ (W * (W ^ p - 1)) ^ n = 0) : c ≤ rho W ^ n := by
  have hnp : ¬ ∀ z ∈ modes W, PeriodicMode z := fun h => hW ((kronecker_dichotomy W).2.1 h)
  push_neg at hnp
  obtain ⟨z, hz, hzp⟩ := hnp
  have h0 : z ≠ 0 := fun h => hzp (Or.inl h)
  have hnr : ¬ ∃ p, 0 < p ∧ z ^ p = 1 := fun h => hzp (Or.inr h)
  exact boyd_mode hc hz h0 hnr (hB _ (minpoly_natDegree_le hz) _)

end NeuroBoyd
