# DUBININ-SOURCES: what Dubinin's 2014 book and 2018 open-problems chapter say about hedgehogs with unequal spikes

> 2026-12-08, about 18:40 Vilnius time. The literature gap named in `explore/PRIOR-ART-2.md` ("Blind spots").
> **Conjecture A** (`explore/DIMITROV-CONSTANT.md` §2): n spikes of length ≤ a and n spikes of length ≤ b have transfinite diameter d(K) ≤ ((aⁿ + bⁿ)/4)^{1/n}.
> **How this was read.** Only legitimate open routes: Google Books *search inside* (snippets only; every page says "Šio puslapio peržiūra negalima", i.e. no page preview), the public Springer chapter pages as shown in an ordinary browser (abstract + full reference list), zbMATH Open / MaRDI metadata, and Dubinin's free 2023 paper on Math-Net.Ru (read in full via `pdftotext`). No login was bypassed and nothing was downloaded beyond reading pages.
> **Labels:** **[Read]** text seen verbatim (snippet or full text) · **[Snippet-gap]** inferred from what search-inside did and did not return · **[Opinion]**.

## Verdict

**Not found as a theorem, not found as an open problem, not contradicted. Strictly: still not fully determinable from what is openly readable, but the remaining risk is now small and confined to named pages.**

- In **both** sources every statement about stars / radial segments that search-inside exposes is of one of two kinds [Read]:
  1. **upper bounds by dissymmetrization**, which compare sets that are *symmetric under the dihedral group of a regular n-pencil* (so the same radial set on every ray of the pencil, i.e. equal lengths) with their rearrangements (book §4.4, Cor 4.7, Thm 4.16; Gonchar–Baernstein problem); or
  2. **lower bounds** on capacity via radial transformations, projections onto a symmetric star, geometric means of radial measures, or arcs (book §5.2 Thm 5.6 and Unsolved Problem 13; 2018 chapter Problems 5.1, 5.2).
- **No upper bound that uses more than the longest spike** appeared in any snippet, and searches for "unequal", "longest" returned **zero hits** in the book [Snippet-gap]. The 2018 chapter's capacity-of-sets section (§5, pp. 87–89) has exactly three problems, and none is an upper bound for unequal spikes [Read].
- Dubinin's own 2023 paper (full text read), written five years after the problems chapter and **citing Dimitrov**, discusses star problems only with the same compact set K on every ray, and calls even that case (Gonchar–Baernstein for general K) open [Read]. That is good evidence that Dubinin did not regard an unequal-length star bound as settled in 2018–2023.
- **Residual risk:** snippet search can miss a statement written only in formulas (e.g. "a_k", "|a_k|ⁿ") or one phrased in words not tried. A person with library access should read the pages listed at the end (about 25 pages in all). **[Opinion]:** probability that Conjecture A (or a stronger multi-length upper bound) is stated in either source as a theorem: ≤ 10%; as an open problem: ≤ 10%.

**Side note for the proof effort [Read + already in our files].** The book's tool is exactly the one `explore/TWO-LENGTH-PROOF.md` already uses: the alternating 2n-star (long spikes on the rays L_k, short on the bisectors) is symmetric in the book's sense, so Cor 4.7 gives cap(Dis K) ≤ cap K for every dissymmetrization; that is F260, and its limitation is F261. Nothing in the book's snippets goes beyond this.

---

## 1. The 2014 book: *Condenser Capacities and Symmetrization in Geometric Function Theory* (Birkhäuser), Google Books id `drJTBAAAQBAJ`

Chapter list [Read, [RePEc](https://ideas.repec.org/b/spr/sprbok/978-3-0348-0843-9.html)]: 1 Conformal Capacity (1–24); 2 Asymptotics as plates degenerate (25–60); 3 Special Transformations (61–87); **4 Symmetrization (89–121)**; 5 Metric Properties of Sets and Condensers (123–154); 6 Extremal Decomposition Problems (155–199); 7 Univalent Functions (201–275); 8 Multivalent Functions (277–304); Appendix, ending with **A.6 Unsolved problems (pp. 327–331)** (contents page, snippet p. viii). zbMATH [Zbl 1305.30002](https://zbmath.org/6313560) has a general review only (D. Aharonov), nothing on stars.

Snippets below are verbatim from Google Books search-inside (`https://books.google.com/books?id=drJTBAAAQBAJ&q=<term>`); OCR has lost most inequality signs, which I note.

**§4.4 Dissymmetrization (pp. 113–121).**
- p. 113: "In many problems in geometric function theory the extremal object has the symmetry group of a regular polygon …"; "Let z₀ be a fixed finite point and let L_k, k = 1, …, n, where n ≥ 2, be fixed rays in C, going out of z₀ at equal angles. Let Φ be the group of symmetries of C formed by the composites of the reflections in the rays L_k … and in the bisectors of the angles formed by these rays."
- p. 114: "dissymmetrization is a rearrangement of sectors after which an arbitrary …"
- p. 118, **Corollary 4.7**: "For an infinite bounded closed symmetric set E cap E [sign lost] cap Dis E with the same equality cases as in Theorem 4.16 …". The direction is cap Dis E ≤ cap E: the 2023 paper says capacity "does not increase with dissymmetrization [3, Sec. 4.4]", and Pritsker 2021 quotes Cor 4.7 the same way (`PRIOR-ART-2.md`).
- p. 118, **Theorem 4.16**: "Let z* be the point z₀ … or ∞, and let B ⊂ C̄, z* ∈ B, be an open Φ-symmetric set. Then r(B, z*) [≤] r(Dis B, z*). (4.20)"
- p. 118: "… Gonchar's problem of the harmonic measure of radial line segments … Figure 4.8: The generalized Gonchar problem."
- p. 119: "… from Corollary 4.7 and the monotonicity of the logarithmic capacity we obtain cap f*(T) ≥ cap Dis f*(T) ≥ cap f(r) …"
- pp. 120–121, Exercises 4.4: (1) Dis of open/closed symmetric sets; (2) "Is it true that a dissymmetrization takes a symmetric domain to a domain?"; (3) Haliste: construct the dissymmetrization of Lemma 4.3 without Lemma 4.2; (4) Solynin: regular n-gon vs m-gon; p. 121: "Does the inequality r(U(0,R) \ E, 0) ≥ r(U(0,R) \ E*, 0) hold for each R > 0?" None is about unequal spikes.
- **What §4.4 covers [Read + Opinion].** The hedgehog bound d(K) ≤ (max|a_k|ⁿ/4)^{1/n} used by Dimitrov follows from Cor 4.7 applied to the regular star of equal spikes of the maximal length plus monotonicity. The source sets must be Φ-symmetric, which forces equal radial structure on the n rays of the pencil (and on the n bisectors). That is why the method only "sees" the longest spike.

**§5.2 Projections of sets (pp. 130–133)** — lower bounds.
- p. 132: "projection of a compact set E onto the symmetric 'star' formed by the n rays arg zⁿ = 0, n ≥ 1."
- p. 133, **Theorem 5.6**: "The following inequality holds: cap E ≥ [ … ∏_{k=1}^n m(2π(k−1)/n, P_n E) … ]" (a lower bound by a product of radial measures; exact normalisation lost in OCR).
- p. 133: "By Theorem 4.13 the logarithmic capacity of the projection satisfies cap PE ≥ cap SM_Λ E …"; "Marcus symmetrization SM_Λ with Λ = {1/n, …, 1/n}. In the case when PE consists of n line segments with end-point at the origin these two estimates coincide and give a solution to the Fekete problem [S2]."
- pp. 111–112 (§4.3): averaging and Marcus radial transformations, also lower bounds ("cap E ≥ cap A_K L_R E").

**A.6 Unsolved problems (pp. 327–331).**
- p. 329 (end of Problem 12, the Gonchar–Baernstein type problem): "… open even for E = [ρ, 1]. It is also not known if the weaker inequality ω_a(0) ≥ ω_{a*}(0) holds for arbitrary E ≠ [ρ, 1] and n > 3." (The snippet is fragmentary; ρ is an OCR guess for "p".)
- p. 329, **Problem 13**: "Let PE be the projection of a compact set E onto the rays arg zⁿ = 0 (see the definition before Theorem 5.6). Is it true that cap E ≥ cap PE? The answer is affirmative for n = 2 (§3.1) and in the case when E is mirror symmetric relative to the rays arg zⁿ = π." A lower bound, not our question.
- p. 329, **Problem 14**: "In the conditions of Exercise 5.3(1) …" (arcs on a circle; same as 2018 Problem 5.2 below).
- p. 329, **Problem 15**: points t·a_k on two components of a ring complement (not hedgehog capacity).
- p. 331: ends with Aseev's (spatial) problem.
- Search-inside for "unequal" and "longest": **no results in this book**. "lengths": 2 hits, neither relevant (pp. 19, 301).

## 2. The 2018 chapter: "Some unsolved problems about condenser capacities on the plane", in *Complex Analysis and Dynamical Systems: New Trends and Open Problems* (Trends in Math., Birkhäuser), pp. 81–92, [doi 10.1007/978-3-319-70154-7_5](https://doi.org/10.1007/978-3-319-70154-7_5), Google Books id `VB5KDwAAQBAJ`

- **Abstract** [Read, [Springer page](https://link.springer.com/chapter/10.1007/978-3-319-70154-7_5)]: "In the paper we pose fourteen open problems of Potential Theory involved the conformal capacity of condensers with three and more plates, the logarithmic capacity, the relative capacity and extremal decompositions of the unit disk or the Riemann sphere."
- **Reference list** [Read, same page]: 36 items. The only one on transfinite diameter of radial sets is Akhmedzyanova–Dubinin 1999, "Radial transformations of sets, and inequalities for the transfinite diameter" (lower bounds; see `PRIOR-ART-2.md`). Dimitrov is not cited (the chapter predates him). zbMATH [Zbl 1405.31003](https://zbmath.org/7004616) has no review ("contents unavailable due to conflicting licenses").
- **Structure** [Read, snippets]: §1 Introduction (p. 81), §3 condenser asymptotics (Problem 3.1, p. 85), §4 Extremal Decompositions (Problems 4.1, 4.2, pp. 86–87), **§5 Set Capacities (pp. 87–89)**, then a relative-capacity part (p. 90, mentions dissymmetrization of Dirichlet-type functionals [6]).
- **§5, the only part about logarithmic capacity of sets:**
  - p. 88: the linear radial transformation "L_R E = {re^{iθ} : 0 ≤ r ≤ m(θ, E), 0 ≤ θ ≤ 2π}, where m(θ, E) is the linear measure of the intersection of E with the ray arg z = θ. In some special cases the contractibility property yields the inequality cap E ≥ cap L_R E. For example, inequality (5.1) is true if one of the following conditions [holds] … E = ∪_{k=1}^n {re^{iθ_k} : r ∈ F}, where θ₁, θ₂, …, θ_n are real numbers and F is a compact subset of the nonnegative half-axis."
  - **Problem 5.1** ("1 in [9]", i.e. Problem 1 of the 2009 Russian book): "Is it true that (5.1) holds for any compact set E?" — a **lower** bound cap E ≥ cap L_R E.
  - p. 88 (theorem before 5.2): "… l_k be the linear measure of the intersection of E with the arc {z = e^{iθ} : |θ − 2πk/n| ≤ π/n} … Then cap E ≥ ∏_{k=1}^n (sin(n l_k/4))^{2/n²} [exponent as OCR'd]. The equality holds only in the case of even n and E consisting of n/2 equal arcs …" [7, Theorem 2.9].
  - **Problem 5.2** ("7.2 in [7], 14 in [14]"): "Under the above conditions find a sharp lower bound for the logarithmic capacity in the case of odd n." Arcs on the circle, lower bound.
  - **Problem 5.3**: "Find a discrete analogue of the inequality [34, Theorem 9.53]: cap F(E) ≥ (cap E)²."
- p. 86 (§4): "… line segments [0, a_k] do not exceed 2π/√α. Subsequently, the considerable progress in the solution of Problem 4.1 has been achieved by Ukrainian mathematicians …" This is the extremal-decomposition (free poles) problem, not hedgehog capacity.
- Search-inside of the volume for "transfinite diameter" returns only the reference entry (p. 91) [Snippet-gap].

## 3. Supporting source read in full: Dubinin, "On the dissymmetrization theorem", Sib. Èlektron. Mat. Izv. 20 (2023) 477–485 ([Math-Net.Ru semr1592](https://www.mathnet.ru/eng/semr1592), free, English)

- §1: "It has been shown in [1] (see also [2], [3, Sec. 4.4]) that for any different rays L′_j, j = 1, …, n, starting from the origin there exists a decomposition … (dissymmetrization) … for any symmetric function v …". Again Φ-symmetric sources only.
- "It is known that the Dirichlet integral does not increase under the dissymmetrization [3, Sec. 4.4]."
- §4 "Another look at the Gonchar–Baernstein conjecture": with a_j arbitrary distinct points on T and a*_j = exp(i2πj/n), and K "an arbitrary fixed compact set on the half-interval (0, 1]" (**the same K on every ray**), Gonchar's inequality ω(0) ≥ ω*(0) is solved for K = [t, 1] [1]; Baernstein (1987) asked for every compact K; "Such a natural generalization caused serious difficulties for experts. Solynin [12] achieved the greatest result by proving (11) in the case of K = [t₁, t₂]." Then a new Conjecture (12) on condensers C(s) = (T(s) ∪ ⋃ t a_j K, T), and Theorem 2: Conjecture (12) implies (11).
- Dimitrov's arXiv paper is reference [6], listed among applications of dissymmetrization ("see, for example, [3]–[8]"). Nothing about unequal spikes.

## 4. What a person with library access should read

To close the residual risk, read these pages in full (about 25 pages):
1. **Book, §4.4 Dissymmetrization, pp. 113–121**: Lemma 4.2–4.3, Remark 4.1, Theorems 4.13–4.16, Corollary 4.7, Exercises 4.4. Question: is there any statement for sets that are not Φ-symmetric, or for two different radial sets on the rays and on the bisectors (the alternating star), or an upper bound involving Σ|a_k|ⁿ or similar?
2. **Book, §5.2 Projections of sets, pp. 130–133** (Theorem 5.6 and the "Fekete problem [S2]" remark): confirm all star bounds there are lower bounds.
3. **Book, A.6 Unsolved problems, pp. 327–331**: all 15+ problems; check none asks for the maximal capacity of a hedgehog with prescribed unequal lengths.
4. **2018 chapter, pp. 81–92** (whole chapter, 12 pages), especially §5 pp. 87–89 and the list of all fourteen problems.
5. Optional: the 2009 Russian edition (Дальнаука, Vladivostok), its problem list ("Problem 1 in [9]").

## 5. What was tried and failed

- Springer chapter and book pages fetched by a non-browser client redirect (HTTP 303) to `idp.springer.com`; in an ordinary browser they show abstract and references, but the full text is paywalled. Not bypassed.
- Upatras library table of contents: connection refused. MAA review: 403 / 521.
- Dubinin's 1994 survey (Russ. Math. Surveys 49:1, the source of "7.2 in [7]"): the free English PDF on Math-Net.Ru is scanned images without a text layer; not OCR'd here.
- Google Books API (`googleapis.com/books/v1`): daily quota exhausted; the older feeds endpoint and search-inside worked.
