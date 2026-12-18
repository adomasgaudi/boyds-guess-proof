import GodelMonodromy.BoydClean.Reciprocal.AlternativeCollar
import GodelMonodromy.BoydClean.Reciprocal.ConformalMaximum

namespace BoydClean.Reciprocal
open Polynomial Filter Finset Metric Set
open scoped Topology
noncomputable section

def jouk (z : ℂ) : ℂ := z + z⁻¹

theorem jouk_inv (z : ℂ) : jouk z⁻¹ = jouk z := by simp [jouk, add_comm]

/-- A symmetric compact cut, represented on the inside disk. -/
structure MixedDomain (E : Set ℂ) : Prop where
  compact : IsCompact E
  zero : 0 ∉ E
  inv : ∀ z ∈ E, z⁻¹ ∈ E
  meets : (E ∩ ball 0 1).Nonempty
  conn : IsPreconnected (ball 0 1 \ E)

namespace MixedDomain
variable {E : Set ℂ} (d : MixedDomain E)

include d in
theorem image_compact : IsCompact (jouk '' E) :=
  d.compact.image_of_continuousOn (continuousOn_id.add
    (continuousOn_id.inv₀ (fun _ hz h => d.zero (h ▸ hz))))

include d in
theorem avoids {z : ℂ} (hz : z ∉ E) (hz0 : z ≠ 0) : jouk z ∉ jouk '' E := by
  rintro ⟨w, hw, he⟩
  have hw0 : w ≠ 0 := fun h => d.zero (h ▸ hw)
  have he' : (w - z) * (w * z - 1) = 0 := by
    unfold jouk at he
    field_simp at he
    linear_combination he
  rcases mul_eq_zero.mp he' with h | h
  · exact hz (sub_eq_zero.mp h ▸ hw)
  · exact hz ((eq_inv_of_mul_eq_one_right (sub_eq_zero.mp h)).symm ▸ d.inv w hw)

include d in
theorem separate {U : Set ℂ} (hu : IsCompact U) (hne : U ⊆ Eᶜ) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ z ∈ U, z ≠ 0 → ∀ y ∈ jouk '' E, δ ≤ ‖jouk z - y‖ := by
  let f (p : ℂ × ℂ) := ‖p.1 ^ 2 + 1 - p.1 * p.2‖ / (1 + ‖p.1‖)
  have hc : Continuous f := by unfold f; fun_prop (disch := intro x; positivity)
  by_cases hn : (U ×ˢ (jouk '' E)).Nonempty
  · obtain ⟨⟨z, y⟩, h, hm⟩ := (hu.prod d.image_compact).exists_isMinOn hn hc.continuousOn
    refine ⟨f (z,y), ?_, ?_⟩
    · change 0 < ‖z ^ 2 + 1 - z * y‖ / (1 + ‖z‖)
      refine div_pos (norm_pos_iff.mpr ?_) (by positivity)
      by_cases hz : z = 0
      · simp [hz]
      rw [show z ^ 2 + 1 - z * y = z * (jouk z - y) by unfold jouk; field_simp]
      exact mul_ne_zero hz (sub_ne_zero.mpr fun he => d.avoids (hne h.1) hz (he ▸ h.2))
    · intro w hw hw0 x hx
      refine le_trans (show f (z,y) ≤ f (w,x) from hm ⟨hw,hx⟩) ?_
      change ‖w ^ 2 + 1 - w * x‖ / (1 + ‖w‖) ≤ _
      rw [show w ^ 2 + 1 - w * x = w * (jouk w - x) by unfold jouk; field_simp,
        norm_mul, div_le_iff₀ (by positivity)]
      nlinarith [norm_nonneg (jouk w - x)]
  · exact ⟨1, zero_lt_one, fun w hw _ x hx => (hn ⟨(w,x), hw, hx⟩).elim⟩

/-- A test is normalized at infinity. Its order-m pole is removed using z^m.
Only the values along the free arcs need analytic reflection. -/
structure Test (E : Set ℂ) (m : ℕ) (s : ℝ) where
  f : ℂ → ℂ
  diff : DifferentiableOn ℂ f (ball 0 1 \ E)
  zero : f 0 = 1
  small : ∀ x ∈ E, ∀ᶠ z in 𝓝[ball 0 1 \ E] x, ‖f z‖ ≤ (s * ‖z‖) ^ m
  reflect : ∀ x : ℂ, ‖x‖ = 1 → x ∉ E → ∃ H : ℂ → ℂ, AnalyticAt ℂ H x ∧
    ∀ᶠ z in 𝓝 x, (‖z‖ < 1 → H z = f z / z ^ m) ∧
      (1 < ‖z‖ → H z = f z⁻¹ / (z⁻¹) ^ m)

include d in
set_option maxHeartbeats 650000 in
theorem capacity_of_test {m : ℕ} {s : ℝ} (hm : 0 < m) (hs : 0 ≤ s)
    (a : Test E m s) : CapacityLE (jouk '' E) s := by
  by_cases hi : (jouk '' E).Finite
  · exact capacityLE_finite hi hs
  let W := ball (0 : ℂ) 1 \ E
  let V := interior {z : ℂ | z ∈ W → ‖a.f z‖ ≤ (s * ‖z‖) ^ m}
  have hv : E ⊆ V := by
    intro x hx
    unfold V
    rw [mem_interior_iff_mem_nhds]
    exact eventually_nhdsWithin_iff.mp (a.small x hx)
  obtain ⟨U, ho, hz, hu, hc, hfront, hgap⟩ :=
    mixed_collar d.compact d.zero d.inv d.meets isOpen_interior hv
  have hUW : U ⊆ W := fun _ h => ⟨hu h, hc (subset_closure h)⟩
  obtain ⟨δ, hδ, hsep⟩ := d.separate (isCompact_of_isClosed_isBounded isClosed_closure
    (isBounded_ball.subset hu).closure) hc
  intro t ht
  by_contra hbad
  push Not at hbad
  have ht0 := hs.trans_lt ht
  obtain ⟨k, hn, hk⟩ := select_power hm hδ hs ht
  let n := m * k
  obtain ⟨v, hvi, hdist⟩ := fekete_bound d.image_compact hi ht0 hbad hn
  let q (z : ℂ) := ∏ i, (z ^ 2 + 1 - z * v i)
  have hq : Differentiable ℂ q := by unfold q; fun_prop
  have hfac (z : ℂ) (hz : z ≠ 0) (i : Fin n) :
      z ^ 2 + 1 - z * v i = z * (jouk z - v i) := by unfold jouk; field_simp
  have hne (z : ℂ) (hz : z ∉ E) : q z ≠ 0 := by
    by_cases hz0 : z = 0
    · simp [q, hz0]
    apply prod_ne_zero_iff.mpr
    intro i _
    rw [hfac z hz0 i]
    exact mul_ne_zero hz0 (sub_ne_zero.mpr fun he => d.avoids hz hz0 (he ▸ hvi i))
  let F (z : ℂ) := a.f z ^ k / q z
  have hF : DifferentiableOn ℂ F W :=
    (a.diff.pow k).div hq.differentiableOn fun z h => hne z h.2
  let B := n * s ^ n / (δ * t ^ (n - 1))
  have hB : B < 1 := (div_lt_one (by positivity)).mpr hk
  suffices hh : ‖F 0‖ ≤ B by
    have hu : F 0 = 1 := by simp [F, a.zero, q]
    rw [hu, norm_one] at hh
    exact hB.not_ge hh
  have bound (x : ℂ) (hx : x ∈ V) : ∀ᶠ z in 𝓝[U] x, ‖F z‖ ≤ B := by
    filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hx), self_mem_nhdsWithin]
      with z hvz hzU
    have hz0 : z ≠ 0 := fun h => by
      have hh := (show z ∈ W → ‖a.f z‖ ≤ (s * ‖z‖) ^ m from interior_subset hvz) (hUW hzU)
      norm_num [h, a.zero, hm.ne'] at hh
    have hh := hdist (jouk z) δ hδ (hsep z (subset_closure hzU) hz0)
    have he : ‖q z‖ = ‖z‖ ^ n * ∏ i, ‖jouk z - v i‖ := by
      simp only [n, q, norm_prod, norm_pow, hfac z hz0, norm_mul, prod_mul_distrib, prod_const,
        card_univ, Fintype.card_fin]
    have hsmall : ‖a.f z‖ ≤ (s * ‖z‖) ^ m :=
      (show z ∈ W → _ from interior_subset hvz) (hUW hzU)
    unfold F B
    rw [norm_div, norm_pow, div_le_div_iff₀ (norm_pos_iff.mpr (hne z (hUW hzU).2))
      (by positivity), he]
    calc
      _ ≤ ((s * ‖z‖) ^ m) ^ k * ((n : ℝ) * ∏ i, ‖jouk z - v i‖) :=
        mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hsmall k) hh
          (by positivity) (by positivity)
      _ = _ := by rw [← pow_mul, mul_pow]; unfold n; ring
  obtain ⟨y, hy, hvy⟩ := hfront
  refine mixed_max ho hu hz (hF.mono hUW)
    ⟨W, hUW, isOpen_ball.sdiff d.compact.isClosed, d.conn, hF⟩ ⟨y, hy, bound y hvy⟩ ?_
  intro x hx
  by_cases hxv : x ∈ V
  · exact Or.inl (bound x hxv)
  right
  obtain ⟨hx1, he⟩ := hgap x hx hxv
  have hx0 : x ≠ 0 := norm_ne_zero_iff.mp (by rw [hx1]; exact one_ne_zero)
  obtain ⟨H, hH, hr⟩ := a.reflect x hx1 (hc hx.1)
  let R (z : ℂ) := ∏ i, (jouk z - v i)
  have hR : AnalyticAt ℂ R x := by
    unfold R jouk
    fun_prop (disch := assumption)
  have hRn : R x ≠ 0 := prod_ne_zero_iff.mpr fun i _ =>
    sub_ne_zero.mpr fun h => d.avoids (hc hx.1) hx0 (h ▸ hvi i)
  have heq (z : ℂ) (hz : z ≠ 0) :
      F z = (a.f z / z ^ m) ^ k / R z := by
    have heq' : q z = z ^ n * R z := by
      simp only [q, hfac z hz, prod_mul_distrib, prod_const, card_univ, Fintype.card_fin, R, n]
    unfold F
    rw [heq', div_pow, ← pow_mul, div_div]
  refine ⟨fun z => H z ^ k / R z, (hH.pow _).div hR hRn, ?_, ?_⟩
  · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds hr,
      mem_nhdsWithin_of_mem_nhds (continuousAt_id.eventually_ne hx0)] with z hz h hz0
    rw [h.1 (by simpa [mem_ball] using hu hz), heq z hz0]
  · filter_upwards [he, hr, continuousAt_id.eventually_ne hx0] with z h h' hz0
    refine ⟨hx1, fun hgt => ⟨h.1 hgt, ?_⟩, h.2⟩
    rw [h'.2 hgt, heq z⁻¹ (inv_ne_zero hz0), show R z⁻¹ = R z by simp [R, jouk_inv]]

end MixedDomain
end
end BoydClean.Reciprocal
