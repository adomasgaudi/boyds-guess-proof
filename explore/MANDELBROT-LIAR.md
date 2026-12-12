# MANDELBROT-LIAR: what is really true in directions 1 and 2 of EXPLORE-1

> 2026-12-08 · checks `explore/EXPLORE-1.md` §1–§2. New files: `explore/mliar-check.js` (all new numerics; `node mliar-check.js`, about 2 min), `lean/GodelMonodromy/ProductLiar.lean` (Lean 4.36.0 + Mathlib).
> Labels: **[Lean]** checked in Lean, no `sorry`, axioms ⊆ {propext, Classical.choice, Quot.sound} · **[Proved]** proof on paper in this file · **[Cert]** proved by a finite computer certificate (Dedekind factorization patterns) · **[Observed]** numerics only · **[Cited]** standard fact from memory, not rechecked online · **[Spec]** speculation.

## Verdict

**Strongest fully established statement [Lean, `ProductLiar.lean`].** Read the doubled liar σ ≡ ¬(c_p ⊗ Tσ ⊗ Tσ) with strong (product) conjunction x ⊗ y = xy, negation 1 − x and a constant c_p of value p. One revision step is f_p(x) = 1 − p x², and z = −p x conjugates it to z ↦ z² + c with c = −p. Then, for every p ∈ [0, 1] and every start value x₀ ∈ [0, 1]:

1. the even revision stages f_p^{2n}(x₀) converge monotonically (`even_converge`);
2. if p ≤ 3/4, the whole revision sequence converges to the unique consistent value, the root in [0,1] of p x² + x = 1 (`below_threshold`);
3. if 3/4 < p ≤ 1 and x₀ is not that consistent value, the sequence converges to the 2-cycle {(1 ∓ √(4p−3))/(2p)}, the roots of p²x² − px + 1 − p, and never to the fixed point (`above_threshold`);
4. at p = 1 that cycle is the Boolean oscillation 0, 1, 0, 1, …: from x₀ with x₀² + x₀ < 1 (x₀ < 1/φ) the even stages go to 0 (false), from x₀² + x₀ > 1 they go to 1 (true) (`classical_liar_low`, `classical_liar_high`). In c-coordinates this is the superattracting 2-cycle {0, −1} of z² − 1, the centre of the period-2 bulb of the Mandelbrot set.

The key identity is f_p(f_p(x)) − x = −(p x² + x − 1)(p² x² − p x + 1 − p), together with f_p∘f_p being increasing on [0, 1].

**Also fully established, on paper:** the n-fold liar x = 1 − p xⁿ has monodromy group Sₙ for every n ≥ 2, with all branch points (p = −(n−1)^{n−1}/nⁿ, 0, ∞) outside the probability range (§3, [Proved]). Boolean revision cycles always have integer multipliers, so in product semantics they are either superattracting or not attracting at all (§2, [Proved]). For monotone formulas there is a sufficient criterion for a branch point inside (0, 1), and its natural "iff" version fails first at 5 occurrences (§4, [Proved] + [Observed]).

**How interesting, honestly: 2/10 for a dynamicist, 3/10 for a logician.** Every mathematical fact here is classical. Theorem A is the textbook real quadratic family on c ∈ [−1, 0]. The Sₙ monodromy is the classical trinomial computation. The in-range branch point is the threshold phenomenon of Moore–Shannon amplifiers and von Neumann's noisy majority gates. What a logician might not have seen is the **dictionary**. Revision theory's Boolean liar oscillation is the centre of a hyperbolic component, and it becomes attracting *only* when the liar is written with redundancy, i.e. once contraction is dropped. That makes a nice explainer or LinkedIn picture. It is not a result a mathematician would call new. The novelty of even the dictionary still depends on the prior-art check (Grim–Mar–St Denis 1998, Mar–Grim 1991), which a sibling session is doing.

**On the semantics (asked plainly).** "Independent copies" is **not** probability semantics: in probability semantics P(σ ∧ σ) = P(σ), because two occurrences of the same sentence are perfectly correlated. Two readings make it defensible:
- (a) **ŁΠ logic** (Łukasiewicz–product fuzzy logic, Esteva–Godo–Montagna [Cited]), a standard logic in which strong conjunction is the product, so v(φ & φ) = v(φ)², with Łukasiewicz negation 1 − x;
- (b) a **mean-field polling revision**: a population re-evaluates σ, and every occurrence of Tσ is answered by an independent random sample of the current verdicts. The fraction believing σ then evolves exactly by x ↦ μ_x(F), the probability that F is true on i.i.d. Bernoulli(x) inputs.

Either way it is a **choice**. It makes a sentence's value depend on how many times Tσ is written (Tσ ⊗ Tσ ≠ Tσ), which drops contraction. Under any idempotent reading (min/max fuzzy logic, or genuine probability) the "doubled liar" is just the liar x ↦ 1 − p x, affine, with no Mandelbrot set. So the pretty picture is **produced by the choice, not discovered in the liar**. The choice is respectable (substructural logic, and CORE §3 already ties contraction to Curry), but any write-up must say so up front.

---

## 1. Claim-by-claim audit of EXPLORE-1 §1–§2

The scripts `quadratic.js` and `monodromy.js` were rerun and reproduce their printed numbers.

| EXPLORE-1 claim | Status after checking |
|---|---|
| x ↦ 1 − p x² is conjugate to z² + c, c = −p (z = −p x) | **[Lean]** `conj` (for p ≠ 0; at p = 0 the map is constant). |
| Fixed point x* = (√(1+4p) − 1)/(2p), loses stability at p = 3/4 | **[Proved]** f′(x*) = −2p x* = 1 − √(1+4p), so \|f′\| = 1 at p = 3/4. The Lean version avoids square roots: x* is the root of A = p x² + x − 1. |
| Period 2 → 4 at p = 5/4 | **[Proved, classical]** (c = −5/4). Irrelevant to the logic: for p > 1, f_p maps [0,1] onto [1−p, 1], which contains negative numbers, so these are not truth values. |
| p = 1: 0 → 1 → 0 superattracting; basilica centre | **[Lean]** `boolean_cycle` + `classical_liar_low/high`: the cycle attracts **every** x₀ ∈ [0,1] except 1/φ. Superattraction: (f∘f)′(0) = f′(1)f′(0) = 0. |
| Attractor table (from x₀ = 0.3) | **[Observed]** reproduced. **One entry is wrong:** at p = 0.75 the script prints "chaos/long". The truth is slow convergence to 2/3 (neutral multiplier −1), with error ≈ 0.94/√n: 9.3e-2 at n = 10², 9.5e-3 at 10⁴, 9.4e-4 at 10⁶. Theorem A(2) covers p = 3/4. |
| Inside [0,1]: stable value for p < 3/4, then the 2-cycle | **[Lean]** now a theorem for **all** seeds, not one seed. New numerics: 200 seeds × 13 values of p, 0 disagreements with the predicted limits (`mliar-check.js` §1). |
| x* at p = 1 is 1/φ | **[Proved]** x = 1 − x². |
| Truth-teller z²: Julia set = unit circle | **[Proved, textbook]**. The random-seed test reruns (10 023 / 9 977 / 0) but adds nothing. |
| "CORE Prop 5.3 is the truth-teller restricted to its Julia set" | **True but nearly tautological, and narrower than stated.** On S¹, complex multiplication *is* phase addition, so z² restricted to S¹ is the doubling map. But the product negation 1 − z does not preserve S¹, while the project's negation is the rotation z ↦ −z. The two semantics agree only on **negation-free** sentences. The liar does not live on the circle in product semantics: its consistent value is 1/φ. |
| Disk picture (modulus = product t-norm, phase = group logic) | **[Proved]** and, as EXPLORE-1 says, a picture with no content. |
| Tripled liar: Δ = −p(4 + 27p), branch point −4/27, monodromy S₃ | **[Proved]** without numerics (§3). The path-lifting numerics agree from a different base point. |
| "Monodromy = Galois group over ℂ(p)" | **[Cited, classical]** for an irreducible polynomial (geometric monodromy group = Galois group of the splitting field over ℂ(p)). |
| Majority truth-teller x = a(3x² − 2x³): branch point at a = 8/9 | **[Proved]** non-zero values solve 2a x² − 3a x + 1 = 0, Δ = a(9a − 8). The complex pair at a = 0.85 is ¾ ± 0.1604 i. It is a genuine branch point (§4). For a < 8/9 the only consistent value in [0,1] is 0, and every revision sequence goes to 0. |
| "Complex truth values appear exactly where real consistent values are lost" | **Wording too strong.** They are complex roots of the fixed-point polynomial, not values of any semantics in use. Keep it as a metaphor. |
| "OR/AND with two coins: saddle-nodes on the boundary" | **[Proved], refined.** No monotone formula with ≤ 2 occurrences has an in-range branch point (§4). For OR the event at a = ½ is a *transcritical* crossing at x = 0, where the polynomial factors as x·(linear), so its monodromy is trivial: it is not a branch point at all. |
| [Spec] "Which formulas have in-range branch points?" | **Partly answered** (§4): a sufficient criterion, one proved necessary condition, and a counterexample to the natural "iff". |

## 2. Theorem A and why the Boolean cycle is selected

**Theorem A** is stated in the verdict and is fully [Lean]. Proof outline (it is the Lean proof):
- (i) f_p maps [0,1] into [1 − p, 1] ⊆ [0,1] and is decreasing there, so g = f_p∘f_p is increasing on [0,1], strictly so for p > 0;
- (ii) an increasing self-map of an interval has monotone orbits, so the even stages converge, to a fixed point of g by continuity;
- (iii) g(x) − x = −A(x)B(x), with A = p x² + x − 1 and B = p²x² − px + 1 − p;
- (iv) for p ≤ 3/4, B = (px − ½)² + (¾ − p) ≥ 0, and B = 0 only at p = ¾, x = ⅔, which is also a root of A, so the limit is a root of A;
- (v) for p > 3/4, at a root of A we have B = 1 − 2px < 0. Along a monotone orbit that never hits the fixed point (g is injective), the sign identity forces B ≥ 0, hence B(L) ≥ 0, so L is not the fixed point.

**Proposition C (integer multipliers) [Proved].** Let σ ≡ F(Tσ, …, Tσ), where F: {0,1}^k → {0,1} is Boolean in k occurrences of Tσ, with no constants strictly between 0 and 1. In product semantics the revision map is P(x) = M(x, …, x), where M is the multilinear extension of F. At a Boolean point b, ∂_j M at the vertex (b, …, b) equals F(b with coordinate j set to 1) − F(b with coordinate j set to 0), so
P′(0) = Σ_j (F(e_j) − F(0)) and P′(1) = Σ_j (F(1) − F(1 − e_j)).
Both are integers, a signed count of pivotal occurrences. So the multiplier of any Boolean revision cycle is an integer. *Every classical revision-theory cycle is, in product semantics, either superattracting (λ = 0), neutral (|λ| = 1) or repelling (|λ| ≥ 2), and never attracting-but-not-superattracting.*
- The plain liar ¬Tσ: P = 1 − x, λ = (−1)(−1) = 1, neutral. Every x₀ lies on its own 2-cycle: a continuum of oscillations and no selection.
- The doubled liar ¬(Tσ ⊗ Tσ): at "false" no single occurrence is pivotal, so P′(0) = 0 and λ = 0, superattracting. **Writing the liar twice is exactly what makes the Boolean oscillation the attractor.**
- The truth-teller Tσ ⊗ Tσ: "false" is superattracting (λ = 0) and "true" is repelling (λ = 2).
- The derivative-as-pivotal-count is the Margulis–Russo formula [Cited]. The proof is two lines; the content is the reading.

## 3. n-fold liar: monodromy Sₙ, branch points all outside [0,1]

σₙ ≡ ¬(c_p ⊗ Tσ ⊗ … ⊗ Tσ) (n copies): x = 1 − p xⁿ, i.e. p = (1 − x)/xⁿ, a rational map ℙ¹ → ℙ¹ of degree n in x.

**Proposition B [Proved].** Its branch points are
- p_c = −(n−1)^{n−1}/nⁿ (critical point x = n/(n−1), simple, local monodromy a transposition);
- p = 0 (x = ∞, ramification index n−1, local monodromy an (n−1)-cycle);
- p = ∞ (x = 0, index n, local monodromy an n-cycle).

Riemann–Hurwitz checks out: 1 + (n−2) + (n−1) = 2n − 2. A transitive group generated by a transposition and an (n−1)-cycle is Sₙ, so **the monodromy group is Sₙ for every n ≥ 2**. For p ∈ (0, 1] there is exactly one consistent value in [0,1] (1 − p xⁿ is decreasing) and no branching: **the non-abelian monodromy is invisible from the probability range.** [Observed] Path lifting confirms the cycle types for n = 2…6 (`mliar-check.js` §2).

**Curio E [Cert]: the n-fold liar's consistent value and radicals (p = 1).**
- For n ≢ 5 (mod 6), xⁿ + x − 1 is irreducible over ℚ with Galois group Sₙ.
- For n ≡ 5 (mod 6), it splits off the factor x² − x + 1, and the cofactor (of degree n−2) has group S_{n−2}.
- Certified for 2 ≤ n ≤ 20 by Dedekind's theorem: factorization patterns mod unramified odd primes ≤ 661 exhibit an n-cycle (irreducible), an (n−1)+1 pattern (2-transitive) and a pattern with exactly one 2-cycle and all other parts odd (a power of it is a transposition), which forces S_m. The general n would follow from Osada's theorem on xⁿ − x − 1 [Cited, not rechecked].
- So the consistent values of the 1-, 2-, 3-, 4- **and 5-fold** liars are expressible by radicals: x⁵ + x − 1 = (x² − x + 1)(x³ + x² − 1), so the five-fold liar's value is the real root of x³ + x² − 1 ≈ 0.7549. **The six-fold liar's value (root of x⁶ + x − 1 ≈ 0.7780) is not expressible by radicals.** A fun fact, not a result.

## 4. Branch points inside the probability range

Sentence σ ≡ c_a ⊗ F(Tσ, …, Tσ), with F monotone and non-constant in k occurrences. Its revision map is x ↦ a·h(x), where h(x) = μ_x(F) is the probability that F is true on i.i.d. Bernoulli(x) inputs (Moore–Shannon's amplification function [Cited]). Non-zero consistent values solve φ(x) := h(x)/x = 1/a. Put
- s₀ = #{j : F(e_j) = 1}, the occurrences that are sufficient alone, = h′(0);
- s₁ = #{j : F(1 − e_j) = 0}, the occurrences that are necessary alone, = h′(1).

Then φ(0⁺) = s₀, φ(1) = 1 and φ′(1) = s₁ − 1. Call an in-range branch point an a ∈ (0,1) at which two consistent values in (0,1) merge, i.e. an interior critical point x_c of φ with φ(x_c) > 1, a_c = 1/φ(x_c).

**Proposition D [Proved].**
1. If s₁ = 0 and s₀ ≤ 1, an in-range branch point exists. (φ(0⁺) ≤ 1, φ(1) = 1 and φ′(1) = −1 < 0, so sup φ > 1 is attained inside.)
2. If s₁ ≥ 1, there is none. (Some occurrence j is necessary, so F = x_j ∧ G by monotonicity, φ = μ_x(G) is increasing and ≤ 1.)
3. Every such critical value is a genuine branch point with non-trivial local monodromy. (∂_a(a h(x) − x) = h(x_c) ≠ 0, so the curve is smooth there and a = 1/φ(x) has an even-order critical point at the interior extremum x_c.)

Example: majority of 3 has s₀ = s₁ = 0 and φ = 3x − 2x², with maximum 9/8 at x = ¾, so a_c = 8/9 (EXPLORE-1's example). Every 2-of-k … (k−1)-of-k threshold function qualifies (s₀ = s₁ = 0).

**The natural "iff" is false.** [Observed] An exhaustive check of all non-constant monotone F with k ≤ 4 occurrences (4, 18 and 166 functions) finds that in-range branch points occur **exactly** when s₁ = 0 and s₀ ≤ 1. [Proved] But it fails at k = 5: F = x₁ ∨ x₂ ∨ Maj(x₃, x₄, x₅) has s₀ = 2 and s₁ = 0, so φ(0⁺) = 2 and φ(1) = 1. In exact arithmetic,
h(3/20) = 1 − (289/400)(3757/4000) = 514 227/1 600 000, so φ(3/20) = 2.1426… > 2.
The maximum ≈ 2.1427 at x ≈ 0.1545 is interior, giving an in-range branch point at a_c ≈ 0.4667. More such cases appear with x₁ ∨ x₂ ∨ Thr_t(m) (`mliar-check.js` §5). So the correct characterization is "s₁ = 0 and sup over (0,1) of φ exceeds max(s₀, 1)", which is a restatement, not a criterion.

**What this is.** "Truth dies at a branch point" is the fold threshold of an amplifier under one-sided noise. von Neumann's symmetric noisy majority, x ↦ ε + (1 − 2ε)(3x² − 2x³), loses its non-trivial fixed points at ε = 1/6 [Proved here by the substitution y = x − ½; the attribution is Cited]. The one-sided version (AND with a coin of reliability a) loses them at a = 8/9. A reliability theorist would find nothing new here. The logic reading: a redundantly self-affirming sentence keeps a high consistent truth value only while the external evidence c_a stays above a sharp threshold.

## 5. What is new, what is not, and what a mathematician would say

- **Not new (mathematics):** Theorem A (real quadratic maps, c ∈ [−1, 0]); centres of hyperbolic components; Julia set of z²; Sₙ monodromy of trinomials; Galois groups of xⁿ ± x ± 1 (Selmer, Osada); amplifier thresholds (Moore–Shannon 1956, von Neumann 1956); Margulis–Russo.
- **Possibly new (dictionary, pending the prior-art session):**
  - (i) Proposition C's reading: revision-theory oscillations are superattracting in product semantics exactly when some point of the cycle has zero signed pivotal count, and the plain liar is neutral while the doubled liar is superattracting;
  - (ii) "the Boolean liar is the centre of the period-2 bulb";
  - (iii) the reliability-threshold reading of in-range branch points.
- **Would a dynamicist be surprised?** No. **A logician?** Mildly, by (i): the plain liar has no attractor in any continuous semantics with one occurrence, and adding one redundant occurrence turns the Boolean oscillation into a superattractor.
- **For a LinkedIn post:** use Theorem A + Proposition C as a picture ("write the liar twice and it falls into the Mandelbrot set's period-2 bulb, its classical oscillation becoming a superattracting cycle"). Say plainly that the mathematics is classical, that the semantics drops contraction by choice, and cite Grim–Mar–St Denis.

## 6. Lean file

`lean/GodelMonodromy/ProductLiar.lean`: `conj`, `two_step`, `f_fixed_iff`, `boolean_cycle`, `even_converge`, `below_threshold`, `above_threshold`, `classical_liar_low`, `classical_liar_high`, plus helpers.
- **Build:** `lake build GodelMonodromy.ProductLiar` green on v4.36.0. `#print axioms` gives [propext, Classical.choice, Quot.sound] for every theorem. No `sorry`, `native_decide`, `implemented_by` or `unsafe`.
- **Not imported** by `GodelMonodromy.lean`, since this session may touch only new files. Adding `import GodelMonodromy.ProductLiar` there is a one-line proposal for the Lean owner.
- **Statement fidelity:** statements and proofs were written by the same session (PLAN §4 Q3 not met). The statements avoid square roots and custom notation, and the hypotheses were checked to be satisfiable (e.g. p = 1, x₀ = 0 for `above_threshold`), so none is vacuous.
- **Not formalized:** Propositions B, C, D and Curio E (paper or certificate only).
