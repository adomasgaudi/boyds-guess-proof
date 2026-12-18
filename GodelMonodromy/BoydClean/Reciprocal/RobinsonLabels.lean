import GodelMonodromy.BoydClean.Reciprocal.ConformalFrontier

namespace BoydClean.Reciprocal
open Polynomial Set Metric
open scoped ComplexConjugate
noncomputable section

def Regular (P : ℤ[X]) (t : ℝ) : Prop := ∀ w ∈ needleTips P, ¬ OnRay w t

variable {P : ℤ[X]} {t : ℝ}

theorem regular_add_one_iff : Regular P (t + 1) ↔ Regular P t := by
  have he : Complex.exp (((2 * Real.pi * (t + 1) : ℝ) : ℂ) * Complex.I) =
      Complex.exp (((2 * Real.pi * t : ℝ) : ℂ) * Complex.I) := by
    rw [Complex.exp_eq_exp_iff_exists_int]
    exact ⟨1, by push_cast; ring⟩
  simp only [Regular, OnRay, he]

theorem regular_add_one (h : Regular P t) : Regular P (t + 1) :=
  regular_add_one_iff.mpr h

theorem regular_sub_one (h : Regular P t) : Regular P (t - 1) :=
  regular_add_one_iff.mp (by simpa using h)

theorem regular_neg (h : Regular P t) : Regular P (-t) := by
  intro w hw he
  have hc : conj w ∈ needleTips P := by
    rw [← needleTips_conj]
    exact Multiset.mem_map.mpr ⟨w, hw, rfl⟩
  apply h _ hc
  unfold OnRay at *
  have he' := congrArg (starRingEnd ℂ) he
  simpa [← Complex.exp_conj, map_ofNat] using he'

theorem complete_labels {P : ℤ[X]} (B : ℝ → ℝ)
    (hm : ∀ s t, Regular P s → Regular P t → s < t → B s ≤ B t)
    (hc : ∀ t, Regular P t → ContinuousWithinAt B {s | Regular P s} t)
    (hp : ∀ t, Regular P t → B (t+1) = B t+1)
    (hr : ∀ t, Regular P t → B (-t) = -B t) :
    ∃ A : AngularLabels P,
      (∀ t, IsLUB (B '' {s | Regular P s ∧ s < t}) (A.left t)) ∧
      ∀ t, IsGLB (B '' {s | Regular P s ∧ t < s}) (A.right t) := by
  have hd : Dense {t | Regular P t} := regular_dense P
  let L := fun t => sSup (B '' {s | Regular P s ∧ s < t})
  let R := fun t => -L (-t)
  have hl (t : ℝ) : IsLUB (B '' {s | Regular P s ∧ s < t}) (L t) := by
    obtain ⟨u, hu, _, hu'⟩ := hd.exists_between (show t - 1 < t by linarith)
    obtain ⟨v, hv, hv', _⟩ := hd.exists_between (show t < t + 1 by linarith)
    refine isLUB_csSup ⟨B u, u, ⟨hu, hu'⟩, rfl⟩ ?_
    refine ⟨B v, ?_⟩
    rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
    exact hm _ _ hs hv (hst.trans hv')
  have hg (t : ℝ) : IsGLB (B '' {s | Regular P s ∧ t < s}) (R t) := by
    constructor
    · rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
      have hh := (hl (-t)).1 (show B (-s) ∈ B '' {s | Regular P s ∧ s < -t} from
        ⟨-s, ⟨regular_neg hs, neg_lt_neg hst⟩, rfl⟩)
      rw [hr s hs] at hh
      exact neg_le.mp hh
    · intro b hb
      apply le_neg.mpr
      apply (hl (-t)).2
      rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
      have hh : b ≤ B (-s) := hb ⟨-s, ⟨regular_neg hs, by linarith⟩, rfl⟩
      rw [hr s hs] at hh
      linarith
  have hshift (t : ℝ) : L (t+1) = L t+1 := by
    apply le_antisymm
    · apply (hl _).2
      rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
      have hsub := regular_sub_one hs
      have hh : B (s-1) ≤ L t := (hl t).1 ⟨s-1, ⟨hsub, by linarith⟩, rfl⟩
      have he := hp _ hsub
      rw [sub_add_cancel] at he
      linarith
    · apply le_sub_iff_add_le.mp
      apply (hl t).2
      rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
      have hh : B (s+1) ≤ L (t+1) := (hl _).1 ⟨s+1, ⟨regular_add_one hs, by linarith⟩, rfl⟩
      rw [hp s hs] at hh
      linarith
  have heq (t : ℝ) (ht : Regular P t) : L t = B t := by
    apply le_antisymm
    · apply (hl t).2
      rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
      exact hm _ _ hs ht hst
    · by_contra! h
      obtain ⟨δ, hδ, hu⟩ := Metric.continuousWithinAt_iff.mp (hc t ht) (B t - L t) (by linarith)
      obtain ⟨u, hu', ht', hu''⟩ := hd.exists_between (show t - δ < t by linarith)
      have hd' : dist u t < δ := by rw [Real.dist_eq, abs_lt]; constructor <;> linarith
      have hv := hu hu' hd'
      rw [Real.dist_eq, abs_lt] at hv
      have hh : B u ≤ L t := (hl t).1 ⟨u, ⟨hu', hu''⟩, rfl⟩
      linarith
  refine ⟨⟨L, R, ?_, ?_, hshift, ?_, fun t => (neg_neg _).symm, ?_⟩, hl, hg⟩
  · intro t
    apply (hl t).2
    rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
    apply (hg t).2
    rintro _ ⟨u, ⟨hu, htu⟩, rfl⟩
    exact hm _ _ hs hu (hst.trans htu)
  · intro s t hst
    obtain ⟨u, hu, hsu, hut⟩ := hd.exists_between hst
    exact le_trans (show R s ≤ B u from (hg s).1 ⟨u, ⟨hu, hsu⟩, rfl⟩)
      ((hl t).1 ⟨u, ⟨hu, hut⟩, rfl⟩)
  · intro t
    unfold R
    have hh := hshift (-(t+1))
    rw [show -(t+1)+1 = -t by ring] at hh
    linarith
  · intro t ht
    unfold R
    rw [heq t ht, heq _ (regular_neg ht), hr t ht, neg_neg]

#print axioms complete_labels
end
end BoydClean.Reciprocal
