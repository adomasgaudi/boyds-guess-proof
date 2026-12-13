Status: NOT PROVED (FABLE-A, structural / analytic angle, 13 Dec 2026; AI-only, unrefereed). No uniform argument for k = 4, 32 ≤ d ≤ 43 was found. What this note contains: seven statements proved on paper (among them: exactness of the integer series, the arithmetic form of the relaxed problem, the classification of the d → ∞ limit, a top-slice lattice for the Schur parameters, a positive form of the echo identity), two d-free conjectures with float evidence (Strong Boyd M·house^k ≥ θ^{3/2}; limit pairs have M ≥ golden ratio), one small new arithmetic lever (individual power sums, worth at most about 0.002 in g_4), and nine dead ends with the reason for each. Nothing here changes a PROOF OK line.

Labels: [P] proved here on paper, short, hand-checkable; [P-cite] proved here modulo a classical theorem recalled from memory, not re-read; [N] float computation (script named); [C] conjecture; [H] heuristic.

Scripts (float, seconds to 3 minutes, one core), in `f345_code/`: `fableA_sb.py` (Strong Boyd on height-1 polynomials, log `fableA_sb13.log`), `fableA_pairs.py` (limit pairs), `fableA_fam.py` (the family z^N − z^8 − z^4 + 1), `fableA_chk.py` (identity checks), `fableA_inside.py` (inside second-order test).

Notation as in INSIGHTS.md: P monic in ℤ[z], degree d, |P(0)| = 1, non-reciprocal, k roots a_i inside the unit disc D, N = d − k roots α_j outside; x = log M(P); τ = log house(P); t_j = log|α_j| ≤ τ, Σ t_j = x; ε = P(0); f = εP/P* = 1 + a_m z^m + … ∈ ℤ⟦z⟧; c_in, c_out the two real Blaschke products (degrees k and N), c_in = f·c_out, c_in(0) = c_out(0) = e^{−x}; γ_j, γ'_j their Schur parameters; θ the plastic number; L = L_B = (3/2) log θ; φ the golden ratio. A counterexample to Boyd has dτ < L, hence x ≤ Nτ < L(1 − k/d) ("top").

---

## 0. Verdict in plain words

1. **The gap cannot be closed by an argument that uses the degree only through "τ < L/32 and x < L".** By Theorem 2 below, the problem "integer series f, two Blaschke products" has no fake solutions at all: its solutions are exactly the integer polynomials. So a d-uniform argument is a classification statement about polynomials with four roots inside and small house, of every degree at once. For k = 1 that classification exists (the five Pisot numbers below θ^{3/2}) and is what the Lean row uses. For k = 4 it does not exist.
2. **The right d-free statement is Strong Boyd:** M(P)·house(P)^k ≥ θ^{3/2}, i.e. x + kτ ≥ L. It implies Boyd for every d, it does not mention d, it is tight exactly at Boyd's family, and it holds on every height-1 polynomial of degree ≤ 13 [N]. In this form the pull-back principle reads "the admissible (x, kτ) region does not depend on k". I could not prove it.
3. **The limit d → ∞ is completely arithmetic** (Theorem 4): limits of counterexample-like sequences are pairs (A, Q), A an integer unit polynomial with at most k roots inside, Q a product of cyclotomic polynomials, |Q| ≤ |A| on the circle; the limiting density of the outside roots is log|A/Q|/2π. On a float sample every such pair has M(A) ≥ φ, with equality only for cyclotomic multiples of 1 ± z^j − z^{2j} [N]. So in the limit the integrality of f alone already gives the ideal value 2 sinh x ≥ 1; no resultants are needed there.
4. **Every analytic route I tried reduces to one quantity:** the frequency-4 Fourier coefficient of the outside-root angles (O_4), with about 30 roots. Only arithmetic bounds it. The certificate LP is that arithmetic with a known loss. I found no closed-form replacement.
5. The practical route to 32–43 remains K4-OPUC section 7 (coupled certificate plus R(z^4) keys, one stage for the window). Nothing here replaces it.

---

## 1. Statements proved here

### Lemma 1 (window facts) [P]

Let P be as above with M(P) < φ (in particular any Boyd counterexample, since θ^{3/2} < φ). Then:
- (a) |a_m| = 1.
- (b) If m = k, then c_in has parameters (e^{−x}, γ_1, …, γ_{k−1}, σ) with σ = ±1, c_out shares γ_1..γ_{k−1}, and
  a_k = σ,  γ_k(c_out) = σ·(1 − 1/(2 sinh x · Π)),  Π = ∏_{0<j<k}(1 − γ_j²).
- (c) Hence for a Boyd counterexample with m = k: σ·γ_k(c_out) < 0 and |γ_k(c_out)| = 1/(2 sinh x·Π) − 1 > θ^{1/2} − 1.

Proof. Echo identity: a_m e^{−x} = (1 − e^{−2x})·Π_{0<j<m}(1 − γ_j²)·(γ_m − γ'_m), i.e. a_m = 2 sinh x·Π·(γ_m − γ'_m). (a): |a_m| ≤ 4 sinh x < 4 sinh(log φ) = 2. (b): γ_k = σ because a degree-k Blaschke product has k layers; γ'_k = σ − a_k/(2 sinh x·Π); a_k = −σ would give |γ'_k| = 1 + 1/(2 sinh x·Π) > 1, so a_k = σ. (c): 2 sinh x < 2 sinh L = θ^{−1/2}. ∎

Check [N, fableA_chk.py]: x^12 + x^8 − 1 gives γ_4(c_out) = 1/θ; z^13 − z^4 + 1 gives 0.5967 predicted and found; z^41 − z^8 − z^4 + 1 gives 5·10^{−5} (2 sinh x is within 10^{−4} of 1 there).

Reading: Boyd's guess for m = k says that a Blaschke product with all zeros in the thin annulus e^{−τ} ≤ |ζ| < 1 cannot have a k-th Schur parameter of size θ^{1/2} − 1 or more with the sign −σ, once its first k − 1 parameters are those of the inside product. Analytically it can (four clusters); the arithmetic must forbid it.

### Theorem 2 (the integer series is exact) [P]

Let h and g be finite real Blaschke products of degrees k and N with h(0) = g(0) > 0 and no common zero. Then h/g ∈ ℤ⟦z⟧ if and only if there is a monic P ∈ ℤ[z] with |P(0)| = 1, of degree k + N, whose roots inside D are the zeros of h and whose roots outside are the reflections 1/ζ̄ of the zeros ζ of g. Then h/g = εP/P*.

Proof. Put P = ∏(z − a_i)·∏(z − 1/ζ̄_j), a real monic polynomial. Directly, h/g = P(z)/(P(0)·P*(z)) with P* the reverse. P and P* are coprime: their common zeros would be an a_i equal to a ζ_j. If h/g ∈ ℤ⟦z⟧, Fatou's lemma gives h/g = U/V with U, V ∈ ℤ[z] coprime, V(0) = 1. So V = P* (both have constant term 1) and U = P/P(0). V integral gives P(0) ∈ ℤ and the coefficients of P in ℤ; the leading coefficient of U is 1/P(0) ∈ ℤ, so P(0) = ±1. The converse is the definition of f. ∎

Consequences.
- The only arithmetic in the whole problem is "f ∈ ℤ⟦z⟧" taken with **all** its coefficients (2d + 1 of them determine f). The cyclotomic resultants (A2), the unit masses of the roots, the discriminant and the parity of real roots are all consequences of it.
- The project's method keeps one coefficient (a_m) and adds (A2). The certificate loss is the price of the coefficients a_n, n > m, that are not used.
- The natural tool that uses all coefficients is a Schur tree over integer sequences (Dufresnoy–Pisot for k = 1, Chamfy for more poles). In it the degree is the depth at which a perfect mirror appears. See section 4, route B.

### Theorem 3 (the relaxed problem is still arithmetic) [P-cite]

Let f ∈ 1 + zℤ⟦z⟧, let h be a real Blaschke product of degree k with h(0) = e^{−x}, and let g be any Schur function (not assumed inner) with f·g = h and no common zero with h. Then f = U/V with U, V ∈ ℤ[z] coprime, U(0) = V(0) = 1, and:
- U has exactly k zeros in D, the zeros of h;
- the zeros of V in D are the zeros of g;
- |V| ≤ |U| on the unit circle.
Conversely every such pair (U, V) gives a triple (f, g, h) with g = hV/U. The pair comes from a polynomial P (U = εP, V = P*) iff |U| = |V| on the whole circle, iff g is inner.

Proof. 1/f = g/h ∈ ℤ⟦z⟧ is meromorphic in D with k poles and bounded near the circle (|1/f| ≤ 1/|h|). The Salem–Pisot rationality lemma (integer coefficients, finitely many poles, remainder in H²; general form: D. G. Cantor 1963, bounded characteristic) gives rationality, and Fatou's lemma the integer pair. The poles of 1/f are the zeros of h; |V/U| = |g| ≤ 1 on the circle. The converse: g = hV/U has no pole in the closed disc (where U vanishes on the circle, V vanishes too), and |g| ≤ 1 on the circle. ∎

Reading. Dropping "c_out is a Blaschke product of the right degree" does not create continuous families of fake solutions. It creates only **sub-reciprocal pairs** (|V| < |U| somewhere). By the classical pattern (Dufresnoy–Pisot for k = 1), these are the accumulation points of genuine polynomials: P_n = U ± z^n V has the k inside roots of U for every large n when |U| > |V| on the circle (Rouché).

### Theorem 4 (classification of the limit d → ∞) [P-cite]

Fix k and C < 2. Let P_n be non-reciprocal units with k roots inside, degrees d_n → ∞ and house(P_n)^{d_n} ≤ C. Then along a subsequence:
- (i) f_n → F coefficientwise, F = A/Q with A, Q ∈ ℤ[z] coprime, A(0) = Q(0) = 1;
- (ii) Q is, up to sign, a product of cyclotomic polynomials;
- (iii) A has k' zeros in D with 1 ≤ k' ≤ k, the limits of those inside roots of P_n that stay away from the circle;
- (iv) |Q| ≤ |A| on the unit circle;
- (v) x_n → x_∞ = log M(A);
- (vi) the root measures μ_n = Σ_j t_j δ_{arg α_j} converge weakly to dμ = log|A(e^{it})/Q(e^{it})| dt/2π, so O_m(P_n) → 2m∫cos(mt) dμ.

Proof.
1. τ_n ≤ log C/d_n → 0 and x_n ≤ log C. u_n = −log|c_out,n| is positive harmonic on |z| < e^{−τ_n} with u_n(0) = x_n, so by Harnack it is bounded on each |z| ≤ r < 1 for large n. Hence |f_n| = |c_in,n|·e^{u_n} is bounded there, and by Cauchy the integer coefficients a_j(P_n) are bounded for each j. A diagonal subsequence makes every coefficient eventually constant: f_n → F ∈ 1 + zℤ⟦z⟧, locally uniformly.
2. c_in,n → B (Blaschke of degree k' ≤ k, B(0) = e^{−x_∞}); k' ≥ 1 because x_n ≥ log θ (Smyth). c_out,n → g, a Schur function with gF = B; g is zero-free in D by Hurwitz (zero-free on |z| < e^{−τ_n}, and g(0) ≠ 0).
3. Theorem 3 applies to (F, g, B): F = A/Q, A with the k' zeros of B, Q with no zero in D. Q ∈ ℤ[z] has Q(0) = 1 and no zero in D: the product of its root moduli is 1/|leading coefficient| ≤ 1, so every root is on the circle, the leading coefficient is ±1, and by Kronecker Q is a product of cyclotomic polynomials.
4. Jensen for A: ∫log|A| = log|A(0)| + Σ_{inside} log(1/|a|) = x_∞, and ∫log|A| = log M(A). M(A) < 2 forces leading coefficient ±1.
5. For |ζ_j| = e^{−t_j} → 1 the Green function of D with pole ζ_j is t_j times the Poisson kernel at arg ζ_j, up to a factor 1 + o(1), uniformly on |z| ≤ r. So u_n − Poisson[μ_n] → 0 and u_n → −log|g|. g = BQ/A is rational and zero-free in D, so −log|g| is the Poisson integral of its boundary values −log|g| = log|A/Q| (logarithmic singularities only, no point mass). ∎

Checks [N, fableA_fam.py]. P_N = z^N − z^8 − z^4 + 1 (pair A = 1 − z^4 − z^8, Q = 1): k = 4, m = 4 for N = 33..101; M = φ to three digits (1.6172 to 1.6189); d·τ = 0.921, 0.906, 0.895, 0.890 at N = 33, 37, 41, 43, falling slowly towards log sup|A| = log √5 = 0.805 (0.838 at N = 101). These are honest primitive-looking k = 4, m = 4 polynomials in the open window, with Boyd ratio dτ/L about 2.1 to 2.2 (irreducibility not checked).

Corollary [P]. In the limit the echo identity reads a_m = 2 sinh x_∞·Π·(γ_m(B) − γ_m(BQ/A)), and Boyd's guess for all large d at fixed k is the statement sup_{|z|=1}|A/Q| ≥ θ^{3/2} for every limit pair. The stronger statement M(A) ≥ θ^{3/2} is the limit of Strong Boyd (section 2).

### Lemma 5 (top slice: Schur parameters are power sums) [P]

Suppose all outside roots have the same modulus e^τ (this is the case x = Nτ, the "top"). Put κ_n = 1/(1 − e^{−2nτ}) and s_n = Σ_β β^n ∈ ℤ. Then for every n ≥ 1

  s_n = Σ_i a_i^n + κ_n·(S_n + Σ_i (a_i^{−n} − a_i^n)).

In particular for n < m (S_n = 0): s_n = (Σ_i a_i^{−n} − e^{−2nτ} Σ_i a_i^n)/(1 − e^{−2nτ}), and for n = 1: γ_1 = −(s_1 − Σ_i a_i)(1 − e^{−2τ})/(2 sinh x).

Proof. On |α| = e^τ: Re α^n = κ_n·Re(α^n − ᾱ^{−n}), so Σ_out α_j^n = κ_n O_n; O_n = S_n − I_n; I_1 = 2 sinh x·γ_1. ∎

Check [hand]: x^12 + x^8 − 1 has e^{−8τ} = 1/θ, κ_4 = 4.0796, Σa^4 = 4/θ, Σa^{−4} = 4θ, S_4 = −4, and the formula gives s_4 = −4.000 (Newton: −4).

Consequences.
- At the top the integers (s_1, s_2, s_3), i.e. the three top coefficients of P, pin (γ_1, γ_2, γ_3) to a discrete set once x is given. Near γ = 0 the spacing in each γ_n is about (L/d)/sinh x: 0.0345, 0.0302, 0.0261, 0.0248 at d = 32, 36, 41, 43 [N].
- For n = m = 4 and γ = 0 (inside roots on the pull-back circle), s_4 is a function of τ alone: σ s_4 = (4 − 8 sinh x)/(1 − e^{−8τ}) − 4e^{−x}, x = Nτ. At the Boyd boundary τ = L/d it equals 7.03, 7.64, 8.41, 8.72 at d = 32, 36, 41, 43 [N]. It must be an integer, so the boundary point itself is excluded, and the nearest admissible top-slice points are at x/top = 0.976, 0.992, 0.989, 0.995.
- This is arithmetic that neither (A1 at order m) nor (A2) contains: the individual integrality of Σβ^n and Σβ^{−n} (the method uses only their difference S_n). See section 5, lever A3, for why it is worth little.

### Lemma 6 (positive form of the echo identity) [P]

Let m = k. Write c_in = N/D with D = ∏(1 − a_i z), and let B_σ be the monic polynomial σ(zN − D) of degree k + 1. Its zeros are the k + 1 points of the unit circle where z·c_in(z) = 1, and B_σ(0) = −σ. Let μ_out be the Clark measure of z·c_out, i.e. the probability measure on the circle with (1 + z c_out)/(1 − z c_out) = ∫(e^{it} + z)/(e^{it} − z) dμ_out. Then

  ∫ |B_σ|² dμ_out = 2σ·a_k·e^{−x} = 2 e^{−x}  (in the window).

Proof. The Clark measures μ_in, μ_out of z c_in, z c_out have Carathéodory functions that differ by 2z(c_in − c_out)/((1 − zc_in)(1 − zc_out)) = 2a_k e^{−x} z^{k+1} + …, so their moments agree up to order k and the (k+1)-st differ by a_k e^{−x}. |B_σ|² is a Laurent polynomial of degree k + 1 with extreme coefficients B_σ(0); μ_in is carried by the zeros of B_σ. So ∫|B_σ|² dμ_out = ∫|B_σ|² d(μ_out − μ_in) = −2B_σ(0)·a_k e^{−x}. ∎

Check [N, fableA_chk.py]: x^12 + x^8 − 1 gives 1.50975533 on both sides.

Reading. This is K4-PICK's quadrature remark made into an identity: the integer a_k is the squared L²(μ_out) norm of the inside node polynomial, so its sign is forced (Lemma 1 (b)). It is equivalent to the echo identity (‖B_σ‖² = 2(1 − σγ'_k)·∏_{j<k}(1 − γ_j²)), so it gives no new inequality by itself. Dead as a tool, kept as the cleanest statement of the coupling.

### Lemma 7 (agreement with 1 + a z^m is bounded by the degree) [P]

If f ≡ 1 + a_m z^m mod z^K then K ≤ d + m, because εP − (1 + a_m z^m)P* is a nonzero polynomial of degree at most d + m divisible by z^K. Boyd's family has K = d + m exactly: (1 − z^k)(1 + z^k − z^{3k}) = −P + z^{4k}. This sharpens CURIOSITY N7 ("Boyd's f imitates 1 − z^k for as long as the degree allows"). I found no inequality that uses it: the Parseval form 1 + r^{2m} + Σ_{n ≥ K} a_n² r^{2n} = mean of |f|² on |z| = r needs the same control of c_out as everything else (dead end D5).

---

## 2. Two d-free conjectures and their evidence

### Conjecture SB (Strong Boyd) [C]

For every non-reciprocal unit P with k roots inside: M(P)·house(P)^k ≥ θ^{3/2}, i.e. x + kτ ≥ L.

- It implies Boyd: x + kτ ≤ (d − k)τ + kτ = dτ.
- It is a statement about pairs (x, τ) with no degree in it. In the (τ, x) plane the forbidden region is the triangle below the line x + kτ = L and above Smyth's line x = log θ; its corner (τ, x) = (L/3k, log θ) is Boyd's family.
- In the reversed orientation (P* has k roots b_i outside, the rest inside) it reads ∏_{i ≤ k}|b_i| ≥ θ^{3/2}·(smallest root modulus)^k. For k = 1: "the largest conjugate of a Pisot unit is at least θ^{3/2} times its smallest conjugate".
- k = 1 is a theorem [P-cite]: Pisot numbers below θ^{3/2} are θ, 1.3803, 1.4433, 1.4656, 1.5016 (Dufresnoy–Pisot); their values of (x + τ)/L are 1.000, 1.237, 1.142, 1.359, 1.363 [N, fableA_sb.py and a direct check].
- Float evidence [N, fableA_sb13.log]: all monic polynomials with coefficients in {−1, 0, 1}, |P(0)| = 1, degree ≤ 13, non-reciprocal, no root on the circle (reducible ones included, which can only lower the minimum). Minimum of (x + kτ)/L for each (d, k): exactly 1.0000 at (3,1), (6,2), (9,3), (12,4) (Boyd's family) and at least 1.142 everywhere else. For k = 4: 1.486 (d = 9), 1.264 (d = 10, induced from x^5 − x^4 + x² − x + 1, which has k = 2), 1.300 (d = 11), 1.000 (d = 12), 1.290 (d = 13).
- The naive variant with the first index, x + mτ ≥ L, is FALSE: 0.90 at (9,3), 0.896 at (13,4), and x^n + x + 1 has M → 1.3814, house → 1, m = 1 (dead end D1). The count k, not the index m, is the right weight.
- Pull-back in this language: SB_k at (x, τ) for an induced polynomial Q(z^k) is SB_1 at (x, kτ) for Q. The pull-back principle PB is the statement that the admissible region in the variables (x, kτ) is the same for every k.

### Conjecture J∞ (limit pairs) [C; k = 1 is P-cite]

Let A ∈ ℤ[z] with A(0) = 1 have k ≥ 1 zeros in D, and let Q be a product of cyclotomic polynomials with |Q| ≤ |A| on the unit circle. Then M(A) ≥ φ, with equality only for A = (cyclotomic)·(1 ± z^j − z^{2j}).

- For k = 1 this is contained in Dufresnoy–Pisot: the reverse of A is a Pisot polynomial times cyclotomic factors (a Salem factor is impossible, because Q would have to vanish at non-roots of unity), the pair makes it a limit point of the Pisot numbers, and the smallest limit point is φ.
- Float evidence [N, fableA_pairs.py]: A with coefficients in {−1, 0, 1}, degree ≤ 11 (≤ 10 for the table below); Q among 1, Φ_q (q ≤ 30), Φ_p Φ_q (p, q ≤ 12), 1 ± z^n (n ≤ 24); the inequality tested on 1440 points. 27 370 hits (A, Q) with 1 ≤ k ≤ 4 were found (one A can occur with several Q). Smallest values of M(A):

| M(A) | k found | example A (coefficients from z^0), Q |
|---|---|---|
| φ = 1.6180 | 1, 2, 3, 4 | 1 − z − z², Q = 1; 1 − z² − z⁴; 1 − z³ − z⁶; 1 − z⁴ − z⁸; and cyclotomic multiples such as (1 − z³)(1 − z² − z⁴) with Q = 1 − z³ |
| 1.7221 | 2, 4 | (1, −1, 0, 0, 0, 1, 1), Q = 1 + z⁶ |
| 1.7368 | 3 | (1, 0, 0, −1, 0, −1, 0, 0, −1), Q = 1 + z² |
| θ² = 1.7549 | 1, 2, 3, 4 | (1, −1, −1, 0, −1), Q = 1 + z³ |

  No hit has M(A) < φ, and every hit has sup|A| ≥ √5 on the circle. The five hits with M(A) = φ that I factored by hand are all of the form (cyclotomic)·(1 ± z^j − z^{2j}); the other φ-hits were not factored.
- Meaning. With Theorem 4: a sequence of polynomials with k inside roots, bounded house^d and d → ∞ has liminf M ≥ φ, i.e. 2 sinh x ≥ 1 in the limit, with **no** equidistribution hypothesis and no resultant. f10_JOINT's Lemma U proved the same limit only for annulus-valued c_out; J∞ would remove that hypothesis. In the limit the equidistribution of the outside roots is not an input: the density log|A/Q|/2π is whatever the pair says, and it is the arithmetic of the pair that keeps M(A) ≥ φ.
- SB in the limit τ → 0 needs only M(A) ≥ θ^{3/2}, which is weaker than J∞.

---

## 3. The four suggested directions, each with its verdict

| direction | what I did | verdict |
|---|---|---|
| (a) sharp coupled inequality, inside Blaschke vs outside echo | Lemma 1 (b), (c): the coupling is an exact formula for γ_k(c_out). Lemma 6: its positive (quadrature) form. Tried a closed inside bound σI_4/4 ≤ 2 sinh x·(1 + (cosh x − 1)|γ|²): true to second order (INSIGHTS v2.4), false as stated by 4 % at |γ| = 0.05 and badly near |γ| = 1 [N, fableA_inside.py] | Exact identities found; no inequality beyond the echo identity. The missing factor is always the bound on O_4, which is arithmetic. |
| (b) extremal principle: worst case induced, k = 4 reduces to k = 1 at d/4 | Restated exactly as "the SB region in (x, kτ) is k-free" (section 2). The limit case is J∞ with equality set = induced golden pairs. Looked for an algebraic reduction: Frobenius P_4 = ∏(w − β⁴) keeps k = 4 and multiplies x by 4 (Lemma S0 for P_4 gives sinh 4x ≥ 1, weaker than sinh x ≥ 1/4); exterior powers have many roots inside; averaging over the 4th roots of unity returns the identity S_4 = I_4 + O_4 | No proof. PB is exact for genuine polynomials in every float sample (SB), false for the one-coefficient relaxation by 0.0006 (K4-PICK). By Theorem 2 the difference is carried by the unused coefficients a_n, n > 4. |
| (c) Ronkin convexity plus echo | The n-th Fourier mode of log|P(re^{it})| is −(r^{−n}Σ_{|β|<r} β^n + r^n Σ_{|β|>r} β^{−n})/2n; S_n is the total jump of r^n·(mode) across the amoeba. For n ≥ 1 the pieces have coefficients cos(nθ_j) of both signs, so there is no convexity. Hardy's convexity of log sup_r|f − 1| gives Theorem R again | Dead (D6). Answers CURIOSITY R9.4: the dictionary is real, the convexity is not. |
| (d) variational argument on the dual LP measure | The dual extremal measure is a relaxation object; by Theorem 2 the true feasible set is discrete. In the limit the true "extremal measures" are the densities log|A/Q|/2π of Theorem 4, and the induced golden pair is extremal among them (J∞, float). At finite d I found no variational characterisation | Limit statement found (conjectural); finite d open. |

---

## 4. What would give a uniform proof, and what exactly remains

**Route A: Strong Boyd by pull-back.** Remaining statement: SB_4, i.e. no pair (U, V) of Theorem 3 with k = 4 and x + 4τ < L. Known: SB_1 [P-cite]. Missing: any mechanism that transfers SB_1 at (x, 4τ) to SB_4 at (x, τ). I have none. The one-coefficient relaxation cannot do it (K4-PICK's ridge).

**Route B: a degree-free Schur tree (index 4).** This is how the k = 1 row is proved in the Lean, and by Theorem 2 it is the exact form of the problem.
- Unknowns: c_in, a real Blaschke product of degree 4 with c_in(0) = e^{−x} (four real parameters and a sign; when m = 4 these are (x, γ_1, γ_2, γ_3, σ)), and the integer sequence a_1, a_2, ….
- Node test at depth n: there is a parameter point in the region x + 4τ ≤ L such that c_in/f has Schur parameters in [−1, 1] up to order n and c_in/f is zero-free in |z| < e^{−τ} to order n (Carathéodory–Toeplitz positivity of the log-coefficients of c_out(e^{−τ}z)).
- Width: a_n lies in an interval of length 4 sinh x·∏_{0<j<n}(1 − γ'_j²) < 2 sinh L·2 = 2θ^{−1/2} < 2, so at most two integer choices per level. Two admissible values of a_n at one node move γ'_n by at least θ^{1/2} > 1, so a node branches only where both children have |γ'_n| ≥ θ^{1/2} − 1.
- Termination: by Theorems 3 and 4 an infinite branch is a pair (U, V) in the closed region. The tree is finite iff the region contains finitely many pairs and no sub-reciprocal one. SB_4 says the open region is empty; Boyd's x^12 + x^8 − 1 sits on its boundary.
- Honest obstacles: (i) each node is a feasibility question for a semi-algebraic set in four or five real variables, to be decided rigorously; (ii) the zero-free radius separates a genuine polynomial of house e^{τ_0} from the region only at depth about 1/(τ_0 − τ), so branches near the boundary are long (hundreds of levels for the window 32–43); (iii) finiteness is a conjecture. I ran nothing.
- Cheapest test: the same tree in the symmetric sector γ = 0, where it is the k = 1 tree in w = z⁴ and the answer is known; then the full tree near γ = 0 to depth 60, counting nodes. Kill rule: node count growing faster than 1.3 per level.

**Route C: stage certificates (existing, numerical).** K4-OPUC section 7. What this note adds to it: Lemma 1 (b) as the clean statement of the coupling; Lemma 5's lattice as an optional extra constraint (lever A3 below); nothing else.

**What a proof of the gap needs, in one sentence.** A bound |O_4| < 4 − 8 sinh x − (inside second-order term) for every outside configuration compatible with O_n = −I_n (n < 4), which in terms of the roughly 30 outside angles is |Σ cos 4θ_j| ≲ 0.28 N to 0.33 N (d = 41 to 32) [N, from K4-EQUI section 0 and Lemma 1]. A smooth density with that Fourier coefficient is excluded at once by Res(P, z⁴ − 1) or Res(P, Φ_8) (the product over the 4th or 8th roots of unity would be about e^{−10}) [H, hand estimate]; what survives is clustered configurations, and only finer arithmetic (more keys, or the higher a_n) excludes those.

---

## 5. A small new lever, and the dead ends

### Lever A3: individual integrality of the power sums [P for the slice, H for the size; not run in an LP]

Σ_out Re α_j^n = s_n − Σ_i a_i^n with s_n ∈ ℤ, and the same with −n. Re z^n and Re z^{−n} are harmonic, so they can be added to the tilted certificate (Lemma C of K4-OPUC) exactly like h_n, one integer branch per value of s_n. The method so far uses only s_n − s_{−n}.
- Effect at γ = 0 near the top, by hand: with u = 1 − x/top, the unit-circle part of the swept measure has mass N·u, so the lattice of Lemma 5 is blurred by ±N·u·(1 − e^{−8τ}) in O_4, while the lattice step is (1 − e^{−8τ}). At d = 32 the branch σs_4 = 7 falls short of the needed O_4 for every u, and the branch σs_4 = 8 becomes feasible only for u ≥ 0.016. So x/top > 0.984 is excluded at d = 32 (γ = 0). With the measured slope of the coupled value in x (0.9919 at the top, 0.9868 at 0.96 top) that is a gain of about 0.002. At d = 41 the same computation excludes only x/top > 0.9926, a gain of about 0.0006.
- Once one whole root is free (u ≥ 1/N ≈ 0.03) the lattice is washed out completely.
- Verdict: valid, new, cheap, small; the same size as the parity lever N3 or smaller. Worth adding only if a stage at d = 32 to 34 is short by 0.002.

### Dead ends

| # | idea | why it is dead |
|---|---|---|
| D1 | "Smyth with a zero-free radius": x + mτ ≥ L for the first index m | False for genuine polynomials: x^n + x + 1 (M → 1.3814, house → 1, m = 1); 0.896 at (d, k) = (13, 4) [N]. The weight must be k (Conjecture SB). |
| D2 | Dimitrov's method (integer square roots of Frobenius twists, capacity of a hedgehog), which is d-uniform by nature | By the congruence Dimitrov uses (the Frobenius twists agree mod 4; I did not re-derive it for f), √(f_4/f_2) ∈ ℤ⟦z⟧ and the method applies. But its constant is house^d ≥ 2^{1/4}, i.e. dτ ≥ (log 2)/4 = 0.173 < L, and the four inside roots add spines of length about M to the hedgehog, which makes it worse. It cannot reach Boyd's constant. [P sketch; the mixed hedgehog capacity was not computed] |
| D3 | Sup-norm route (Theorem R), sharpened to |a_m| ≤ 2 sinh x + 2 r^{−m} sinh(Λ_r − x), Λ_r = max_{|z|=r}(−log|c_out|) | The sharpened form is exact in the ideal case, but Λ_r − x is the sup of the root potential at depth δ below the circle. With 30 roots of mass τ the potential under a root is about log(1 + 2τ/δ) ≈ 0.5 at δ = 0.04, against 0.06 allowed. Only the 4th Fourier mode is small, not the sup. |
| D4 | Frobenius: apply the first-order bound to P_4 = ∏(w − β⁴), whose first coefficient is S_4 = ±4 | Gives sinh(4x) ≥ 1, weaker than sinh x ≥ 1/4, because c_in(P_4)(0) = e^{−4x}. Taking 4th roots is possible only for c_out (zero-free), and then one recovers S_4 = I_4 + O_4. |
| D5 | L² (Parseval) echo: 1 + a_m² r^{2m} + … = e^{2x}·mean_r(|c_in|² e^{2U}) | With U = 0 it reduces, as r → 0, to 2 sinh x ≥ 1 and is weaker for larger r. With U ≠ 0 it needs the L² norm of e^U at depth δ, which is as spiky as in D3. |
| D6 | Ronkin modes / convexity | No convexity for n ≥ 1 (section 3 (c)). |
| D7 | Classify all units with four roots inside and M < θ^{3/2}, ignoring the house (the k = 1 proof does exactly this) | Probably an infinite set for k ≥ 2: sub-reciprocal pairs with non-cyclotomic V give infinite families P_n = U ± z^n V, and for k = 2 these are the limit points of complex Pisot numbers, some of which lie below modulus θ^{3/4} [C?, recalled from Chamfy and Garth, not checked]. The house condition is essential; it is what forces Q cyclotomic in Theorem 4. |
| D8 | Effective compactness: make Theorem 4 quantitative to get an explicit d_0 | The rationality lemma is effective only through Kronecker determinants; the resulting d_0 would be far above the 44 already proved. It says nothing in the window. |
| D9 | A closed-form inside bound replacing the box remainder | The second-order law σI_4/4 − 2 sinh x ≈ 2 sinh x (cosh x − 1)|γ|² is not a global inequality (fails by 4 % at |γ| = 0.05) [N], and with the separate boxes |γ_n| ≲ 0.2 to 0.27 it gives about 0.010, no better than the existing remainder. The gain of the coupled LP comes from the walls at |γ| ≈ 0.04 to 0.08, which are a joint property of the outside measure. |

---

## 6. Honest risks

- Theorems 3 and 4 rest on the Salem–Pisot rationality lemma and on Cantor's theorem as I remember them; neither was re-read. Multiple inside roots need the general (Cantor) form. Theorem 2 needs only Fatou's lemma.
- Step 5 of Theorem 4 (weak convergence of the root measures) was checked by hand once.
- "Dufresnoy–Pisot: the Pisot numbers below θ^{3/2} are five, and the smallest limit point is φ" is quoted from memory; the Lean k = 1 row proves what it needs by its own tree.
- All numerics are tiny samples: height 1, degree ≤ 13 for SB (reducible polynomials included, cyclotomic factors excluded by the no-root-on-the-circle filter); degree ≤ 11 and 190 choices of Q for the limit pairs, with the inequality tested on a 1440-point grid and a 10^{−9} tolerance. They can refute, not prove.
- Lever A3's size is a hand estimate at γ = 0; it was not run in the coupled LP.
- Nothing in this note is machine-checked.
