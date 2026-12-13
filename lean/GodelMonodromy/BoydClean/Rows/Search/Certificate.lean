import GodelMonodromy.BoydClean.Rows.Search.IntLists
import GodelMonodromy.BoydClean.Rows.Search.Classify
import GodelMonodromy.BoydClean.Rows.Search.Prune

namespace BoydClean

open Polynomial

noncomputable section

inductive Tag where
    | split (f g : List ℤ)
    | cyc (n : ℕ) (q : List ℤ)
    | fam (k : ℕ) (pos : Bool)

def nonconst : List ℤ → Bool
  | [] => false
  | _ :: l => l.any (fun c => c != 0)

def xpowSubOne (n : ℕ) : List ℤ := ladd (mono n 1) [-1]

def famList (k : ℕ) (pos : Bool) : List ℤ :=
  ladd (mono (3 * k) 1) (ladd (mono (2 * k) (if pos then 1 else -1)) [-(if pos then 1 else -1)])

def checkTag (d : ℕ) (e : List ℤ) : Tag → Bool
  | .split f g => (lmul f g == e) && nonconst f && nonconst g
  | .cyc n q => decide (0 < n) && (lmul e q == xpowSubOne n)
  | .fam k pos => decide (3 * k = d) && decide (0 < k) && (e == famList k pos)

theorem not_isUnit_of_nonconst {f : List ℤ} (h : nonconst f = true) : ¬ IsUnit (toPoly f) := by
  intro hu
  have h0 := natDegree_eq_zero_of_isUnit hu
  cases f with
  | nil => simp [nonconst] at h
  | cons c l =>
    simp only [nonconst, List.any_eq_true, bne_iff_ne, ne_eq] at h
    obtain ⟨x, hx, hx0⟩ := h
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hx
    have hc := coeff_toPoly (c :: l) (i + 1)
    rw [coeff_eq_zero_of_natDegree_lt (by omega)] at hc
    simp only [List.getD_cons_succ, List.getD_eq_getElem _ _ hi] at hc
    exact hx0 hc.symm

def CertOK (d : ℕ) (C : List (List ℤ × Tag)) : Bool := C.all (fun p => checkTag d p.1 p.2)

def SearchProgramOutput (d : ℕ) (ρ : ℝ) (L : List (List ℤ)) : Prop :=
  ∀ P : ℤ[X], P.Monic → P.natDegree = d → 0 ≤ P.coeff (d - 1) →
    (P.coeff 0 = 1 ∨ P.coeff 0 = -1) → ∀ s : ℕ → ℤ, NewtonSeq P d s → IntPrune ρ s → cand P d ∈ L

def SearchClass (d : ℕ) (ρ : ℝ) : Prop :=
  ∀ T : ℤ[X], T.Monic → T.natDegree = d → 0 ≤ T.coeff (d - 1) → (T.coeff 0 = 1 ∨ T.coeff 0 = -1) →
    Irreducible T → ∀ s : ℕ → ℤ, NewtonSeq T d s → IntPrune ρ s →
      (∃ n, T = cyclotomic n ℤ) ∨ FamilyMember T d

theorem searchClass_of_cert {d : ℕ} {ρ : ℝ} (cert : List (List ℤ × Tag))
    (hC : CertOK d cert = true) (hL : SearchProgramOutput d ρ (cert.map Prod.fst)) :
    SearchClass d ρ := by
  intro T hm hdT ha1 had hirr s hs hpr
  have hmem := hL T hm hdT ha1 had s hs hpr
  obtain ⟨⟨e, tag⟩, hmemC, he⟩ := List.mem_map.mp hmem
  simp only at he
  have hchk : checkTag d e tag = true := by
    have := List.all_eq_true.mp hC _ hmemC
    simpa using this
  have hTe : toPoly e = T := by rw [he]; exact toPoly_cand hdT.le
  cases tag with
  | split f g =>
    simp only [checkTag, Bool.and_eq_true, beq_iff_eq] at hchk
    obtain ⟨⟨hfg, hf⟩, hg⟩ := hchk
    have hTfg : T = toPoly f * toPoly g := by rw [← hTe, ← hfg, toPoly_lmul]
    exfalso
    rcases hirr.isUnit_or_isUnit hTfg with h | h
    · exact not_isUnit_of_nonconst hf h
    · exact not_isUnit_of_nonconst hg h
  | cyc n q =>
    simp only [checkTag, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hchk
    obtain ⟨hn, hq⟩ := hchk
    have hdvd : T ∣ X ^ n - 1 := by
      refine ⟨toPoly q, ?_⟩
      rw [← hTe, ← toPoly_lmul, hq, xpowSubOne, toPoly_ladd, toPoly_mono]
      simp [toPoly]; ring
    exact Or.inl (eq_cyclotomic_of_dvd hm hirr hn hdvd)
  | fam k pos =>
    simp only [checkTag, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hchk
    obtain ⟨⟨h3k, hk⟩, hfam⟩ := hchk
    right
    cases pos
    · refine ⟨k, -1, h3k, hk, by norm_num, ?_⟩
      rw [← hTe, hfam, famList, toPoly_ladd, toPoly_ladd, toPoly_mono, toPoly_mono]
      simp [toPoly]; ring
    · refine ⟨k, 1, h3k, hk, by norm_num, ?_⟩
      rw [← hTe, hfam, famList, toPoly_ladd, toPoly_ladd, toPoly_mono, toPoly_mono]
      simp [toPoly]; ring

end

end BoydClean
