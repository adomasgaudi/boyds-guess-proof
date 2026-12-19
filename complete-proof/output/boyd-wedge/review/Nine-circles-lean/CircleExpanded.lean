import CircleCommon

namespace BoydClean.Nine.CircleGrid

def boxOps : Ops Box := ⟨Box.ofInt, Box.add, Box.neg, Box.mul⟩

def evalCoeffs {A : Type} (o : Ops A) (v : A) (ks : List ℤ) : A :=
  ks.foldl (fun a k => o.add (o.mul a v) (o.int k)) (o.int 0)

noncomputable def expandedReal (s x : ℝ) (cs : List (List ℤ)) : ℝ :=
  cs.foldl (fun a ks => a * x + evalCoeffs realOps s ks) 0

def expandedJet (S : Box) (X : Jet) (cs : List (List ℤ)) : Jet :=
  cs.foldl (fun a ks =>
    let b := evalCoeffs boxOps S ks
    jetOps.add (jetOps.mul a X) ⟨b, b, Box.ofInt 0⟩) (jetOps.int 0)

private theorem coeffs_sound {s : ℝ} {S : Box} (hs : S.Holds s) (ks : List ℤ) :
    (evalCoeffs boxOps S ks).Holds (evalCoeffs realOps s ks) := by
  have main (cs : List ℤ) (A : Box) (a : ℝ) (ha : A.Holds a) :
      (cs.foldl (fun b k => boxOps.add (boxOps.mul b S) (boxOps.int k)) A).Holds
        (cs.foldl (fun b k => realOps.add (realOps.mul b s) (realOps.int k)) a) := by
    induction cs generalizing A a with
    | nil => exact ha
    | cons k ks ih => exact ih _ _ (add_holds (mul_holds ha hs) (int_holds k))
  exact main ks _ _ (int_holds 0)

private theorem eval_expanded_sound {s x₀ x d : ℝ} {S : Box} {X : Jet}
    (hs : S.Holds s) (hx : X.Holds d (x₀, x)) (cs : List (List ℤ)) :
    (expandedJet S X cs).Holds d (expandedReal s x₀ cs, expandedReal s x cs) := by
  have main (cs : List (List ℤ)) (A : Jet) (a₀ a : ℝ) (ha : A.Holds d (a₀,a)) :
      (cs.foldl (fun a ks =>
          let b := evalCoeffs boxOps S ks
          jetOps.add (jetOps.mul a X) ⟨b, b, Box.ofInt 0⟩) A).Holds d
        (cs.foldl (fun a ks => a * x₀ + evalCoeffs realOps s ks) a₀,
          cs.foldl (fun a ks => a * x + evalCoeffs realOps s ks) a) := by
    induction cs generalizing A a₀ a with
    | nil => exact ha
    | cons k ks ih =>
      have hk := coeffs_sound hs k
      obtain ⟨ha₀, ha, u, hu, heu⟩ := ha
      obtain ⟨hx₀, hx, v, hv, hev⟩ := hx
      refine ih _ _ _ ⟨add_holds (mul_holds ha₀ hx₀) hk,
        add_holds (mul_holds ha hx) hk, (u*x + a₀*v) + 0,
        add_holds (add_holds (mul_holds hu hx) (mul_holds ha₀ hv)) (int_holds 0), ?_⟩
      change a * x + evalCoeffs realOps s k =
        a₀ * x₀ + evalCoeffs realOps s k + (u * x + a₀ * v + 0) * d
      change a = a₀ + u*d at heu
      change x = x₀ + v*d at hev
      rw [heu, hev]
      ring
  exact main cs _ _ _ ⟨int_holds 0, int_holds 0, 0, int_holds 0, by simp⟩

open BoydNine (ScalarRow)

def estimateExpanded (coefficients : ℕ → List (List ℤ)) (S X : Box)
    (centered : Bool) (weights : List (ℕ × ℕ)) : Aff :=
  let Jx : Jet := ⟨Box.at (midpoint X), X, Box.ofInt 1⟩
  weights.foldr (fun (j, w) a =>
    ((logAff centered (expandedJet S Jx (coefficients j))).weight w).add a) Aff.zero

theorem estimate_expanded_sound (coefficients : ℕ → List (List ℤ))
    (S X : Box) (centered : Bool) (weights : List (ℕ × ℕ))
    (z : ℂ) (hs : S.Holds (‖z‖ ^ 2)) (hx : X.Holds z.re)
    (hz : ∀ p ∈ weights, NineTrace.evalAux (auxiliary p.1) z ≠ 0)
    (hc : ∀ p ∈ weights, expandedReal (‖z‖ ^ 2) z.re (coefficients p.1) =
      ‖NineTrace.evalAux (auxiliary p.1) z‖ ^ 2) :
    (estimateExpanded coefficients S X centered weights).Holds
      (z.re - point (midpoint X)) (logTerms weights z) := by
  induction weights with
  | nil => exact aff_zero _
  | cons p ps ih =>
    have hX : (⟨Box.at (midpoint X), X, Box.ofInt 1⟩ : Jet).Holds
        (z.re - point (midpoint X)) (point (midpoint X), z.re) :=
      ⟨at_holds _, hx, 1, int_holds 1, by simp⟩
    have hq := eval_expanded_sound hs hX (coefficients p.1)
    rw [hc p (by simp)] at hq
    have hp := norm_pos_iff.mpr (hz p (by simp))
    exact aff_add (aff_weight p.2 (log_aff_bound hq (by exact pow_pos hp 2) centered))
      (ih (fun q hq => hz q (List.mem_cons_of_mem _ hq))
        (fun q hq => hc q (List.mem_cons_of_mem _ hq)))

def cellBoundExpanded (coefficients : ℕ → List (List ℤ)) (r : ScalarRow)
    (S X : Box) (centered : Bool) : ℤ :=
  let a : Aff := ⟨midpoint X, Box.ofInt 1⟩
  ((a.weight 2000000).add (estimateExpanded coefficients S X centered (rowWeights r))).finish
    (X.sub (Box.at (midpoint X)))

theorem certifyExpanded (coefficients : ℕ → List (List ℤ)) (r : ScalarRow) (S X : Box)
    (b : ℤ) (centered : Bool)
    (hc : ∀ (z : ℂ) (p : ℕ × ℕ), p ∈ rowWeights r →
      expandedReal (‖z‖ ^ 2) z.re (coefficients p.1) = ‖NineTrace.evalAux (auxiliary p.1) z‖ ^ 2)
    (h : cellBoundExpanded coefficients r S X centered ≤ b) : CellCap r S X b := by
  intro z hs hx hz
  have h₁ : (⟨midpoint X, Box.ofInt 1⟩ : Aff).Holds
      (z.re - point (midpoint X)) z.re := ⟨1, int_holds 1, by simp⟩
  have h₂ := estimate_expanded_sound coefficients S X centered (rowWeights r) z hs hx hz (hc z)
  have hd := sub_holds hx (at_holds (midpoint X))
  have hh := aff_finish hd (aff_add (aff_weight 2000000 h₁) h₂)
  exact hh.trans (point_mono h)

end BoydClean.Nine.CircleGrid
