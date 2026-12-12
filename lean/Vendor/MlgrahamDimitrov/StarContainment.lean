-- Vendored from github.com/mlgraham/lean-eval-dimitrov-submission, commit 661e66a9 (2026-08-27),
-- file dimitrov/Submission/StarContainment.lean. Apache License 2.0 (see LICENSE in this folder).
-- Changes: import paths Submission.* -> Vendor.MlgrahamDimitrov.*; port fixes for Lean 4.36 are marked PORT.
import Vendor.MlgrahamDimitrov.Scaling
import Vendor.MlgrahamDimitrov.ArmBridge

/-!
# A hedgehog sits inside a scaled omitted set

Everything the capacity side of the argument needs, in one containment:

> a hedgehog with `N` distinct spike directions and spikes of length at most `R` is contained in
> `R·4^{−1/N} · (omitted set of an exterior map)`.

Two steps, both already built: each spike lies on the segment to `R·e^{iθ}` in its own direction
(`EquilateralReduction.hedgehog_subset_star`), and the equilateral star of arms `4^{1/N}` in those
directions is swallowed by an omitted set (`ArmBridge.armMatchingInput`). Dilating by `R·4^{−1/N}`
turns the second into the first.

**No Riemann mapping theorem, and no Schwarz lemma.** The earlier route compared conformal radii —
which needs a Riemann map of the hedgehog to exist before anything can be said about it. This route
never mentions the hedgehog's own map: it hands the Pólya argument the *containing* set, whose map is
an explicit formula.
-/

open Set Metric Complex Finset
open scoped Topology

namespace LeanEval.StarContainment

open LeanEval.Hedgehog LeanEval.Scaling LeanEval.ExtRiemann
open LeanEval.EquilateralReduction LeanEval.FaberGeneral

/-- **The containment.** -/
theorem exists_scaled_omitted {ι : Type} [Fintype ι] [Nonempty ι] (b : ι → ℂ) {R : ℝ} (hR : 0 < R)
    (hbb : ∀ j, ‖b j‖ ≤ R) :
    ∃ (n : ℕ) (zs : Fin n → ℂ) (p : Fin n → ℝ),
      (∀ j, ‖zs j‖ = 1) ∧ (∀ j, 0 < p j) ∧ (∑ j, p j = 2) ∧
      hedgehog b ⊆ dil
        ((R / (4 : ℝ) ^ ((1 : ℝ) /
          (((Finset.univ.image fun j => (b j).arg).card : ℕ) : ℝ)) : ℝ) : ℂ) (omitted zs p) := by
  classical
  set A : Finset ℝ := Finset.univ.image fun j : ι => (b j).arg with hA
  set N : ℕ := A.card with hN
  have hmemA : ∀ j : ι, (b j).arg ∈ A := fun j =>
    Finset.mem_image.mpr ⟨j, Finset.mem_univ j, rfl⟩
  have hNpos : 0 < N := by
    obtain ⟨j⟩ := ‹Nonempty ι›
    exact Finset.card_pos.mpr ⟨(b j).arg, hmemA j⟩
  -- enumerate the directions, in order
  set e := A.orderIsoOfFin (rfl : A.card = N) with he
  set θ : Fin N → ℝ := fun k => (e k : ℝ) with hθdef
  have hθ : ∀ j : ι, ∃ k : Fin N, θ k = (b j).arg := by
    intro j
    obtain ⟨k, hk⟩ := e.surjective ⟨(b j).arg, hmemA j⟩
    exact ⟨k, by show ((e k : ℝ)) = (b j).arg; rw [hk]⟩
  have hθmono : StrictMono θ := fun a b hab => e.strictMono hab
  have hθmem : ∀ k, θ k ∈ Set.Ioc (-Real.pi) Real.pi := by
    intro k
    have hmem : (θ k) ∈ A := (e k).2
    rw [hA] at hmem
    obtain ⟨j, -, hj⟩ := Finset.mem_image.1 hmem
    rw [← hj]
    exact Complex.arg_mem_Ioc _
  -- the two containments
  have hsub1 : hedgehog b ⊆ hedgehog (fun k => (R : ℂ) * unitStar θ k) :=
    hedgehog_subset_star hR hbb hθ
  obtain ⟨zs, p, hzs, hp, hsum, hsub2⟩ := ArmBridge.armMatchingInput hNpos θ hθmono hθmem
  refine ⟨N, zs, p, hzs, hp, hsum, ?_⟩
  set c : ℝ := (4 : ℝ) ^ ((1 : ℝ) / (N : ℝ)) with hc
  have hc0 : 0 < c := Real.rpow_pos_of_pos (by norm_num) _
  set t : ℝ := R / c with ht
  have ht0 : 0 < t := by rw [ht]; positivity
  have htc : ((t : ℝ) : ℂ) * ((c : ℝ) : ℂ) = ((R : ℝ) : ℂ) := by
    have : t * c = R := by rw [ht]; field_simp
    rw [← Complex.ofReal_mul, this]
  -- the star of arm `R` is the dilated star of arm `c`
  have hstar : hedgehog (fun k => (R : ℂ) * unitStar θ k)
      = dil ((t : ℝ) : ℂ) (hedgehog (fun k => (c : ℂ) * unitStar θ k)) := by
    rw [dil_hedgehog]
    congr 1
    funext k
    rw [← mul_assoc, htc]
  refine hsub1.trans ?_
  rw [hstar]
  exact Set.image_mono hsub2

end LeanEval.StarContainment
