Status: EXPLANATION (confinement fork, 12 Dec 2026). Computations are stopped: the d = 41 probe (PID 27552, own) was killed with no verdict, and no other process of mine is running. Everything here is AI-only and unrefereed. Labels: [P] proved on paper and/or Arb-verified by our code (unrefereed), [N] float only, [C] conjecture.

Diagrams: CONFINEMENT-annulus.svg (where the inside roots may lie, without and with the lemma) and CONFINEMENT-values.svg (value vs d, with the cut lines).

# Inside-root confinement for k = 4

## 0. In plain language

A non-reciprocal polynomial P with k = 4 roots inside the unit disc is ruled out degree by degree by one inequality: a certain integer S_4 must satisfy |S_4|/4 >= 1, while an analytic bound shows |S_4|/4 < 1. The analytic bound has two halves:
- an "outside" half, about the d - k roots outside;
- an "inside" half, about the k = 4 roots inside.

The old certificate lemma knew almost nothing about the inside roots. It used only that their depths u_i = log(1/|a_i|) are positive and add up to x = log M. In the worst case those roots sit right next to the unit circle, exactly where the weight function W of the certificate is largest.

The confinement lemma uses one more piece of structure. At the top condition m = k the inside part of the Schur function is a degree-4 Blaschke product, determined by 4 real numbers (x, g1, g2, g3) and a sign. For any small box of those numbers, a finite Schur-Cohn computation in interval arithmetic proves that all 4 inside roots lie in a thin ring e^(-u2) <= |z| < e^(-u1). The certificate then only has to be good on that ring, not on the whole disc. This made the bound about 0.010 better, and that pushed the proved border for k = 4 from 49 down to 44.

## 1. Goal

- Rows and degrees: k = 4, every degree d below the previously proved border 49. The target was 41 or lower; the open window was 32-48.
- The inequality that must hold, for every (s = 1/d, x) cell and both signs sig = +-1, at the top condition m = k = 4:

  sig S_4 <= sup over the Schur box of [F_sig(x; I_1, I_2, I_3)] + B_4^sig(s, x)  <  4,

  Here B_4^sig bounds sig O_4, the outside-root moment, through a certificate. The conditions m = 1, 2, 3 must also hold; for k = 4 they are not binding (float m = 3 value 0.9886 at d = 41).
- The margin as d -> infinity is 1 - theta^(-1/2), with theta the plastic number (the real root of t^3 = t + 1). The per-degree budget is what the plot shows as "value < 1".

## 2. The confinement lemma (fc_NOTE.md, written before any rigorous run)

### Lemma A: the Schur-Cohn annulus [P, unrefereed]

At m = k the inside Schur function c_in is a finite Blaschke product of degree k. Its Schur (Verblunsky) parameters are

  (gamma_0, ..., gamma_k) = (e^(-x), g1, ..., g_(k-1), sigma),  with sigma = +-1.

The inverse Schur recursion

  p <- g q + z p,   q <- q + g z p   (starting from p = sigma, q = 1, run for g = gamma_(k-1) down to gamma_0)

gives c_in = p/q. The k zeros of p are the k inside roots of P.

Schur-Cohn test, "if" direction only: take a real polynomial c_0 + ... + c_n z^n. Suppose |c_0| < |c_n|, and that the reduced polynomial (c_n P - c_0 P*)/z passes the same test, recursively down to degree 0. Then all n zeros lie in |z| < 1. (Each step is Rouche on |z| = 1; induction excludes zeros on the circle.)

The test is applied to two rescaled polynomials:
- to p(rho_out z): this gives all roots in |z| < rho_out;
- to the reversed polynomial of p(rho_in z): this gives all roots in |z| >= rho_in.

It runs in Arb balls over a parameter box, for both sigma. If it fails to decide, the box is bisected (fc_core.annulus_ok, depth <= 7). If it still fails, the box just gets no confinement.

Two properties matter:
- **Soundness.** A wrong "yes" is impossible up to the "if" direction. A "no" only costs strength.
- **Tightness** [N, `python fc_core.py`]:
  - At Boyd's family (all g_j = 0, roots on |z| = e^(-x/k)), a ring of +-0.1 % around e^(-x/k) is proved, and the wrong ring is rejected.
  - Against numpy roots at 900 random cases: 0 wrong positives, and every true case was decided.

Why not Rouche directly on p? I tested it (fc_rouche_test.py). With |g_j| <= 0.1 Rouche already gives u1 >= 0, i.e. nothing, while the true minimum depth is 0.071. The recursive Schur-Cohn test is needed.

### Lemma B: certificate lemma with an annulus [P, unrefereed]

The weight is W = sum_q c_q log|Phi_q|, with c_q >= 0 and cyclotomic Phi_q. The old inside condition was

  (C0) W <= w0 on |z| = 1,  and  (C2) W <= w0 + w1 Lambda on |z| = r2,  w1 <= 0.

It is replaced by

  (C2') W(rho e^(i th)) <= w0 + w1 log(1/rho),  at rho = rho_out and at rho = rho_in,  with w0 and w1 FREE.

(C0) is kept as W <= a on |z| = 1, for the outside part only.

Proof of the inside part: V(z) = W(z) - w0 + w1 log|z| is subharmonic on the annulus (log|z| is harmonic, c_q >= 0) and <= 0 on both boundary circles. So V <= 0 on the annulus. At an inside root, W(a_i) <= w0 + w1 u_i; summing over the 4 roots gives sum W(a_i) <= k w0 + w1 x.

The outside part and the resultant step (A2: Res(P, Phi_q) != 0) are unchanged. The conclusion has the old form:

  sig O_n <= lam x + (L0/d) max(0, a(d - k) + k w0 + w1 x).

### How the region check uses them (fc_core.prove_box_ann)

- The branch-and-bound runs over boxes R in (x, g1, g2). For g3 it uses the Arb hull of its feasible interval.
- For each box it tries a ladder of 5 pre-certified annuli, best first, with depth ranges u in [0.030, 0.165], [0.022, 0.168], [0.015, 0.172], [0.008, 0.175] and [0, 0.180]. It takes the threshold 4 - B_4(annulus) - 8 sinh x of the first annulus that Lemma A proves on R, and the standard threshold otherwise.
- The loop invariant and the soundness of the face reduction under a per-box threshold are written out in fc_NOTE.md.

## 3. Results [P, region.log, Arb-proved certificates only]

Certificate sets:
- 24 standard certificates: certs/k4_d44_44_M_L.json, designed at d0 = 44, all proved in Arb;
- 10 annulus certificates: certs/fc_k4_d44_t.json, all proved by verify_conf (4 Arb conditions each).

The certificates are valid for every d >= 44. The checks ran one degree at a time, with code hash bc57af29fd49:

| d | boxes using an annulus | result |
|---|---|---|
| 48 | 0 | PROOF OK 104 s |
| 47 | 0 | PROOF OK 64 s |
| 46 | 0 | PROOF OK 64 s |
| 45 | 12 | PROOF OK 454 s |
| 44 | 532 | PROOF OK 463 s |

Honest reading:
- At 46-48 the lemma was not needed. The per-degree certificate set at d0 = 44 beats the older stage certificates, which had stopped at 49.
- Confinement is what carries d = 44 and 45.
- Together with the earlier d >= 49 results: k = 4 for every d >= 44, AI-only, unrefereed.

Below 44:
- d = 41: an 'all' probe with fresh unverified certificates was started. It was killed by the stop order before any verdict.
- d = 42, 43: not tried.

So for 41-43 we have only the float calibration (section 4), which predicts a pass at 41 [C].

## 4. Why only about 0.010 of gain

Float budget (fc_budget.py; ideal LP, max over sig and three x values):

| d | standard | confined (one sampled annulus) | gain |
|---|---|---|---|
| 41 | 1.0071 | 0.9976 | 0.0095 |
| 44 | 1.0035 | 0.9946 | 0.0089 |
| 46 | 1.0014 | 0.9927 | 0.0087 |
| 47 | 1.0005 | 0.9918 | 0.0087 |
| 49 | 0.9987 | 0.9902 | 0.0085 |

Calibration of the float values against the rigorous pipeline:

| d | float value | rigorous result |
|---|---|---|
| 49 | 0.9987 | passes |
| 47 | 1.0005 | fails |

So the rigorous pipeline passes at about 0.999. This predicted 44-48 (confirmed), and 41 at 0.9976 is predicted to pass [C, untested].

The mechanism. The inside contribution enters the bound only through the term (L0/d)(k w0 + w1 x), which has weight k/d. Confinement improves only that term:
- the certificate no longer has to keep W small near |z| = 1 for inside roots;
- it can let W be large in the thin ring between the unit circle and e^(-u1).

Three things cap the gain:
1. **The ring is global, not local.** One annulus must hold over the whole Schur box, including |g_j| up to about 0.3-0.5. At those corners the roots spread to depths u in [0.023, 0.166] at d = 41 (0.008 at x = 0.96 x_top), while at Boyd's pull-back point g = 0 all four sit at u = x/4, about 0.095. The per-box ladder helps only where a box is small, and the ladder has 5 rungs whose inner edge is never better than u1 = 0.030.
2. **Angles carry nothing.** K4-OPUC section 2 shows that placing the inside roots on the single circle |z| = e^(-x/4) with FREE angles gives the same value as the exact roots, to 1e-5. So the information is purely radial, and an annulus is already the right shape. What we lose is the thickness of the ring, not its shape.
3. **The Schur remainder is untouched.** sup_box F_sig - 8 sinh x, which is 0.005-0.010 per unit at d = 41 (f9_TILT.md), comes from box corners that confinement does not exclude. A per-box threshold cannot remove it, because it is a property of the box of I_1..I_3, not of the certificate.

The trivial confinement u_i <= x (inner circle e^(-x)) gives only 0.001 (fc_budget2.py): the useful information is the OUTER radius, keeping the roots off the unit circle.

## 5. The picture (CONFINEMENT-annulus.svg)

- **Left, standard lemma:** the grey region e^(-x) <= |z| < 1 is allowed. The extremal configuration of the LP puts inside roots against |z| = 1, under the peaks of W near the roots of unity.
- **Right, confinement:** the 4 roots are confined to the blue ring u in [0.023, 0.166] (radii 0.847 to 0.977 at d = 41). The dashed circle is Boyd's pull-back, u = x/4; the 4 dots are Boyd's roots z^4 = e^(-x). A per-box ring is thinner, and as the box shrinks to g = 0 it collapses to the dashed circle. That limit is the K4-OPUC coupled bound.

## 6. Relation to the coupled bound (K4-OPUC.md)

The coupled bound is the full version of what confinement does coarsely:

| | confinement (this fork) | coupled bound (K4-OPUC) |
|---|---|---|
| inside roots | one ring per box, from a ladder of 5 shared rings | exact Blaschke zeros of (x, g, sig); on a finite cover, a per-box ring from Lemma A |
| O_1..O_3 | separate box certificates (Schur remainder stays) | tilt beta_n: O_n = -I_n(g) enforced in the same LP; the remainder is absorbed |
| value at d = 41 [N] | 0.9976 | 0.9830 at g = 0; 0.9850 for a finite cover of the whole g-cube (0.9856 at nt = 800) |
| rigorous status | Lemmas A, B [P]; d = 44..48 PROOF OK | reduction [P]; combination Lemma T + Lemma B needs a soundness note; no rigorous run |

So confinement supplies two of the three ingredients the coupled bound needs: Lemma A (proved, tested) and Lemma B (proved, Arb-verified certificates). K4-OPUC section 4 cites them by name.

The extra 0.012 of the coupled bound comes from two things together:
- the ring shrinking to a point near g = 0;
- the tilt. Without the tilt K4-OPUC's finite cover fails, with leaf values up to 1.31 near |g| = 1. Without the per-box ring, the tilt alone is worth only 0.001 (f9_TILT.md).

Each device is weak alone; joined, they work.

## 7. Strategies tried

| idea | result | why | file |
|---|---|---|---|
| Rouche on p for the annulus | gives nothing for \|g\| >= 0.1 (u1 >= 0 against true 0.071) | crude coefficient bound | fc_rouche_test.py |
| Schur-Cohn in Arb, no parameter bisection | failed on EVERY box | the g3 hull has width about 0.5 and the interval recursion blows up | fc_core.py (first version) |
| Schur-Cohn in Arb with bisection (depth 7) | works, 900/900 tests | | fc_core.annulus_ok |
| bisect with arb mid/rad balls | supersets that did not shrink | arb ball arithmetic | replaced by Fraction intervals |
| trivial confinement u <= x | 0.001 | the inner radius is not what matters | fc_budget2.py |
| one sampled annulus over the box | 0.009-0.010 [N] | section 4 | fc_budget.py |
| per-box ladder of 5 annuli, region check | d = 44, 45 proved [P]; 46-48 without the lemma | | fc_region.py, region.log |
| tilt (fork 9) | 0.001 alone | needs the ring | f9_TILT.md |
| d = 41 probe | killed, no verdict | stop order | fc_probe41.log (empty) |

## 8. Plan (if computation resumes), ranked

1. **Probe and verify d = 43, 42, 41 with the existing machinery.**
   - Expected: 41 passes [C], since the float value is 0.9976 against the 0.999 pass line; if it does, 42 and 43 pass too.
   - Cost: per degree, design about 5 min, an 'all' probe 5-15 min, Arb verification of about 34 certificates at about 1-2 min each, so about 1 CPU h per degree; about 1 agent h total.
   - Killed by: a probe failure at a top x-cell with "boxes with annulus" near its maximum.
2. **Finer ladder and a per-box design point.** Use about 10 rungs with u1 up to 0.06, adding fork 1's precision design (fc_design2.py is written and untested).
   - Expected gain: up to about 0.003 [C], the gap between the global ring and rings that a box near g = 0 can certify.
   - Cost: about 2-3 CPU h of Arb.
   - Killed by: if the boxes that bind are the large corner boxes, finer rungs do not help.
3. **Merge into the coupled bound (K4-OPUC #1).** Per-box Lemma A ring plus tilt in one LP.
   - Expected: d = 41 comfortably (0.985 float) and plausibly 37-40.
   - Cost: a soundness note for Lemma T + Lemma B (about 1-2 agent h), then hours of Arb (50-150 boxes, shared certificates).
   - Killed by: the rationalisation loss being larger than 0.006, or the m = 3 condition binding near 32-34.

## 9. Honest risk

- **Lemma A** relies on the "if" direction of Schur-Cohn and on my implementation:
  - The recursion is computed without division: (c_n P - c_0 P*)/z. That is the same zero set up to the factor c_n, which is non-zero because |c_0| < |c_n| was proved.
  - The reversed-polynomial trick for the inner radius needs p(0) != 0. This holds: the recursion keeps q(0) = 1, so p(0) = gamma_0 q(0) = e^(-x).

  A referee should check both points and the g3 hull (gamma_last_hull, outward-rounded Fractions; when the slope is not provably > 0 it falls back to [-1, 1]).
- **Lemma B** is a maximum principle on an annulus, and I consider it safe. verify_conf, however, is new code: it is a copy of fverify's cell scheme with two inner circles, and it was not reviewed by anyone else.
- **Per-box threshold with face reduction.** Soundness is argued in fc_NOTE.md, not reviewed. The playbook records a face-pruning bug that random tests missed, which is a reason for care.
- **The 46-48 results do not use the lemma**, so they depend only on the older, reviewed machinery and the new per-degree certificates. Only 44 and 45 carry the new risk.
- **Resume cache** (sha256 of code + data): cells marked "from cache" were proved by the same code hash. A cache written before a code change would not match the key, but this is a new mechanism.
- **The float calibration (0.999 pass line)** comes from two degrees only; the prediction for 41 is a guess [C].
