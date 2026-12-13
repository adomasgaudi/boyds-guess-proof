Status: DONE (idea area 2, Pick / Nevanlinna–Pick, about 50 min, AI-only, unrefereed, float numerics). PB is NOT a dead end by the margin rule: ideal-LP value 0.984 at (4,41) and 0.980 at (5,60). It stays unproved. New results: (i) the two-sided Pick problem reduces exactly to a one-sided problem, and PB splits into an O-side, which is proved, and an I-side, which is false on its own; (ii) the sharp limit form of PB (Conjecture J) is FALSE near x = L, with an exact closed-form m = 2 solution; (iii) the x-uniform form, the one Boyd needs, still holds in the limit (Lemma U). Nothing here changes a PROOF OK line.

Tags: [S] standard / literature; [C] claimed here (derivation on paper plus float check, unrefereed); [A] analogy or heuristic.
Files (all new, float): `pb_margin.py` (+ `pb_margin.log`, `pb_Dstar.log`), `local2.py`, `verify2.py`, `check_criterion.py`, `j2_exact.py`. They import `f345_code/fp_pb.py` and `f_code/flp.py` read-only.

## Ranked table

| # | Idea | Predicted value of the bound (needs < 1) at (4,41) / (5,60) / d→∞ | Status | Next step |
|---|---|---|---|---|
| 1 | **PB (pull-back principle), finite D, cyclotomic LP**: \|S_m\|/m ≤ 2 sinh x + B_1(D = d/m, k' = k/m; x, L) | 0.984 / 0.980 / 0.930 (k fixed, D = 400); with D = d/k fixed it is < 1 iff D ≳ 6.9 | unproved. Obstruction located (sec. 2): it cannot be proved one side at a time | prove the *coupled* inequality via the Graeffe transform P_m (sec. 2.3) together with the inside-confinement lemma |
| 2 | **Conjecture J** (sharp limit PB at fixed x) | limit model: no Boyd gain beyond 2 sinh L_B = 0.8688 | **FALSE** for x/L > c(L), with c(L_B) = 0.9825; exact for m = 2 (sec. 3) | none for Boyd: replace J with the x-uniform statement (Lemma U, already proved) |
| 3 | Exact m = 2 joint value J2 in the limit model | max_x J2 = 2 sinh L_B = 0.8688 (= Lemma U) | [C], closed form; agrees with direct FFT in 63/63 cases | use as a test case for any finite-D joint bound |
| 4 | "Separated" PB (I-side ≤ 2 sinh x, plus O-side pull-back) | n/a | **dead**: false for a real polynomial (remainder +0.0031, fp_pb_10_11.log) | none |

Margin rule: idea 1 has value < 1 at both test points, so it is not a dead end. Idea 2 is not "dead by margin". It is dead because it is false, and that does not matter for Boyd (sec. 3.4).

## 0. The precise inequality and its margins [C, numbers float]

The pull-back inequality (INSIGHT-A sec. 5, implemented as in `fp_pb.py`). P is a non-reciprocal unit of degree d with k inside roots, first index m and x = log M:

  (PB)  |S_m|/m ≤ 2 sinh x + B_1(d/m, k/m; x, L),

where B_1 is the frequency-1 certificate LP (cyclotomic keys 1..80, nt = 1201). Boyd's guess follows wherever max over x ∈ (0, x_top] and m ≤ k of the RHS is < 1, with L = L_B = (3/2) log θ and x_top = L(1 − k/d).

| point | m = 1 | m = 2 | m = 3 | m = 4 | m = 5 | worst | LITE (freq-k LP, no remainder) |
|---|---|---|---|---|---|---|---|
| (4,41) | 0.9464 | 0.9624 | 0.9745 | **0.9843** | – | 0.984 | 0.9971 |
| (5,60) | 0.9419 | 0.9540 | 0.9643 | 0.9726 | **0.9799** | 0.980 | 0.9929 |

- The worst case is always m = k at x = x_top.
- With D = d/k fixed (k linear in d), the value at D = 3.46, 6, 6.5, 7, 8, 9, 12, 38, 100, 400 is 1.0068, 1.0061, 1.0024, 0.9992, 0.9934, 0.9886, 0.9799, 0.9537, 0.9402, 0.9304. So PB would give Boyd for k ≤ d/7. The open wedge would shrink from (d/38, 0.289d) to about (d/7, 0.289d).
- The ideal limit (equidistributed outer roots) is 2 sinh L_B = θ^(−1/2) = 0.8688.
- Rationalisation loss of staged certificates is about 0.006 (fp_IDEAS 2.3), so (4,41) and (5,60) keep about 0.01 of slack.
- Boyd's family (D = 3, x = log θ): RHS = 1.0006 against LHS = 1. PB is valid there and tight up to LP discretisation.
- PB < LITE because the k' = 1 LP silently confines the pulled-back inside root to |w| ≥ e^(−L), i.e. each inside root of P to |z| ≥ e^(−L/m). So **PB contains INSIGHT-A's cost 2 (inside confinement) as well as cost 3 (remainder)** [C].

## 1. The two-sided Pick problem collapses to a one-sided one [S + C]

Set-up: c_in is Schur of degree k, c_out is Blaschke of degree d − k, and c_in − c_out = O(z^m), so the common Schur parameters are γ_0 = e^(−x), γ_1, …, γ_(m−1).
- [S] Schur algorithm / Carathéodory–Fejér: given the common data, the coefficient [z^m] of c_in fills a disc whose radius is ∏_(j<m)(1 − γ_j²). Its centre is fixed by the data.
- [C] (this is (S0) of BOYD-F345.md read as Nevanlinna–Pick) For fixed c_out and k ≥ m:
  sup over c_in of |S_m|/m = 2 sinh x · Q_m(c_out),   Q_m := ∏_(1≤j<m)(1 − γ_j²) · (1 + |γ_m(c_out)|).
  The sup is attained by the degree-m Blaschke extension with γ_m = ∓1.
- So the joint (two-sided) extremal problem is exactly **max Q_m(c_out) over the admissible outer class**. The inside side enters only through the arithmetic (A2), which couples all roots, and through the degree bound k ≥ m. The pull-back question is then: is max Q_m over the class at degree d at most max Q_1 = 1 + |γ_1| over the class at degree d/m?

## 2. Where a proof of PB must break: the I-side is not separable [C]

### 2.1 Graeffe identity [S/C]
Let P_m(w) := ∏(w − a_j^m), the m-th Graeffe transform, an integer polynomial of degree d. Then S_m(P) = S_1(P_m), house(P_m) = house(P)^m and M(P_m) = M(P)^m. Its LP data (L_m, x_m) = (mL, mx) at degree d have tau = mL/d = L/D. The frequency-1 LP for P_m, divided by m, is term by term the LP B_1(D, k/m; x, L), **except** for the inside circle: P_m's inside roots only satisfy |w| ≥ e^(−mx), not ≥ e^(−L). So:

  PB = [freq-1 certificate for P_m] + [inside confinement] + [I-side CF bound |I_m(P)|/m ≤ 2 sinh x].

### 2.2 The O-side is free; the I-side alone is false
- O-side: the certificate pulled back along z ↦ z^m is valid. This is BOYD-F 10.3(c), and also simply "apply it to P_m".
- I-side: |I_m|/m ≤ 2 sinh x fails for a real polynomial: d = 11, k = 3, m = 3, coefficients `+0+0+0+-+-0-`, remainder +0.0031 (`f345_code/fp_pb_10_11.log`). PB still holds there because O_m has slack.
- So **any proof of PB has to couple the two sides**. Splitting PB into a separate I-bound and O-bound is dead. This is the precise form of INSIGHT-A's "needs a joint bound".
- Pure analysis does not help either: without (A2), putting all outer roots on one ray gives 2 sinh x Q_m ≈ 2 sinh x + 2x > 1 [C]. The class of c_out must carry arithmetic or equidistribution.

## 3. Limit model: the two-sided Pick problem as a map into the bidisc, solved exactly for m = 2 [C]

### 3.1 Formulation
In the limit model of f10_JOINT.md (c_out = e^(−H), H(0) = x, 0 ≤ Re H ≤ L), write
- b = ψ1(g1) with ψ1(s) = (e^(−x) + s)/(1 + e^(−x) s);
- H = ψ2(g2) with ψ2(t) = L/2 + (2L/π) arctan((t + t0)/(1 + t0 t)), t0 = tan(πx/(2L) − π/4).

Here G = (g1, g2) ranges over all holomorphic maps D → D² with G(0) = 0. With Φ(s, t) = ψ1(s) e^(ψ2(t)), u = Φ∘G = b/c_out, and

  sup |S_m|/m = sup { |[z^m] Φ∘G| : Φ∘G = 1 + O(z^m) }.

The pull-back G = (λ1 z^m, λ2 z^m) gives V1 = a + b, with a = 2 sinh x and b = (2L/π) sin ψ, ψ = πx/L (the m = 1 value; Lindelöf subordination [S]).

### 3.2 Exact solution for m = 2
Write g_i = z h_i with p_i = h_i(0). The [z] constraint is a p1 + b p2 = 0, so p1 = bε and p2 = −aε. Because [z²](Φ∘G) depends only on p_i and h_i'(0), with |h_i'(0)| ≤ 1 − |p_i|² (CF [S]), the m = 2 problem is finite-dimensional:

  [z²] = a h1'(0) + b h2'(0) + ε² · a b (a cos ψ − b cosh x),

using ψ2'' / 2 = b cos ψ (simplification: tan(π/4 − ψ/2)(1 + sin ψ) = cos ψ). The objective is linear in |ε|², so

  **J2(x) = a + b + (ab / max(a,b)²) · max(0, |a cos ψ − b cosh x| − a − b).**

### 3.3 Criterion
J2 = V1 (pull-back extremal) **iff (L/π) tan(πx/(2L)) ≤ coth(x/2)**. Otherwise J2 > V1.
- Crossing points: x/L = 0.9825 at L = L_B (that is x_top for D = 57), 0.9139 at L = 1, 0.754 at L = 2.
- The perturbation of the pull-back by z-terms at orders i and m − i gives the same second-order quantity for every m ≥ 2. So for all m the criterion is **necessary** for Conjecture J [C, local derivation; FFT-checked for m = 2 only].
- Checks: (i) direct FFT Taylor coefficients of explicit Blaschke perturbations (`verify2.py`) show a positive excess growing like ε², e.g. +1.4e-8 at L_B, x/L = 0.995, p = 5e-4; (ii) the sign agrees with the criterion in 63/63 cases (`check_criterion.py`).
- Size: max over x of J2 − V1 is 3.3e-6 at L_B, 1.0e-3 at L = 1 and 5.3e-2 at L = 2.

### 3.4 What it yields for Boyd
- Conjecture J (fixed x) is false. But max over x of J2 equals 2 sinh L, the pull-back value as x → L, and J2 ≤ 2 sinh L everywhere (`j2_exact.py`, consistent with Lemma U).
- So the **x-uniform pull-back principle**, sup_x (value at m) ≤ sup_x (value at m = 1), is what holds. It is the form Boyd needs, and in the limit it is exactly Lemma U (already proved, value 0.8688).
- In the wedge (D ≤ 38 < 57) the pull-back passes the second-order test at x_top. So the limit model shows **no obstruction to PB at the Boyd-relevant x**.
- Boyd's family has x/L = 2/3: criterion 0.233 ≤ 7.13, so the inequality is valid there and the pull-back is the local maximiser.
- Lesson [A]: future PB statements should be x-uniform (sup over x ≤ x_top) and not pointwise in x. The pointwise version is false in general.

## 4. Next steps (ranked)
1. Coupled PB through P_m (sec. 2.1): look for a certificate inequality for P_m whose inside part uses the *joint* constraint "S_j(P) = 0 for j < m", e.g. by putting the CF Pick matrix of c_in in as an SDP constraint next to the LP. That is a two-sided Pick SDP, the finite-D analogue of the bidisc problem. Cheapest test: (k,d) = (2,22), m = 2, where J2's structure gives the exact Pick conditions.
2. The PB−LITE gap is 0.013 at (4,41). confine_lp.py (INSIGHT-A sec. 4) already recovers about 0.010 of it by confinement alone. Confinement is a finite Schur–Cohn statement (INSIGHT-A 5) and worth proving on its own.
3. Do not pursue a pointwise-in-x PB or a separated I/O PB. Both are false.
