STATUS (DONE, ~0:30, 12 Dec 2026; AI-only, unrefereed, float numerics): **DEAD END for the linear wedge.** Every quantitative-equidistribution input fails the budget at the test points even in idealised form. Margins, which must be < 1: smoothed discriminant energy (FRL/Petsche/Bilu) **1.54** at (4,41) and **1.51** at (5,60); 1.35 and 1.34 with an Odlyzko discriminant bound. Erdős–Turán gives 4.8 and 5.0. Even the diagonal-free ideal (Λ = 0) gives 1.089 and 1.075. As d→∞: honest energy gives only k ≲ 0.02·d/log d; the ideal energy, at the top x alone, gives k ≤ d/32.5. The paper bound is already k ≤ d/38 (WEDGE-LENSES L2, from the same energy via Res(P,P*)). Structural reason: stretch invariance (sec. 4). At k = c·d the angular scale 1/k is the scale-1 problem for polynomials of degree 1/c ≤ 38, where every degree-asymptotic equidistribution theorem is vacuous. The energy + LP combination is left to `7-coulomb`, to avoid duplicating it.

# Idea area 3: potential theory and arithmetic equidistribution (attacks O2)

Tags: **[S]** standard or literature result, recalled from memory (constants marked "recalled" are NOT checked against the source). **[C]** derived or computed here: a paper sketch, or float numbers from the named script. **[A]** analogy or heuristic, not a result.
Scripts (float, under 1 minute each): `e1_margins.py` → `e1_margins.log`; `e2_compare.py` → `e2_compare.log`.

## 0. The budget every input must pass

INSIGHT-A sec. 4 gives the condition at the binding index m = k:

  1 ≤ 2 sinh x + B_k/k + rem_k/k.

Here B_k is any bound on the outer power sum O_k = Σ_out 2 sinh(kλ_a) cos(kθ_a), with λ_a = log|a| ≤ L_B/d.

All margins below are evaluated at x = x0 = L_B(1 − k/d). That is the top: all outer roots lie on the house circle, so O_k = 2 sinh(kL_B/d) Σ_out cos kθ_a. The remainder is dropped (rem ≥ 0). Every number is therefore a LOWER bound for the margin of the method. "Margin ≥ 1" means the method cannot work at that (k, d), whatever happens at other x.

Reference value: L_B = 0.421799 and 2 sinh L_B = θ^{-1/2} = 0.868837 (checked in `e1_margins.py`).

## 1. The explicit discrepancy bound (quantitative Bilu at frequency n) [C, sketch]

**Setting.**
- P ∈ Z[x] monic, irreducible, P(0) = ±1, degree d, log M(P) = x, house ≤ e^{L/d}.
- μ = (1/d) Σ δ_{α_j}, and μ_ε is μ with each root smeared uniformly on a circle of radius ε.
- λ is Haar measure on |z| = 1.
- φ_n = Re z^n on |z| ≤ R = e^{L/d}, and R^{2n} Re z^{−n} outside.

**Facts used.**
- Dirichlet energy: D(φ_n) = n R^{2n}.
- Lipschitz constant: Lip ≤ n R^n (1+ε)^n.
- ∫φ_n dλ = 0.
- Energy of the smeared measure: I(μ_ε − λ) ≤ (2x + log(1/ε) − log|disc P|/d)/d + 2ε. This uses three things: the self-energy of each smeared root is log(1/ε); smearing lowers the cross terms, since −log|z−w| is superharmonic; and ∫ log|z−w| dλ(w) = log⁺|z|.
- Dirichlet pairing: |∫φ dν|² ≤ D(φ)·I(ν).

**Bound.** These give

  **|Σ_j φ_n(α_j)| ≤ d·√( n R^{2n} [ (2x + log(1/ε) − log|disc P|/d)/d + 2ε ] ) + d·n R^n (1+ε)^n ε**   (E1)

At the top, |Σ_out cos nθ| ≤ R^{−n}(|Σ_all φ_n| + n), because the inside roots contribute at most n.

This is the Favre–Rivera-Letelier / Petsche form [S: FRL, Math. Ann. 2006; Petsche, IJNT 2005, recalled]. Baker–Ih (dynamical heights) is the same energy argument with the same rate [S, recalled].

**What it gives.**
- It loses Λ = log(1/ε) − log|disc|/d. The best ε is about e^{−5}..e^{−8} at these d, so Λ ≈ log d − O(1).
- It is the Weyl-sum form of arc discrepancy C·√((x + log d)/d) [S, recalled].
- With |disc| ≥ 1 only, Λ ≈ 5.0 at (4,41).
- With Odlyzko's asymptotic bound log|disc| ≥ d·log 22.3 [S, recalled; optimistic at d = 41], Λ ≈ 1.9.

**FRL against Erdős–Turán.** FRL depends only on height and degree, with no sup-norm. At frequency n it costs about √n, while ET with Koksma costs about 4n·(8/π)√(log‖P‖_∞/d) (Soundararajan's constant 8/π, recalled [S]). So FRL beats ET by a factor of about 3 at (4,41) (margins 1.54 against 4.84).

**Neither beats the cyclotomic LP** [C, `e2_compare.py`]. The normalised Weyl sum at n = k = 2 compares as follows:

| d | w from E1 (honest) | w from E1 (ideal, Λ = 0) | w from the cyclotomic LP (INSIGHT-B) |
|---|---|---|---|
| 41 | 0.649 | 0.258 | 0.182 |
| 100 | 0.414 | 0.151 | 0.125 |
| 200 | 0.297 | 0.102 | 0.097 |
| 400 | 0.215 | 0.070 | 0.076 |

At the test degrees the LP is 3 to 3.6 times better than honest FRL and still better than ideal FRL. This confirms INSIGHT-B sec. 3: the LP is already a quantitative Bilu theorem, with a better constant.

## 2. Margins at the test points [C, `e1_margins.log`]

| inequality | (4,41) | (5,60) | (4,100) | (10,1000) |
|---|---|---|---|---|
| 2 sinh x0 alone | 0.780 | 0.793 | 0.832 | 0.860 |
| E1 honest (\|disc\| ≥ 1) | **1.544** | **1.511** | 1.329 | 1.131 |
| E1 + Odlyzko discriminant bound | 1.354 | 1.342 | 1.217 | 1.084 |
| E1 ideal (Λ = 0, no diagonal loss) | 1.089 | 1.075 | 1.017 | 0.945 |
| E2 Erdős–Turán–Soundararajan + Koksma (log‖P‖ = log√3, optimistic) | 4.84 | 4.98 | 3.41 | 2.88 |
| cyclotomic LP, for comparison (B_4 = 0.870, INSIGHT-B) | 0.997 | — | — | — |

**Range as d→∞.** These are necessary conditions at the top x only, so they are upper bounds on what each input could prove.
- **E1 honest:** the largest k passing is 2, 6, 20 at d = 10³, 3·10³, 10⁴. That is k ≈ (0.014 → 0.018)·d/log d: a d/log d range, not linear.
- **E1 + Odlyzko:** 3, 9, 27 at the same d.
- **E1 ideal:** k ≤ 0.0307 d = d/32.5 (closed form at d→∞: c = 0.03075). The paper bound is already d/38. Res(P,P*) is exactly the diagonal-free (Λ = 0) energy (WEDGE-SCHUR Lemma E), and WEDGE-LENSES L2 turns it into a bound valid for every x. So energy at a single frequency has at most about 15% of the constant left to give. It cannot reach 0.289.
- **E2 (Erdős–Turán):** k ≤ 2 at d = 10⁴. This is the √d-type range.

## 3. Arc counts (E_k) for Theorem R [C]

INSIGHT-A sec. 3 asks for (E_k): #{outer roots in an arc of length l} ≤ (1+ε)·d·l/2π for l ≥ c/k. This is false on Boyd's family below one period [C, `e2_compare.log`]:
- the outer roots of x^{3k}+x^{2k}−1 come in pairs at angular gap (2π − 2φ)/k = 1.408/k, with φ = 2.4377;
- an arc of that length holds 2 roots, against a uniform count of 0.448: a factor of **4.46**;
- so (E_k) with constant 1+ε needs c ≥ 2π/(1+ε), a full period. This is consistent with Theorem R's loss of 1.647 on this family.

Separately, FRL arc discrepancy C√(log d/d) gives relative error O(1) at scale 1/k only for k ≲ √(d/log d) [C]. Dead.

## 4. Stretch obstruction: why no equidistribution theorem reaches the linear wedge [C, elementary]

**Stretch identities.** If Q has degree D and P(x) = Q(x^k) is irreducible (Capelli), then:
- deg P = kD;
- house(P)^d = house(Q)^D;
- P has k·k_Q inside roots;
- μ̂_P(nk) = μ̂_Q(n), and μ̂_P(m) = 0 for k ∤ m.

**Consequence.** Any bound at frequency k = c·d valid for the whole class is in particular a bound for frequency 1 of polynomials of degree D = 1/c ≤ 38. Two things follow:
- No bound whose error tends to 0 with d can hold at k = c·d. Boyd's family has |μ̂(k)| = |s_1(Q)|/3 = 1/3 for every d.
- Every degree-asymptotic equidistribution theorem (Bilu, FRL, Petsche, Baker–Ih, Erdős–Turán) is vacuous at degree ≤ 38: its error terms are ≥ 1 there (sec. 2).

E1 is stretch-covariant: it loses nothing under stretching, but it also gains nothing. The open wedge is therefore, at its core, a bounded-degree (finite or exact) problem. This agrees with WEDGE-LENSES 11 ("contains the low-degree problem by stretch invariance") and with WEDGE-SCHUR sec. 17.2: energy-only arguments stop at Poisson-size fluctuations, while the thresholds need sub-Poisson regularity for τ > 0.1.

## 5. Other items in the area, one line each

- **Zhang, adelic and Arakelov heights:** P is a unit, so every finite-place local height is 0. Adelic equidistribution adds nothing beyond the archimedean energy [C].
- **Capacity, Fekete points, transfinite diameter:** the roots lie in a set of capacity 1 + O(1/d) ≥ 1, so Fekete–Szegő gives no obstruction [C]. Pritsker-type capacity bounds lose a factor 2 (WEDGE-LENSES idea 6, dead).
- **Weil height:** this is x/d itself, already the input of E1.

## Ranked table

| rank | idea | margin (4,41) | margin (5,60) | d→∞ range | status | next step |
|---|---|---|---|---|---|---|
| 1 | Diagonal-free (mutual) energy via Res(P,P*), i.e. ideal Bilu (Λ = 0) | 1.089 | 1.075 | ≤ d/32.5 at the top (paper: d/38 for all x) | exhausted; at most about 15% of the constant left | none here. Energy inside the LP (SOCP) belongs to 7-coulomb |
| 2 | FRL / Petsche smoothed discriminant energy + Odlyzko | 1.354 | 1.342 | k ≲ 0.02 d/log d | DEAD (diagonal loss log d) | — |
| 3 | FRL / Petsche with \|disc\| ≥ 1 | 1.544 | 1.511 | k ≲ 0.015 d/log d | DEAD | — |
| 4 | Arc counts (E_k) for Theorem R from FRL discrepancy | — | — | k ≲ √(d/log d) | DEAD; (E_k) false on Boyd's family below one period (factor 4.46) | — |
| 5 | Erdős–Turán / Soundararajan + Koksma | 4.84 | 4.98 | k = O(√d)-type | DEAD | — |
| 6 | Zhang / adelic / capacity / Fekete | n/a | n/a | none | DEAD (units have no finite-place height; capacity ≥ 1) | — |

**Bottom line for the parent.** Equidistribution (O2) cannot be supplied by potential theory at angular scale 1/k with k linear in d. Stretch invariance makes that scale a bounded-degree problem. The only potential-theoretic quantity with no diagonal loss, Res(P,P*), is already in the paper bound d/38. Its single-frequency ceiling is about d/32.5. Resources should go to exact or finite methods (pull-back principle PB, trees, SOCP with energy) rather than to equidistribution.
