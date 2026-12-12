# PRIOR-ART-3: has anyone already improved Dimitrov's (log 2)/4?

> 2026-12-08 19:10 Vilnius time · forward-citation and survey search for `explore/SN-ATTEMPT.md` / `explore/PROVABLE-GAIN.md`. Builds on `explore/PRIOR-ART-2.md` and `explore/REFEREE-SN.md` §6 (not repeated here). Only this file and one `FINDINGS.md` row were written.

## Verdict

**Found: two public 2026 preprints that overlap our claim. Neither is refereed. No refereed improvement of (log 2)/4 was found.**

1. **Reciprocal α, unit-circle conjugates allowed: found.** "shou", *A uniform lower bound for the degree-scaled L2 height*, Zenodo, v2 of 12 Nov 2026 ([record](https://zenodo.org/records/24143384)). Corollary 7.2 claims house(α) ≥ exp(c₂/d) with c₂ = √(log 2 / 5) = 0.37233 for every reciprocal non-cyclotomic algebraic integer of degree d. Circle conjugates are explicitly allowed.
   - It states that it is AI-assisted, unrefereed and not formalised.
   - Our Theorem R claims 0.37807 for the same class. That is only 1.5% more.
   - Its method is different: an L2 height, Hankel minors, and the capacity of a cut in the trace plane y = x + 1/x. It does not use Dubinin's hedgehog.
   - Combined with Smyth, it already gives **0.2812 for all α**, which is exactly our Corollary G. The preprint does not state that combination itself: its §7 compares only reciprocal classes.
2. **Non-reciprocal α: found.** 贺祺隽 (He Qijun), *A strengthened Schur–Cassels product inequality and its application to the Alexander conjecture and the Schinzel–Zassenhaus problem* (in Chinese), Zenodo, 14 Nov 2026 ([record](https://zenodo.org/records/24225091)). Corollary 4.3 claims house(α) ≥ 2^{1/(2n)}, so c = (log 2)/2 = 0.34657, for every **non-reciprocal** algebraic integer. That would beat Dubickas's 0.3096 and Smyth's 0.2812 in that class.
   - Unrefereed. The record has no AI statement. No affiliation is given.
   - The proof I read is short (resultant Res(P, P*) ≥ 1 plus its Theorem 1.1). Given Theorem 1.1, I see no gap in it.
3. **Consequence, if both preprints hold:** for all α, min(0.3723, 0.3466) = **0.3466**. That beats our 0.2812 without our work. With our Theorem R in place of shou, it is still 0.3466. Our only remaining edge would be the reciprocal constant, 0.3781 against 0.3723.
4. **Everything else checked: not found.** That covers every paper citing Dimitrov in Semantic Scholar, OpenAlex and zbMATH, plus MathOverflow since 2019 and the arXiv. None improves (log 2)/4 or gives a better bound for reciprocal α with circle conjugates.

**Consequence for the project (opinion).** "First improvement of Dimitrov's constant" cannot be claimed for SN-ATTEMPT. Two weeks earlier, a public AI-assisted preprint claimed a reciprocal bound almost as strong, by a different method. Together with a second preprint, it implies a better all-α constant than ours. Any write-up must cite both, and check both before relying on them.

## How carefully each finding was checked

| Item | What I did | Label |
|---|---|---|
| shou, Cor 7.2 statement | Read the full PDF text (pdftotext): abstract, §1, Lemma 6.1, Prop 6.2, Cor 7.2 with its proof, §7 comparison, §8–9. | read verbatim |
| shou, Cor 7.2 derivation from Thm 1.1 | Checked: reciprocal ⇒ unit, and m₂ ≤ d·max\|log\|σα\|\| = d·log house. This step is sound. Also checked log cosh x ≤ x²/2, which gives the factor 20 in (6.3). | proved here (that step only) |
| shou, Theorem 1.1 itself | Not refereed. §2–§5 (power congruence mod 8, Hankel divisibility, capacity of the cut, descent) were not checked. | not checked |
| He, Cor 4.3 proof | Read the Chinese text in UTF-8 extraction. Res(P, P*) = ∏ᵢ,ⱼ(1 − αᵢαⱼ) is a non-zero integer for non-reciprocal P. Theorem 1.1 bounds it by ∏\|1 − \|αᵢ\|^{2n}\|. If house^{2n} < 2, every factor is < 1, a contradiction. I find this correct, given Thm 1.1. | proved here (given Thm 1.1) |
| He, Theorem 1.1: ∏ᵢ,ⱼ\|1 − zᵢz̄ⱼ\| ≤ ∏ᵢ\|1 − \|zᵢ\|^{2n}\| | Proof (§2–3, determinant lemma plus Cauchy and Vandermonde) not read for correctness. Random test: 400,000 tuples, n ≤ 6, \|z\| ≤ 1.6. The maximum of log(LHS/RHS) was 1.6·10⁻¹² (equality case n = 1). No counterexample. Script: scratchpad only (not kept). | computed only |
| Is He's 0.3466 already known or contradicted? | Not searched beyond this file. Boyd's conjectured optimum for SZ is (3/2)·log θ₀ = 0.4218, attained by non-reciprocal α (recalled, not re-sourced), so 0.3466 is not contradicted. | opinion |

## Sources checked

**Forward citations of Dimitrov (arXiv 1912.12545 / Annals)**

- [Semantic Scholar citations API](https://api.semanticscholar.org/graph/v1/paper/arXiv:1912.12545/citations) gives **33 citing papers**. I read titles and abstracts. None improves the constant. Relevant ones:
  - Pritsker [2101.06710](https://arxiv.org/abs/2101.06710): 0.4407 with no circle roots. Already in PRIOR-ART-2.
  - van Ittersum–Ringeling–Zudilin [2105.14837](https://arxiv.org/abs/2105.14837): already in PRIOR-ART-2.
  - Habegger–Schmidt [2111.01870](https://arxiv.org/abs/2111.01870): dynamical analogue.
  - Amoroso, *Lower bounds for the house in some radical extensions*, Ramanujan J. 2023 ([doi](https://doi.org/10.1007/s11139-023-00771-9)): no abstract available. Its title points to a relative house bound in radical extensions, not the absolute constant. Could not read.
  - [2408.00250](https://arxiv.org/abs/2408.00250), polytopes of conjugate products: different problem.
  - [2306.17628](https://arxiv.org/abs/2306.17628), skew-reciprocal spectral radii: different problem.
  - [2610.30277](https://arxiv.org/abs/2610.30277), human–AI Lehmer constructions: constructs small Mahler measures, does not bound the house.
  - [2609.01747](https://arxiv.org/abs/2609.01747), Call–Silverman height: dynamical.
  - [2402.15369](https://arxiv.org/abs/2402.15369) and [2610.19828](https://arxiv.org/abs/2610.19828), pseudo-Anosov stretch factors: different problem.
  - The rest are unrelated: Northcott numbers, D-finiteness, Turán, Ruzsa, Hodge locus, Boolean functions, ideal counting, Eisenstein zeros, lacunary polynomials, Dehn fillings, and a 2022 Sbornik paper on Blaschke products.

  **Verdict: not found.**
- [OpenAlex](https://api.openalex.org/works?search=Schinzel%20Zassenhaus%20conjecture%20Dimitrov), full-text search "Schinzel Zassenhaus conjecture Dimitrov" (42 hits) plus title search "Schinzel-Zassenhaus" (11 hits). This is where both Zenodo preprints above turned up; Semantic Scholar does not list them.
  - New beyond the Semantic Scholar list: Mello [2611.32713](https://arxiv.org/abs/2611.32713) (dynamical Dobrowolski) and Habegger–Schmidt [2608.00774](https://arxiv.org/abs/2608.00774) (finite trees, dynamical; its abstract says it uses Dubinin and bounds the transfinite diameter of general trees, but not for the SZ constant).
  - El-Serafy–McKee 2025 ([doi](https://doi.org/10.4153/s0008439524000900)): length-5 polynomials. Not relevant.

  **Verdict: found (the two Zenodo preprints).**
- [zbMATH Open API](https://api.zbmath.org/v1/document/_search?search_string=ti%3A%22Schinzel-Zassenhaus%22): Dimitrov's entry is 900392205 (arXiv only; no Annals entry was found by title). Neither the citing-document search (`ci:`) nor the reference search (`rf:`) returned results. Abstract search "Schinzel-Zassenhaus", 2021–2026, returned 6 documents, all known: Cangini, Pritsker, vIRZ, Habegger–Schmidt, McKee–Smyth's book, and Bertrand/Rodriguez-Villegas covolumes. Title search "house" (MSC 11R06, 2020–26) returned 4, none relevant. **Verdict: not found. zbMATH's citation graph could not be queried.**
- arXiv API, abstracts containing "Schinzel" and "Zassenhaus", newest first: 9 hits, all known or from before 2019 (Cangini 2610.28782, Habegger–Schmidt ×2, Pritsker, plus 2017–2019 claimed Lehmer proofs and 2018 papers). **Verdict: not found.**
- **Google Scholar "cited by":** the automated request returned nothing usable (blocked). **Could not check.**
- **MathSciNet:** not accessible. **Could not check.**

**Surveys and books since 2019**

- McKee & Smyth, *Around the Unit Circle* (2021), ch. 4 "The Schinzel–Zassenhaus Conjecture" ([doi](https://doi.org/10.1007/978-3-030-80031-4_4)): paywalled. Written before the Annals version. **Could not check.**
- Zudilin, chapter "Schinzel–Zassenhaus conjecture" in *Monographs in Number Theory* (World Scientific, 2023, [doi](https://doi.org/10.1142/9789811279324_0009)): closed access. **Could not check.** It is the most likely place for an expert survey of post-Dimitrov constants.
- Smyth's survey [math/0701397](https://arxiv.org/abs/math/0701397) predates Dimitrov. Not relevant.

**MathOverflow**

- Stack Exchange API: searched titles and bodies for "Schinzel-Zassenhaus", "Zassenhaus", "Lehmer", "Mahler measure", "house algebraic integer" and "Dubinin hedgehog", posts since Dec 2019. Nothing on the SZ constant. The nearest posts are q/492855 (Dobrowolski's bound, 2025) and q/380230 (Lehmer for a given degree, 2021). **Verdict: not found.** I did not read old threads (64099 is covered in REFEREE-SN §1.2).

**Web search**

- Two searches (extended plus standard) for improvements of Dimitrov's constant returned only Dimitrov, Pritsker and Cangini. **Not found.**

## What I could not check

- Google Scholar, MathSciNet, and zbMATH's citation graph.
- McKee–Smyth ch. 4, Zudilin's 2023 chapter, and Amoroso 2023 (all paywalled).
- Dubinin's 2014 book and 2018 chapter (still unread; see PRIOR-ART-2).
- The core proofs of both Zenodo preprints: shou §2–§5, and He §2–3 (Theorem 1.1). Only the final steps were checked.
- Whether He's (log 2)/2 for non-reciprocal α was already known earlier, or has been disputed.
- Any discussion of the two preprints (none found; Zenodo shows no comments).

## Recommendation

1. Treat SN-ATTEMPT's 0.2812 (all α) as **not new**: it follows from shou's public claim plus Smyth. Treat its 0.3781 (reciprocal) as a marginal improvement on a public unrefereed claim of 0.3723.
2. The most valuable next check is He's Theorem 1.1. It is pure linear algebra, short, and if true gives non-reciprocal 0.3466 (and with any reciprocal ≥ 0.3466, all α 0.3466). A referee session could check it, or try to formalise it in Lean.
3. Referee shou's §2–§6 independently. If it fails, our Theorem R becomes the reciprocal record again (still unrefereed by humans).
