import GodelMonodromy.BoydClean.Reciprocal.MixedTest
import GodelMonodromy.BoydClean.Reciprocal.ConformalTrace
import GodelMonodromy.BoydClean.Reciprocal.ConformalGap
import GodelMonodromy.BoydClean.Reciprocal.HalisteScale
import GodelMonodromy.BoydClean.Reciprocal.HalisteSchwarz
import GodelMonodromy.BoydClean.Reciprocal.RobinsonTest

namespace BoydClean.Reciprocal
open Polynomial Filter Finset Metric Set
open scoped Topology ComplexConjugate
noncomputable section

/-- All approach values over the cut lie on the indicated circle arcs. -/
def LandsOn (P : ℤ[X]) (f : ℂ → ℂ) (E S : Set ℂ) : Prop :=
  ∀ x ∈ E, ∀ V : Set ℂ, IsOpen V → S ⊆ V → ∀ᶠ z in 𝓝[slitDomain P] x, f z ∈ V

variable {E S : Set ℂ} {P : ℤ[X]} {f : ℂ → ℂ}

theorem mixed_transfer (d : MixedDomain E) (hn : radialCuts P ⊆ E)
    (hu : ball 0 1 \ E = slitDomain P)
    (hf : DifferentiableOn ℂ f (slitDomain P)) (hb : BijOn f (slitDomain P) (ball 0 1))
    (h0 : f 0 = 0) (hd : deriv f 0 ≠ 0) (hc : ∀ z ∈ slitDomain P, f (conj z) = conj (f z))
    (hl : LandsOn P f E S) (hs : ∀ z ∈ S, ‖z‖ = 1) (hi : ∀ z ∈ S, z⁻¹ ∈ S)
    {r : ℝ} (hr : 0 ≤ r) (ht : CapacityLE S r) :
    CapacityLE (jouk '' E) (((needleTips P).map singleCapacity).prod * r ^ 2) := by
  apply CapacityLE.mono (a := ‖deriv f 0‖ * r ^ 2) _ (Set.Subset.refl _)
    (mul_le_mul_of_nonneg_right (slit_deriv_bound hf hb.mapsTo h0) (sq_nonneg _))
  intro b hbr
  have hd0 := norm_pos_iff.mpr hd
  obtain ⟨s, hrs, hsb⟩ := exists_between (show r ^ 2 < b / ‖deriv f 0‖ by
    rw [lt_div_iff₀ hd0, mul_comm]; exact hbr)
  obtain ⟨p, hp, hm, hpS⟩ := capacityLE_joukowski_unit hs hi hr ht s hrs
  let V := interior {w : ℂ | ‖p.eval (jouk w)‖ < s ^ p.natDegree}
  have hVS : S ⊆ V := by
    intro w hw
    have hw0 : w ≠ 0 := norm_ne_zero_iff.mp ((hs _ hw).trans_ne one_ne_zero)
    have hcont : ContinuousAt (fun z => ‖p.eval (jouk z)‖) w :=
      (p.continuous.continuousAt.comp (continuousAt_id.add (continuousAt_id.inv₀ hw0))).norm
    exact mem_interior_iff_mem_nhds.mpr (hcont (gt_mem_nhds (hpS _ ⟨w, hw, rfl⟩)))
  let g := slitTest f
  let A (z : ℂ) := ∑ i ∈ Finset.range (p.natDegree + 1),
    p.coeff i * g z ^ i * z ^ (p.natDegree - i)
  have hg := slitTest_diff hf hb h0 hd
  have hA : DifferentiableOn ℂ A (slitDomain P) := by
    unfold A g
    fun_prop
  have hA0 : A 0 = ((deriv f 0)⁻¹) ^ p.natDegree := by
    unfold A g
    rw [Finset.sum_range_succ, Finset.sum_eq_zero, hp.coeff_natDegree]
    · simp [slitTest_zero]
    · intro i hi
      rw [zero_pow (Nat.sub_pos_of_lt (Finset.mem_range.mp hi)).ne', mul_zero]
  have hne : A 0 ≠ 0 := by rw [hA0]; exact pow_ne_zero _ (inv_ne_zero hd)
  have he (z : ℂ) (hz : z ≠ 0) :
      A z = p.eval (jouk (f z)) * z ^ p.natDegree := by
    rw [show jouk (f z) = g z / z from (slitTest_div h0 hz).symm, eval_eq_sum_range, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    rw [pow_sub₀ z hz (Nat.le_of_lt_succ (Finset.mem_range.mp hi)), div_pow]
    ring
  have htest (z : ℂ) (hz : z ≠ 0) :
      A z / A 0 / z ^ p.natDegree = p.eval (jouk (f z)) / A 0 := by
    rw [he z hz]
    field_simp
  have hs0 := (sq_nonneg r).trans_lt hrs
  refine d.capacity_of_test hm (mul_nonneg hd0.le hs0.le)
    ⟨fun z => A z / A 0, by rw [hu]; exact hA.div_const _, div_self hne, ?_, ?_⟩ b
    (by rw [mul_comm]; exact (lt_div_iff₀ hd0).mp hsb)
  · intro x hx
    rw [hu]
    have hx0 : x ≠ 0 := fun h => d.zero (h ▸ hx)
    filter_upwards [hl x hx V isOpen_interior hVS,
      mem_nhdsWithin_of_mem_nhds (continuousAt_id.eventually_ne hx0)] with z hz hz0
    have hsmall : ‖p.eval (jouk (f z))‖ < s ^ p.natDegree := interior_subset hz
    rw [norm_div, he z hz0, hA0, norm_mul, norm_pow, norm_pow, norm_inv, inv_pow, div_inv_eq_mul,
      mul_pow, mul_pow]
    exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hsmall.le
      (by positivity : 0 ≤ ‖z‖ ^ p.natDegree)) (by positivity : 0 ≤ ‖deriv f 0‖ ^ p.natDegree)).trans_eq (by ring)
  · intro x hx hxe
    have hx0 : x ≠ 0 := norm_ne_zero_iff.mp (hx.trans_ne one_ne_zero)
    obtain ⟨H, hH, hgap⟩ := reflected_gap hf hb.mapsTo
      (fun _ hz => disk_map_norm_ge (isOpen_slitDomain P) (fun _ h => h.1)
        (zero_mem_slitDomain P) hf hb h0 hd hz) hc hx (fun h => hxe (hn h))
    refine ⟨fun z => p.eval (H z) / A 0, ?_, ?_⟩
    · exact ((p.differentiable.analyticAt _).comp hH).div analyticAt_const hne
    · filter_upwards [hgap, continuousAt_id.eventually_ne hx0] with z h hz
      exact ⟨fun hlt => by rw [h.1 hlt, htest z hz]; rfl,
        fun hgt => by rw [h.2 hgt, htest z⁻¹ (inv_ne_zero hz)]; rfl⟩

end
end BoydClean.Reciprocal
#print axioms BoydClean.Reciprocal.mixed_transfer
