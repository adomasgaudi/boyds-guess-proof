# COVER — the covering reading of self-reference (RETHINK-1 P1)

> **Verdict: REAL BUT THIN, AND MOSTLY A RESTATEMENT.** Read geometrically, the reflection liar with a parameter *is* √z: a connected double cover of the parameter circle, ℤ/2 monodromy, deck transformation = rotation negation ρ (Thm 2.2). This is **not** revision theory: it is static, with no stage index. But it is also not new. Every affine sentence system gives an *unbranched, abelian* covering, a product of power maps z ↦ z^d (Thm 2.3), whose monodromy group is the torsion of coker(I−K) (Thm 2.4). That is Nielsen–Reidemeister fixed-point theory on tori. On the liar fibre {±i} it reduces to Kripke/FOUR, and its monodromy is the gap/glut swap. **The proposal's own liar (rotation negation) has no monodromy at all** (Cor 2.5). Monodromy and paradox are **orthogonal**: paradox lives in the free part of coker(I−K), monodromy in the torsion part (Thm 3.1). So monodromy never *replaces* inconsistency. Nothing here touches the P-track (§6).

Date 2026-12-08. Inputs: `PROPOSAL.md` §1–2, `rethink/RETHINK-1.md` §1.4 and P1, `math/CORE.md` §1.2–1.3, Thm 2.4 and §5 (as of today; CORE is being finalised in parallel, and numbering refers to that state). Labels: **[Thm]** proved here; **[Thm, cite]** standard, proof sketched or cited; **[Sketch ⚠]** argument with a marked gap; **[Conj]** conjecture. Notation as CORE: 𝕋 = ℝ/ℤ, true = 0, false = ½, ±i = ¼, ¾, ρ(x) = x + ½ (rotation), ¬x = ½ − x (reflection).

**Answer to G-1.1 (candidate).** CORE §1.3 said: "I see no other reading of 'sections of a branched cover' that still gives each sentence a value." There is one. **The base space is the space of parameters of a sentence system** (the values of its constant or "input" parts), **the total space is the space of its static valuations, and the projection forgets the self-referential sentences.** Sentences are then single-valued functions on the total space and multivalued functions of the parameter, exactly as √z is a single-valued function on its Riemann surface. §1 makes this precise. Whether this is the user's intended base space is still the user's call (RETHINK-1 §5 Q4).

---

## §0 Computational check (done, cheap, independent failure mode)
A 60-line Node script (session scratchpad, not kept in the repo) checked: (a) for 500 random integer matrices A (n ≤ 3) and m ∈ {2,3,4,6}, the number of ℤ/m certificates y (yA ≡ 0 mod m) equals m^{n−r}·∏ gcd(d_i, m), where d_i are the non-zero Smith invariants (Thm 3.1): **all pass**; (b) path-lifting of x = c − kx as c runs 0 → 1 permutes the fibre over c = 0 by a d-cycle, d = |1+k| (k = 1, 2, 3, −3 give cycles of length 2, 3, 4, 2), as Thm 2.3 predicts; (c) the truth-teller-parametrised liar (Ex 1.3) lifted from x = ¼ ends at ¾. It is worth re-running this under RETHINK P3's `checks/` folder.

## §1 Definitions

**1.1 Affine sentence systems with parameters.** Following CORE Thm 2.4, a *finite affine sentence system* with self-referential sentences x ∈ 𝕋ⁿ and parameters p ∈ 𝕋ᵐ is

  (★_p)  A x = B p + c,  A = I − K ∈ M_n(ℤ), B ∈ M_{n×m}(ℤ), c ∈ 𝕋ⁿ.

K counts how the clauses use the sentences (⊗ adds, ¬ and ⊸ negate), B counts how they use the parameters, and c collects T-free constants (in CORE's language c ∈ {0, ½}ⁿ).

**1.2 Where parameters come from.** There are two sources.
- **(Dial)** *External*: extend the language with a propositional constant for every θ ∈ 𝕋. This is a real extension. CORE's language only has the constants 0 and ½, so a loop of constants leaves the language.
- **(Internal)** *A free sentence*: let the parameter be the value of an **underdetermined** sentence, typically a truth-teller τ ≡ T⌜τ⌝, whose clause x_τ = x_τ allows every value in 𝕋. No extension of the language is needed. The parameter space is part of the space of valuations itself.

**1.3 The covering.** Let 𝒮 = {(p, x) : (★_p)} ⊂ 𝕋ᵐ × 𝕋ⁿ (the *space of static valuations*), let π : 𝒮 → 𝕋ᵐ be (p, x) ↦ p, and let Base = π(𝒮), the parameters for which the system has a static solution. The **monodromy** of the system is the action of π₁(Base) on the set of connected components of the fibres π⁻¹(p) (on points when the fibres are finite).

**Example 1.3 (the liar over a truth-teller) [Thm].** τ ≡ T⌜τ⌝ and ℓ ≡ T⌜τ⌝ ⊗ ¬T⌜ℓ⌝. The clauses are x_τ = x_τ and x_ℓ = x_τ + ½ − x_ℓ, so 2x_ℓ = p + ½ with p = x_τ. Then 𝒮 = {(p, x) : 2x = p + ½} is **one connected circle** (parametrised by x ↦ (2x − ½, x)), and π is the degree-2 map. In the complex picture, z = e^{2πix} and w = e^{2πi(p+½)} satisfy **z² = w**: this is the square-root covering restricted to |w| = 1. Over p = 0 the fibre is {¼, ¾} = {i, −i}. Moving the truth-teller's value once round the circle takes i to −i (checked numerically in §0(c)). *The liar's value is a single-valued function on the space of valuations and a two-valued function of the truth-teller's value.* This is the proposal's §1 image, realised inside CORE's language.

## §2 What is proved

**Lemma 2.1 (no branching) [Thm].** Every continuous endomorphism of 𝕋ⁿ is x ↦ Kx with K ∈ M_n(ℤ). So in any continuous family of affine systems, K, A and B are locally constant, and the fibre type over Base is constant. **π is never branched.** The solution set 𝒮 is a coset of the closed subgroup H = ker(A | −B) ⊂ 𝕋ᵐ⁺ⁿ, and π : 𝒮 → Base is a locally trivial fibre bundle with fibre a coset of ker A ≅ 𝕋^{n−r} × ⊕ᵢ ℤ/dᵢ (d₁,…,d_r the non-zero Smith invariants of A, r = rank A).
*Proof.* A continuous homomorphism ℝⁿ/ℤⁿ → ℝⁿ/ℤⁿ lifts to a linear map ℝⁿ → ℝⁿ preserving ℤⁿ, hence an integer matrix. Write A = U D W (Smith normal form, U, W ∈ GL_n(ℤ)). Then x' = Wx, c' = U⁻¹(Bp + c) turn (★_p) into d_i x'_i = c'_i (i ≤ r) and 0 = c'_i (i > r). Base is cut out by the linear conditions c'_i = 0 (i > r), so it is a closed coset of a subgroup. Over Base, each coordinate i ≤ r contributes the d_i-fold cover z ↦ z^{d_i}, and each coordinate i > r contributes a free 𝕋 factor. ∎

So the **branch point** of the proposal does not exist in the circle-valued semantics. It appears only after a holomorphic extension of the connectives off the circle (z̄ ↦ 1/z, so the reflection liar z = w z̄ becomes z² = w on ℂ*). The branch point is then w = 0, which is not a truth value. *A loop around the branch point is the same as a loop of the parameter around the value circle*: ℂ* retracts onto S¹, so the monodromy is the same, but the "point" plays no role in the logic.

**Theorem 2.2 (the reflection liar is √z; its deck transformation is ρ) [Thm].** The dial family ℓ_c : x = c − x (that is, ℓ_c ≡ c ⊗ ¬T⌜ℓ_c⌝ ⊗ ⊥ in CORE's connectives, or the Curry sentence T⌜ℓ⌝ ⊸ c) has A = (2), 𝒮 = {(c, x) : 2x = c}, a connected double cover of the c-circle. Its monodromy group is ℤ/2, and the non-trivial deck transformation is **x ↦ x + ½ = ρ**, the rotation negation. Over c = 0 (Curry with a true consequent, x = −x) the fibre is {true, false} and the monodromy is Boolean negation. Over c = ½ (the reflection liar of CORE Prop 5.2) the fibre is {i, −i} and the monodromy swaps i and −i. There is **no continuous choice of liar value as a function of c**: a continuous section would be a continuous square root on S¹, which does not exist.
*Proof.* Lemma 2.1 with d = 2. The deck group of z ↦ z² is {±1}, which is translation by ½ in additive notation. The lift of the loop c(t) = t starting at x = 0 is x(t) = t/2, which ends at ½. ∎

*Reading.* The two negations that CORE Obs 1.1 separates are tied together here: **rotation is the monodromy of the reflection liar.** In revision terms, ρ was the stage shift of the rotation liar (CORE Thm 5.1). In covering terms, ρ is the deck transformation of the reflection liar. It is the same group element acting on different sentences.

**Theorem 2.3 (classification: products of power maps) [Thm].** For a dial system (B = I, m = n) with det A ≠ 0, the map A : 𝕋ⁿ → 𝕋ⁿ is a connected covering of degree |det A|. Up to GL_n(ℤ) changes of coordinates on both sides, it is the product of power maps z_i ↦ z_i^{d_i}. Its deck group is ker A ≅ ℤⁿ/Aℤⁿ ≅ ⊕ ℤ/d_i, and its monodromy map π₁(𝕋ⁿ) = ℤⁿ → ℤⁿ/Aℤⁿ is the quotient map (surjective). In particular:
- the single self-referential clause x = kx + c has monodromy ℤ/|1−k| for k ≠ 1. The *d-fold liar* x = c − (d−1)x is "ᵈ√z", with monodromy a d-cycle (checked in §0(b));
- **every finite abelian group occurs** (take diagonal systems), and **no non-abelian group occurs**, because π₁(𝕋ⁿ) is abelian.
*Proof.* Lemma 2.1 with r = n. The total space 𝕋ⁿ is connected, and the covering corresponds to the subgroup Aℤⁿ ⊂ ℤⁿ = π₁, so it is regular with deck group ℤⁿ/Aℤⁿ. ∎

**Theorem 2.4 (monodromy in general) [Thm; proof sketched but routine].** For (★_p), the monodromy acts on π₀ of the fibres through the group T(A) := torsion(coker(A : ℤⁿ → ℤⁿ)) ≅ ⊕ᵢ ℤ/dᵢ. The action is the composite π₁(Base) → ℤᵐ →(B) ℤⁿ → coker_ℤ(A), which lands in T(A). Its image can be a proper subgroup: with B = (2) in place of (1), Ex 1.3 splits into two disjoint circles with trivial monodromy.
*Sketch.* In Smith coordinates a loop γ in p moves c' by the integer vector U⁻¹Bγ, and component i ≤ r of the fibre shifts by (U⁻¹Bγ)_i / d_i, that is, by its class mod d_i. Loops inside Base have (U⁻¹Bγ)_i = 0 for i > r, so the image is torsion. ∎

**Corollary 2.5 (the proposal's liar has no monodromy) [Thm].** Any self-referential clause built from T, rotation ρ, translations ("half-negation" h(x) = x + ¼ included) and constants has K = 1, so A = 0 and T(A) = 0. The rotation liar x = x + ½, the half-liar x = x + ¼ and every dial version x = x + c have fibres that are either empty (c ≠ 0, a paradox) or all of 𝕋 (c = 0, underdetermined). **Monodromy is trivial.** The only "monodromy" the rotation liar has is the revision shift of CORE Thm 5.1. This settles RETHINK §1.5's half-negation item for the covering reading: like rotation, half-negation gives paradox and no covering.

**Proposition 2.6 (the consistent unary fragment has no monodromy) [Thm].** In CORE's fragment S^𝕋_un (only ¬ and T, Thm 2.3) every clause has one unknown on the right (x_s = ±x_{s'} + c_s with c_s ∈ {0, ½}). The cycle equations therefore never involve a parameter, so each cycle's fibre is a fixed 2-point set ({0, ½} or {±¼}) or all of 𝕋, and every π is a trivial bundle. **Non-trivial monodromy needs a binary connective with two T-arguments** (Ex 1.3 uses ⊗). By CORE Thm 2.1, a diagonally closed fragment with ⊗ and ¬ has no global static valuation. So the covering picture is a property of **finite sentence systems taken one at a time**, not of a global semantics for a language. ⚠ *Edge case [Sketch]:* a ⊗-only fragment with no false constants (and non-codes valued true, against CORE's convention) has the global valuation "everything true", yet contains s ≡ T⌜s⌝⊗T⌜s⌝⊗T⌜s⌝⊗T⌜τ⌝ (2x_s = −x_τ) with ℤ/2 monodromy over τ. Whether that global solution space realises the monodromy is unchecked, and the fragment cannot express falsity, so it is of little interest.

## §3 Paradox and monodromy are orthogonal; the link to H1

**Theorem 3.1 (free part = paradox, torsion part = monodromy) [Thm].** Let A ∈ M_n(ℤ) with coker_ℤ(A) ≅ ℤ^{n−r} ⊕ T(A). Use CORE Thm 2.4's certificates: c is obstructed iff some y with yA = 0 has y·c ≠ 0.
1. **Over 𝕋**, the certificate group is ker(Aᵀ on ℤⁿ) = Hom(coker_ℤ A, ℤ) ≅ ℤ^{n−r}. *The torsion T(A) is invisible to paradox*, because Hom(T, ℤ) = 0. By Thm 2.4, T(A) is exactly the group through which monodromy acts.
2. **Over ℤ/m** (the coefficients of Abramsky et al.'s AvN / H1 setting), the certificate group is ker(Aᵀ mod m) = Hom(coker_ℤ A, ℤ/m) ≅ (ℤ/m)^{n−r} ⊕ Hom(T(A), ℤ/m), of order m^{n−r}·∏ gcd(dᵢ, m) (checked in §0(a)).
So **a ℤ/m contextuality obstruction of a sentence system splits canonically into the part that stays a paradox over 𝕋 (the free part) and the part that becomes monodromy over 𝕋 (the torsion part).** Example: the reflection liar A = (2) has T = ℤ/2. Over ℤ/2 it is a paradox (certificate y = 1, y·c = ½). Over 𝕋 that certificate dies, and the same ℤ/2 reappears as the √ monodromy of Thm 2.2. This makes CORE §2's remark that "the obstruction dies under ℤ/2 ↪ 𝕋" precise: it does not die, it **turns into monodromy**.
*Proof.* The isomorphism ker(Hom(ℤⁿ, G) →(Aᵀ) Hom(ℤⁿ, G)) = Hom(coker A, G) follows from left exactness of Hom(−, G), with G = ℤ or ℤ/m. Then use Hom(ℤ, ℤ/m) = ℤ/m and Hom(ℤ/d, ℤ/m) ≅ ℤ/gcd(d, m). ∎

**Corollary 3.2 (monodromy never replaces inconsistency) [Thm].** Whether a fibre is non-empty depends only on c modulo the free part; the monodromy depends only on T(A). For **single** sentences (n = 1): A = 0 gives paradox-or-underdetermination with no monodromy, and A ≠ 0 gives no paradox and ℤ/|A| monodromy. They are mutually exclusive. The proposal's hope that "the liar corresponds to non-trivial monodromy *rather than* an inconsistency" therefore holds **only in this weak sense**: for the reflection liar, the inconsistency is already removed statically (values ±i, Kripke/Kauffman), and the monodromy is a *by-product* of having two solutions. It does no work in removing the paradox. For the rotation liar, the inconsistency stays and there is no monodromy.

⚠ *The identification of CORE's certificates with H1's Čech classes is inherited from CORE §2 (itself marked ⚠, to be checked against H1).* Thm 3.1 is stated for CORE's certificates only.

## §4 Beyond affine connectives: degree, Lefschetz, real branching

Allow any continuous connective f : 𝕋ⁿ → 𝕋ⁿ (a clause system x = f(x)). Let K = f_* on H₁ = ℤⁿ.

**Theorem 4.1 (robust solvability is the Lefschetz number) [Thm, cite ⚠].** L(f) = det(I − K). For tori the Nielsen number is N(f) = |det(I − K)| (Brooks–Brown–Pak–Taylor, *Proc. AMS* 1975; ⚠ *check the exact citation*). So every map homotopic to f has at least |det(I − K)| fixed points, and if det(I − K) = 0 then f is homotopic to a fixed-point-free map. **A paradox that survives continuous deformation of the connectives is possible exactly when the free part of coker(I − K) is non-zero.** The Reidemeister classes of f form ℤⁿ/(I−K)ℤⁿ (standard, ⚠ cite Jiang 1983). That is the same group as the monodromy group of Thm 2.3. **So the covering dictionary is Nielsen–Reidemeister fixed-point theory on tori**, with the static valuations as fixed points and the monodromy as the transport of fixed-point classes along loops of maps (the parameter loop c(t) is a loop in the space of self-maps).

**Remark 4.2 (real branching) [Sketch ⚠].** For non-affine continuous families, fixed points can be born and die in pairs (folds), so π does have singular points. These are *real* folds and cusps, not complex branch points. Over a 1-dimensional base there is no loop around a fold. Genuine z ↦ z²-type branch points are non-generic for real 2-parameter families (Whitney: generic singularities are folds and cusps). **[Conj 4.3]** *No continuous circle-valued sentence family has a stable (generic) branch point of complex type; branching in the proposal's sense needs complex-analytic connectives, which leave the value circle.*

Compare [0,1] (Łukasiewicz): every continuous self-map has a fixed point (Brouwer, L = 1). That is the topological content of CORE §5.1's "fixed-point property" row. The circle's distinctive feature is that **degree-1 self-reference can be paradoxical**, and degree ≠ 1 self-reference has |1 − deg| static values, permuted by monodromy.

## §5 Does this give anything beyond revision theory and Kripke?

| Question | Answer | Status |
|---|---|---|
| Is the covering monodromy revision theory? | **No.** It is static, with no stage index. Revision of x = c − x is the involution x ↦ c − x, which *fixes* both fibre points, while the monodromy *swaps* them. The two meet only in the group element ρ (Thm 2.2, Reading). | Thm |
| Does it give the liar a value Kripke does not? | **No.** The fibre over the liar's own parameter is {±i}, which is CORE's FOUR dictionary (§4(c)) / Kauffman's i. Kripke's construction (CORE Thm 2.3) picks one sheet, ¼, uniformly. | Thm |
| What does the monodromy add on the liar fibre? | The swap i ↔ −i. Under CORE's FOUR dictionary this is the **gap/glut exchange (bilattice conflation)** on the two non-classical values, which relates Kripke's K3 fixed point to the LP (glut) one. A known symmetry, not a new one. | Thm (as a map); the FOUR labelling is CORE's |
| What is genuinely extra? | (a) a *parameter space* that Kripke and revision theory lack: the space of static valuations as a geometric object (Ex 1.3), plus the no-continuous-section fact (Thm 2.2); (b) the dictionary sentence of Thm 3.1 (ℤ/m contextuality = 𝕋-paradox ⊕ 𝕋-monodromy). | Thm; novelty **unchecked** |
| What does it restate? | Isogenies / Kummer coverings of tori (Thm 2.3); **Nielsen–Reidemeister fixed-point theory on tori** (Thm 4.1); the **universal coefficient / Hom(−, G) duality** (Thm 3.1), presumably known in the contextuality-cohomology literature (Abramsky–Barbosa–Mansfield; Okay et al. on ℤ/d) ⚠ *check*. | — |
| Does it rescue the proposal's liar? | **No.** Rotation negation gives no covering (Cor 2.5). The image "liar = monodromy around a branch point" is correct only for *reflection* negation, with no branch point on the value circle (Lemma 2.1). | Thm |

**Novelty prior.** Low. The mathematics is elementary (Smith normal form, isogenies, Hom-exactness, cited Nielsen theory). What may be new is only the **framing**: static valuations of a self-referential system as the total space of an abelian covering of its parameter space, with paradox and monodromy as the free and torsion parts of one cokernel. This is the dictionary the proposal asked for, and it is worth one section of a write-up, not a paper.

## §6 P-track
Nothing here concerns the Gödel sentence. G is T-free and has no self-referential T-clause, so it has no parameter and no fibre to permute (CORE Remark 6.0). Thm 6.1 is untouched. RETHINK P4's point fits: GL fixed points are unique (de Jongh–Sambin), so the "fibre" of provability self-reference is a single point and there is nothing for monodromy to act on.

## §7 Open / next
- G-1.1: user to confirm that "base = parameters (dial or truth-teller values), total space = static valuations" is the intended picture (RETHINK-1 §5 Q4).
- Check Thm 3.1 against the H1 literature, and Thm 4.1's citations (⚠ above).
- [Conj 4.3] (no stable complex-type branching).
- Lean target (RETHINK P7 #2): Thm 2.2 and the n = 1 case of Thm 2.3 / 3.1 are small and clean. Mathlib has `Circle`, `AddCircle`, covering maps (`IsCoveringMap`) and Smith normal form.
