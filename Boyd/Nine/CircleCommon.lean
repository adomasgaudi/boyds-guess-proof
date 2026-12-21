import AnalyticTools.CertifiedArithmetic.Interval
import Boyd.Nine.Data

open AnalyticTools CertCheck CertCheck.CircleGrid

namespace BoydClean.Nine.CircleGrid

private theorem z_quadratic (z : ℂ) :
    z * z = (2 * (z.re : ℂ)) * z - (‖z‖ ^ 2 : ℝ) := by
  rw [Complex.sq_norm]
  apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, Complex.normSq_apply] <;> ring

private theorem horner_eval (z : ℂ) (ks : List ℤ) (ab : ℝ × ℝ) :
    let p := ks.foldl (hornerStep realOps (‖z‖ ^ 2) (2 * z.re)) ab
    (p.1 : ℂ) + (p.2 : ℂ) * z =
      ks.foldl (fun (w : ℂ) (k : ℤ) => w * z + (k : ℂ)) ((ab.1 : ℂ) + (ab.2 : ℂ) * z) := by
  induction ks generalizing ab with
  | nil => rfl
  | cons k ks ih =>
    simp only [List.foldl_cons]
    rw [ih]
    congr 1
    dsimp [hornerStep, realOps]
    push_cast
    calc _ = (ab.1 : ℂ) * z + (ab.2 : ℂ) * ((2 * (z.re : ℂ)) * z - (‖z‖ : ℂ) ^ 2) + (k : ℂ) := by ring
      _ = _ := by rw [← Complex.ofReal_pow, ← z_quadratic]; ring

private theorem eval_fold (z : ℂ) (ks : List ℤ) (p : Polynomial ℤ) :
    AnalyticTools.Trace.evalAux (ks.foldl (fun q k => q * Polynomial.X + Polynomial.C k) p) z =
      ks.foldl (fun (w : ℂ) (k : ℤ) => w * z + (k : ℂ)) (AnalyticTools.Trace.evalAux p z) := by
  induction ks generalizing p with
  | nil => rfl
  | cons k ks ih =>
    simp only [List.foldl_cons, ih]
    congr 1
    simp [AnalyticTools.Trace.evalAux]

theorem sqEval_eq (j : ℕ) (z : ℂ) :
    sqEval realOps (‖z‖ ^ 2) z.re (auxiliaryCoeffs j) =
      ‖AnalyticTools.Trace.evalAux (auxiliary j) z‖ ^ 2 := by
  let p := horner realOps (‖z‖ ^ 2) (2 * z.re) (auxiliaryCoeffs j)
  have he : AnalyticTools.Trace.evalAux (auxiliary j) z = (p.1 : ℂ) + (p.2 : ℂ) * z := by
    rw [auxiliary, eval_fold]
    simpa [p, horner, realOps, AnalyticTools.Trace.evalAux] using (horner_eval z (auxiliaryCoeffs j) (0, 0)).symm
  rw [he, Complex.sq_norm ((p.1 : ℂ) + (p.2 : ℂ) * z), Complex.normSq_apply]
  simp only [Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
    Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero, add_zero, zero_add]
  change p.1 * p.1 + (2 * z.re) * (p.1 * p.2) + ‖z‖ ^ 2 * (p.2 * p.2) = _
  rw [Complex.sq_norm, Complex.normSq_apply]
  ring

open BoydNine (ScalarRow)

def estimate (S X : Box) (centered : Bool) (weights : List (ℕ × ℕ)) : Aff :=
  let C := Box.at (midpoint X)
  let Jx : Jet := ⟨C, X, Box.ofInt 1⟩
  let Js : Jet := ⟨S, S, Box.ofInt 0⟩
  weights.foldr (fun (j, w) a =>
    ((logAff centered (sqEval jetOps Js Jx (auxiliaryCoeffs j))).weight w).add a) Aff.zero

noncomputable def logTerms (weights : List (ℕ × ℕ)) (z : ℂ) : ℝ :=
  (weights.map (fun (j, w) => (w : ℝ) * Real.log (‖AnalyticTools.Trace.evalAux (auxiliary j) z‖ ^ 2))).sum

theorem fold_logAff_sound (J : ℕ → Jet) (centered : Bool) {d : ℝ} {z : ℂ}
    (weights : List (ℕ × ℕ))
    (hJ : ∀ p ∈ weights, ∃ v, (J p.1).Holds d (v, ‖AnalyticTools.Trace.evalAux (auxiliary p.1) z‖ ^ 2))
    (hz : ∀ p ∈ weights, AnalyticTools.Trace.evalAux (auxiliary p.1) z ≠ 0) :
    (weights.foldr (fun (j, w) a => ((logAff centered (J j)).weight w).add a) Aff.zero).Holds d
      (logTerms weights z) := by
  induction weights with
  | nil => exact aff_zero _
  | cons p ps ih =>
    obtain ⟨v, hv⟩ := hJ p (by simp)
    exact aff_add (aff_weight p.2 (log_aff_bound hv (pow_pos (norm_pos_iff.mpr (hz p (by simp))) 2)
      centered)) (ih (fun q hq => hJ q (List.mem_cons_of_mem _ hq))
        fun q hq => hz q (List.mem_cons_of_mem _ hq))

theorem cell_jets {S X : Box} {z : ℂ} (hs : S.Holds (‖z‖ ^ 2)) (hx : X.Holds z.re) :
    (⟨S, S, Box.ofInt 0⟩ : Jet).Holds (z.re - point (midpoint X)) (‖z‖ ^ 2, ‖z‖ ^ 2) ∧
      (⟨Box.at (midpoint X), X, Box.ofInt 1⟩ : Jet).Holds (z.re - point (midpoint X))
        (point (midpoint X), z.re) :=
  ⟨⟨hs, hs, 0, int_holds 0, by simp⟩, ⟨at_holds _, hx, 1, int_holds 1, by simp⟩⟩

theorem estimate_sound (S X : Box) (centered : Bool) (weights : List (ℕ × ℕ))
    (z : ℂ) (hs : S.Holds (‖z‖ ^ 2)) (hx : X.Holds z.re)
    (hz : ∀ p ∈ weights, AnalyticTools.Trace.evalAux (auxiliary p.1) z ≠ 0) :
    (estimate S X centered weights).Holds (z.re - point (midpoint X)) (logTerms weights z) :=
  fold_logAff_sound (fun j => sqEval jetOps ⟨S, S, Box.ofInt 0⟩
      ⟨Box.at (midpoint X), X, Box.ofInt 1⟩ (auxiliaryCoeffs j)) centered weights
    (fun p _ => ⟨_, by
      have h := jetSq (cell_jets hs hx).1 (cell_jets hs hx).2 (auxiliaryCoeffs p.1)
      rwa [sqEval_eq] at h⟩) hz

def cellBound (r : ScalarRow) (S X : Box) (centered : Bool) : ℤ :=
  let a : Aff := ⟨midpoint X, Box.ofInt 1⟩
  ((a.weight 2000000).add (estimate S X centered (rowWeights r))).finish
    (X.sub (Box.at (midpoint X)))

def CellCap (r : ScalarRow) (S X : Box) (b : ℤ) : Prop :=
  ∀ z : ℂ, S.Holds (‖z‖ ^ 2) → X.Holds z.re →
    (∀ p ∈ rowWeights r, AnalyticTools.Trace.evalAux (auxiliary p.1) z ≠ 0) →
    (2000000 : ℝ) * z.re + logTerms (rowWeights r) z ≤ point b

theorem cap_of_estimate {r : ScalarRow} {S X : Box} {b : ℤ} (E : Aff)
    (hE : ∀ z : ℂ, S.Holds (‖z‖ ^ 2) → X.Holds z.re →
      (∀ p ∈ rowWeights r, AnalyticTools.Trace.evalAux (auxiliary p.1) z ≠ 0) →
        E.Holds (z.re - point (midpoint X)) (logTerms (rowWeights r) z))
    (h : (((⟨midpoint X, Box.ofInt 1⟩ : Aff).weight 2000000).add E).finish
      (X.sub (Box.at (midpoint X))) ≤ b) : CellCap r S X b := fun z hs hx hz =>
  (aff_finish (sub_holds hx (at_holds (midpoint X))) (aff_add (aff_weight 2000000
    (⟨1, int_holds 1, by simp⟩ : (⟨midpoint X, Box.ofInt 1⟩ : Aff).Holds _ z.re))
    (hE z hs hx hz))).trans (point_mono h)

theorem certify (r : ScalarRow) (S X : Box) (b : ℤ) (centered : Bool)
    (h : cellBound r S X centered ≤ b) : CellCap r S X b :=
  cap_of_estimate _ (fun z hs hx hz => estimate_sound S X centered _ z hs hx hz) h

theorem splitCell {r : ScalarRow} {S : Box} {b l m u : ℤ}
    (h₁ : CellCap r S ⟨l,m⟩ b) (h₂ : CellCap r S ⟨m,u⟩ b) :
    CellCap r S ⟨l,u⟩ b := by
  intro z hs hx hz
  rcases le_total z.re (point m) with h | h
  · exact h₁ z hs ⟨hx.1, h⟩ hz
  · exact h₂ z hs ⟨h, hx.2⟩ hz

theorem logTerms_eq (r : ScalarRow) (z : ℂ)
    (hd : ((rowWeights r).map Prod.fst).Nodup)
    (hw : ∀ p ∈ rowWeights r, p.2 = weight r p.1) :
    logTerms (rowWeights r) z =
      2 * ∑ j ∈ active r, (weight r j : ℝ) * Real.log ‖AnalyticTools.Trace.evalAux (auxiliary j) z‖ := by
  let f (j : ℕ) : ℝ := (weight r j : ℝ) * Real.log (‖AnalyticTools.Trace.evalAux (auxiliary j) z‖ ^ 2)
  calc _ = ((rowWeights r).map (f ∘ Prod.fst)).sum := congrArg List.sum
          (List.map_congr_left fun p hp => by simp [f, hw p hp])
    _ = ∑ j ∈ active r, f j := by rw [← List.map_map]; exact (List.sum_toFinset f hd).symm
    _ = _ := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by simp [f, Real.log_pow]; ring

theorem rowCap {r : ScalarRow} {S : Box} {b u : ℤ} {R B : ℝ}
    (h : CellCap r S ⟨-u,u⟩ b) (hs : S.Holds (R ^ 2))
    (hr : R ≤ point u) (hb : point b ≤ 2000000 * B)
    (hd : ((rowWeights r).map Prod.fst).Nodup)
    (hw : ∀ p ∈ rowWeights r, p.2 = weight r p.1) :
    LogCircleCap r R B := by
  intro z hz hne
  have hab := abs_le.mp ((Complex.abs_re_le_norm z).trans (hz ▸ hr))
  have hh := h z (by simpa only [hz] using hs) ⟨by simpa only [point_neg] using hab.1, hab.2⟩
    fun p hp => hne p.1 (List.mem_toFinset.mpr (List.mem_map_of_mem hp))
  rw [logTerms_eq r z hd hw] at hh
  linarith

end BoydClean.Nine.CircleGrid

/-! Names under which the certificate files refer to the interval arithmetic. -/

namespace BoydClean.Nine.CircleGrid
export CertCheck.CircleGrid (scale point scale_pos point_mono le_of_point_le point_add point_neg point_int point_zero Box Box.Holds Box.at Box.ofInt Box.add Box.neg Box.sub ceilDiv Box.mul invPoint floor_le le_ceilDiv at_holds int_holds add_holds neg_holds sub_holds mul_holds inv_holds Ops hornerStep horner sqEval sqEval_rel realOps realPairOps pairSq Jet jetOps Jet.Holds jetSq mantissaLog mantissaLog_sound ratLog upLog upLog_sound Aff Aff.Holds Aff.zero Aff.add Aff.weight Aff.finish aff_zero aff_add aff_weight aff_finish logAff log_aff_bound midpoint)
end BoydClean.Nine.CircleGrid

namespace BoydClean.NineTrace
export AnalyticTools.Trace (evalAux)
end BoydClean.NineTrace
