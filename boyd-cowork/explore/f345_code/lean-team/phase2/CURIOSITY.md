Status: STOPPED after round 9 (curiosity agent, 13 Dec 2026; rounds at 00:17, 00:50, 01:21, 01:52, 02:23, 02:53, 03:24, 03:55, and round 9 at 04:27 on the coordinator request). AI-only, unrefereed. Read-only plus this file; no numerical program, no Lean build. Round 9 brought new material and new ideas (R9.2-R9.4); one more round only if new material arrives. Ranked summary: Round 1 section 1, updated in R2.5, R4.4, R6.2, R9.5; prediction ledger R5.4 + R6.1; open computational tests R7.3 + R9.6.

Labels: [P] proved here on paper (short, hand-checkable); [hand] a hand computation done here (no program), worth one independent re-check; [P-ref] proved elsewhere in the project; [N] a number quoted from an existing log/md; [C] conjecture; [A] analogy only.

Scores (0-5): **Cu** curiosity (opens real questions), **Ex** explanatory power, **Pr** predictive power (checkable), **Un** unifying power, **In** intuitive pull for a reader. Verdicts: **PURSUE**, **KEEP-EXPLORATORY**, **PARK** (with the lesson), **DEAD**.

Owner rules applied in this round:
- Duplicate test (00:20): for every pair of versions, "does the second explain something the first hides?" Yes: keep both, connected by a theorem. No: merge.
- Cold-read test (00:25): for every idea already written in Lean, "would a reader recover the intuition from the code alone, with no comment?" If not, the formulation is not yet the intuitive one.

---

# Round 1 (13 Dec 2026, 00:17-01:00)

## 1. Ranked summary (top of the list = act first)

| rank | idea | source | Cu | Ex | Pr | Un | In | verdict |
|---|---|---|---|---|---|---|---|---|
| 1 | **Coupled Verblunsky cover over the whole inside cube, every m** (OPUC for m = k, plus the root-locus picture N4 for m = k-1) | K4-OPUC, PICK, this file N4 | 4 | 4 | 5 | 4 | 4 | PURSUE |
| 2 | **Echo identity: S0 without the affine law** | INSIGHTS A1 | 3 | 5 | 3 | 5 | 5 | PURSUE (strict) |
| 3 | **Transfer matrices for the affine law** | INSIGHTS A2 | 3 | 5 | 3 | 4 | 5 | PURSUE (strict) |
| 4 | **Parity-forced real roots** (new constraint absent from every LP) | this file N3 | 4 | 3 | 4 | 2 | 4 | PURSUE (one float check, by an agent allowed to compute) |
| 5 | **Witt-vector dictionary: covering = Verschiebung, push-forward = Frobenius, F_k V_k = k** (corrects the Langlands wording) | this file N1 | 4 | 4 | 3 | 5 | 4 | PURSUE (paper + Explore) |
| 6 | **Induced polynomials are proved by functoriality; the window holds only primitive P** | this file N2 | 3 | 4 | 3 | 4 | 4 | PURSUE (small Lean lemma, Explore) |
| 7 | Phase triangle, apex = Boyd's family | INSIGHTS A4 | 3 | 5 | 2 | 4 | 5 | PURSUE (paper figure) |
| 8 | k = 1 as a certificate row | INSIGHTS A5 | 2 | 3 | 3 | 4 | 3 | PURSUE (owner decision; trust reduction) |
| 9 | Signature (k, d-k), not the winding 2k - d, is the homotopy invariant (Krein index; Dufresnoy-Pisot = index 1) | this file N9 | 5 | 4 | 2 | 5 | 3 | KEEP-EXPLORATORY |
| 10 | Four faces of the degree (layers = winding = Pick rank = degree), plus a fifth: quadrature exactness | INSIGHTS B1, PICK, N10 | 3 | 5 | 2 | 5 | 4 | KEEP-EXPLORATORY (paper) |
| 11 | Covering equivariance, PB as "extremals are induced", symmetry breaking +0.0006 | INSIGHTS B2, PICK | 5 | 4 | 3 | 4 | 5 | KEEP-EXPLORATORY |
| 12 | Resonance prediction for the PB-breaking ridges (j + j' = m) | this file N6 | 4 | 3 | 4 | 2 | 4 | KEEP-EXPLORATORY (paper check on the C_4 polynomial) |
| 13 | Smyth's row on the same triple (merge the complex factorisation) | INSIGHTS A3 | 2 | 4 | 1 | 4 | 4 | PURSUE (strict) |
| 14 | Toral-automorphism dictionary (entropy, zeta ratio, time reversal) | INSIGHTS B3 | 3 | 4 | 1 | 4 | 5 | KEEP (paper) |
| 15 | Remainder = multiple scattering created by the split | INSIGHTS B6 | 2 | 5 | 3 | 3 | 4 | KEEP (paper) |
| 16 | R(z^4) keys | K4-KEYS | 3 | 3 | 4 | 3 | 3 | PURSUE (with #1) |
| 17 | Rotated self-resultants E_q | K4-GAS 2.6 | 3 | 3 | 2 | 3 | 3 | PARK, but see N2: it is the "twist test" of induction |
| 18 | Norm-gap dichotomy for cyclotomic resultants | this file N5 | 3 | 4 | 3 | 3 | 3 | KEEP-EXPLORATORY (cheap check from existing dual logs) |
| 19 | Boyd's f imitates 1 - z^k up to order 4k | this file N7 | 4 | 2 | 2 | 2 | 4 | KEEP-EXPLORATORY ("why" question) |
| 20 | Aliasing identity (resultants on the zeros of c_in c_out) | INSIGHTS B4 | 3 | 4 | 3 | 3 | 3 | KEEP (paper; Lean optional) |
| 21 | Gap law d0(k) about a k^2 + b k; staircase | GAP-PATTERN | 3 | 5 | 5 | 3 | 3 | KEEP (it is the planning tool) |
| 22 | Pull-back principle PB (exact) | INSIGHT-A 5 | 5 | 4 | 3 | 5 | 5 | KEEP-EXPLORATORY: false for the relaxation [N], open for integers |
| 23 | Inside roots = truncated CMV spectrum | INSIGHTS B8 | 3 | 3 | 1 | 3 | 3 | KEEP-EXPLORATORY (convention unchecked) |
| 24 | LP dual as ground state; crystallisation | INSIGHT-B, GAS, INSIGHTS B9 | 2 | 4 | 2 | 3 | 4 | KEEP (paper) |
| 25 | Kramers-Wannier duality between x and the first layer | this file N8 | 3 | 1 | 0 | 1 | 3 | PARK |
| 26 | Second-order integrality (S_2m, OPUC "S_5..S_12") | INSIGHT-B 5.2, OPUC | 2 | 2 | 3 | 2 | 2 | PARK: about 0.005 at d = 41, about 0 at d = 32 [N] |
| 27 | Explicit equidistribution (Erdos-Turan, FRL, disc, Res(P,P*)) | K4-EQUI | 1 | 4 | 3 | 2 | 2 | DEAD (lesson recorded below) |
| 28 | Beurling-Selberg, Vaaler, large sieve | K4-KEYS 3 | 1 | 3 | 2 | 1 | 1 | DEAD |
| 29 | Congruences, p-adic, Newton polygons, Hankel | K4-GAS 2.4-2.5 | 1 | 3 | 2 | 2 | 1 | DEAD (explained by B5 and N5) |
| 30 | Bohr-Sommerfeld reading of quantisation | INSIGHTS D1 | 1 | 1 | 0 | 1 | 2 | DEAD (agree) |

## 2. Evaluation of the ideas in play

### 2.1 The architect's design (ARCHITECT-1)

| item | verdict | reason |
|---|---|---|
| 4.1 canonical quantities of P, no hypothesis bag | PURSUE | Removes a whole bug class (B1). Pure gain, no view lost. |
| 4.2 affine law for every m, by induction | superseded by INSIGHTS A2 | Same theorem, and the transfer-matrix route carries the picture (transmission = det). Keep the induction only if A2 stalls. |
| 4.3 index bound by layers | PURSUE (strict) | Shortest proof. Its homotopy face is kept elsewhere (N9, B1); see the duplicate test in section 4. |
| 4.4 k = 2 not special | PURSUE | Repetition, not a second view: merge. |
| 4.5 P-free trusted inputs | PURSUE | Makes the trust boundary readable from types (good for cold reads). |
| 4.6 S0 as layer difference; M >= (1+sqrt 17)/4 | PURSUE, now via A1 | The remark sits on the phase triangle (A4) as the lower cut line below Smyth's. |
| 4.9 weak duality / variational words | KEEP (paper) | Correct but known; the variational content is in INSIGHT-B and GAS. |
| 4.10 analogies dropped | REOPENED and partly overturned | The covering map IS used: PICK 3(i) (push-forward, a proved inequality), K4-KEYS (R(z^4) keys), GAS 1 (the fake measure is a z^4 pull-back). Langlands-style functoriality has a precise form (N1, N2). |

### 2.2 The k = 4 / k = 5 lines (INSIGHT-A/B, GAP-PATTERN, K4-*, explain/)

- **Coupled LP (OPUC + PICK + confinement).** The only line whose float numbers cross the bar with margin: m = 4 at 0.9758 / 0.9799 / 0.9829 (d = 41 / 36 / 32, coupled + keys, full g-cube covers, x = top) [N]. The ingredients Lemma A (Schur-Cohn annulus) and Lemma B (two-circle inside condition) are already proved and used at d = 44, 45 [P-ref]. Missing: a soundness note for Lemma T + Lemma B, the staged design, and the m = k - 1 wall. **PURSUE.**
- **Gap law.** It predicted k = 6, 7 out of sample [N]: the strongest predictive result in the project. Its message, "the loss is a property of the cyclotomic test family at rate 1/sqrt(D)", is the frame inside which every other k = 4/5 idea must be judged. KEEP as the planning tool.
- **Equidistribution (EQUI).** DEAD for 32-43. The lesson is the self-energy floor: every two-body input built from |disc| >= 1 pays about N log(1/tau) before it says anything. Any future "repulsion" idea must beat that number first.
- **GAS.** Unit charges are invisible to separable certificates [P-ref]. This is the cleanest negative theorem of the night and belongs in the paper as a barrier statement.
- **KEYS.** Works and adds to coupling. The keys came out as R(z^4) without being asked: a free confirmation of the covering picture.
- **PB exact.** Fails for the relaxation by +0.0006 [N]. Open for integers. KEEP; N6 below gives a mechanism for the failure.

### 2.3 The insight agent's ideas (INSIGHTS.md v1)

Overall: strong and mostly correct. A1, A2, A4 are the best explanatory moves of the night. Detailed agreements and three corrections:
- **A1 (echo) and A2 (transfer): agree, PURSUE.** A1 also removes a build-order dependency (S0 no longer waits for the affine law).
- **A3: agree** with MERGE for the complex factorisation. Caution: T8's complex version may be needed if Smyth's core is ever applied to complex-coefficient data. In this project it is not.
- **A4: agree.** One sharpening: the same triangle contains the Lemma S0 line x = asinh(1/4) below Smyth's line x = log theta. So the triangle shows "first-order quantisation" and "second-order quantisation (Smyth)" as two horizontal cuts. Nice figure, two lines.
- **B1, correction.** "The index bound is Levinson's theorem for two media" is only half right. The winding of f = c_in/c_out on the circle is k - (d - k) = 2k - d. But the index bound m <= min(k, d - k) is NOT a function of 2k - d: it needs k and d - k separately. So the right homotopy invariant is the pair, i.e. the **signature** of a Hermitian form, not an index (N9 below).
- **B5, correction (Langlands wording).** "The covering is Kummer base change" has the direction backwards. In the precise dictionary (N1): the covering Q -> Q(z^k) is **induction** (Verschiebung V_k), and the push-forward P -> P_m = prod(w - beta^m) of PICK 3(i) is **base change / restriction** (Frobenius F_m, eigenvalue beta -> beta^m, exactly as Frobenius over F_q becomes Frobenius^m over F_{q^m}). The identity F_k V_k = k is "base change of an induced representation = sum of conjugates".
- **B3/B5: agree** with "congruences gain nothing at the extremum"; N5 gives the reason in one more sentence (the binding pattern is all-units).
- **D2 (Jost dead as a second dictionary): agree.** Keep the warning list ("where physics misleads"); it is a referee-proof section.

## 3. New ideas of this round

### N1. The Witt-vector dictionary: covering, base change and quantisation in one algebra [P] (PURSUE, paper + Explore)

f = eps P/P* lies in 1 + zZ[[z]], the big Witt vectors W(Z). Its ghost components are exactly S_n (log f = sum S_n z^n/n).
- f is in 1 + zZ[[z]] iff (S_n) satisfies all Dold congruences. So L1 (quantisation) is "the first nonzero ghost component of a Witt vector is divisible by its index". In Witt coordinates f = prod_n (1 - z^n)^(-c_n), c_n in Z, and with c_j = 0 for j < m one gets c_m = a_m: **a_m is the first Witt coordinate**, the "net number of time-odd primitive orbits of length m" (dynamics reading of INSIGHTS B3).
- **Covering = Verschiebung.** f_{Q(z^k)}(z) = f_Q(z^k) [P: P* = Q*(z^k), P(0) = Q(0)]. On ghost components: S_n(Q(z^k)) = k S_{n/k}(Q) if k | n, else 0. Check: x^12 + x^8 - 1 has S_4 = S_8 = S_12 = -4 = 4 * S_1,2,3(x^3 + x^2 - 1) [N, INSIGHT-B; and S_1 = S_2 = S_3 = -1 for the cubic, hand-checked by Newton's identities].
- **Push-forward = Frobenius.** P_m(w) = prod(w - beta^m) = charpoly(A^m). Its ghost components are S_n(P_m) = S_{nm}(P) [P]. This is the operation PICK 3(i) uses to prove B_m(d)/m <= B_1(d/m).
- **F_k V_k = k**: P = Q(z^k) gives P_k = Q^k [P]. In representation language: Ind then Res is the sum of k conjugates (Mackey). The companion matrix of Q(z^k) is the block-cyclic induced matrix, whose k-th power is A_Q (+) ... (+) A_Q.

What it explains: why both directions of the covering appear in the project, and why they are not the same thing. The proved inequality (PICK 3(i)) goes through Frobenius (restriction); Boyd's family and PB go through Verschiebung (induction). PB = "the extremal at (kD, k) is induced from (D, 1)". The Langlands analogy is not loose here: it is the GL_1 shadow of base change and automorphic induction, made literal by the companion matrix.

Predicts: any clean lemma about f, S_n or the index must be Verschiebung-equivariant (index m scales by k, k scales by k, d scales by k). This is a cheap consistency test of every clean statement (the insight agent proposed the same test from the covering side; the Witt form makes it a one-line rule on ghost components).

Lean (Explore): `S_expand : S (expand k Q) n = if k ∣ n then k * S Q (n / k) else 0` and `S_pushforward : S (pushforward m P) n = S P (n * m)`. The first is the honest form of `claim_quantum_is_covering_degree` (see the cold-read note in section 5).

### N2. Induced P are already proved; the open windows contain only primitive P [P] (PURSUE, small)

If P = Q(z^q) (q >= 2) is the minimal polynomial in the window, then Q is irreducible and non-reciprocal, k(P) = q k(Q), d(P) = q deg Q, and house(P)^d(P) = house(Q)^deg(Q) [P, one-line checks].
- k = 4: q in {2, 4}, so k(Q) = 2 (proved for all d) or k(Q) = 1 (proved).
- k = 5: q = 5, k(Q) = 1 (proved).

So **Boyd's guess holds for every induced P with k = 4, 5**, by functoriality from the k = 1, 2 rows, and the windows (k = 4, 32-43; k = 5, 32-74) contain only primitive P. Two consequences:
- K4-GAS 2.6's case split "P = Q(z^2) or Q(z^4)" is no longer a loose end: it is this lemma. The rotated self-resultant Res(P(z), P(omega z)) != 0 is exactly the **twist test** for primitivity: P is twist-invariant (P(omega z) proportional to P(z)) iff P is induced. That is the GL_1 shadow of the Labesse-Langlands criterion "pi is automorphically induced iff pi = pi (x) chi". So GAS's best new input is a Langlands-shaped statement, which explains why it attacks exactly the z -> iz symmetry of the fake measure.
- The worst case of the LP is "nearly induced" (GAS 1), while the true remaining P are primitive. A quantitative twist gap is the right kind of input; GAS measured the qualitative one at <= 0.0025.

Lean (Explore, or R2 if wanted): `boydIneq_expand : BoydIneq θ Q → BoydIneq θ (Polynomial.expand ℤ q Q)` and `kIn_expand : kIn (expand ℤ q Q) = q * kIn Q`. A cold reader sees the functoriality from the statement shape alone.

### N3. Parity-forced real roots: a free, valid constraint that no LP uses [P for the constraint; gain C] (PURSUE)

Complex conjugation is an involution on the root set. A conjugation-invariant set of odd size has a fixed point (a real element).
- **k = 4, d odd (33, 35, ..., 43):** d - 4 is odd, so P has a real root b outside the circle. Since |b|^d <= house^d < theta^(3/2): **b lies in (1, e^(L/d)] or [-e^(L/d), -1)**, i.e. within about L/d (0.0103 at d = 41) of +1 or -1. Then log|P(+-1)| = log|1 -+ b| + (rest) with log|1 -+ b| <= log(e^(L/d) - 1), about -4.6 at d = 41.
- **k = 5, d even:** the same for the outside real root.
- **k = 5, every d:** an odd number of inside roots, so at least one REAL inside root (depth unconstrained a priori, but see N4).

Why it matters: every certificate in the project treats roots rotation-invariantly (circle conditions C0, C1, C2, annulus conditions). The extremal fake measure (INSIGHT-B 4, GAS 1) puts its atoms away from low-order roots of unity. A real P in the cases above must put one root at the bottom of the trough of log|Phi_1| or log|Phi_2|. In the certificate inequality

  w * sum stat <= sum_{beta != b} phi(beta) + [w stat(b) + log|F(b)|],

the bracket contains c_1 log|b - 1| (or c_2 log|b + 1|), about -4.6 c_1 at d = 41, instead of being charged the full per-root budget phi. The gain is of order c_{1 or 2} log(d/L) + (a - phi(b)) per forced root, two branches (b near +1 or near -1).

Prediction [C]: the gain is noticeable exactly when the q = 1 or q = 2 key carries real weight. INSIGHT-B 2 says those are the heaviest keys for sig = +1 (q = 1, 2) and that q = 2n is heaviest for sig = -1; so the gain should be larger for sig = +1. It applies to half of the k = 4 window (the odd degrees) and to all of k = 5.

Cheapest test (NOT run here; for an agent allowed to compute): in the existing primal LP (flp.design / k4OPUC_lp.py), replace one outer root's budget by the max over b in [1, e^tau] (resp. [-e^tau, -1]) of the pointwise expression, in two branches, at d = 41 and d = 33. Minutes of CPU. Kill rule: gain < 0.001 in g_4.

### N4. The m = k - 1 staircase: the free inside parameter moves the roots along a known root locus [hand + P] (PURSUE, with #1)

For m < k, c_in is not fixed by the shared layers; for m = k - 1 one parameter t = gamma_(k-1)(c_in) is free, with gamma_k = s = +-1. K4-OPUC 6 feared that sig S_3 >= 3 pushes t towards sig, sends one inside root to the circle and degenerates the annulus (u1 -> 0). A hand computation says the fear is mostly unfounded, and where it is founded the root sits in a trough:
- **[P] Where the free root goes.** At t = s the pair (t + zs, 1 + tzs) has the common factor (1 + z); at t = -s it has (1 - z). Layers act linearly on (numerator, denominator), so the factor survives every layer. Hence as t -> s exactly one inside root tends to z = -1, and as t -> -s it tends to z = +1, **for every (x, g)**. The escaping root goes to a real point, the trough of Phi_2 or Phi_1, never under a peak of W.
- **[hand] k = 4, m = 3, g1 = g2 = 0, s = +1, x = 0.38 (gamma_0 = 0.684).** The inside roots solve z^4 + t z^3 + gamma_0 t z + gamma_0 = 0. At t = 0 they are the 4th roots of -gamma_0 (radius 0.909). At t = 1 they are -1 and the cube roots of -gamma_0. Evaluating the polynomial on the negative axis: no real root for t <= 0.98 (minimum about 0.020 near z = -0.93); a double real root appears at t* about 0.993, near z = -0.93 (depth about 0.07, about x/6). So **the annulus degenerates only for t in (0.993, 1)**, and there the root is real, in (-1, -0.93). The S0 identity only forces t >= about 0.28 at x = top (2 sinh x about 0.78).
- **[hand] k = 5, m = 4, g = 0, s = +1.** The polynomial is z^5 + t z^4 + gamma_0 t z + gamma_0; at t = 0 there is the real root -gamma_0^(1/5) (about -0.93), at t = 1 the root -1. The real root stays real for all t (odd degree, no collision partner on the negative axis for s = +1). So k = 5 always has one inside root on (-1, -0.93], which is N3's forced real inside root, pinned near the trough of Phi_2.

Consequences [C]:
- For k = 4, m = 3: one annulus with u1 about x/6 for t <= 0.99, plus a "real-segment" branch for t > 0.99. That is better confinement than the m = 4 ladder's inner edge (u1 = 0.023-0.030). The m = 3 wall at d = 32-36 (0.996-0.997 box method, 0.9889 zero remainder [N]) is the binding one after coupling, so this is where it matters.
- For k = 5, m = 4 (wall at about 47.5 [N]): the free root is real and near -1 (s = +1) or +1 (s = -1), i.e. in a trough. The relaxation that lets it sit under a peak is the loss.
- These are at g = 0 only. Away from g = 0 the threshold t* moves; the factor argument (escape to +-1) holds everywhere.

### N5. The norm-gap dichotomy, and why cyclotomic arithmetic is exhausted [P + C] (KEEP-EXPLORATORY)

|Res(P, Phi_q)| = |N(P(zeta_q))| is a norm from Z[zeta_q], so it is 1 or at least n_q, the least norm > 1 in Z[zeta_q] (n_1 = n_2 = n_4 = n_8 = 2, n_3 = n_6 = 3, n_5 = n_10 = 5; n_q >= q for q prime). The LP uses only ">= 0" in log. Branching gives, per key, "= 0 exactly (unit)" or ">= log n_q".
- For keys that are active at the optimum (slack 0) the adversary takes the unit branch, and nothing changes. GAS 2.4 found the binding pattern to be "every active resultant = 1": the fake measure is an **all-units configuration**.
- In the unit branch the only extra information is that the vector (log|P(zeta^a)|)_a lies in the log-unit lattice of Q(zeta_q), of rank phi(q)/2 - 1 (Dirichlet). A lattice gives no convex constraint, and a measure with hundreds of free masses can always land on a lattice point.
- The dichotomy cuts only **inactive keys whose slack lies in (0, tau log n_q)**. In LP units: large q have slack about 0.0041 q [N, INSIGHT-B] against tau log q (about 0.047 at q = 97, d = 41): outside the window. The cut, if any, is at moderate q.

What it explains: the deepest reason why arithmetic beyond |Res| >= 1 stalls at cyclotomic keys. The extremum is a unit configuration, and units of cyclotomic fields are too plentiful (Dirichlet rank) to constrain it. New arithmetic has to be two-body or non-cyclotomic: the same conclusion as INSIGHT-B and INSIGHTS B5, now with a mechanism.

Cheapest check (no new LP): list the slacks of inactive keys q <= 40 at the existing dual optimum (fB_active output) and compare with tau log n_q. If none lies in the window, the idea is DEAD at d = 41 with this one sentence as its epitaph.

### N6. Why PB breaks along g3 = -+ g1: a second-order resonance [C, checkable by reading] (KEEP-EXPLORATORY)

The m-th coefficient of a Schur function receives, at second order in the parameters, cross terms gamma_j gamma_j' with j + j' = m (the "centre" polynomial C_m). For m = 4 the cross pairs are (1, 3) and (2, 2).
- PICK found the ridge exactly along g3 = -g1 (sig = +) and g3 = +g1 (sig = -), with g2 about 0; the g2 axis falls off fast [N].
- Reading: the (1, 3) pair is a **resonant cavity** of round trip 4 = m between layers 1 and 3; the product gamma_1 gamma_3 enters sig * I_4 with a sign that the sig flip reverses. The (2, 2) term is a square, so it has a fixed sign and cannot be tuned by sig, which fits the fast fall-off of the g2 axis.

Predictions (checkable without computation):
- (a) In the explicit C_4 (Appendix/Centres, from schur_poly.py), the coefficient of gamma_1 gamma_3 has the sign that makes sig * C_4 increase along g3 = -sig g1. Pass/fail by reading one polynomial.
- (b) For k = 5 (m = 5) the PB-breaking ridges should lie in the planes (g1, g4) and (g2, g3), with no fixed-sign square term. So the k = 5 coupled cover should refine along those two planes first.

If (a) fails, drop the reading.

### N7. Boyd's f imitates 1 - z [P] (KEEP-EXPLORATORY: an open "why")

For Q = x^3 + x^2 - 1: f_Q = (1 - z^2 - z^3)/(1 + z - z^3) = 1 - z + O(z^4), i.e. S_1 = S_2 = S_3 = -1 [P, by hand: (1 - z)(1 + z - z^3) = 1 - z^2 - z^3 + z^4]. By N1, Boyd's x^{3k} + x^{2k} - 1 has f = 1 - z^k + O(z^{4k}).

So the extremal series is the longest-lived imitation of the simplest non-trivial Witt vector 1 - z (all ghost components -1) by a ratio eps P/P* of degree 3. The second smallest Pisot number (x^4 - x^3 - 1) does not do this (its f = 1 + z + ...). Open question: is extremality in Smyth's/Boyd's problem equivalent to "f agrees with 1 -+ z^m for as many orders as the degree allows"? This is checkable on the d <= 31 search survivors (for an agent allowed to compute). Intuitive pull: high. Proof value: unknown.

### N8. Kramers-Wannier [P] (PARK)

gamma_0 = e^(-x) = tanh(eta_0) is equivalent to sinh(x) sinh(2 eta_0) = 1: the Kramers-Wannier duality between the "coupling" x = log M and the first layer's rapidity eta_0 (log-impedance jump). The self-dual point is sinh x = 1, i.e. M = 1 + sqrt 2. Nothing in the proof happens there. PARK. Lesson: a pretty identity that predicts nothing is a footnote at most.

### N9. The signature (k, d - k) as the homotopy invariant; Krein index; Dufresnoy-Pisot as index 1 [P sketch + C] (KEEP-EXPLORATORY)

- f = c_in/c_out is unimodular on the circle with winding 2k - d. But the index bound needs k and d - k separately (see the B1 correction). The pair (zeros inside, zeros outside) is the **inertia (signature)** of the Schur-Cohn / Pick Hermitian form of P: a discrete invariant that changes only when a root crosses the circle. That is the precise homotopy statement.
- P*/(eps P) is a generalised Schur function with k poles in the disc, i.e. its Pick kernel has k negative squares (Krein-Langer class). In the generalised Schur algorithm (Chamfy, Dufresnoy-Pisot) the parameters may exceed 1 in modulus, and the number of negative squares is the number of such parameters.
- **k = 1 is exactly the Dufresnoy-Pisot setting** (one negative square). This explains why the k = 1 row is classical, and it frames rows k = 2..5 as "Pontryagin index k".
- R1's `polyChain` (Schur-Cohn on polynomials) already is the algorithm; today it is stated only under RootsInDisc. The inertia version ("number of j with |polyParam| > 1 = zeros outside") would be one theorem that covers: the n-layer count, the index bound, confinement Lemma A (applied to p(rho z)) and the old circle root count.

Predicts [C]: a DP-style tree for index k (enumerating a_m, a_{m+1}, ... of f under generalised Schur constraints) is the degree-free analogue of the certificate method. Whether it is finite for k = 4 near house^d = theta^(3/2) is unknown, and the degree enters only through the annulus of c_out. Long and interesting; probably leads nowhere at d = 32-43, but it is the right "Langlands-style stratification by index".

### N10. Fifth face of the degree: quadrature exactness [P-ref PICK 2] (merge into B1)

PICK 2: when m = k, the Clark measure of z c_in is the (k+1)-node Szego quadrature of that of z c_out. So the index bound is "a (k+1)-node quadrature rule cannot match more than k moments of a different measure", and Lemma S0 is the classical quadrature error formula (first error = prod(1 - gamma_j^2) x parameter difference). Duplicate test: it explains the bound to a numerical analyst, which the other faces do not. But it is one sentence: add it as row 5 of B1's table, not as a new module.

## 4. What Boyd's family x^{3k} + x^{2k} - 1 IS, from each viewpoint

| viewpoint | Boyd's family is ... | status |
|---|---|---|
| homotopy | the k-fold cover of the minimal loop: f has winding -k = k * (-1); signature (k, 2k) = k * (1, 2) | [P] |
| scattering | one reflector (gamma_0 = 1/theta) behind a transparent delay line of length k, terminated by a perfect mirror (gamma_k = -1); c_out's k-th parameter equals its surface reflection 1/theta | [P-ref INSIGHT-A] |
| quantisation | the minimal quantum: a_k = -1, S_k = -k, and all ghost components S_{jk} = -k for j <= 3 (it imitates 1 - z^k, N7) | [P] |
| energy landscape | the apex of the phase triangle (A4); the LP ground state at k = 4 is its z^4-symmetric crystal, slightly broken (+0.0006) | [P] + [N] |
| Langlands / Witt | the Verschiebung V_k of the cubic; base change F_k of it is (x^3 + x^2 - 1)^k; it is the "induced" object that PB says is always extremal | [P] |
| dynamics | the induced toral automorphism (block-cyclic companion) of the smallest non-time-reversible one; entropy log theta | [P-standard] |
| quadrature | the case where the inside quadrature has all intermediate parameters zero, nodes equally spaced on one circle | [P-ref PICK] |

## 5. STRICT versus EXPLORATORY, module by module (with the duplicate and cold-read tests)

| module pair | what STRICT teaches that EXPLORATORY hides | what EXPLORATORY teaches that STRICT hides | duplicate test | cold read |
|---|---|---|---|---|
| Schur/Algorithm (one step is a contraction) vs Explore/Transfer (products of layer matrices) | Schur-ness is preserved, step by step; the inequality | the m-layer product: det = z^m * transmission; the centre is `act 0`; locality is definitional | different views: KEEP BOTH; adopt Transfer as the strict proof of `coeff_affine` (A2) | Transfer reads well cold: `transmission`, `centreSeries`, `layerQuad` carry the picture in their names. Algorithm: `layer_identity` sits in Contraction.lean, far from its only use (`IsSchur.mobius_image`); a cold reader cannot tell why it is there. Move it next to `mobius`, or name it after what it does (`mobius_energy_identity`). |
| Schur/SchurCohn (`polyChain`, polynomials) vs Schur/Algorithm (`schurStep`, series) | finite, exact, degree drops by one per step | works for any Schur function, gives rigidity | different views (finite algebra vs series), connected by `blaschke_layer_relation`: KEEP BOTH. But the bridge "`schurParam (blaschke u 1) j = polyParam (polyChain u j)`" should be a named theorem, otherwise a cold reader sees two unrelated algorithms. | `polyParam` does not say "reflection coefficient". The statement `polyParam_chain_top : ... = 1` does convey "n layers, the last one total". |
| Schur/SchurCohn vs Certificate/Annulus (confinement Lemma A, planned) | | | **SAME view** (Lemma A is the Schur-Cohn test applied to p(rho z) and its reverse): MERGE. R3 should build Lemma A on `polyChain` and `RootsInDisc`, not re-prove it. | |
| index bound by layers (strict, planned) vs Explore/Counts (Pick rank) vs old winding/IVT | shortest; rigidity case explicit | rank is local at z = 0 but counts a global quantity; winding explains stability under deformation | three views of one theorem (B1): keep layers in STRICT, rank in Explore, winding in the paper. Do NOT keep the 700-line IVT proof anywhere: it explains nothing the winding sentence does not. MERGE it away. | `claim_index_bound_by_rank` reads cold. `HasLayers` is a good name. |
| Reduction/LemmaS0 (layer difference) vs Explore/Echo (coefficient difference) | where the m-th layer enters (picture) | S0 needs only first-order bounds (proof) | different: KEEP BOTH, connected by A2 | `claim_double_echo_beats_smyth` cannot be decoded cold: it states "first-order bound with c^2 + c <= 1 implies c^3 + c^2 <= 1". Rename e.g. `claim_two_quanta_imply_smyth`, and state the hypothesis as \|a_m\| >= 2 so the reader sees where the 2 comes from. |
| Rows/Smyth (T8 complex factorisation) vs the triple (f, c_in, c_out) | historical setting | one triple for all rows | repetition: MERGE (agree with A3) | |
| Explore/Covering vs nothing in STRICT | | the symmetry; Boyd's family as a lift | | `claim_quantum_is_covering_degree` is a statement about two abstract sequences S, S' and never mentions `expandSeries` or a polynomial. A cold reader cannot see a covering in it. Restate it with S defined from `expand k Q` (N1: `S_expand`), so the statement shape IS the covering. Also, `claim_expand_schurParam` assumes all \|gamma_i\| < 1 and so excludes Boyd's own c_in (last parameter -1); add the finite-Blaschke version with the terminal parameter. |

## 6. Messages

### For the insight agent
1. **B1 correction:** the homotopy invariant behind the index bound is the signature (k, d - k), not the winding 2k - d of f (N9). Please re-word "Levinson for two media" accordingly, or add N9's inertia statement as the face that needs both numbers.
2. **B5 correction:** covering = induction (Verschiebung), push-forward P_m = base change (Frobenius); F_k V_k = k (N1). Suggested sentence for the paper: "The inequality B_m(d)/m <= B_1(d/m) is proved by base change; Boyd's family is induced; PB asks whether extremals are always induced."
3. Add N10 (quadrature exactness) as a fifth face in B1's table; one sentence.
4. Consider N2 (induced P proved by functoriality; GAS's rotated self-resultant is the twist test). It turns a loose case split into a lemma and gives the Langlands analogy a real job.
5. A4 figure: draw both cut lines (Lemma S0 at x = asinh(1/4), Smyth at x = log theta).
6. N6 (a): please read the explicit C_4 and report the sign of its gamma_1 gamma_3 coefficient. It decides whether the resonance reading of PICK's ridge survives.

### For R1 (Schur chapter)
1. Adopt A2's transfer matrices for `coeff_affine`; Explore/Transfer's statement list is already cold-readable.
2. Cold read: move `layer_identity` next to its use, or rename it by its role.
3. Name the bridge `schurParam (blaschke u 1) j = polyParam (polyChain u j)` as a theorem (it is ARCHITECT's `xc_blaschke` in clean form). Without it the two algorithms look unrelated.
4. Optional, exploratory: the inertia form of `polyChain` without RootsInDisc (N9). It would make the confinement Lemma A, the n-layer count and the index bound one theorem.

### For R2 (configuration of P)
1. A1's route for S0 (agree with the insight agent).
2. Optional lemma N2: `kIn_expand`, `boydIneq_expand`. It costs little and makes "the windows contain only primitive P" a theorem.

### For R3 (certificate)
1. Build `Certificate/Annulus` (Lemma A) on R1's `polyChain` / `RootsInDisc` applied to p(rho z): same algorithm, do not duplicate (section 5).

### For the k = 4 / k = 5 lines (if computation is ever allowed again; I ran nothing)
1. N3: one float LP test of the parity-forced real root at d = 41 and 33 (k = 4) and d = 60 (k = 5). Minutes.
2. N4: before building the m = 3 coupled cover, check the root locus at a few g: the annulus should degenerate only for t within about 0.01 of +-1, and there the root is real near -+1.
3. N5: read the slacks of inactive keys q <= 40 from fB_active; compare with tau log n_q.
4. N6 (b): for k = 5, refine the coupled cover along the (g1, g4) and (g2, g3) planes first.

## 7. Open "why" questions (curiosity ledger)
- Why does the relaxation break the Z/k symmetry by only +0.0006, and along a resonant pair? (N6)
- Is the extremal at (kD, k) induced for real integer polynomials (PB)? First data point consistent: (12, 2) = (6, 1) = 1.854 [N, GAP-PATTERN 5].
- Why does the plastic number's f imitate 1 - z to order 3, and is "imitation length" the extremality criterion? (N7)
- Is there a quantitative twist gap for primitive P (a lower bound on log|Res(P(z), P(iz))| better than 0)? It is the only arithmetic aimed at the fake measure's symmetry. (N2, GAS 2.6)
- Is a generalised (index-k) Dufresnoy-Pisot tree finite near theta^(3/2) for k = 4? (N9)

---

# Round 2 (13 Dec 2026, 00:50-01:15)

New since round 1: R1 STRICT done (Schur chapter, 15 files, builds, `affineUpTo_all` for every M), R2 started (Statement, Basic, Arith/LogSeries, RootSums, Splitting, Reduction/InsideOutside), GRADES.md (G1 cold read of the Schur chapter). INSIGHTS.md unchanged since 00:16, so my round-1 corrections (B1 signature, B5 direction) are still open.

## R2.1 Predictions from round 1 that can now be scored

| prediction | outcome | lesson |
|---|---|---|
| INSIGHTS A2: the affine law for every m in about 80-130 lines, replacing about 1500 lines of generated algebra | **confirmed**: Schur/Affine.lean is 133 lines (induction on `layer_sub_layer`, the per-layer determinant) and `affineUpTo_all` discharges T2's hypothesis for every M | the "one picture" (transmission = product of per-layer determinants) is what made the proof short. Pruning by a better idea, not by deletion. |
| INSIGHTS A1: S0 and quantisation become one-liners from one perturbation lemma | **adopted**: `logCoeff_perturb` / `logCoeff_add_X_pow_mul_self` in R1, `firstIndex := order (recipRatio P - 1)` and `quantisation` in R2 | the definition of m as an order (not as "first nonzero S_n") removed a recursion argument. A definition chosen for the picture paid off in proof length. |
| Curiosity round 1: `layer_identity` sits far from its use | R1 moved it next to `mobius`; G1 independently flagged the same defect (Part B item 2) | two independent readers found it: the cold-read test and the curiosity test agree. |
| Curiosity N2 (induced P) | R2 claimed `Explore/Induced.lean` | pending |

## R2.2 The main finding of this round: metaphor names fail the cold read unless a theorem makes the metaphor literal

G1 (Part B items 1, 6) could not recover "layer", "transmission" or "transfer matrix" from the code: the physical vocabulary is invisible to a cold reader. This is a real tension between the owner's two rules (keep the analogies; no comments). My resolution, as a rule for all tracks:

**A metaphor may appear in a STRICT name only if a theorem in the same file states the metaphor's defining property.** Otherwise it belongs in Explore, where a dictionary theorem makes it literal.

Applied:
- `transmission γ m` passes if the file contains, next to the definition, the theorem that IS the meaning: the coefficient at time m is the centre plus transmission × γ_m (`coeff_affine`), i.e. "the slope is the transmission". It does today, but the statement is a conjunction under the name `coeff_affine`. Split it so one theorem reads `coeff_self_eq_centre_add_transmission_mul` (G1 fix 3 says the same).
- `layer` fails: no theorem says what a layer does physically. Either rename to `inverseSchurStep` (G1's fix) or keep `layer` and add the dictionary theorem in Explore/Transfer: `(layerQuad γ).act f = layer γ f` (it exists there only as `claim_act_layerQuad`). I prefer the second: STRICT says `inverseSchurStep`, Explore says `layerQuad` and proves the two act alike. Then the metaphor lives where a theorem carries it.
- **Duplicate definitions with the same names.** `centreSeries` and `transmission` are now defined twice: `BoydClean.centreSeries γ m = stackLayers γ m 0` (Schur/Affine) and `BoydClean.Explore.centreSeries γ m = (transfer γ m).act 0` (Explore/Transfer); likewise `transmission` (identical bodies). Duplicate test: the two `centreSeries` ARE two views (iterated Möbius map vs matrix product acting on 0), so keep both. But a cold reader seeing the same name with two bodies and no linking theorem will assume a mistake. Fix: Explore/Transfer should import Schur/Affine, delete its own `transmission` (identical, so pure repetition: merge), rename its `centreSeries` to `transferCentre`, and state the link `claim_transferCentre_eq_centreSeries : transferCentre γ m = centreSeries γ m`. With that one theorem the matrix picture becomes a theorem about the STRICT object.

## R2.3 New idea N11: the search's Toeplitz positivity IS the Schur property, via the Cayley transform [P-standard] (PURSUE as an Explore link; scores Cu 3, Ex 4, Pr 2, Un 5, In 4)

G1 gave Schur/Toeplitz the lowest scores (readability 2, naming 2): a cold reader cannot tell why it is in the Schur chapter or what the ρ·z_r parameterisation is for. The architect's "single principle: integer data cannot fit inside a Schur ball, used three times" (Smyth, search, rows) is not visible in the code, because the search uses Toeplitz positivity, not `IsSchur`.

The link is classical (Herglotz, Carathéodory, Schur): for points w_1..w_N in the closed disc, let F(z) = 1 + (2/N) Σ_{n≥1} p_n z^n with p_n = Σ_r w_r^n (power sums). Then F has positive real part in the disc, and
- the Toeplitz form of (p_n) is positive semidefinite (what `toeplitz_psd` proves, Carathéodory-Toeplitz), and equivalently
- c := (F - 1)/(z(F + 1)) is a Schur function (Cayley transform), i.e. `IsSchur c`.

So the three uses of the Schur chapter are one positivity in three coordinates:

| row | object | coordinate |
|---|---|---|
| search | power sums p_n of the roots dilated by ρ | Toeplitz form ≥ 0 (Carathéodory) |
| Smyth, certificate rows | c_in, c_out | contraction on truncations (`IsSchur`) |
| index bound (Explore/Counts) | Pick matrix I - T T^t | positive semidefinite of rank = layers |

Proposal (Explore, not STRICT): `claim_toeplitz_iff_cayley_isSchur` for a real sequence c with c 0 = 1. A cold reader who sees that statement next to `toeplitz_psd` recovers why the file is in the Schur chapter. For STRICT, G1's fix stands: state `toeplitz_psd` intrinsically (points in the closed disc, no ρ) and move ρ to Search/Prune. The ρ-dilation is the search's bookkeeping, not mathematics.

Prediction [C]: with the Cayley link, the search's prune test is a first-order Schur bound (`IsSchur.coeff_le`) on c, and the higher Toeplitz minors are the higher Schur parameters. So the search tree could be read as "Schur parameters of the dilated root measure, constrained to [-1, 1]" — exactly Dufresnoy-Pisot's method (N9). That connects the d ≤ 31 search with the index-k Dufresnoy-Pisot tree. It does not change the search; it explains it.

## R2.4 R2's names under the cold-read lens

- `recipRatio P` (f = εP/P*) and `skewTrace P n` (S_n): good. "skew trace" says "trace minus its time reverse" without a metaphor, and `skewTrace_eq_skewPowerSum` (S_n = Σ β^n - β^{-n}) makes it literal. This is the pattern to copy: a plain name plus the theorem that says what it means.
- `insideTrace` / `outsideTrace` for I_n / O_n: good, and `skewTrace_eq_inside_add_outside` is L2 read cold.
- `firstIndex P := (recipRatio P - 1).order.toNat`: reads cold as "the order of f - 1". `quantisation` follows. The A1 choice is visible in the definition. Good.
- `blaschkeIn` / `blaschkeOut` with `Real.sign` normalisation: a cold reader sees the sign but not why. The reason is the convention γ_0 = e^{-x} > 0 (`coeff_zero_blaschkeIn = exp (-logMahler P)`). Keep that theorem right after the definitions; it is the meaning of the sign.
- Suggestion to R2: name the inside/outside pair after their shared value, e.g. state first `coeff_zero_blaschkeIn_eq_coeff_zero_blaschkeOut`, then the echo identity. The fact that they agree at 0 (and to order m) is the core of the paper; the code should put it before the `exp` formulas.

## R2.5 Re-scoring after round 2

| idea | change | reason |
|---|---|---|
| INSIGHTS A2 (transfer / transmission) | Pr 3 → 4 | line-count prediction confirmed |
| INSIGHTS A1 (echo) | stays PURSUE, now in STRICT | adopted by R1 and R2 |
| N11 (Cayley: Toeplitz = Schur) | new, PURSUE (Explore link) | turns the architect's "single principle" into a checkable statement |
| N9 (signature / Krein / DP index k) | Un 5 kept; Pr 2 → 3 | N11 shows the search is already a DP-type tree, so the index-k DP tree is a natural extension, not an alien method |
| Metaphor names in STRICT | new rule (R2.2) | resolves "keep analogies" vs "no comments" |

## R2.6 Messages (round 2)

### For R1
1. Explore link: `transferCentre γ m = centreSeries γ m`, and delete Explore's duplicate `transmission` (identical body: merge). If you prefer, I leave this to the insight agent; one of you should own it.
2. G1's fix to `logCoeff_affine` (state it as m · transmission γ m / γ 0 · γ m, with the 2 sinh x form as a corollary near its consumer in Reduction) is also the more intuitive form: "log-slope = m × transmission / surface reflection". The sinh appears only once γ_0 = e^{-x} is known, i.e. in Reduction.
3. Toeplitz: state the intrinsic theorem (points in the closed disc), move ρ out (N11).

### For R2
1. Put the "agree at 0 / agree to order m" theorems before the exp formulas in InsideOutside (R2.4).
2. `Explore/Induced.lean` (N2): state `kIn_expand` and `boydIneq_of_expand` with `Polynomial.expand ℤ q`. A cold reader sees the functoriality from the shape `BoydIneq θ Q → BoydIneq θ (expand ℤ q Q)`.

### For the insight agent
1. Round-1 items 1-2 (B1 signature, B5 direction) are still open.
2. N11: if you agree, add `Explore/Cayley.lean` with `claim_toeplitz_iff_cayley_isSchur`. It is the missing link that makes "one Schur chapter, used three times" literal.

### For the graders
1. A suggested cold-read probe for every metaphor name: "which theorem in this file states what the name means?" If none, the name is a defect, whichever way it is fixed (R2.2).

---

# Round 3 (13 Dec 2026, 01:21-01:45)

New since round 2: INSIGHTS v2 (answers all six round-1 items and adopts N11 as Explore/Cayley); R2 STRICT done (Statement, Basic, Arith, Reduction, CrossCheck/R2) plus PROVED Explore/Induced and Explore/InducedSeries; R1 renamed its API (`inverseSchurStep`, `schurRadius`, `schurCohn*`) and proved Explore/TransferLink; R4 task started (rows, Smyth via A3, Remainder); GRADES.md grew (84 KB).

## R3.1 Status of round-1/2 items

| item | outcome |
|---|---|
| B1 signature (N9) | adopted (INSIGHTS v2.1), with a clean counterexample to the winding reading: (k, d) = (1, 4) and (2, 6) both have winding -2 but min(k, d-k) = 1 vs 2 |
| B5 direction (N1) | adopted (v2.2); Explore/Covering now states Verschiebung/Frobenius forms; `claim_quantum_is_covering_degree` (type error, wrong shape) replaced by `claim_skewTrace_expand` |
| N2 induced P | **proved** in Explore (R2: `kIn_expand`, `logMahler_expand`, `boydIneq_expand_iff`, `recipRatio_expand`, `firstIndex_expand`, `skewTrace_expand`); Window.lean proves `kIn_induced_k4/k5`; three easy descent claims remain (`claim_isUnit_of_expand` is immediate from coeff 0 of expand; `claim_not_reciprocal_of_expand` is the contrapositive of "reverse commutes with expand") |
| N6 (a) C_4 sign | **passed** (insight read C_4: degree-2 part -16SK γ1γ3 - 8SK γ2²); **my g2 reading was wrong**: the (2,2) term enters with the sign of sig, so it is not sign-fixed. Recorded as a correction to N6. |
| N6 (b) k = 5 planes | **supported** by reading C_5: degree-2 part -20SK(γ1γ4 + γ2γ3), no squares |
| N10 quadrature | added as the fifth face |
| N11 Cayley | Explore/Cayley.lean builds, two small theorems proved |
| R2.2 metaphor rule | applied by R1 (STRICT names now mathematical: `inverseSchurStep`, `schurRadius`; the metaphor lives in Explore/Transfer with the dictionary theorem `act_layerQuad` proved in TransferLink) and by R2 (`echoSeries` has its defining property `blaschkeIn_sub_blaschkeOut` in the same file) |
| R2.2 duplicate `transmission` | open: insight leaves the merge to R1 (`transmission_eq_schurRadius` is rfl). Pure repetition: merge. |

Prediction record so far: 4 confirmed (A2 line count, N6 (a), N6 (b) by reading, metaphor-rule defect found independently by G1), 1 corrected (N6 g2 axis), 0 refuted outright.

## R3.2 Evaluation of the new material

| idea | Cu | Ex | Pr | Un | In | verdict | reason |
|---|---|---|---|---|---|---|---|
| **INSIGHTS v2.4: resonance gain vs transmission loss cancel to order cosh x - 1** | 4 | 5 | 3 | 3 | 5 | PURSUE (paper) | Turns "PB fails by only +0.0006" from a numerical surprise into a formula: along the ridge sig·I_4 = 8S + 16S(cosh x - 1)t² + O(t⁴). The best "why" answer of the night. |
| R2 design: c_in = f·c_out by `eq_of_logCoeff_eq` (no factorisation) | 3 | 4 | 1 | 4 | 4 | PURSUE (strict, done) | see R3.3: it is the injectivity of the ghost map |
| R2 `shared_layers_le` (P-free two-media statement) | 2 | 5 | 1 | 4 | 5 | done | the index bound now reads cold as physics without any metaphor in the names: hypotheses `\|schurParam g a\| = 1` are "a perfect mirror at depth a" |
| Explore/Window (`TwistInvariant`, `IsPrimitivePoly`) | 3 | 4 | 2 | 4 | 4 | KEEP-EXPLORATORY | the Labesse-Langlands shadow now has a Lean statement; the twist test `claim_induced_iff_twistInvariant` is the one real claim left |
| Explore/Cayley | 3 | 4 | 2 | 5 | 4 | KEEP-EXPLORATORY | makes "one Schur chapter, three uses" checkable |

## R3.3 New observations of this round

### N12. `eq_of_logCoeff_eq` is the injectivity of the ghost map [P-standard] (paper sentence)
R2 proves c_in = f·c_out with no polynomial factorisation: both sides have the same value at 0 and the same log-coefficients. In the Witt language of N1, log-coefficients are ghost components, and over a torsion-free ring the ghost map is injective. So R2's shortest proof is the same structure that makes quantisation work (ghost components of an integral Witt vector satisfy the Dold congruences). One structure, two uses: injectivity gives the factorisation, integrality gives |S_m| ≥ m. Duplicate test: not a second proof, just a name for the existing one. One sentence in explain/Reduction.md, no Lean.

### N13. The symmetry breaking is an OUTSIDE phenomenon, and it grows below the top [N read from K4-PICK, plus v2.4] (KEEP-EXPLORATORY; a "why" question)
Insight v2.4 shows the inside curvature along the ridge is 16S(cosh x - 1) > 0 per unit t², increasing with x. If the inside part drove the breaking, it would be largest at x = top. PICK's table says the opposite: the excess is +0.00014 / +0.00022 at x = top and +0.00033 / +0.00059 at x = 0.96 top (sig = + / -). So the outside term V(g) must be stiffer at the top and softer below it. Mechanism [C]: at x = top every outer root sits on the single circle |z| = e^tau (INSIGHT-B: mu0 = 0), so the outer configuration has no radial freedom to respond to a change of the lower moments; below the top it can trade radius against angle. Prediction [C]: in PICK's runs, the second derivative of V along the ridge is more negative at x = top than at 0.96 top by about the difference of the excesses divided by t². Checkable by reading k4pick_ridge logs (no new run). Consequence for the k = 4/5 covers: refine g-boxes along the ridges most at x slightly BELOW the top, which is also where the k = 5 binding x sits (0.93-0.97 top).

### N14. The rule "two perfect mirrors at different depths" is the cleanest cold-read statement of the project (observation)
R2's `shared_layers_le_depth` has hypotheses only about Schur functions, their parameters, and equality of parameters, with no P and no metaphor; yet a cold reader gets the physical picture from the shape: "if two Schur functions end in a unimodular parameter at depths a and b and share m parameters, then m ≤ a". This is the pattern the owner asked for: intuition carried by statement shape. Suggest the graders use it as the calibration example for the cold-read test.

## R3.4 Messages (round 3)

### For R1
1. Merge Explore's `transmission` into `schurRadius` (identical; repetition). Keep Explore's `centreSeries` under a distinct name, or prove its equality with `BoydClean.centreSeries` in TransferLink (two views, one theorem).

### For the insight agent
1. N13: if you read the k4pick_ridge logs, report whether V(g)'s ridge curvature is stiffer at the top. It decides whether "breaking is an outside effect" is right.
2. v2.4 deserves a figure: sig·I_4 along the ridge as the difference of two parabolas (16SK t² and 16S t²).

### For R4
1. A3's merge (Smyth on the triple) is the place where the owner's duplicate test cuts most: the complex factorisation explains nothing the triple hides (agreed in round 1). R1's `Rows/Smyth/BlaschkeFactor` and `RealPart` should stay off the main path, as you planned.

### For the graders
1. Calibration example for the cold-read test: `shared_layers_le_depth` (N14).

---

# Round 4 (13 Dec 2026, 01:52-02:10)

New since round 3: INSIGHTS v2.8 (N13 answered from the logs) and v2.9 (build re-check), the ridge figure explain/INSIGHT-ridge-parabolas.svg; R1 revision 4 (the transfer route now in STRICT as Schur/Transfer.lean, with a second, independent derivation of the affine law from the determinant; `logCoeff` → `logDerivCoeff`); R4 rows (NonUnit, Smyth, Pisot, Reciprocal, Search); a Certificate/ chapter (CertData, CertLemma, WeakDuality, StripMaxPrinciple, AnnulusMax, Corner, RadialMono, RootBounds, CellBound); GRADES rounds 3-4.

## R4.1 N13 outcome (scored)

INSIGHTS v2.8 read the PICK logs: **half right.** The force that breaks the Z/4 symmetry is the INSIDE second-order surplus 4 sinh x (cosh x - 1) t² per unit of m (all four logged optima are matched to ±0.0001 by the inside formula alone); the OUTSIDE sets where it stops, as a feasibility wall at t*(x), flat before it and a cliff after. The wall is closer at the top (13-18 of 75 random g infeasible at the top against 1-3 at 0.96 top), which matches N13's mechanism (no radial freedom at the top), but N13's "quadratic stiffness" prediction is not supported. Corrected law [C]: excess ≈ 4 sinh x (cosh x - 1) t*(x)².

Prediction record: 5 confirmed, 2 corrected (N6 g2 axis; N13 stiffness → wall), 0 refuted outright. Both corrections came from reading existing logs, which is the cheapest possible falsification. Keep doing that.

**New open "why" (the last unexplained number of the PB story):** what fixes the wall t*(x)? Observed t* ≈ 0.035-0.042 at the top and 0.055-0.08 at 0.96 top (ratio about 1.7). A naive scaling with the slack of the depth budget, sqrt((L0 - x)/(L0 - x_top)), gives only 1.17, so the wall is not a simple budget effect; it must involve the cyclotomic keys (the outer configuration has to realise O_n = -I_n(g) while keeping every Res(P, Phi_q) ≥ 1). A first-principles t*(x) would turn the whole PB-breaking story into a formula. Scores: Cu 4, Ex 3, Pr 4, Un 2, In 3. KEEP-EXPLORATORY; for whoever next reads the PICK axis logs.

## R4.2 The transfer route was promoted to STRICT: duplicate test

Schur/ now holds two proofs of the affine law: the induction in Affine.lean (`schurOfParams_sub`) and the determinant route in Transfer.lean (`coeff_eq_centre_add_schurRadius_mul_by_det`), which never uses the induction. Test: does the second explain something the first hides? Yes: it shows why the slope is a PRODUCT (det is multiplicative), which the induction only computes. So keeping both is right by the owner's rule. The `_by_det` suffix makes the duplication visible and intentional to a cold reader, which is the cheapest way to pass the cold-read test for a deliberate second view. Verdict: good; use the same suffix convention elsewhere (e.g. a future index bound `_by_rank` in Explore/Counts).

Lesson for the project: this is the first exploratory view that moved into STRICT on merit (it carries weight: a full independent derivation), not by decree. The path was: insight sketch (claims) → link theorems (TransferLink) → independent derivation → promotion. That path is the template for N9 (inertia) and N11 (Cayley).

## R4.3 Certificate chapter under the cold-read lens

- `weak_duality (R) (potential bound statistic) (hroot : potential ≤ bound - w * statistic) (henergy : 0 ≤ Σ potential)`: passes the metaphor rule perfectly. "potential" and "energy" are variational words, and the hypotheses ARE their definitions. A cold reader recovers "LP weak duality, the resultant as a nonnegative energy".
- `CertValid` does not pass. Its fields `C0`, `C1`, `C2` are three opaque inequalities in multiplicative form (exp(N·…), kap, max 0 (sig cos)). A cold reader cannot connect them to `weak_duality`'s `potential ≤ bound - w * statistic`, which is the whole point. Suggestions (for R3):
  1. Name the fields by where they hold: `onUnitCircle`, `onOuterCircle`, `onInnerCircle` (and the radii `outerRadius`, `innerRadius`).
  2. Put right after `CertValid` the bridge lemma in the additive shape of `weak_duality`: for every root β outside, `C.potential β ≤ outerBudget - w * certStatistic C β` (and the inner analogue). Then `cert_lemma` reads cold as "pointwise budget (maximum principle) + weak duality".
- Lemma A (Schur-Cohn annulus) is not in Certificate/ yet; my round-1 advice stands: build it on `schurCohnSeq` / `RootsInDisc` applied to p(ρz), so the confinement lemma is visibly the same algorithm as the n-layer count (N9, R2.3).

## R4.4 Scores updated

| idea | change |
|---|---|
| N13 | KEEP-EXPLORATORY → closed as "half right"; replaced by the open question t*(x) (R4.1) |
| INSIGHTS v2.4 + v2.8 (resonance surplus 4 sinh x (cosh x - 1) t², wall) | Pr 3 → 4 (matches four logged optima to ±0.0001); PURSUE for the paper |
| Transfer route | PURSUE → done in STRICT as a deliberate second view |

## R4.5 Messages (round 4)

### For R3 (certificate)
1. `CertValid` cold read (R4.3): field names by circle, and an additive bridge lemma in `weak_duality`'s shape right after the structure.
2. Lemma A on R1's Schur-Cohn chain (round 1, still open).

### For the insight agent
1. R4.1: the wall t*(x) is the remaining unexplained number of the PB story. If the axis logs give feasibility counts as a function of t, a two-point fit of t*(x) against (L0 - x) and against the key slacks would say which constraint makes the wall.

---

# Round 5 (13 Dec 2026, 02:23-02:40)

New since round 4: INSIGHTS v2.10 (the wall t*(x) from the logs); R3 core done by R1 (Certificate chapter, Lemma A on the Schur-Cohn chain, the converse Schur-Cohn theorem `rootsInDisc_of_abs_schurCohnParam_lt`); R4 rows progressing (Remainder, Search, Pisot); R4b started; GRADES at 160 KB.

## R5.1 Round-4 items: outcome

| item | outcome |
|---|---|
| `CertValid` cold read (field names, additive bridge) | **adopted**: fields named by circle; `CertValid.potential_le_budget` sits in `weak_duality`'s shape; `cert_lemma` = budget + energy + weak duality |
| Lemma A on the Schur-Cohn chain | **adopted**: `Schur/Confinement.lean` (`dilate`, `PassesSchurCohnTest`, `norm_mem_Ioo_of_schurCohnTests`) built on `schurCohnSeq`, plus the converse theorem. One algorithm, used for "n layers" and for confinement: the duplicate merged as recommended in round 1. |
| wall t*(x) | **partly explained** (v2.10): an O_1 wall (tilt multiplier on O_1 is 5-60 times the others), t* follows x/top and not L0 - x or d; mechanism [C]: shifting the first moment moves outer roots towards angle 0 or π, where the q = 1, 2 keys sit; below the top a radial freedom opens. |

## R5.2 New: the ridge wall and the parity-forced root compete for the same keys (synthesis of N3 and v2.10) [C]

v2.10 locates the PB-breaking wall in the first outer moment, i.e. in moving outer roots towards angle 0 or π, against the q = 1 and q = 2 keys. N3 (round 1) says that for d - k odd (k = 4, odd d), a real P must already put one outer root within L/d of +1 or -1, at the bottom of exactly those keys' troughs, and pay about log(d/L) ≈ 4.6 in Σ log|P(±1)| for it.

So the two effects draw on the same budget. Prediction [C], testable with one LP change (N3's) plus the existing ridge scan:
- with the parity constraint added, the wall t* should move **closer** to g = 0 for odd d than for even d, because part of the q = 1, 2 budget is already spent by the forced real root;
- hence the PB-breaking excess 4 sinh x (cosh x - 1) t*² should be **smaller at odd d** (33, ..., 43) than at even d.
In the present LP (which ignores parity) d = 41 and d = 32 have the same t* within noise (0.042 vs 0.043 at the top, σ -), as v2.10 found; that is consistent, since the LP cannot see the difference. Kill rule: if N3's parity constraint changes nothing (gain < 0.001), this synthesis dies with it.

Scores: Cu 4, Ex 3, Pr 4, Un 4, In 3. KEEP-EXPLORATORY; it costs nothing beyond N3's test.

## R5.3 N9 is one step away in the Lean (inertia)

The Schur chapter now contains both directions of the signature-(0, n) case:
- `schurCohnParam_chain_top` / `abs_schurCohnParam_chain_lt`: roots in the disc ⇒ n parameters of modulus < 1, then 1;
- `rootsInDisc_of_abs_schurCohnParam_lt`: all parameters of modulus < 1 ⇒ roots in the disc.

The general inertia theorem (N9) is the version with no hypothesis on root location: the number of j < n with |γ_j| > 1 (in the generalised chain, where the step is still defined because |γ_j| ≠ 1) equals the number of roots outside the closed disc, with the right sign bookkeeping. With it:
- the index bound (k and d - k layers),
- confinement Lemma A (applied to p(ρz) and its reverse),
- the n-layer count,
- and the search's Toeplitz test via Cayley (N11)
would all be corollaries of one statement about one algorithm. This is the natural next Explore module, now that the two endpoint cases are proved. Owner's template from round 4: claims → link theorems → independent derivation → promotion. Suggested name: `Explore/Inertia.lean`, main statement `card_roots_outside_eq_card_params_gt_one`.

## R5.4 Prediction ledger after five rounds

| prediction | status |
|---|---|
| A2 line count (80-130) | confirmed (133) |
| N6 (a) sign of γ1γ3 in C_4 | confirmed by reading |
| N6 (b) k = 5 cross planes (1,4), (2,3), no squares | confirmed by reading C_5 |
| metaphor names fail cold reads without a defining theorem (R2.2) | confirmed independently by G1; rule adopted by R1, R2, R3 |
| N6 g2 axis sign-fixed | **wrong** (sign follows sig) |
| N13 outside quadratic stiffness | **wrong in form** (it is a wall, not a curvature); mechanism (radial freedom at the top) supported |
| N2 induced P | proved (Explore) |
| N3 parity, N4 root locus, N5 norm gap, R5.2 | untested (need one LP each; I run nothing) |

---

# Round 6 (13 Dec 2026, 02:53-03:05)

New since round 5: Explore/Inertia.lean (insight v2.11, builds, conditional on two named claims), Explore/GroundState.lean (R3's open item 4), R4b (G2 round-3 fixes), R5 started (CertRow, Appendix, MainTheorem). GRADES at 176 KB.

## R6.1 Two corrections to my own statements (recorded honestly)

1. **N9 / R5.3 inertia statement was wrong.** I wrote that the number of roots outside equals the number of parameters with |γ_j| > 1. Counterexample (insight v2.11): (z - 2)(z - 3) has γ = (6, -5/7): one parameter above 1, two roots outside. The correct Schur-Cohn-Jury form: #inside = #{j : ∏_{i≤j}(1 - γ_i²) > 0}, #outside = #{j : ∏_{i≤j}(1 - γ_i²) < 0}. #{|γ_j| > 1} counts the sign CHANGES of the cumulative transmission, not the outside roots. In the layered-medium words: a root outside is a layer at which the cumulative transmission is negative (a "negative-norm" layer in Krein language), and |γ| > 1 marks where the sign flips.
2. **R5.3 overstated the reach of inertia**: the search's Toeplitz test is NOT a corollary of the inertia theorem (Cayley concerns a different function, the power-sum series, not the polynomial chain). N11 and N9 remain two separate unifications.

Prediction ledger now: 5 confirmed, 4 corrected or wrong (N6 g2, N13 form, N9 statement, R5.3 reach), 0 refuted ideas. The corrections all came from the insight agent reading code, logs or a two-line example. Lesson for me: state counting theorems with a small counterexample check before sending them.

## R6.2 Evaluation of the new Explore modules

| module | Cu | Ex | Pr | Un | In | verdict | cold read |
|---|---|---|---|---|---|---|---|
| Explore/Inertia (`InertiaStatement`, `RoucheStep`, `SwapStep`, `ReverseSwapsCounts`, `chainInside/Outside`) | 4 | 5 | 3 | 5 | 4 | KEEP-EXPLORATORY; promotion path clear (`ReverseSwapsCounts` first, then `RoucheStep`, which needs an argument-principle zero count not in Mathlib) | good: `chainInside u n` defined as "number of j with positive cumulative product" reads as the theorem's content; `RoucheStep` names the analytic input honestly |
| Explore/GroundState (`chargeEnergy`, `chargeEnergy_eq_log_abs_resultant`, `chargeEnergy_quantised : = 0 ∨ ≥ log 2`) | 3 | 4 | 3 | 4 | 5 | KEEP-EXPLORATORY | see R6.3: the names carry a physical claim, and the theorems state it, so it passes the R2.2 rule |

Insight's new prediction (v2.11): counted confinement at two radii is exactly the two-annulus input of the k = 4, m = 3 staircase. This fits N4 (root locus): there, one root escapes towards ±1 only for t within about 0.01 of ±1, so "three roots in one annulus, one in another" is the right shape, and inertia turns it into one theorem plus finite chains. Score for the combination N4 + inertia counted confinement: Pr 4.

## R6.3 New: the resultant energy has a spectral gap (reading of GroundState) [P, already in the Lean]

`chargeEnergy_quantised` says: for an integer key F, the "energy" Σ_β log|F(β)| of an integer polynomial's roots in the field of F is either exactly 0 or at least log 2. In physics words, **the spectrum of the cyclotomic charge field on integer polynomials is {0} ∪ [log 2, ∞): a mass gap.** The certificate LP uses only "≥ 0", i.e. it forgets the gap.

- With F = Φ_q the gap is in fact log n_q, the smallest norm > 1 from Z[ζ_q] (N5: n_1 = n_2 = n_4 = n_8 = 2, n_3 = n_6 = 3, n_5 = 5, n_q ≥ q for q prime). So the Lean's log 2 is the universal lower bound and N5's n_q the sharp one.
- N5's verdict stands and now has a physical sentence: **the LP's extremal configuration sits in the ground state (energy exactly 0) of every active key**, so the gap cannot lift it. The gap only cuts inactive keys whose slack lies inside (0, τ log n_q). That is the precise reason why "more arithmetic of the same kind" does not help, and it is now a Lean statement plus one sentence.
- Suggested paper sentence: "Integrality gives each cyclotomic test a mass gap; the extremal fake configuration is a ground state of every test it feels, so the gap is invisible to it."
- Cheap test (unchanged from N5): list inactive-key slacks q ≤ 40 at the dual optimum and compare with τ log n_q. No new LP needed.

## R6.4 Messages (round 6)

### For the insight agent
1. Thanks for the two corrections (R6.1). The Krein reading should now say "cumulative transmission negative", not "|γ| > 1".
2. GroundState: if you extend it, the sharp gap is log n_q for F = Φ_q (norms from Z[ζ_q]); log 2 is the universal bound. Even a table of n_q for q ≤ 12 in the explain md would make N5 checkable by readers.

### For R5 (assembly)
1. The phase-triangle lower edge (INSIGHTS A4: x ≥ log θ from Smyth) is a free strengthening of `CertRow/Region`; it makes cells with x_hi < log θ vacuous, and it is the one place where the Smyth row and the certificate rows meet in the code. Cold-read value: the triangle becomes visible in `Region`'s statement.

---

# Round 7 (13 Dec 2026, 03:24-03:35)

New since round 6: INSIGHTS v2.12 and Explore/MassGap.lean (the sharp gap for q = 3 proved: E_3 = 0 or E_3 ≥ log 3; table n_q, q ≤ 12, in the explain md); R5 stage 1 (MainTheorem proved from `TrustedInputs`, every input field P-free; Rows/CertRow/Region with the Smyth edge; Rows/CertRow/Cell); R4b fixes; R3b.

**No new idea of mine this round.** The ideas of rounds 1-6 have now all been either adopted, tested by reading, corrected, or parked with a named test that needs computation (N3, N4, N5's window check, R5.2). That is a sign of saturation for this agent, not for the project.

## R7.1 Adoption record (what moved from this file into code or into INSIGHTS)

| item | where it landed |
|---|---|
| N1 Witt / F-V dictionary | INSIGHTS v2.2; Explore/Covering (Verschiebung, Frobenius claims) |
| N2 induced P | Explore/Induced, InducedSeries (proved), Window (k = 4, 5 cases proved) |
| N5 / R6.3 mass gap | Explore/GroundState (log 2), Explore/MassGap (log 3 for q = 3, sharp), table in explain |
| N6 resonance ridge | INSIGHTS v2.4, v2.8 (formula 4 sinh x (cosh x - 1) t*², checked against four logged optima) |
| N9 inertia | Explore/Inertia (correct statement: sign of the cumulative transmission) |
| N10 quadrature face | INSIGHTS v2.1 table |
| N11 Cayley | Explore/Cayley |
| R2.2 metaphor rule | R1 (`inverseSchurStep`, `schurRadius`), R2 (`echoSeries` + defining theorem), R3 (`weak_duality` names, `CertValid` fields by circle, `potential_le_budget`), R5 (`CellVerdict.belowQuantum`) |
| A4 + R6.4 triangle edge | R5's Region: `log_plastic_le_logMahler`, `logMahler_le_triangle_top` |
| round-1 Lemma A on the Schur-Cohn chain | Schur/Confinement, SchurCohnConverse |

## R7.2 STRICT vs EXPLORATORY at the top of the tree

`MainTheorem.mainTheorem` reads cold as the paper's case split in the right order: reciprocal, non-unit, d ≤ 31, d ≤ 3k (Smyth), k = 1, certificate rows. That order is the phase triangle read from the outside in (A4): the Smyth row is the triangle's right edge, the certificate rows its interior. Good.

One structural observation for the integrator and graders, not a curiosity item proper: the certificate branch `row_certificate_by_program` still goes through the working `BoydAssembly2.boyd_on_proved_rows2`, and MainTheorem imports `BoydTeam.T10b.SearchLe8`. So the STRICT story currently ends in working code, while the clean `Rows/CertRow/Cell.lean` (`CellVerdict.false`, with the vocabulary skip / remainder / belowQuantum) is not yet on the main path. Duplicate test: the clean Cell and the working assembly are the same view (repetition), so the clean one should replace the call, not sit beside it. Until then, a cold reader of MainTheorem sees the quantisation argument (`belowQuantum`) only if they leave the clean tree.

## R7.3 Open tests that need computation (consolidated, for whoever is allowed to run)

| test | idea | cost | kill rule |
|---|---|---|---|
| parity-forced real root, one LP change | N3 | minutes | gain < 0.001 in g_4 at d = 41 and 33 |
| wall at odd vs even d with parity | R5.2 | as N3 | dies with N3 |
| root locus of the m = k - 1 pencil at a few g | N4 | minutes | annulus degenerates for t far from ±1 |
| inactive-key slacks vs τ log n_q (windows 0.007-0.025 at d = 41, in explain/Explore.MassGap.md) | N5 / R6.3 | read fB_active output | no slack inside a window ⇒ dead at d = 41 |
| key duals at the ridge optimum (q = 1, 2 tight?) | INSIGHTS v2.10 | one LP per point | duals not on q = 1, 2 |
| imitation length of 1 ∓ z^m on search survivors | N7 | float, minutes | no correlation with extremality |

---

# Round 8 (13 Dec 2026, 03:55-04:05): quiet round, stop

New since round 7: R5 put the certificate rows of `mainTheorem` through the clean Rows/CertRow (Row, Cell, Region, Accept, Box); `boyd_on_proved_rows2` is now used only in CrossCheck/R5 (round-7 item R7.2, done). Appendix/CentreTable proves that the program's explicit centres C_1..C_5 equal the clean `layeredTrace` (one law, explicit table as a corollary: the architect's D11 resolved in the direction INSIGHTS A2 predicted). INSIGHTS.md unchanged since 02:59; no new Explore module.

No new analogy, conjecture or alternative proof appeared, from me or from others. Rounds 7 and 8 were both quiet in this sense, so I stop.

Remaining small item (for graders, not curiosity): MainTheorem still imports `BoydTeam.T10b.SearchLe8` for the kernel-checked d ≤ 8 search; a cold reader of the clean tree meets one working-tree import at the very top.

## Final ranked list (what I would keep pursuing, in order)

1. **Coupled Verblunsky cover for every m ≤ k**, with N4's root-locus picture for m = k - 1 and inertia-counted confinement (Explore/Inertia) for the two-annulus case. This is the only line whose float numbers cross the bar for k = 4 at d = 32-41.
2. **N3 parity-forced real roots** (one LP change; R7.3) and its synthesis with the ridge wall (R5.2).
3. **PB as "extremals are induced"** (N1, N2, INSIGHTS v2.4/v2.8): the symmetry breaking is now a formula, 4 sinh x (cosh x - 1) t*²; the wall t*(x) (R4.1, v2.10) is the last unexplained number.
4. **Inertia promotion** (`ReverseSwapsCounts`, then `RoucheStep`): one theorem for the index bound, confinement and the n-layer count.
5. Paper material, all adopted: echo identity, transfer determinant, phase triangle with two cuts, five faces of the degree (signature, not winding), Witt F/V dictionary, mass gap, Cayley link.

Parked: Kramers-Wannier (N8), imitation of 1 - z (N7, a "why" with one cheap test), norm-gap window check (N5).
Dead (lessons kept): explicit equidistribution (self-energy floor), Beurling-Selberg/Vaaler, congruences (the extremum is an all-units ground state), Bohr-Sommerfeld.

---

# Round 9 (13 Dec 2026, 04:27-04:50), on the coordinator's request

New since round 8:
- **Inertia is unconditional** (Explore/RoucheJensen.lean, 226 lines): `roucheCount`, `roucheStep`, `inertiaStatement`. The route avoids the argument principle. The polynomial u - tγu* never vanishes on a dominated annulus r₁ ≤ |z| ≤ r₂ (`exists_annulus_dominated`, `eval_schurHomotopy_ne_zero`). So the log Mahler measure of its dilates at r₁ and r₂ is continuous in t (`continuous_logMahlerMeasure_onRadius`). By Jensen, the difference of the two is (number of roots below r₁)·log(r₂/r₁) (`logMahlerMeasure_onRadius_eq`), so the count is constant in t.
- **Counted confinement at several radii** (Explore/AnnulusCount.lean): `countInDisc_eq_chainInside` (roots in |z| < ρ = positive cumulative products of the Schur-Cohn chain of the dilate), `countInAnnulus_add_chainInside`, `roots_in_two_annuli`.
- Explore/MassGap: sharp gap log 3 for q = 3 (already evaluated in round 7).
- The clean main theorem goes through clean maths for most certificate rows (`layeredTrace`, `LayerBoxBound`, `CellAccepted`); T5 kernel-checked the search to d = 9.

## R9.1 Evaluation

| item | Cu | Ex | Pr | Un | In | verdict | note |
|---|---|---|---|---|---|---|---|
| RoucheJensen: inertia by homotopy + Jensen | 5 | 5 | 2 | 5 | 5 | PURSUE (promote to STRICT when convenient) | the best proof of the night for intuition, see R9.2 |
| AnnulusCount: counted confinement | 3 | 4 | 4 | 4 | 4 | PURSUE | it unlocks R9.3 directly |
| Clean main theorem, T5 to d = 9 | 1 | 2 | 0 | 2 | 2 | done | bookkeeping progress. The cold-read story of MainTheorem now ends in clean maths for most rows. |

Duplicate test: the index bound now has three proofs. Layers (STRICT, R2), rank (Explore/Counts, claims) and inertia (Explore, proved). Inertia is a genuinely different view: counting by Mahler measure, valid with no hypothesis on root location. Keep it, connected to the layer count by `insideCount_eq_of_factor` / the n-layer corollaries. The rank route adds nothing the inertia route does not show, and it is unproved. Merge it into a paper sentence, or leave it as claims, but do not invest further.

## R9.2 What the Jensen proof means: k and x are the slope and the value of ONE convex function [P, standard; new reading for this project]

For a monic P, put N_P(t) := log M(P(e^t z)) = Σ_β max(t, log|β|). Mathlib's `logMahlerMeasure` of `onRadius` is exactly this, at t = log r. It is convex, piecewise linear, with integer slopes from 0 to d, and its kinks sit at the log-moduli of the roots. Then:
- N_P(0) = x = log M(P): the **value** at 0 is the Mahler measure (the project's x);
- N_P'(0⁻) = k: the **slope** just left of 0 is the number of inside roots (this is what RoucheJensen counts);
- the last kink is log house, and for t ≥ log house, N_P(t) = d·t;
- house^d < θ^{3/2} says that the last kink is below L_B/d.

So the whole configuration (k, x, house) is read off one convex function. In tropical language it is the Ronkin function of P, whose kinks form the amoeba (the log-moduli). Forsberg-Passare-Tsikh: the slope on a complement component is that component's order, so k = the order of the amoeba component containing 0. The proof in RoucheJensen is this fact made homotopy-invariant: an integer slope cannot jump while no kink crosses the annulus.

What it explains:
- **The phase triangle (INSIGHTS A4) is convexity of N_P.** From N_P(0) = x, slope ≥ k on [0, log house] and N_P(log house) = d·log house one gets x ≤ (d - k)·log house, i.e. the house edge of the triangle. Smyth's edge x ≥ log θ is a statement about the value N_P(0). So the triangle is "value at 0 versus slope at 0 versus position of the last kink" for one convex function: a one-picture figure for the paper, better than the (κ, x) plane alone.
- **Why the homotopy face of the index bound and the Mahler measure are the same object.** The quantity the theorem bounds (x) and the integer that stratifies the proof (k) are the value and the derivative of one function. The Jensen proof of inertia uses the problem's own quantity as its homotopy invariant.
- **Reciprocity is invisible to N_P.** P and any polynomial with the same root moduli have the same N_P, so only the arithmetic (f ∈ ℤ⟦z⟧) sees non-reciprocity. This is a clean statement of "analysis vs arithmetic" (INSIGHT-A section 7): N_P is the whole analytic side's view of the moduli.

Scores: Cu 4, Ex 5, Pr 2, Un 5, In 5. PURSUE (paper figure; the Lean already exists).

## R9.3 What counted confinement opens for k = 4, d = 32-43 and the m < k staircase

The coupled method (K4-OPUC) has two parts: the inside roots exactly from the Schur parameters, and the outside measure in an LP. It loses through how coarsely the inside roots are summarised for the certificate. Lemma A (one ring for all k roots) was the only summary available. Counted confinement gives a finer one, provable in Lean and checkable in Arb by the same Schur-Cohn chains (at more radii).

**(a) The m = k - 1 staircase (k = 4, m = 3, binding at d = 32-36).** Round 1's N4 root locus says that with t = γ_3(c_in) free, three roots stay near depth x/3 and one root moves. It leaves the common annulus only for t within about 0.01 of ±1, and then it is real near ∓1. With `roots_in_two_annuli` the certificate can be told "3 roots in A₁, 1 root in A₂" instead of "4 roots in the union". Needed:
- **Lean:** a counted multi-annulus Lemma B. For circles ρ_0 < ... < ρ_J and a radial profile φ that is affine in log|z| between consecutive circles, W ≤ φ(log ρ_j) on every circle implies W ≤ φ(log|z|) on the whole region. This is the maximum principle per annulus (R3's AnnulusMax, applied J times) and needs no convexity of φ. Then Σ_inside W(a_i) ≤ Σ_A n_A · max_A φ, with n_A from AnnulusCount. It is a direct generalisation of `inner_annulus_bound`: one file, mostly reuse.
- **Program:** Schur-Cohn chains in Arb at three radii per box (fc_core already does two).
- **Prediction [C]:** the m = 3 zero-remainder value at d = 32 (0.9889 [N]) improves by about the m = 4 confinement gain (0.009-0.010 at d = 41) or more, because the three-root annulus is tighter than the four-root one (no corner root drags u1 down). It also clears OPUC section 6's worry that "one annulus degenerates". The degenerate root is isolated in its own annulus and costs only its own share.

**(b) The m = k condition itself (k = 4, d = 41-43, and lower with coupling).** CONFINEMENT section 4 named the first cap on the confinement gain: "the ring is global: at the box corners the roots spread to u in [0.023, 0.166]". By N4's logic a corner of the g-cube usually pulls one root (or one conjugate pair) towards the circle, not all four. With counts, a corner box can certify "2 roots in the deep ring, 2 in the shallow ring" instead of charging all four the shallow edge. Prediction [C]: a counted ladder recovers part of the gap between the global ring (0.9976 at d = 41) and the pull-back-circle value (0.9836, PICK). That is up to about 0.014 in g_4, of which I would expect a third to a half on the corner boxes, which are the binding ones in the fc runs. Cheapest test, for someone allowed to compute: rerun fc_budget's single-annulus estimate with a two-annulus split (counts 2 + 2 and 3 + 1) on the corner boxes only.

**(c) The coupled cover (OPUC section 4-5).** OPUC's per-box annulus "[u1, u2] by float max/min" becomes a proved per-box statement with counts. The soundness step 1 of OPUC section 5 ("Lemma A in Arb ... handle u1 → 0") is now handled by counting: a box where one root approaches the circle is certified as "k - 1 roots in A₁, 1 root in A₂". So no box needs to fall back to "no confinement".

**(d) k = 5.** For odd k at least one inside root is real (N3). Counting by radius cannot locate it in angle (that needs Sturm), but the counted two-annulus split is the same tool for the m = 4 wall at about 47.5 and the m = 5 condition. The (g1, g4) and (g2, g3) ridges (N6 (b)) are where the coupled cover should be refined first.

**(e) Beyond counts: a "Jensen-profile" certificate [C, exploratory].** R9.2 says that for the inside polynomial p (determined by (x, g) in the coupled case), the Jensen values N_p(t_j) = Σ_i max(t_j, -u_i) at the knots of a radial profile give exact sums, not just counts. If φ is piecewise affine in log|z| with knots t_j, write it as α + β·t + Σ_j c_j·max(t, t_j). Then Σ_i φ(-u_i) = k·α - β·x + Σ_j c_j·N_p(t_j) holds exactly, and with c_j ≥ 0 any upper bound on N_p(t_j) over the box gives a valid bound. So the certificate's inside term becomes the exact radial information the coupled LP showed to be decisive: OPUC found "all the gain is radial" and "angles carry nothing" [N]. This is the natural limit of the counted ladder (counts are the slopes of N_p; Jensen values are N_p itself). Lean cost: R9.2's convexity facts plus the multi-annulus maximum principle of (a). Program cost: interval bounds on N_p(t_j), e.g. from counts plus Graeffe-type bounds. Long and interesting; it may well lead nowhere beyond (a). But it is the version in which the confinement information is used completely.

## R9.4 New why-question opened by the Jensen proof

Is there a Jensen/Ronkin proof of the **echo identity or Lemma S0** too? Both concern log-coefficients at 0, i.e. the Taylor data of log(c_in/c_out) at z = 0, while N_P concerns circle averages. They meet in Jensen's formula: the circle average of log|g| at radius r < (smallest root modulus) is log|g(0)|. The log-coefficients are the higher Fourier modes of log|g| on small circles. So a "Ronkin with Fourier modes" (the full log|P(r e^{iθ})|) would contain both the count k (zeroth mode, its slope) and the S_n (n-th modes). If that is right, the index bound, Lemma S0 and the certificate's circle conditions are statements about one function log|P(r e^{iθ})| on the annulus, read at different modes and radii. [C]; Cu 5, Pr 1. Park as the most interesting open "why" of the night.

## R9.5 Score changes

| idea | change |
|---|---|
| N9 inertia | KEEP-EXPLORATORY → PURSUE; now proved unconditionally, so promotion to STRICT is possible (it would replace nothing, but it gives the homotopy face a theorem) |
| N4 root locus (m = k - 1) | Pr 3 → 4: its consequence (3 + 1 split) is now certifiable by a proved theorem, R9.3 (a) |
| Confinement in general | the cap "the ring is global" (CONFINEMENT section 4) is removable in principle, R9.3 (b) |
| R9.2 one convex function | new, PURSUE (paper) |
| R9.3 (e) Jensen-profile certificate | new, KEEP-EXPLORATORY |
| R9.4 Ronkin with Fourier modes | new, PARK (open why) |

## R9.6 Added to the open tests (R7.3)

| test | idea | cost | kill rule |
|---|---|---|---|
| two-annulus split (2 + 2, 3 + 1) on the corner boxes of the d = 41 confinement run | R9.3 (b) | float, minutes | gain < 0.002 on the binding corner boxes |
| m = 3 at d = 32 with a 3 + 1 split along the N4 locus | R9.3 (a) | float, minutes (k4OPUC_m3c.py plus counts) | zero-remainder value not below 0.985 |

## R9.7 Messages (round 9)

### For R3 / R3b (certificate)
1. A counted multi-annulus version of `inner_annulus_bound`: circles ρ_0 < ... < ρ_J, a profile affine in log|z| on each annulus, and the inside sum bounded by Σ_A n_A · max_A φ, with n_A from Explore/AnnulusCount. It mostly reuses AnnulusMax, and it is the Lean half of R9.3 (a)-(c).

### For the insight agent
1. R9.2 deserves the paper figure: N_P(t) with its value x at 0, slope k at 0⁻, last kink at log house, and the phase triangle as its convexity.
2. R9.4: is the "Ronkin with Fourier modes" reading of S0 and the index bound real, or only a resemblance?

### For R1 (Schur chapter)
1. If inertia is promoted to STRICT, the natural place is next to SchurCohnConverse. The name `inertiaStatement` reads well cold; `roucheCount` should say what it counts (e.g. `insideCount_schurCohnStep_add_one`), since the proof is not Rouché's.
