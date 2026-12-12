# EXPLORE-1: where the cool-and-real directions seem to be

> 2026-12-08 · inputs: `PROPOSAL.md`, `HANDOFF.md`, `rethink/RETHINK-1.md`, tops of `math/CORE.md`, `math/COVER.md`, `math/LAWVERE.md`, `review/REVIEW-1-lit-core.md`. Scripts in `explore/` (Node; run `node <file>.js`). Nothing outside `explore/` was touched.
> Labels: **[Proved]** short proof given or a standard theorem cited · **[Observed]** numerical experiment only · **[Spec]** speculation.

## Summary (sorted by surprise × promise)

The established facts say the **phase** (the circle itself) adds almost nothing static (ℤ/4 suffices, REVIEW F2), and its coverings are never branched and always abelian (COVER Lemma 2.1). The surprises turn up when we **leave the circle for the complex plane**: the modulus direction brings in real nonlinear dynamics, genuine branch points and non-abelian monodromy, which is the proposal's Riemann-surface picture taken literally. One purely circle-side fact also turned out to be quantitative and fun: the Lehmer link.

| # | Direction | Surprise | Status | Dedicated session? |
|---|---|---|---|---|
| 1 | **The liar lives in the Mandelbrot set.** With "independent copies" (product) semantics, the doubled liar is the quadratic family z² + c. The Boolean liar is the superattracting 2-cycle of the *basilica* z² − 1. Liar oscillation is born by period doubling at p = ¾. The truth-teller T∧T is z², whose Julia set is **exactly the project's circle**. | high | proved (elementary) + observed; prior-art risk (Grim–Mar–St Denis) | **Yes**: merge with #2 |
| 2 | **Real branch points and Galois monodromy live in the modulus, not the phase.** Tripled liar: monodromy S₃ (non-abelian). Biased-majority truth-teller: a branch point *inside* the probability range (a = 8/9), where two consistent values collide and go complex. "Truth dies at a branch point." | high | observed + classical algebra | **Yes**: same session as #1 |
| 3 | **Spectral dictionary + Lehmer's problem.** For affine circle systems x ↦ Kx + c, everything is read off P(z) = det(zI − K): static count \|P(1)\|, period-p count \|det(I − Kᵖ)\|, revision entropy = log Mahler measure, tame ⟺ cyclotomic (Kronecker). The *least chaotic paradox* is Lehmer's problem; with 10 sentences it is Lehmer's number 1.17628. | medium-high | proved (standard toral dynamics) + verified | Half session (paper + one Lean target) |
| 4 | **Quantum truth object.** Truth values are rays and negation is Pauli X: the liar has a static value (\|+⟩), and moving it round a loop of "negations" picks up a *continuous* Berry phase π(1 − cos θ). This is the first place where a non-torsion circle value is forced by geometry, not chosen as a seed. | medium | math textbook, logic reading speculative | Maybe, after a lit check |
| 5 | Curios: rational seeds of the doubling sentence have period ord_q(2) (Artin's conjecture appears). The doubling sentence's revision history is the binary expansion of its seed, so every 0/1 history occurs. | low | proved (standard) | No |
| ✗ | Killed: multilinear (Boolean-ring) extension over ℂ · half-negation · Yablo on the circle · O-4 continuity · any P-track escape | — | see §6 | No |

---

## 1. The liar lives in the Mandelbrot set  (`quadratic.js`)

**Setup.** Read "T⌜σ⌝ occurs twice" as **two independent copies** (probability semantics with product conjunction, ¬x = 1 − x, x ∈ [0,1]). Repeated occurrences do *not* collapse (x ∧ x = x², not x): this drops **idempotence/contraction**, the structural rule that CORE §3 already ties to Curry.

**The doubled liar with bias p.** σ_p ≡ ¬(coin_p ∧ T⌜σ⌝ ∧ T⌜σ⌝) gives revision **x ↦ 1 − p x²**.
- [Proved] Conjugacy z = −p x turns it into **z ↦ z² + c with c = −p**. So the family p ∈ [0,1] is the real segment c ∈ [−1, 0] of the Mandelbrot set.
- [Proved] Fixed point x* = (√(1+4p) − 1)/(2p) with f′(x*) = −2p x*. It loses stability when 2p x* = 1, i.e. **p = ¾** (c = −¾, the cardioid/period-2-bulb junction).
- [Proved] At **p = 1 (the classical liar)** the orbit 0 → 1 → 0 is a **superattracting** 2-cycle ((f∘f)′(0) = f′(1)·f′(0) = (−2)·0 = 0). In z-coordinates this is the cycle {0, −1} of **z² − 1, the basilica**, the centre of the period-2 bulb. *The Boolean liar oscillation is exactly the centre of the Mandelbrot set's period-2 bulb.*
- [Observed] Attractor periods (from x₀ = 0.3, 20 000 iterations):

| p | 0.5 | 0.74 | 0.76 | 1.0 | 1.2 | 1.3 | 1.38 | 1.40 | 1.42 |
|---|---|---|---|---|---|---|---|---|---|
| period | 1 | 1 | 2 | 2 (={0,1}) | 2 | 4 | 8 | 32 | chaos |

  Bisection finds 1→2 at p ≈ 0.749 (theory 0.75) and 2→4 at p ≈ 1.2496 (theory 1.25). For p > 1 the values leave [0,1], so these are no longer probabilities. **Inside the probability range, the whole story is: a stable consistent value for p < ¾, then the liar's 2-cycle.** The Feigenbaum cascade lies outside, at negative "probabilities".
- **The fixed point x* at p = 1 is 1/φ = 0.618…** (x = 1 − x²): the doubled liar's unstable "consistent" value is the golden ratio's reciprocal.

**The truth-teller.** τ ≡ T⌜τ⌝ ∧ T⌜τ⌝ gives z ↦ z². [Proved] Its Julia set is the **unit circle**. [Observed] 20 000 random complex seeds with |z| ∈ [0.5, 1.5]: 10 022 flow to 0 (false), 9 978 to ∞, 0 stay bounded off the circle. On the circle the map is the doubling map, which is **CORE Prop 5.3**. *So the project's circle of truth values is selected dynamically: it is the Julia set of the product truth-teller, and CORE's toral chaos is that truth-teller restricted to its Julia set.*

**Disk picture.** [Proved, elementary] Multiplication on the closed unit disk splits by polar form, z = r·e^{2πiθ}: the modulus r ∈ [0,1] carries the **product t-norm** and the phase θ ∈ 𝕋 carries the project's **group logic ⊗**. The rotation liar z = −z has the single solution **z = 0, the centre**. The circle lacks it only because the circle is the disk's boundary (Brouwer for D², no fixed point for ρ on ∂D²). This is a picture, not a theorem with content.

**Prior-art risk (must check before claiming).** Grim, Mar & St Denis, *The Philosophical Computer* (1998), and Mar & Grim (1991) draw escape-time fractals of paradox systems in fuzzy logic. Product t-norm truth theories and Leitgeb-style probabilistic truth exist. What may be new is the exact identification "Boolean liar = basilica centre, product truth-teller = z² with circle Julia set, CORE Prop 5.3 = its restriction". **Not in LITMAP.**

## 2. Branch points and Galois monodromy are in the modulus direction  (`monodromy.js`)

COVER Lemma 2.1 proved that circle (group) semantics is **never branched** and its monodromy is **abelian**. With independent-copy semantics, static values are roots of polynomials in the parameters, so the proposal's Riemann-surface picture appears literally.

- **Tripled liar** x ≡ ¬(coin_p ∧ Tx ∧ Tx ∧ Tx): p x³ + x − 1 = 0. Discriminant −p(4 + 27p), branch point p = −4/27, plus p = 0 (a root escapes to ∞). [Observed] Path-lifting from base p = 0.1 + 0.3i: a loop round −4/27 gives the permutation **[2,1,0]** (swap 0↔2), a loop round 0 gives **[1,0,2]** (swap 0↔1), and a control loop round 0.5 gives the identity. The two transpositions generate **S₃: non-abelian monodromy**, which the circle can never produce. [Proved, classical] For generic polynomial self-reference, monodromy = Galois group of the fixed-point equation over ℂ(p).
- **Branch point inside the probability range.** Biased-majority truth-teller x ≡ coin_a ∧ Maj(Tx, Tx, Tx): x = a(3x² − 2x³). The non-zero values solve 2a x² − 3a x + 1 = 0, with discriminant 9a² − 8a, which vanishes at **a = 8/9**. [Proved/Observed]

| a | 1 | 0.95 | 8/9 | 0.85 |
|---|---|---|---|---|
| static values | 0, ½, 1 | 0, 0.5598, 0.9402 | 0, ¾, ¾ | 0 and the complex pair ¾ ± 0.1604 i |

  Below a = 8/9 the stable "mostly true" value collides with the unstable one (a saddle-node) and leaves the real line. *Truth dies at a branch point.* Complex truth values appear exactly where real consistent values are lost, with ℤ/2 √-monodromy round a = 8/9.
- Earlier families (doubled/tripled liar) have their branch points at **negative** p, outside the probabilities. Positive (monotone) one-sentence formulas I tried had their saddle-nodes on the boundary p = 1 (two-coin OR/AND cases worked out by hand). The majority amplifier is the first in-range example found. [Spec] Is there a clean characterisation of which formulas have in-range branch points?

**Why this matters for the project.** It answers G-1.1 differently from COVER: the base space is still parameter space, but the **branched** cover comes from the modulus/degree direction. The circle contributes only the unbranched abelian part. The honest slogan: *the phase gives deck groups, the modulus gives branch points.*

## 3. Spectral dictionary and Lehmer's problem  (`spectral.js`)

For an affine circle-valued system with revision x ↦ Kx + c on 𝕋ⁿ (K ∈ M_n(ℤ), any integer matrix being expressible with ⊗ and ¬), put P(z) = det(zI − K).

[Proved, standard: Sinai/Yuzvinskii entropy formula, Lind on toral endomorphisms, Kronecker 1857]
1. Static solutions: |det(I − K)| = |P(1)| when non-zero (this is COVER's covering degree); 0 means the degenerate locus (paradox or continuum).
2. Period-p revision cycles: |det(I − Kᵖ)| = ∏ |1 − λᵖ|.
3. Topological entropy of revision (exponential growth of distinguishable revision histories) = Σ log max(1, |λ|) = **log M(P)**, the Mahler measure.
4. **Zero entropy ⟺ P is a product of cyclotomic polynomials and powers of z (Kronecker).** "Tame paradoxes" are exactly the root-of-unity ones.
5. Hence **the least chaotic chaotic paradox with n sentences** = min{M(P) > 1 : P monic, degree n}. *Lehmer's conjecture* (1933, open) **is equivalent to: there is a universal positive lower bound on the entropy of a chaotic self-referential affine system.**

[Observed] Checks:
- Brute-force count of solutions of (I − Kᵖ)x ≡ 0 (mod N) for p = 1..6 matches |det| exactly: Fibonacci liar (x ≡ Tx ⊗ Ty, y ≡ Tx) gives 1, 1, 4, 5, 11, 16 (the Lucas pattern); the cat-map pair gives 1, 5, 16, 45, 121, 320.
- Lyapunov exponent of the Fibonacci liar over 2000 steps: 0.481131, vs log φ = 0.481212.
- Minimum Mahler measure over char polys with coefficients in {−1, 0, 1} (each realised by a companion-matrix system):

| sentences n | 2 | 3 | 4–7 | 8–9 | 10 |
|---|---|---|---|---|---|
| min M > 1 | 1.618034 (φ) | 1.324718 (plastic) | 1.324718 | 1.280638 | **1.176281 (Lehmer)** |
| entropy | 0.4812 | 0.2812 | 0.2812 | 0.2474 | 0.1624 |

  Zero-entropy share falls quickly: 4/6, 6/18, …, 88/39 366 at n = 10. (n = 1 with coefficients ±1 is always tame; x ≡ Tx ⊗ Tx gives log 2.)
- **Novelty:** the mathematics is entirely known ("Lehmer's problem for toral automorphisms" is in Lind's work). The translation into self-reference appears new, and it gives the write-up a famous open problem stated about paradoxes. **Lean target:** item 2 (periodic-cycle count = |det(I − Kᵖ)|) is a clean, non-trivial, finite statement, better than `no_static_liar`.

## 4. Quantum truth object and Berry phase  (`berry.js`)

[Proved, textbook] Take truth values to be rays in ℂ² (the Bloch sphere), with Boolean negation = Pauli X. Every unitary has an eigenray, so in this object **Lawvere's obstruction never bites for unitary connectives**: the liar "x = X·x" has the static value |+⟩. (This is the Brouwer/fixed-point side again, like [0,1].)

Interpolate the negations N(θ, φ) = sin θ(cos φ X + sin φ Y) + cos θ Z. Here N(π/2, 0) = X is Boolean negation and N(0, ·) = Z keeps "true" and flips the phase of "false". Transport the liar's value (the +1 eigenray) once round φ:

| θ | π/2 | π/3 | π/4 | π/8 | 0 |
|---|---|---|---|---|---|
| Berry phase [Observed] | 3.14159 | 1.57080 | 0.92015 | 0.23914 | 0 |
| π(1 − cos θ) | 3.14159 | 1.57080 | 0.92015 | 0.23914 | 0 |

The loop of real Boolean-like negations (θ = π/2) gives the ℤ/2 sign flip, which is COVER's √z again. Tilting off the real plane gives a **continuous U(1) holonomy**, and the degeneracy N = 0 is the branch point (a conical intersection). **This is the first place in the project where a circle value other than a torsion point is forced by geometry, not supplied as a free seed (REVIEW F7).** [Spec] Whether "the liar's value carries a geometric phase depending on the path through the space of negations" has logical content, beyond physics relabelled, is open. Check first: Deutsch 1991 (CTC fixed points), the "quantum liar" literature, Abramsky's contextuality (H1).

## 5. Curios (no session)
- [Proved, standard] The doubling sentence D ≡ T⌜D⌝ ⊗ T⌜D⌝ seeded at 1/q has revision period ord_q(2): q = 3:2, 5:4, 7:3, 11:10, 13:12, 17:8, 19:18, 23:11, 31:5, 37:36. "Infinitely many q with maximal period q − 1" is Artin's primitive-root conjecture for base 2.
- [Proved, standard] D's designation history from seed θ is the binary expansion of θ. Every 0/1 history occurs, including the halting set's characteristic sequence, at a single non-computable seed. [Spec] This could be a toy model of why revision-theoretic truth is so complex (Burgess 1986: Π¹₂), but it is probably only symbolic dynamics.

## 6. Killed, and why
- **Multilinear (Boolean-ring) extension of the connectives to ℂ.** The idea: does every Boolean self-referential system get a complex value? Yes, trivially: the multilinear extension maps [0,1]ⁿ to itself (it is the probability under independence), so **Brouwer** gives a real fixed point. This is probabilistic truth or Deutsch CTC again, with nothing new. (Directions 1–2 survive because they drop idempotence and so get non-trivial dynamics.)
- **Half-negation x = x + ¼.** Period-4 revision, no static value, all inside ℤ/4 (Post). Already covered by REVIEW F2.
- **Yablo on the circle.** Without quantifiers (CORE §4 aggregation gap), affine Yablo x_n = c − x_{n+1} is always solvable (choose x₀ freely). The paradox needs ∀, which the circle cannot aggregate (REVIEW F1). Dead until a quantifier exists.
- **O-4 with continuous Q.** Dead (REVIEW F1, Cantor-space discontinuity).
- **Anything on the provability side.** None of the above touches Thm 6.1: these are all truth-track. The P-track stays closed.

## 7. Suggested sessions
1. **"Paradox dynamics off the circle"** (directions 1 + 2): lit check first (Grim–Mar–St Denis 1998, Mar–Grim 1991, product-logic truth theories, Leitgeb). Then write `math/DYNAMICS.md`: the independent-copy semantics, the Mandelbrot dictionary (liar = basilica centre, truth-teller = circle Julia set, Prop 5.3 as its restriction), Galois monodromy, and a search for in-range branch points. Kill test: if Grim et al. already state the z² + c identification, keep only the branch-point/monodromy half.
2. **"Spectral dictionary"** (direction 3), half session: write `math/SPECTRAL.md` from §3. Lean target: the periodic-cycle count |det(I − Kᵖ)|.
3. Optional, later: a lit check for direction 4 before any math.

## Suggested goal line (replace the current one)

> **Goal (2026-12-08, provisional): stop asking what the circle adds; ask what self-reference looks like in the complex plane. Phase gives deck groups and entropy (Lehmer); modulus gives branch points, Galois monodromy and the Mandelbrot set. Map which of these phenomena are new, and check each against the fuzzy-paradox-dynamics literature before claiming it.**
