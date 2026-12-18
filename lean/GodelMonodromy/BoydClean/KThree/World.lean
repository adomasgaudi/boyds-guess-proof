import GodelMonodromy.BoydClean.LowTrace.Convolution
import GodelMonodromy.BoydClean.LowTrace.Energy
import GodelMonodromy.BoydClean.KTwo.Newton
import GodelMonodromy.BoydClean.LowTrace.Check

namespace BoydClean.LowTrace

open Finset

private theorem prefix_lookup (v : ℕ → ℤ) (n j : ℕ) (hj : j < n) :
    (revPrefix (fun i => v (i+1)) n)[j]?.getD 0 = v (n-j) := by
  induction n generalizing j with
  | zero => omega
  | succ n ih =>
    cases j with
    | zero => rfl
    | succ j =>
      rw [revPrefix, List.getElem?_cons_succ, ih j (by omega), Nat.succ_sub_succ_eq_sub]

/-- At step n the checker has the first n-1 nonconstant coefficients and
traces, the constant terms of both scaled series, and the unused energy. -/
private def history (c : Params) (v u s : ℕ → ℤ) (n : ℕ) : State :=
  ⟨revPrefix (fun i => v (i+1)) (n-1), revPrefix (fun i => s (i+1)) (n-1),
   revPrefix (fun i => c.a i * u i) n, revPrefix (fun i => c.b i * v i) n,
   c.limit - ∑ i ∈ Ico 1 n, c.w i * s i ^ 2⟩

theorem world_of_sequences {c : Params} {u v s : ℕ → ℤ}
    (hu : u 0 = 1) (hv : v 0 = 1)
    (ht : ∀ n : ℕ, 1 ≤ n → s n = -(n : ℤ) * v n - ∑ i ∈ Ico 1 n, s i * v (n-i))
    (hpre : ∀ n, n < c.m → u n = v n) (hm : u c.m ≠ v c.m)
    (hrev : ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ ∀ n ≤ c.d, u n = e * v (c.d-n))
    (he : ∀ n, ∑ i ∈ Icc 1 n, c.w i * s i ^ 2 ≤ c.limit)
    (hconv : ∀ n : ℕ, n ≤ c.d → ∀ x : ℕ → ℤ,
      ∑ i ∈ range (n+1), (∑ j ∈ range (i+1), c.a j * u j * x (i-j))^2 ≤
      ∑ i ∈ range (n+1), (∑ j ∈ range (i+1), c.b j * v j * x (i-j))^2) :
    World c := by
  refine ⟨history c v u s, v, u, ?_, ?_⟩
  · simp [history, start, revPrefix, hu, hv]
  intro n hn hd
  have tr : trace n (history c v u s n) (v n) = s n := by
    rw [ht n hn]
    change -(n : ℤ) * v n - dot (revPrefix (fun i => v (i+1)) (n-1))
      (revPrefix (fun i => s (i+1)) (n-1)).reverse = _
    rw [dot_newton, Nat.sub_add_cancel hn]
  have hi : Icc 1 n = insert n (Ico 1 n) := by
    ext i; simp; omega
  have hs : ∑ i ∈ Icc 1 n, c.w i * s i ^ 2 =
      c.w n * s n ^ 2 + ∑ i ∈ Ico 1 n, c.w i * s i ^ 2 := by
    rw [hi, sum_insert (by simp)]
  refine ⟨hpre n, ?_, ?_, ?_, ?_⟩
  · simp only [allowed, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
    constructor
    · by_cases h : n = c.m
      · exact Or.inr (h.symm ▸ hm)
      · exact Or.inl h
    · by_cases h : 2*n < c.d ∨ n = c.d
      · exact Or.inl h
      right
      have hj : n - (c.d-n) < n := by omega
      have e : (v n :: (history c v u s n).vs)[n - (c.d-n)]?.getD 0 = v (c.d-n) := by
        have h := prefix_lookup v n _ hj
        rw [show n - (n - (c.d-n)) = c.d-n by omega] at h
        have hv' : v n :: (history c v u s n).vs = revPrefix (fun i => v (i+1)) n := by
          cases n with
          | zero => omega
          | succ n => rfl
        rwa [hv']
      obtain ⟨e', he', hr⟩ := hrev
      rw [e, hr n hd]
      rcases he' with rfl | rfl <;> simp
  · rw [tr]
    exact le_sub_iff_add_le.mpr (hs ▸ he n)
  · intro x
    exact ss_le (a := fun j => c.a j * u j) (b := fun j => c.b j * v j) (hconv n hd) x
  · unfold advance
    rw [tr]
    have hico : Ico 1 (n+1) = Icc 1 n := by ext; simp
    cases n with
    | zero => omega
    | succ n =>
      simp only [history, Nat.add_sub_cancel, revPrefix, hico, hs]
      congr 1
      ring

open scoped Polynomial

/-- A genuine small-house polynomial survives every step in the integer
checker, independently of the vectors used to exclude the two tails. -/
theorem world {P : ℤ[X]} {c : Params} (hP : NonReciprocalUnit P)
    (hbad : ¬ BoydIneq plastic P) (hd : P.natDegree = c.d)
    (hm : firstIndex P = c.m) (hq : 0 < c.q) (hp : c.q < c.p)
    (hpow : 23248*c.q^(2*c.d) ≤ 10000*c.p^(2*c.d)) : World c := by
  obtain ⟨hR, hr⟩ := rational_radius hP hbad hd hq hp hpow
  obtain ⟨u,v,s,hu,hv,hs,ht,hpre,hneq,hrev,g,hg,he⟩ := KTwo.newton_bridge hP hR hr
  rw [hm] at hpre hneq
  rw [hd] at hrev he
  exact world_of_sequences hu hv ht hpre hneq hrev
    (integer_energy hP hbad hd hq hp hpow hs)
    (integer_convolution hq hp rfl hg he)

end BoydClean.LowTrace