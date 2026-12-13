Status: NOT PROVED, PLAN READY (Fable B, arithmetic angle, 13 Dec 2026, revised after the coordinator's float test; AI-only, unrefereed). d = 32 is now proved by search, so the open window for k = 4 is 33 ≤ d ≤ 43. New: a rigidity theorem for the binding row m = k (Theorem R), proved on paper and conditional on soft certificate bounds that pass in floats with wide margins (K4-TESTS, "Theorem R test"). Section 6 is the rigorous plan: certificates, interval checks, the rows m ≤ 3, and compute.

Labels: [P] proved here on paper (unrefereed); [P-ref] proved in an earlier project file, re-read by me; [EX] exact identity, checked numerically; [N] float numerics (script named); [H] heuristic; [C] conjecture.

Code: `lean-team/phase2/fableB_code/` (float, numpy only; every run under 10 s on one core). Logs: `reg2.log`, `reg3.log`, `reg_m3.log`, `ml.log`, `m3.log`.

## 0. In plain language

The current proof asks: "can the first nonzero coefficient a_m of f = εP/P* be a nonzero integer?" It answers no by showing |a_m| < 1. For m = k = 4 the best bound is 1.007 at d = 41, so the method fails by under 1 %.

This note stops fighting that inequality. It accepts a_4 = ±1 and asks what the next integers a_5, a_6, a_7, a_8 can be. Three facts do the work.

- **Structure (known in the project, never used in the window).** When m = k and |a_k| = 1, the polynomial εP − P* is ±z^k times a squarefree product of cyclotomic polynomials (Kronecker). So (f + 1)/(f − 1) = L + H, where L is a Laurent polynomial with even integer coefficients and H is a positive-real (Carathéodory) function whose Taylor coefficients are integers.
- **Second quantum (new).** If a_{k+1} = … = a_{2k−1} = 0, then a_{2k} ≤ 0. The value a_{2k} = 0 happens only for the explicit five-term polynomials (z^N − c)(z^{2k} − 1) − c′z^k.
- **Five-term kill (new, by hand).** In the window no five-term polynomial is admissible: each of its four inside roots is deeper than x_top/4.

So row m = 4 is closed as soon as one shows |S_5| < 5, |S_6| < 6, |S_7| < 7 and S_8 > −12 on the region where a_4 = ±1 survives. In the coordinator's float test the worst values are |S_n|/n = 0.79 (against 1) and S_8 = −9.55 (against −12). The current m = 4 proof needs its bound to within 1 %.

At the pull-back point g = 0 itself (the configuration the coupled LP cannot push below 0.983 to 0.992) no certificate is needed at all: trivial bounds and one Cauchy–Schwarz step give the contradiction.

What this does not do: the soft inequalities are not yet certified (section 6.1 lists the 64 certificates and the interval check), and the rows m ≤ 3 are untouched. Row m = 3 is the binding one at d ≤ 36 once m = 4 is gone (section 6.2).

## 1. Setting and prior art

P is monic in ℤ[z], irreducible, non-reciprocal, degree d, exactly k roots a_i in |z| < 1, none on the circle, and house(P)^d < θ^{3/2}. Then:
- P(0) = ε = ±1;
- x = log M(P) ≤ x_top = L_B (1 − k/d), with L_B = (3/2) log θ;
- every outer root has modulus e^{u_j} with 0 < u_j ≤ τ = L_B/d, and Σ u_j = x.

f = εP/P* = c_in/c_out = exp(Σ S_n z^n/n) ∈ ℤ[[z]], S_n = I_n + O_n, and m is the first index with S_m ≠ 0. f = 1 + a_m z^m + …, a_m = S_m/m. N := d − 2k.

Used from earlier files:
- **Index bound and Lemma S0** (BOYD-F345 2.2) [P-ref]: m ≤ min(k, d − k) and |a_m| ≤ 4 sinh x.
- **BOYD-WEDGE R2** [P-ref]: εP − P* = z^m T, T ∈ ℤ[z], T* = ±T, deg T = d − 2m, at least d − 2k distinct roots on the circle. For m = k all roots of T are simple and on the circle.
- **BOYD-JK Theorems 1, 2, 2″** [P-ref, proofs re-read]: the partial fractions of Ψ, integrality of the moments, the case m_0 = 1.
- BOYD-F345 section 7 records that this structure "was not exploited". f7_KSEARCH used it only to prune a search.

What is new here is the link between that structure and the integers a_{k+1}, …, a_{2k} that the F-method can bound softly.

## 2. Lemmas

### Lemma 1 (unit quantum) [P-ref]
If x < asinh(1/2) then |a_m| = 1. In the window 4 sinh x ≤ 4 sinh(0.3826) = 1.568 < 2.

### Lemma 2 (structure for m = k) [P-ref]
Let m = k and |a_k| = 1. Then εP − P* = a_k z^k C̃(z), where C̃ = ±C, C̃(0) = 1, and C is a squarefree product of cyclotomic polynomials of degree N. Put Ψ := (f + 1)/(f − 1). Then

  Ψ = L(z) + H(z),  L = Σ_{i=1..k} l_i (z^i − z^{−i}),  H = Σ_{C(ζ)=0} m_ζ (ζ + z)/(ζ − z),

with all m_ζ > 0. The inside roots of P are exactly the solutions in the disc of L + H = −1. The reflected outer roots 1/ᾱ_j are the solutions of L + H = +1.

### Lemma 3 (dictionary) [P]
Let E(z) := a_k z^k/(f − 1) = Σ e_n z^n. Then E ∈ ℤ[[z]], e_0 = 1, and with a = a_k:

- l_i = −2a e_{k−i} for 1 ≤ i ≤ k (so l_k = −2a);
- m_0 := Σ m_ζ = H(0) = 1 + 2a e_k;
- μ_i := Σ m_ζ ζ^{−i} = a (e_{k+i} + e_{k−i}) for 1 ≤ i ≤ k, and μ_i = a e_{k+i} for i > k.

So all l_i are even integers, all μ_i are integers, and m_0 is an odd positive integer.

Proof. f − 1 = a z^k (1 + b_1 z + …) with b_i = a_{k+i}/a ∈ ℤ, so E = 1/(1 + b_1 z + …) ∈ ℤ[[z]]. Ψ = 1 + 2/(f − 1) = 1 + 2a z^{−k} E. On the other side (ζ + z)/(ζ − z) = 1 + 2 Σ ζ^{−i} z^i, so Ψ = −Σ l_i z^{−i} + m_0 + Σ_{i≥1} (l_i + 2μ_i) z^i with l_i = 0 for i > k. Compare coefficients. Positivity of m_0 is Lemma 2. ∎

Checked on six class members [EX, `chk.py`]: e.g. (z^24 + 1)(z^8 − 1) + z^4 has e = (1, 0, 0, 0, 0, …), m_0 = 1; the measure Unif(z^4 = −1) + Unif(z^8 = −1) + Unif(z^16 = −1) gives m_0 = 3 and S_8 = −12.

### Lemma 4 (second quantum) [P]
Let m = k, |a_k| = 1 and a_{k+1} = … = a_{2k−1} = 0. Then:
- L = −2a (z^k − z^{−k}) ("pure");
- m_0 = 1 − 2 a_{2k} = −S_{2k}/k.

Hence a_{2k} ≤ 0 and S_{2k} ∈ {−k, −3k, −5k, …}, whatever the sign of a_k.

Proof. b_1 = … = b_{k−1} = 0 gives e_1 = … = e_{k−1} = 0 and e_k = −b_k = −a·a_{2k}. So m_0 = 1 − 2a_{2k}. From f = exp(Σ S_n z^n/n): a_{2k} = S_{2k}/(2k) + a_k²/2. ∎

At Boyd's x^{12} + x^8 − 1: S_8 = −4, m_0 = 1 [EX].

### Lemma 5 (rigidity at m_0 = 1) [P-ref, BOYD-JK Theorem 2″]
If m_0 = 1 then C = z^N − c with c = ±1, every mass is 1/N, H = (c + z^N)/(c − z^N), and

  P = (z^N − c) A(z) − c′ z^k,  A = Σ_{i=1..k} λ_i (z^{k+i} − z^{k−i}),  λ_k = 1,  λ_i = l_i/l_k ∈ ℤ.

Proof sketch (re-read). |μ_i| ≤ μ_0 = 1 and μ_i ∈ ℤ. Take the least i_0 ≥ 1 with μ_{i_0} = c = ±1. Then ∫(1 − c ζ^{−i_0}) dm = 0 with a nonnegative real part forces ζ^{i_0} = c on the support, and μ_i = 0 for 0 < i < i_0 forces equal masses. ∎

With Lemma 4: if moreover a_{k+1} = … = a_{2k−1} = 0 and a_{2k} = 0, then P = (z^N − c)(z^{2k} − 1) − c′z^k, the five-term family.

### Lemma 6 (five-term kill) [P, by hand]
Let m = k = 4, m_0 = 1, L pure, N ≥ 24 and x ≤ 0.3826. Then no such P exists. More precisely every inside root has depth t_i = log(1/|a_i|) > x_top/4, which contradicts Σ t_i = x.

Proof.
- By Lemma 5, H = (c + z^N)/(c − z^N). With r = |a_i|: Re H(a_i) = (1 − r^{2N})/|c − a_i^N|² ≥ (1 − r^N)/(1 + r^N) = tanh(N t_i/2) ≥ tanh(12 t_i).
- By Lemma 2, Re L(a_i) = −1 − Re H(a_i). And L = −2a(z^4 − z^{−4}) gives Re L(a_i) = −2a(r^4 − r^{−4}) cos 4θ_i ≥ −4 sinh(4 t_i).
- So every inside root satisfies 4 sinh(4 t_i) ≥ 1 + tanh(12 t_i).   (★)
- (★) fails for 0 < t ≤ asinh(1/4)/4 = 0.06187, because the left side is at most 1.
- (★) fails for 0.06187 ≤ t ≤ 0.09565: the left side is at most 4 sinh(0.3826) = 1.5681, the right side at least 1 + tanh(0.7424) = 1.6306.
- Hence t_i > 0.09565 ≥ x_top/4 for all four roots, so x = Σ t_i > x_top. (|P(0)| = 1 gives x = Σ t_i exactly.) ∎

Sharper [N]: t ↦ 4 sinh(4t) − 1 − tanh(Nt/2) is convex with value −1 at 0, so (★) holds exactly from one crossing point on: 0.113354 at N = 24, 0.118565 at N = 35. So x ≥ 0.4534 and M ≥ 1.5737, above even L_B = 0.4218.

Tightness [N, `cls.py`]: (z^24 + 1)(z^8 − 1) + z^4 has M = 1.57368, equal to that bound. All 3000 members with m_0 = 1, |λ_i| ≤ 2, 24 ≤ N ≤ 35 have exactly 4 inside roots, M ≥ 1.5737 and house^d ≥ 2.396.

### Theorem R (the row m = k = 4, with x-dependent inputs) [P, conditional on CERT and REG]
Fix d with 33 ≤ d ≤ 43 and k = 4. Let x_lo = asinh(1/4) = 0.2475 and cover [x_lo, x_top(d)] by finitely many closed cells X_c.

**CERT.** For every cell X_c and every n = 1..8 there are numbers β_n^+(c), β_n^−(c) ≥ 0 such that every admissible P of degree d with k = 4 and x ∈ X_c has

  −β_n^−(c) ≤ O_n ≤ β_n^+(c).

**The region.** For s = ±1 let I_n(x, g, s) be the n-th inside moment of the degree-4 Blaschke product with Schur parameters (e^{−x}, g_1, g_2, g_3, s). Put

  R_c = {(x, g, s): x ∈ X_c, g ∈ [−1, 1]³, −β_n^+ ≤ I_n ≤ β_n^− for n = 1, 2, 3, and (I_4 ≥ 4 − β_4^+ or I_4 ≤ −4 + β_4^−)}.

**REG.** On every R_c:

  −n + β_n^− < I_n < n − β_n^+ for n = 5, 6, 7,  and  I_8 > −12 + β_8^−.

**Conclusion.** If CERT and REG hold, there is no admissible P of degree d with k = 4 and first index m = 4.

Proof.
1. Let P be such a polynomial. By (S0), 1 ≤ |a_4| ≤ 4 sinh x, so x ≥ x_lo, and x ≤ x_top; so x lies in some X_c. Also 4 sinh x < 2, so a_4 = ±1 (Lemma 1).
2. c_in is a Blaschke product of degree 4, so its parameters are (e^{−x}, g, s) with g ∈ (−1, 1)³. S_n = 0 for n ≤ 3 gives I_n = −O_n, and S_4 = ±4 gives I_4 = ±4 − O_4. With CERT, (x, g, s) ∈ R_c.
3. REG and CERT give |S_n| = |I_n + O_n| < n for n = 5, 6, 7. Since f = exp(Σ S_n z^n/n) and S_1 = S_2 = S_3 = 0: a_5 = S_5/5, a_6 = S_6/6, a_7 = S_7/7. They are integers of modulus < 1, so they vanish.
4. Lemma 2 applies (m = k, |a_4| = 1). By Lemma 4, L is pure and S_8 = −4 m_0 with m_0 odd and positive. REG and CERT give S_8 = I_8 + O_8 > −12, so m_0 = 1.
5. Lemma 5: P = (z^N − c)(z^8 − 1) − c′z^4 with N = d − 8 ≥ 25. Lemma 6: impossible. ∎

Checked once more for this revision:
- Step 3 uses only [z^n] exp(a z^4 + S_5 z^5/5 + …) = S_n/n for 5 ≤ n ≤ 7, because the first product term is z^8.
- Step 4 uses [z^8] = S_8/8 + a_4²/2; integrality of a_8 gives S_8 ≡ 4 mod 8, and Lemma 3 gives m_0 = 1 − 2a_8 > 0.
- Positivity of all masses is BOYD-JK Theorem 1 with j = k: #(inside roots) = j + #(negative masses).
- Lemma 5 needs the support of the measure to be the whole root set of C, which is Lemma 2 (all masses nonzero).
- Nothing in the proof uses irreducibility beyond what the cited lemmas use; a_4 ≠ 0 is the definition of m.

The same statement holds for any k with 4 sinh(x_top) < 2 (thresholds |S_{k+i}| < k + i and S_{2k} > −3k), with Lemma 6 redone for that k.

## 3. The pull-back point is dead on paper [P]

Take g = 0: I_1 = I_2 = I_3 = 0, the inside roots are the fourth roots of ±e^{−x}, I_4 = ∓8 sinh x, I_5 = I_6 = I_7 = 0 and I_8 = −8 sinh 2x. This is the point where the coupled LP gives 0.983 to 0.992.

- **S_5 = S_6 = S_7 = 0.** |S_n| = |O_n| ≤ (x/τ)·2 sinh(nτ) ≤ 0.766 n < n. This is convexity of sinh with u_j ≤ τ and Σ u_j = x.
- **S_8 > −12.** Write c_j = cos 4θ_j. Then O_8 = 2 Σ 2 sinh(8u_j) c_j² − Σ 2 sinh(8u_j). Cauchy–Schwarz with O_4 = Σ 2 sinh(4u_j) c_j and (2 sinh 4u)²/(2 sinh 8u) = tanh(4u) ≤ 4u gives

    O_8 ≥ O_4²/(2x) − (x/τ)·2 sinh(8τ),  with |O_4| = 4 − 8 sinh x.

| d | x_top | lower bound for S_8 |
|---|---|---|
| 32 | 0.36907 | −11.07 |
| 36 | 0.37493 | −11.43 |
| 41 | 0.38065 | −11.77 |
| 43 | 0.38256 | −11.89 |

The bound improves as x decreases. So at g = 0 the four inequalities hold for every x ≤ x_top and every d ≤ 43, and steps 3 to 5 of the proof of Theorem R apply: **no admissible P in the window has m = 4 with 4-fold symmetric inside roots.** The margin (0.11 of 12 at d = 43) is thin because no certificate is used.

A second proof of m_0 = 1 at g = 0, with a 19 % margin, uses the new integrality directly [P]:
- Averaging H over the four rotations gives a Carathéodory function Ĥ(w) = m_0 + 2 Σ μ_{4j} w^j with Ĥ(v) = h(v) := −1 + 2(1/v − v), v = e^{−x}.
- So h(v) = ∫ P_v(4θ − φ_0) dm, with P_v the Poisson kernel. It is convex in cos, so Jensen gives h(v) ≥ m_0 (1 − v²)/(1 + v² + 2v κ), κ = |μ_4|/m_0.
- μ_4 = ±m_0 would put the whole measure on four points, but the support has N ≥ 24 points. So |μ_4| ≤ m_0 − 1 by integrality.
- For m_0 = 3: the right side is 0.6525 (d = 32) to 0.6755 (d = 43), against h(v) = 0.5100 to 0.5678. Larger m_0 are worse. Hence m_0 = 1.

Without the integrality of μ_4, Harnack alone gives m_0 ≤ Φ(v) = (2 − v − 2v²)(1 + v)/(v(1 − v)). Φ = 1 exactly at v = 1/θ (Boyd), and Φ = 3 exactly at v³ + v − 1 = 0, i.e. M = 1.46557, the Pisot number of x³ − x² − 1 [EX]. Φ(e^{−x_top}) = 2.795, 2.976, 2.991, 3.005 at d = 32, 41, 42, 43: it fails at d = 43.

## 4. How soft are CERT and REG? [N]

### 4.1 Coordinator's test (K4-TESTS.md, "Theorem R test", 13 Dec) [N]
Ideal certificate LP values B_n/n (bound on |O_n|/n), d = 32..43:

| x | n = 1..4 | n = 5, 6, 7 | n = 8 |
|---|---|---|---|
| top | 0.16 to 0.25 | 0.23 to 0.31 | 0.27 to 0.33 |
| 0.96 top | 0.19 to 0.28 | 0.25 to 0.33 | 0.30 to 0.35 |
| 0.80 top | 0.28 to 0.35 | 0.34 to 0.39 | 0.37 to 0.41 |

With these measured, x-dependent bounds as region inputs:
- the region is empty at and below 0.85·x_top (d = 32) and 0.93·x_top (d = 43);
- on the region max |S_n|/n ≤ 0.79 for n = 5, 6, 7 (worst: |S_7|/7 = 0.787 at d = 32, 0.90·x_top) and min S_8 ≥ −9.55, against the thresholds 1 and −12;
- the coupled LP (exact inside roots, S_4 = ±4) found no feasible point at all.

So the plan passes its kill rule (B_n/n ≤ 0.39 against 0.45).

### 4.2 Correction to my first version
I assumed fixed region inputs ω_1..ω_4 = (0.25, 0.25, 0.28, 0.30). They are valid only for x ≥ 0.96·x_top: e.g. B_2/2 = 0.262 at d = 32, 0.93·x_top. My claim "the region is empty below 0.9·x_top" was therefore not justified. Theorem R above is now stated with x-dependent inputs. Fixed inputs of about (0.30, 0.33, 0.34, 0.35) would cover down to 0.8·x_top, but the region sweep was not re-run with them.

### 4.3 My own earlier sample (kept for the record) [N, `reg3.py`, `reg2.py`]
5000 random g per sign, d ∈ {32, 36, 41, 43}. With ω_1..ω_4 = (0.25, 0.25, 0.28, 0.30) the argument needs |O_n|/n < 0.465 for n = 5, 6, 7 and |O_8|/8 < 0.576. With only the trivial bounds (0.766) it fails: λ ≠ 0 is possible on 95 % of the region and m_0 ≥ 3 on up to 39 %.

## 5. Row m = 3 (k = 4): the same pattern, one lemma short

### What is proved [P]
- |a_3| = 1 (Lemma 1). εP − P* = a z³ T, T monic up to sign, deg T = d − 6, at least d − 8 simple roots on the circle with negative crossing.
- **No quadratic defect.** If T(ρ) = 0 with 0 < |ρ| < 1, then |ρ| ≥ 1/(4 sinh x) ≥ 0.6377.
  Proof: f(ρ) = 1 means c_in(ρ) = c_out(ρ). The first m Schur steps use the same parameters, so the m-th Schur iterates agree at ρ. Their values at 0 are γ_m(c_in) and γ_m(c_out), which differ by δ ≥ 1/(2 sinh x) by (S0). Schwarz–Pick and the triangle inequality for the pseudo-hyperbolic distance give δ/(1 + δ²/4) ≤ 2|ρ|/(1 + |ρ|²), so |ρ| ≥ δ/2. ∎
  So the factor z² ∓ 3z + 1 (root 0.382) cannot occur, and Jensen (M(T) ≤ 2M) excludes z² ∓ nz + 1 for n ≥ 4.
- So T is one of: (i) squarefree cyclotomic with exactly one negative mass; (ii) cyclotomic with one multiple root; (iii) cyclotomic times a Salem polynomial with Salem number ≤ 1.568.
- In cases (i) and (ii) the defect sits at z = 1 or z = −1, because the root set is closed under conjugation and the defect is unique.
- Lemma 3 holds verbatim with k replaced by m = 3 (masses now signed). With a_4 = a_5 = 0: m_0 = −S_6/3.

### Soft part [N, `reg_m3.py`]
With ω = (0.25, 0.25, 0.30) for n = 1, 2, 3, on the region where a_3 = ±1 survives (it needs |t| ≥ 0.86 for the free parameter t = γ_3(c_in)):
- a_4 = a_5 = 0 is forced if |O_4|/4 < 0.48 and |O_5|/5 < 0.46;
- S_6 = −3 (m_0 = 1) is forced if O_6/6 > −0.61. The upper side is free.

### The missing lemma [C]
**Signed rigidity.** Let m = k − 1, a_{m+1} = … = a_{2m−1} = 0 and m_0 = 1. Then P lies in an explicit finite list per degree. In case (i) the expected list is the measure Unif(z^{N_1} = c_1) + Unif(z^{N_2} = c_2) − δ_{z_0}, with z_0 = ±1 the only common point, N_1 + N_2 = d − 5.

Evidence [N, `m3.py`]: these polynomials exist for d = 32..43 (214 with exactly 4 inside roots), are integral, and have M ≥ 1.7453, house^d ≥ 3.577. The one of smallest house^d was checked to have S_3 = −3, S_4 = S_5 = 0, S_6 = −3. BOYD-JK's defect-1 example x^8 + x^7 + x^4 − x² + 1 is of this form. A proof would go through the positive measure m + ⌈c⌉δ_{z_0} of integer moments and total mass 2 or 3, so it needs the classification of such measures. I did not prove it. Cases (ii) and (iii) are not treated.

## 6. Rigorous plan for k = 4, 33 ≤ d ≤ 43

The theorem to assemble, per degree d: for m = 4 use Theorem R; for m = 1, 2, 3 use the existing inequality g_m < 1. Together with the index bound m ≤ 4 this gives Boyd's inequality for every non-reciprocal unit of degree d with k = 4.

### 6.1 Row m = 4: what must be certified

**(a) CERT: certificates for O_1..O_8.**
- Form: the existing Lemma 5 certificate (cyclotomic keys, conditions C0, C1, C2), verified by fverify in Arb. Its conclusion sig·O_n ≤ lam·x + (L_0/d)·max(0, a(d − k) + k w_0 + w_1 x) is affine in x, so one certificate gives β_n^± on a whole x-cell by evaluating at the cell's endpoints.
- No confinement and no tilt: the inside roots are left free, as in the "untilted, unconfined" LP that produced the table in 4.1.
- Design degree d_0 = 33, used for all d = 33..43 (the Lemma 5 bounds are valid for every d ≥ d_0, as in the d_0 = 44 stage). If a region check fails at high d, redesign at d_0 = 38.
- x-cells: [0.2475, x_top(43)] = [0.2475, 0.3826] cut at 0.80, 0.85, 0.90, 0.93, 0.96 of x_top(d_0), plus one cell below 0.80. That is 6 cells; at most one design point per cell.
- Count:
  - n = 1..4, both signs, 6 cells: 48 certificates. These set the size of the region, so they should be within about 15 % of the LP optimum.
  - n = 5..8: the thresholds are loose (needed about 0.58 to 0.78 against 0.27 to 0.41), so two design points (top cell and 0.80 cell) are enough: 16 certificates.
  - Total 64, before pruning to the active ones.
- Keys: 1..80 and the multiples of n up to 40n, as in k4T_thmR.py. For n = 8 this means keys up to 320; the (C1) check needs nt of about 600n angles.

**(b) REG: interval checks on (x, g, s).**
- I_n for n ≤ 8 as exact polynomials. Run the inverse Schur recursion p ← γq + zp, q ← q + γzp from (p, q) = (s, 1) through γ = g_3, g_2, g_1, e^{−x}. Then p has leading coefficient s and constant term e^{−x}, so Newton's identities give Σ a_i^n as a polynomial in (g, e^{−x}) and Σ a_i^{−n} as a polynomial in (g, e^{x}). No division by an interval containing 0 occurs. (schur_poly.py already has n ≤ 5; K4-OPUC used n ≤ 12 in floats.)
- Branch and bound over X_c × [−1, 1]³ for each cell and both s. Loop invariant, to be written at the top of the loop: "every point of the box that lies in R_c is either in a sub-box still on the stack or in a box where REG was proved".
  - A box is DISCARDED if Arb proves it disjoint from R_c: some I_n (n ≤ 3) is outside [−β_n^+, β_n^−] on the whole box, or −4 + β_4^− < I_4 < 4 − β_4^+ on the whole box.
  - A box is ACCEPTED if Arb proves the four REG inequalities on the whole box.
  - Otherwise bisect. No monotonicity or face reduction is needed, which avoids the schur_rig3 pruning bug class.
- The closed cube is covered, including |g_j| = 1, where the formulas stay polynomial.
- Float expectation: slack at least 0.2 n in the n = 5, 6, 7 inequalities and 2.4 in the S_8 inequality, so boxes of side about 0.05 to 0.1 should decide. The region itself is a small neighbourhood of a 2-dimensional ridge family near g = 0, so most boxes are discarded by the I_4 test.

**(c) Paper lemmas to referee (no computation).** Lemmas 1 to 6 and Theorem R. Two cited inputs must be refereed with them: BOYD-WEDGE R2(b) and BOYD-JK Theorems 1, 2, 2″.

**(d) Float pre-checks before any Arb run (kill rules).**
- B_n/n at x = 0.2475 and at 0.75·x_top for n = 1..4 (not measured yet). Kill rule: if B_4/4 ≥ 1 − 2 sinh(x)·1.02 on a cell, the region is not empty there and the n ≥ 5 thresholds must be re-measured on it.
- The region sweep of K4-TESTS repeated with the bounds of the d_0 = 33 certificates applied at d = 43. Kill rule: max |S_n|/n > 0.9 or min S_8 < −11.

### 6.2 Row m = 3

Statement needed: g_3 < 1, i.e. sig·S_3 < 3 for both signs on every x-cell, where c_in has parameters (e^{−x}, g_1, g_2, t, s) with t free.

Float values (K4-TESTS 2a, K4-PICK, d = 32, x = top; d = 33 is slightly better):

| method | g_3 |
|---|---|
| current box + remainder, unconfined | 0.9967 |
| one annulus per (I-box, t-cell) | 0.9904 |
| 3 + 1 counted split | 0.9883 |

With the measured rationalisation loss of about 0.006 and a pass line near 0.999 (calibrated on m = 4 only), the unconfined method is too close at d = 33 to 36. So the plan is:

- **d = 37..43:** existing pipeline, unconfined (float 0.9925 at d = 36 and falling). Certificates for O_3 with the exact Schur remainder over the (I_1, I_2) box; prove_box as for d ≥ 44.
- **d = 33..36:** confinement for m = 3. Needed pieces:
  - Lemma A for the pencil m = k − 1: a Schur–Cohn annulus for the zeros of p over a box of (x, g_1, g_2, t), both s. Same code as fc_core.annulus_ok with one more parameter. For t within about 0.01 of ±s one root runs to ∓1 (CURIOSITY N4), so the annulus is [0, u_2] there; K4-TESTS shows that this single annulus already gives 0.9904.
  - Lemma B (annulus certificate), already proved and Arb-verified for m = 4; verify_conf applies unchanged with n = 3.
  - The 3 + 1 counted split is optional (0.002 more) and needs the counted Lemma B, which is not proved; do not depend on it.
- Kill rule: a rationalised, staged value above 0.997 at d = 33 in floats. In that case d = 33, 34 need either the counted split or the signed rigidity of section 5.

The rigidity route of section 5 is not part of the rigorous plan: its classification lemma is unproved.

### 6.3 Rows m = 1, 2

Existing pipeline, no new lemma: certificates for O_1 (and O_2 with the m = 2 closed-form remainder), region check as for d ≥ 44. Float values at d = 41 are 0.952 and 0.974; GAP-PATTERN says g_{k−1} and below sit 0.010 to 0.020 or more under g_k at the front, so d = 33 should be near 0.96 and 0.98. These must be measured at d = 33 before the Arb run. Kill rule: above 0.990.

### 6.4 Compute estimate

Unit costs are taken from CONFINEMENT.md and OPUC-PICK-KEYS.md: design about 5 min per stage, Arb verification 1 to 2 min per certificate at n ≤ 4, region check 1 to 8 min per degree. Higher n costs more angles, so I count 3 min per certificate for n = 5..8. All figures are estimates.

| step | work | CPU | agent time |
|---|---|---|---|
| float pre-checks 6.1(d), 6.2, 6.3 | LPs and sweeps | 1 h | 1 h |
| m = 4 CERT | 48 × 1.5 min + 16 × 3 min, after pruning probably half | 1 to 2 h | 1 h |
| m = 4 REG | new B&B, 11 degrees × 6 cells × 2 signs, margins ≥ 20 % | 1 to 3 h | 3 h (I_n to order 8, invariant, tests) |
| m = 3, d = 37..43 | existing pipeline, about 1 h per degree | 7 h | 1 h |
| m = 3, d = 33..36 | Lemma A for the pencil + annulus certificates, about 1.5 h per degree | 6 h | 3 h |
| m = 1, 2 | existing pipeline, about 0.5 h per degree | 5 h | 1 h |
| total | | about 20 to 25 CPU h, one core | about 10 h |

The m = 4 part, which is the row that fails today, is the cheapest: about 2 to 5 CPU h for all eleven degrees, against 3 to 5 CPU h per degree estimated for the coupled cover. Most of the cost is now the row m = 3.

Order of work: pre-checks; then m = 4 at d = 33 and d = 43 (the two ends); then the rest of m = 4; then m = 3 from d = 43 downward; m = 1, 2 last.

### 6.5 What would still be unproved after this plan
- Nothing for k = 4 if every step passes. The risky step is m = 3 at d = 33, 34 (float margin about 1 % before staging loss).
- k = 5 [C]: the binding row is m = k there too. If CERT and REG hold for m = 5, the k = 5 front would drop from 75 to the m = 4 wall near 48. Not tested; Lemma 6 must be redone for k = 5.

## 7. Other exact facts found on the way

- **Res(P, P*) = ±Π_{Φ_q | C} Res(P, Φ_q)** for m = k [P]. Proof: at a root α of P, P*(α) = −a α^k C̃(α); multiply over the roots. This explains why Res(P, P*) was redundant in the LP (fp_IDEAS, K4-EQUI).
- **Masses.** m_ζ = |P(ζ)|/|C′(ζ)| = 1/|Θ′(ζ)|, with Θ = arg f and |Θ′(ζ)| = Σ_out Poisson − Σ_in Poisson at ζ [P]. So the cyclotomic keys |Res(P, Φ_q)| ≥ 1 are lower bounds on products of masses.
- **Mahler formula.** log(2M) = mean over the circle of ½ log(1 + ψ²), ψ = −iΨ [P, Jensen; equivalent to BOYD-JK Prop. 5].
- **Minimum of M_L** [N, `ml.py`]: M(z^8 + λ_3 z^7 + λ_2 z^6 + λ_1 z^5 ± z^4 − λ_1 z³ − λ_2 z² − λ_3 z − 1) ≥ φ for |λ_i| ≤ 3, with equality only at λ = 0; next value 1.7833.
- **Depth law** [H]: far from the zeros of l(θ) = −iL(e^{iθ}), the outer root attached to ζ has depth about 2 m_ζ/(1 + l(θ_ζ)²). Near a zero θ_0 of l with l′ < 0 the depths of the local cluster add up to 1/|l′(θ_0)|. For pure L that is 1/16, so at least d/(16 L_B) ≈ 6 roots must share it. This is the cluster structure of the fake LP measure, now with a cause. Not made rigorous.

## 8. Dead ends

| idea | result | reason |
|---|---|---|
| Dimitrov / Pólya for √(P_2 P_4) with a minimal cut system instead of the hedgehog | no bound near θ^{3/2} | [H] For outer angles 2πj/d the cuts are d radial slits and capacity < 1 iff G⁴ − G² < 4, i.e. G < 1.6005: this would beat Boyd. But for unaligned angles the cuts are arcs joining neighbours, capacity about R³ sin(π/4)^{1/(d−4)} ≈ 1.02 > 1. The constraint only forbids near-coincidence of {2θ_j} and {4θ_j} at sub-spacing scale, which costs the adversary nothing at frequency 4. Agrees with WEDGE-LENSES item 6. |
| Other integer algebraic series, (P_8/P_4)^{1/4}, (P_9/P_3)^{1/3} | not pursued | branch points at radius R^8 or R^9; capacity is worse than for Dimitrov's choice |
| Hankel / Kronecker determinants of f | nothing new | the d × d determinant is ±Res(P, P*), which is the identity of section 7; smaller ones may vanish (K4-GAS 2.5) |
| Unit lattice at q = 8, 12, 5 (log\|P(ζ)\| ∈ regulator lattice) and phase quantisation arg P(i) ∈ (π/2)ℤ, arg P(ζ_3) ∈ (π/3)ℤ | dead | one linear functional of the root measure constrained to a lattice; the z ↦ −z symmetric fake measure sits at the lattice point 0 (same reason as N5) |
| p_n ∈ ℤ for both signs of n (T_n = p_n + p_{−n} even for n < m) | dead in any swept-measure LP | lattice constraints again |
| Res(P, P_m) ≠ 0 (P_m the Graeffe-type push-forward) | valid [P], not tested | couples frequencies n and mn with no definite sign; M(P_m) = M^m ≠ M gives coprimality |
| Harnack alone for m_0 | m_0 ≤ Φ(v), fails at d = 43 | section 3; repaired by integrality of μ_4 |
| Region-free exclusion of m_0 ≥ 3 | not found | BOYD-JK Prop. 5 gives only m_0 ≤ 16; constructed m_0 = 3 members have M ≥ 1.89 [N, `cls.py`, entries with 4 inside roots only], but I have no proof |
| Lemma 6 for general λ | fails as stated | larger λ allow shallower roots in the bound; the finite list \|λ_i\| ≤ 2 was checked numerically instead |
| Positivity for m < k | lost | masses are signed; Harnack and Lemma 5 fail (BOYD-JK section 4) |

## 9. Honest risks

- Theorem R is conditional on CERT and REG. Both pass in floats (ideal LP values, sampled and multi-start region sups, a coarse x-grid), not rigorously. Nothing was measured below 0.8·x_top.
- One certificate set at d_0 = 33 for all degrees is my proposal, not a tested fact; the region at d = 43 grows when d = 33 bounds are used.
- Lemmas 2 and 5 are BOYD-JK's; I re-read the proofs and tested the formulas on constructed examples, but they are AI-only and unrefereed, like everything here.
- Lemma 6 is now a hand proof; its two numbers (1.5681 and 1.6306) are float evaluations of closed forms.
- Section 3's table is float arithmetic on closed forms.
- `cls.py` does not filter repeated cosets correctly; rows with 8 or 12 inside roots in its m_0 = 3 list are not class members and must be ignored.
- The compute table is an estimate from other agents' unit costs. The m = 3 confinement for the pencil has never been run rigorously, and its pass line (0.999) was calibrated on m = 4 at two degrees only.
- The row m = 3 is not closed by anything in this note. Until 6.2 is done, 33 to 36 stays open even if Theorem R is fully certified.
