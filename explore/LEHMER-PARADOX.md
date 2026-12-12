# LEHMER-PARADOX: what is really true in EXPLORE-1 direction 3

> 2026-12-08 · checks `explore/EXPLORE-1.md` §3 against `math/CORE.md` §1.2, Thm 2.4, Thm 2.5, Prop 5.3, and against `explore/PRIOR-ART-1.md` §3 (sibling session).
> Scripts (Node, `node explore/<file>.js`): `spectral.js` (EXPLORE-1, rerun), `lehmer.js`, `lehmer-sparse.js`, `lehmer-sparse2.js`, `lehmer-sentences.js`. Lean: `lean/GodelMonodromy/LehmerParadox.lean` (builds with `lake env lean`, no `sorry`, axioms ⊆ {propext, Classical.choice, Quot.sound}).
> Labels: **[Proved]** proof on paper here · **[Lean]** machine-checked · **[Observed]** computed · **[Cited]** from the literature (⚠ = from memory, not re-read) · **[Spec]** speculation.

## Verdict

**Strongest fully established statement (Theorem A, the "hidden liar").** Take a finite system of n sentences s₁,…,sₙ, each built from T⌜sⱼ⌝ and the constants 𝟏, ⊥ with the group connectives ⊗, ⊸, ¬, ρ of CORE §1.2. Its revision map on the circle is x ↦ Kx + c with K ∈ M_n(ℤ) and c ∈ {0, ½}ⁿ. The following are equivalent:

1. the system has no static valuation (it is a paradox);
2. it has no revision cycle of odd length;
3. there is an integer vector y with yK = y and y·c = ½ (mod 1). Then the sentence λ_y = ⊗ᵢ sᵢ^{yᵢ} (negative exponents via ⊸) satisfies v_{m+1}(λ_y) = v_m(λ_y) + ½ along **every** revision sequence. So λ_y behaves exactly like the rotation liar, and S_mon proves λ_y ⊣⊢ ρT⌜λ_y⌝.

Every such system also has periodic valuations: the orbit of the all-true hypothesis stays in the finite set {0, ½}ⁿ. So a paradox of this kind always has cycles, but only cycles of even length. The same holds word for word over ℚ/ℤ, and over ℤ/2 (the Boolean ¬/↔ fragment) with y taken mod 2.
*Status:* (3)⇒(2)⇒(1) is **[Lean]** for any abelian group (`no_odd_period`, `no_static`). (1)⇒(3) is CORE Thm 2.4 (finite case, **[Proved]** there). The S_mon derivation is **[Proved]** below (§4). In words: **every paradox in this fragment is the liar in disguise, and it can never oscillate with odd period.**

**Lehmer side (Theorem B).** **[Proved]** Every integer matrix is the revision matrix of some sentence system, so the infimum of positive revision entropies over finite systems is log of Lehmer's constant. **[Proved]** The smallest 10-sentence system whose revision has characteristic polynomial Lehmer's polynomial L(z) uses exactly **13** occurrences of T. It consists of four interlocking reference cycles of lengths 1, 3, 5, 6. Reading off its cycle structure gives the identity
  **L(z) = (z+1)(z³−1)(z⁶−1) − z⁵** **[Lean: `lehmer_identity`]**.
That the system's characteristic polynomial is L is **[Observed]** (exact BigInt) and **[Proved]** by hand (§3). It is not checked in Lean.

**How interesting, honestly.**
- *Theorem A:* **3/10 for a logician.** It is a clean, checkable, slightly surprising statement about paradoxes: "no odd-length paradox cycles; every affine paradox contains a liar". It fails for general Boolean systems (with ∧ one can build a paradox whose only cycle has length 3, §4). But it is a two-line consequence of CORE Thm 2.4 (itself an All-versus-Nothing/Pontryagin restatement). ⚠ Prior-art risk: revision-period work (e.g. Rivello on periodicity in revision sequences) was **not** checked.
- *Lehmer side:* **2/10 for a number theorist.** Everything except the translation is known (Sinai, Yuzvinskii, Lind, Kronecker). "Lehmer = chaos is quantised" is already how Lehmer's problem is advertised in 2026 (PRIOR-ART-1 §3). The identity L = (z+1)(z³−1)(z⁶−1) − z⁵ and the "13 occurrences" minimum are correct and amusing. The identity is probably known to people who build Salem numbers from cyclotomic data (⚠ not checked).
- For LinkedIn, the honest hook is: "the least chaotic paradox we know needs 10 sentences and 13 self-references, and whether it can get arbitrarily tame is Lehmer's 1933 problem". Present it as Lind's theorem read through a logic lens, not as a discovery.

---

## 1. The dictionary's two ends, exactly

### 1.1 Which systems give which K (sentence end)

**Setup.** CORE §1.2/Obs 1.2: every T-formula built with ⊗, ⊸, ¬, ρ, 𝟏, ⊥ denotes v = Σ kⱼxⱼ + c with kⱼ ∈ ℤ, c ∈ {0, ½}. A *finite closed system* is n sentences sᵢ ≡ Fᵢ(T⌜s₁⌝,…,T⌜sₙ⌝). These exist by the simultaneous term diagonal lemma (CORE §1.1: p.r. function symbols give term fixed points). Write Fᵢ's value as (Kx + c)ᵢ.

**Proposition 1.1 (realisability) [Proved].** For every K ∈ M_n(ℤ) and every c ∈ {0, ½}ⁿ there is a closed system with revision map x ↦ Kx + c. Conversely every closed system has this form, with c ∈ {0, ½}ⁿ (never any other constant).
*Proof.* A coefficient k > 0 on xⱼ is k copies of T⌜sⱼ⌝ joined by ⊗. A coefficient −k is (T⌜sⱼ⌝ ⊗ ⋯ ⊗ T⌜sⱼ⌝) ⊸ 𝟏, since A ⊸ B has value w − v. The constant ½ is ⊗ ⊥. A zero row is T⌜s⌝ ⊸ T⌜s⌝ (value 0). The converse is Obs 1.2. ∎
So **every integer matrix arises**, hence every monic P ∈ ℤ[z] arises as P(z) = det(zI − K) (companion matrix). EXPLORE-1 said "with ⊗ and ¬". That is also right: ¬A ⊗ ⊥ has value −v.

**Which semantics.** The finite system is closed under revision (each sentence mentions only sentences of the system), so the monodromic/revision semantics (CORE §1.3, Thm 1.3) restricted to it is exactly x ↦ Kx + c on 𝕋ⁿ. "Static valuation of the system" means a solution of its n clauses only. The whole static language with ⊗ and ⊥ is trivial (CORE Thm 2.1), so static counts are about the subsystem, never a model of S_stat. EXPLORE-1 left this implicit.

**Size measures.** The number of sentences is n = dim 𝕋ⁿ = deg P. The number of T-occurrences is Σ|K_ij| (the ℓ¹ norm). The constants (⊥) and connectives are free.

### 1.2 Which theorems of toral dynamics are used (dynamics end), with hypotheses

Let f(x) = Kx + c on 𝕋ⁿ = ℝⁿ/ℤⁿ, P(z) = det(zI − K) with roots λ₁,…,λₙ.

| # | EXPLORE-1 claim | Exact true statement | Status |
|---|---|---|---|
| D1 | static count = \|P(1)\| | If P(1) ≠ 0, f has exactly \|det(I−K)\| = \|P(1)\| fixed points, **for every c**. (I−K is a surjective endomorphism of 𝕋ⁿ with kernel of order \|det\|, by Smith normal form.) If P(1) = 0, the fixed set is empty or a coset of a closed subgroup of positive dimension (uncountable). | [Proved]; [Observed] brute force with c ≠ 0, `lehmer.js` (C) |
| D2 | "period-p revision cycles" = \|det(I−Kᵖ)\| | **Correction:** this counts valuations with fᵖ(x) = x, i.e. of period *dividing* p, not cycles. It holds when no λᵢ is a p-th root of unity, by D1 applied to fᵖ(x) = Kᵖx + (I+K+⋯+K^{p−1})c. Genuine p-cycles: (1/p)Σ_{d\|p} μ(p/d)N_d. | [Proved]; brute-force checks pass (rerun of `spectral.js`) |
| D3 | entropy = log M(P) | h_top(f) = Σᵢ log max(1, \|λᵢ\|) = log M(P), **for every K ∈ M_n(ℤ), singular included, and for every c**. Sinai 1959 (automorphisms), Yuzvinskii 1967 / Bowen 1971 (endomorphisms); the translation does not change entropy (Bowen 1971; Walters, *Intro. to Ergodic Theory*, §8.4 ⚠). Topological entropy here is Bowen's growth rate of (m, ε)-separated orbit segments, which is the precise sense of "distinguishable revision histories". | [Cited]: Lind–Schmidt 2018 §4 (read by PRIOR-ART-1); Bowen/Walters ⚠ |
| D3′ | (implicit) periodic counts grow like the entropy | lim (1/p) log N_p = h holds if no λᵢ is a root of unity, **including the quasi-hyperbolic case** (roots on the unit circle, e.g. Salem/Lehmer) by Gelfond/Baker lower bounds for \|1 − λᵖ\| (Lind 1982 ⚠). For Lehmer convergence is slow and erratic: (1/p) log N_p = 0, 0.110, 0.224, 0.055, 0.156, 0.185 at p = 10,…,60 vs h = 0.1624. | [Cited ⚠] + [Observed] `lehmer.js` (B) |
| D4 | zero entropy ⟺ P cyclotomic (Kronecker) | h = 0 ⟺ all \|λᵢ\| ≤ 1 ⟺ P = z^a·∏Φ_m (Kronecker 1857: a monic integer polynomial with all roots in the closed disc has only 0 and roots of unity as roots). | [Cited] (Mathlib has Kronecker, TARGETS-1) |
| D4′ | "tame paradoxes are exactly the root-of-unity ones" | **Too strong as worded.** Zero entropy ≠ every orbit eventually periodic. K = [[1,1],[0,1]] has zero entropy, but the orbit of (x, y) with y irrational is not eventually periodic (a skew rotation). For c = 0, every orbit is eventually periodic ⟺ the minimal polynomial of K divides z^a(z^p − 1) for some a, p. "Tame" should mean "zero entropy". | [Proved] |
| D5 | Lehmer ⟺ universal entropy gap | By Prop 1.1 and D3, {h(f) : f an affine revision map} = {log M(P) : P monic in ℤ[z]}. So Lehmer's conjecture ⟺ ∃ε > 0, every affine sentence system has zero entropy or entropy ≥ ε. Exact, but it is the classical toral statement (Lind; "chaos is quantised", Chervonyi–Gukov–Luong 2026) with "toral endomorphism" renamed "sentence system". | [Proved] (translation) · restatement |

**Table in EXPLORE-1 §3 (min M > 1 by number of sentences).** Rerun of `spectral.js`: reproduced exactly (φ; plastic 1.324718 for n = 3–7; 1.280638 for n = 8–9; Lehmer 1.176281 for n = 10). That search covers coefficients in {−1, 0, 1} only. For **all** integer P the same values are the true minima for n ≤ 10 [Cited ⚠]: Smyth 1971 (non-reciprocal ⇒ M ≥ 1.3247) and the complete tables of small Salem/reciprocal measures (Boyd 1980; Mossinghoff 1998; Mossinghoff–Rhin–Wu 2008, which show no measure in (1, 1.17628) for degree up to at least 40). The n = 10 polynomial printed by the script is L(−z), which has the same measure.

**Naming slip.** EXPLORE-1's "Fibonacci liar" (x ≡ Tx ⊗ Ty, y ≡ Tx) has no negation and a unique static valuation (|P(1)| = 1, all true). It is a truth-teller pair, not a liar.

## 2. The smallest Lehmer system, written out

**Minimal number of sentences [Proved].** Realising L as the characteristic polynomial needs n = deg L = 10. Realising the *entropy* log λ_L (λ_L = 1.1762808…) with n ≤ 9 is impossible if no Mahler measure lies in [1, λ_L] in degree ≤ 9 [Cited ⚠, the tables above]. A *paradox* (P(1) = 0) with entropy log λ_L needs n ≥ 11, by the same citation, since P = (z−1)Q with deg Q ≤ n − 1.

**Minimal number of T-occurrences among 10-sentence systems with P = L: exactly 13 [Proved].**
*Lower bound.* P(z) = Σ a_k z^{10−k} with a_k = Σ over sets of vertex-disjoint cycles in the "reads" digraph of K (loops included) covering k vertices, of (−1)^{#cycles}·(product of weights). This is the standard cycle-cover expansion of det(zI − K). L is irreducible, so K is irreducible: its loop-free digraph is strongly connected, which needs ≥ 10 edges. tr K = −1 needs a loop. With at most 12 T-occurrences, either (i) 11 entries: a Hamiltonian cycle plus a loop, so only a₁, a₁₀ can be non-zero; or (ii) 12 entries: two loops plus a Hamiltonian cycle (sizes 1, 2, 10), or one loop plus a strongly connected digraph with 11 edges. Such a digraph is a cycle plus one ear, so it has exactly two simple cycles and they meet. Then the non-zero a_k have k in a set of at most 5 sizes. L needs 8 non-zero coefficients (k = 1, 3, 4, 5, 6, 7, 9, 10). Contradiction.
*Upper bound.* An annealing search over GL₁₀(ℤ)-conjugates of the companion matrix (which preserves P) found ℓ¹ = 13 in many runs, never lower [Observed, `lehmer-sparse.js`]. After the best sign change (one negative entry is forced, since the loop must have weight −1 for a₁ = +1) and reordering (`lehmer-sentences.js`), the system is:

| sentence | revision x′ | reads |
|---|---|---|
| s₁ ≡ T⌜s₁⌝ ⊸ T⌜s₂⌝ | x₂ − x₁ | "s₂, relative to me" |
| s₂ ≡ T⌜s₃⌝ | x₃ | relay |
| s₃ ≡ T⌜s₄⌝ | x₄ | relay |
| s₄ ≡ T⌜s₅⌝ ⊗ T⌜s₈⌝ | x₅ + x₈ | fusion |
| s₅ ≡ T⌜s₁⌝ ⊗ T⌜s₆⌝ | x₁ + x₆ | fusion |
| s₆ ≡ T⌜s₇⌝ | x₇ | relay |
| s₇ ≡ T⌜s₅⌝ | x₅ | relay |
| s₈ ≡ T⌜s₉⌝ | x₉ | relay |
| s₉ ≡ T⌜s₁₀⌝ | x₁₀ | relay |
| s₁₀ ≡ T⌜s₂⌝ | x₂ | relay |

(Boolean reading on ℤ/2, where 0 = true and ⊗, ⊸ are XNOR: s₁ says "s₂ and I agree", s₄ says "s₅ and s₈ agree", s₅ says "s₁ and s₆ agree", the rest say "sᵢ₊₁ is true".)

**Why P = L, by hand [Proved].** The reads-digraph has exactly four simple cycles: the loop at s₁ (weight −1), C₅ = s₁→s₂→s₃→s₄→s₅→s₁, C₆ = s₂→s₃→s₄→s₈→s₉→s₁₀→s₂, and C₃ = s₅→s₆→s₇→s₅ (weights +1). The loop, C₃ and C₆ are pairwise disjoint, and C₅ meets each of them. So the cycle-cover expansion is
  det(zI − K) = (z + 1)(z³ − 1)(z⁶ − 1) − z⁵ = z¹⁰ + z⁹ − z⁷ − z⁶ − z⁵ − z⁴ − z³ + z + 1 = L(z).
The identity is **[Lean]** (`lehmer_identity`, by `ring`). The characteristic polynomial is **[Observed]** with exact BigInt Faddeev–LeVerrier. In Lean it was attempted and **not** obtained: naive Laplace expansion of the 10×10 determinant hit recursion limits.

**Its behaviour [Observed, `lehmer.js` (B)].** With c = 0: exactly one static valuation (|L(1)| = 1: everything true). Numbers of valuations with fᵖ = id for p = 1…20: 1, 1, 1, 9, 1, 1, 1, 9, 1, 1, 1, 81, 1, 169, 841, 9, 1, 1, 1369, 9. These are the Pierce–Lehmer numbers |Δ_p(L)|, all perfect squares here (L is reciprocal). So the system has **no genuine revision cycle of length 2, 3, 5, 6, 7, 9, 10, 11, 13, 17 or 18**. Its first cycles have length 4 (two of them). Lehmer's 1933 paper (*Ann. Math.* 34, ⚠) studied exactly these Δ_p in search of primes, and asked how slowly they can grow. In this language: how slowly can the number of periodic valuations of a sentence system grow? That is the historical origin of the problem, and a correct, amusing reformulation.

**The conceptual realisation: E₁₀ [Observed + Cited].** Take the tree T(2,3,7) (a centre with arms of 1, 2 and 6 further sentences; this is the E₁₀ diagram). Sentence i says "the sum of my neighbours, minus me", using earlier neighbours (as subformulas, already revised) and mentioning later ones (via T). The revision matrix is a Coxeter element s₁₀⋯s₁ of the E₁₀ reflection group, and its characteristic polynomial is L [Observed, exact]. This is McMullen's theorem that Lehmer's number is the spectral radius of the E₁₀ Coxeter element (McMullen 2002 ⚠; Hironaka, *Notices AMS* 2009 ⚠). The same construction on T(2,3,n−3) gives zero entropy for n ≤ 9 (finite and affine E₆–E₉) and measures 1.17628, 1.23039, 1.26123, 1.28064 for n = 10…13 [Observed]. So **the tree of sentences is tame up to 9 sentences and turns chaotic exactly at 10, at Lehmer's entropy.** Cost: 37 T-occurrences in the bipartite form. The simultaneous version ("neighbours minus me", all quoted) is *not* Lehmer: M = 41.46.

**Paradoxical version [Observed].** Systems with P = (z − 1)L (11 sentences) can be made paradoxical. The disjoint union of the system above with the rotation liar s₀ ≡ T⌜s₀⌝ ⊗ ⊥ uses 14 T-occurrences, and annealing over the companion class of (z−1)L also bottoms out at 14 (`lehmer-sparse2.js`). Searches with other cyclotomic or z^a cofactors (degree ≤ 3) never went below 13.

## 3. What is new compared with relabelled toral dynamics

1. **Theorem A (hidden liar, no odd cycles).** This is the one statement about paradoxes that a logician could find new. Statement in the Verdict.
   *Proof of (3)⇒(2) [Lean].* Put φ(x) = Σ yᵢxᵢ. Then φ(f(x)) = (yK)·x + y·c = φ(x) + ½, so φ(fᵖ(x)) = φ(x) + p/2 ≠ φ(x) for odd p.
   *(1)⇒(3).* CORE Thm 2.4 (finite case) gives y ∈ ℤⁿ with y(I − K) = 0 and y·c ≠ 0. Since c ∈ {0, ½}ⁿ, y·c = ½.
   *Syntactic form [Proved].* λ_y is literally ⊗ᵢ Fᵢ^{yᵢ} (each sᵢ *is* the sentence Fᵢ(…)). Group laws rewrite it to ⊗ⱼ T⌜sⱼ⌝^{(yK)ⱼ} ⊗ (constant ½) = ⊗ⱼ T⌜sⱼ⌝^{yⱼ} ⊗ ⊥. The commutation axioms of S_mon (CORE Thm 1.3) rewrite T⌜λ_y⌝ to ⊗ⱼ T⌜sⱼ⌝^{yⱼ}. So S_mon ⊢ λ_y ⊣⊢ ρT⌜λ_y⌝: every affine paradox *derives* a liar, valid from stage 1 (CORE Thm 1.3). By CORE Thm 2.5, the T-biconditional for λ_y is then never designated.
   *Existence of even cycles [Proved].* The orbit of 0 under f stays in the finite group (½ℤ/ℤ)ⁿ, so a periodic valuation exists, and by (2) its period is even.
   *Sharpness [Proved].* Not true outside the affine fragment. With classical ∧ (Boolean revision), any map {0,1}ⁿ → {0,1}ⁿ is realisable, for example one that permutes three states cyclically and sends the fourth into the cycle: a paradox whose only cycle has length 3. So "paradoxes oscillate with even period" is a theorem about the group-valued (XOR/↔/¬) fragment, not about paradox in general.
   *Corollary [Proved].* A paradox has P(1) = 0, so its revision always has a neutral (eigenvalue-1) direction, the liar direction φ. It is never hyperbolic, whatever its entropy.
2. **Lehmer reformulations that are correct and at least amusing.**
   - "Lehmer's conjecture ⟺ chaos in affine self-reference is quantised" (D5). Correct, but the "chaos is quantised" wording is already in the 2026 literature.
   - "How slowly can the number of periodic valuations of a sentence system grow?" is Lehmer's own 1933 question (Δ_p), and it is literally a question about counting revision cycles.
   - "The least chaotic paradox known: 10 sentences, 13 self-references, cycles of lengths 1, 3, 5, 6" with L = (z+1)(z³−1)(z⁶−1) − z⁵. The 13 is a theorem.
   - "Sentences on a tree are tame up to E₉ and chaotic from E₁₀ on" (McMullen, relabelled).
3. **Nothing else.** Every other item of the dictionary (D1–D5) is textbook algebraic dynamics with the word "sentence" substituted. PRIOR-ART-1 reaches the same conclusion independently.

## 4. Lean

File `lean/GodelMonodromy/LehmerParadox.lean` (new; not added to the `GodelMonodromy.lean` root, since this task touches only new files). Check with `cd lean; lake env lean GodelMonodromy/LehmerParadox.lean`.
- `rev K c x` = Kx + c on `Fin n → G`, for any `AddCommGroup G`; `comb y x` = Σ yᵢ • xᵢ.
- `comb_rev`, `comb_rev_iterate`: if Σᵢ yᵢK_ij = yⱼ, then comb y (fᵖ x) = comb y x + p • comb y c.
- `no_odd_period`: if moreover comb y c ≠ 0 and 2 • comb y c = 0, then fᵖ x ≠ x for every odd p. `no_static`: the case p = 1.
- `lehmer_identity`: L = (X+1)(X³−1)(X⁶−1) − X⁵ in ℤ[X].
- `lehmerSystem`: the matrix of §2 (definition only; its charpoly is **not** proved in Lean).
- `#print axioms`: all four theorems use only propext, Classical.choice, Quot.sound. No `sorry`.
Not attempted: the count #Fix(fᵖ) = |det(I − Kᵖ)| (TARGETS-1 #6). Possible, but it is textbook, and a few days of work.

## 5. Open / follow-ups
- [Spec] Prior art for Theorem A in revision theory (periods of finite Boolean revision systems; Rivello 2015 and later on periodicity ⚠; Gupta–Belnap ch. 5). Is "XOR-fragment paradoxes have only even periods" stated anywhere?
- [Spec] Characterise the possible cycle-length sets of affine paradoxes. Likely answer: exactly the sets of even multiples coming from orders of K on the torsion points.
- [Spec] A Lean proof of `lehmerSystem.charpoly = lehmer` via a cycle-cover lemma or a block decomposition (the relay chains are companion blocks), instead of a raw 10×10 Laplace expansion.
