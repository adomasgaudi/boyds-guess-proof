# BOYD-LITERATURE: Boyd's house conjecture, what is stated, what is known, what is computed

> 2026-12-10, from 03:35 Vilnius time. Session "Boyd - Verify" (overnight goal: try to prove Boyd's guess). Job 1 of two; the computations are in `explore/BOYD-VERIFY.md`.
> **Labels:** [Cited] read at the named source · [Cited, secondary] known only through another source's description · [Not reached] · [Proved here] · [Opinion].
> **How read:** web search; arXiv PDFs downloaded to the session scratchpad and converted to text with pypdf (nothing put in the repo). The AMS site (Boyd 1985, Rhin–Wu 2007, Wu 2010) answered every request, curl and browser alike, with a Cloudflare "Verifying your connection" check (HTTP 403); I did not try to get around it, so **none of the three AMS papers was read first-hand**. Their content below comes from papers that quote them, mainly Stankov 2018, which reprints Rhin–Wu's Table 2 in full.

Notation. α a non-zero algebraic integer of degree n, not a root of unity; house(α) = max |conjugate|; θ₀ = 1.324718 (real root of x³ − x − 1, the smallest Pisot number); m(n) = min house over such α of degree n; mr(n) the same over reciprocal α. Boyd's constant: (3/2)·log θ₀ = 0.421799…, i.e. house^n ≥ θ₀^{3/2} = 1.524703.

## 1. Boyd's conjectures (Boyd 1985, Math. Comp. 45, 243–249)

The original is [Not reached] (AMS bot check). What later authors say it contains:

| Part | Statement | Source for the wording |
|---|---|---|
| (i) | Extremal α (those attaining m(n)) are always **non-reciprocal**. | Verger-Gaugry, arXiv [1709.03771](https://arxiv.org/abs/1709.03771) "Conjecture 6 (Boyd)" (i) [Cited]; Pritsker 2021 §1 and Smyth's survey §7.2 say the same in prose [Cited]. |
| (ii) | If n = 3k, the extremal α has minimal polynomial x^{3k} + x^{2k} − 1 "or x^{3k} − x^{2k} − 1" (Verger-Gaugry's wording). Then house^n = θ₀^{3/2} exactly, so n·log m(n) = (3/2)·log θ₀ for 3 ∣ n. **Caution [Computed]:** x³ − x² − 1 has a real root 1.4656, so the second form as quoted cannot be extremal; the x ↦ −x image of x^{3k} + x^{2k} − 1 for odd k is x^{3k} − x^{2k} + 1, which is presumably what is meant. The family found by our search is ±Q(±x^k), Q = x³ + x² − 1. | Verger-Gaugry, Conjecture 6 (ii) [Cited]; Pritsker §1: "if n is divisible by 3, then Boyd conjectured that (1.1) holds with c = (3/2)·log θ₀" [Cited]. |
| (iii) | The extremal α of degree n has ∼ (2/3)·n conjugates outside the unit circle as n → ∞. | Verger-Gaugry (iii) [Cited]; Stankov arXiv [1401.1688](https://arxiv.org/abs/1401.1688) calls it "Boyd's Conjecture (C)" [Cited]; Smyth survey §7.2 attributes it to "Lind and Boyd" [Cited]. |
| consequence | The best constant in Schinzel–Zassenhaus, house ≥ 1 + c/n, is c = (3/2)·log θ₀ ≈ 0.4218; the natural sharp form is **house(α)^n ≥ θ₀^{3/2}**. | Smyth survey §7.2 ("This would imply that the best constant c is (3/2) log θ₀") [Cited]; Stankov 2018 Conj. 3.1 (SZB) with T = θ₀^{3/2} [Cited]. |
| Lind–Boyd | The smallest Perron number of degree n has minimal polynomial xⁿ − x − 1 (n ≢ 3, 5 mod 6), (x^{n+2} − x⁴ − 1)/(x² − x + 1) (n ≡ 3), (x^{n+2} − x² − 1)/(x² − x + 1) (n ≡ 5 mod 6). | Stankov 1401.1688 §1 [Cited]. A sibling conjecture, about Perron numbers, not the house. |

**Lettering.** Pritsker refers to "Conjectures (A)–(D) in his paper". Only "(C)" (the 2n/3 count) is pinned by a quote (Stankov 1401.1688). A search-engine summary of the original placed (A) = non-reciprocal and (B) = the 3k form, but I could not see that text, and **I found no source that states (D)**. So the letters A, B, D are [Cited, secondary/unverified]; the three statements (i)–(iii) are [Cited]. Wording to use: "Boyd (1985) conjectured that extremal α are non-reciprocal, that x^{3k} ± x^{2k} − 1 are extremal when 3 ∣ n, and that extremal α have ∼ 2n/3 conjugates outside the unit circle."

Note on the "guess" as the overnight goal states it, n·log house ≥ (3/2)·log θ₀ for **all** non-cyclotomic α: this is the lower-bound half. Nobody I found claims it is Boyd's literal wording; it is what his conjectures plus his data suggest, and what Stankov's (SZB) and Smyth's §7.2 make explicit.

## 2. What is known about the constant (lower bounds), n·log house ≥ c

| c | Class | Who | Status |
|---|---|---|---|
| (log 2)/4 = 0.1733 | all α | Dimitrov 2019 (house ≥ 2^{1/(4n)}) | [Cited] Pritsker §1 eq. (1.2); proved, refereed |
| 0.2811 = log θ₀ | non-reciprocal α | Smyth 1971 (M ≥ θ₀) + house^n ≥ M | [Cited] Smyth survey §7.2 |
| 0.3096 | non-reciprocal α | Dubickas 1997 (Lith. Math. J. 37), and [5] | [Cited, secondary] Smyth §7.2, Pritsker §1 (c ≈ 0.30965); paper itself not reached (see `PRIOR-ART-HE.md` row 4) |
| (log 2)/2 = 0.3466 | non-reciprocal α | He Qijun, Zenodo 24225091 (Nov 2026) | **unrefereed preprint**; see `explore/PRIOR-ART-HE.md`, `explore/BOYD-HE-PUSH.md` |
| (log 2)/2 = 0.3466 | reciprocal α, no conjugate on |z| = 1 | Dimitrov 2019 Thm 6 | [Cited] Pritsker §1 |
| ½·log(1+√2) = 0.4407 | reciprocal α, no conjugate on |z| = 1 | Pritsker 2021, Thm 1: house ≥ (1+√2)^{1/(2n)} | [Cited] arXiv [2101.06710](https://arxiv.org/abs/2101.06710). **Exceeds 0.4218: Boyd's bound is proved in this subclass.** |
| 0.372 | reciprocal α | "shou", Zenodo 24143384 (Nov 2026) | unrefereed; `explore/PREPRINTS-CHECK.md` |
| 3·log(n/2)/n → 0 | all α, n ≥ 13 | Rhin–Wu 2007: house ≥ exp(3·log(n/2)/n²) | [Cited, secondary] Smyth §7.1 eq. (27); Stankov 2018 Thm 1.3 attributes the reciprocal form (n ≥ 6) to Matveev |
| log(n+½)/n → 0 | all α | Matveev 1991: house ≥ exp(log(n+½)/n²) | [Cited, secondary] Stankov 2018 Thm 1.3 |
| (64/π² − ε)(log log n/log n)³ → 0 | all α, n ≥ n(ε) | Dubickas 1993 (Acta Arith. 63) | [Cited, secondary] Smyth §7.1 eq. (28) |
| upper bound (3/2)·log θ₀ | all α | Smyth 1971: x^{3k} + x^{2k} − 1 shows c cannot exceed 0.4218 | [Cited] Smyth §7.2 |

**Does any known result imply Boyd's bound for large n?** No. [Cited, as of the sources above] The best unconditional constant for all α is Dimitrov's 0.1733 (0.2812 or 0.3096 if α is non-reciprocal; 0.3466 with He's unrefereed preprint). All explicit degree-dependent bounds (Matveev, Rhin–Wu, Dubickas, Voutier) tend to 0 when multiplied by n. The only classes where (3/2)·log θ₀ is proved for all n are reciprocal α with no conjugate on the unit circle (Pritsker 2021, 0.4407), and classes where trivial arguments suffice (e.g. |constant term| ≥ 2 gives house^n ≥ 2). Boyd's bound is also known whenever M(α)^{n/ν} ≥ θ₀^{3/2} (ν = number of conjugates outside the circle; house^n ≥ M^{n/ν}); with Smyth's M ≥ θ₀ this covers non-reciprocal α with ν ≤ 2n/3 [Proved here, one line; it is the route of `explore/BOYD-REDUCTION.md`, which I have not read].

## 3. Exact minima computed: the verified range

| Source | What is proved (complete search) | Range | Read? |
|---|---|---|---|
| Boyd 1985 | m(n) for all α | n ≤ 12 | [Cited, secondary] Smyth §8.2 |
| Boyd 1985 | mr(n), reciprocal α | even n ≤ 16 | [Cited, secondary] Smyth §8.2, Stankov 2018 |
| **Rhin & Wu 2007**, Math. Comp. 76, 1025–1038 | **m(n) for all α; all extremal α non-reciprocal; Boyd's bound holds** | **n ≤ 28** | [Cited, secondary] table reprinted as Stankov 2018 Table 2; Smyth §8.2: "computed the smallest house of algebraic numbers of degree up to 28. All are nonreciprocal" |
| Rhin & Wu 2007 | exhibit, for each n ≤ 30, α with 1 < house < 2^{1/n} | n ≤ 30 | [Cited, secondary] search snippet of the abstract |
| Wu 2010, "The smallest Perron numbers", Math. Comp. 79, 2387–2394 | smallest Perron numbers n ≤ 24; for n = 17, 23 these give m(n); candidate for n = 29 ("we expect" α = 1.023383…) | n ≤ 24 (Perron); n = 29 conjectural | [Cited, secondary] search summaries; Stankov 2018 §2 |
| Stankov 2018, arXiv [1806.06424](https://arxiv.org/abs/1806.06424) | mr(n) for reciprocal α | even n ≤ 34 ("only known to be complete through degree 20; if d > 22 only polynomials of height one are completely investigated" — for his *lists*; Table 1 is stated as the minima) | [Cited] |
| Wu & Zhang 2017, J. Number Theory, "On the smallest houses of reciprocal algebraic integers" ([ScienceDirect S0022314X1730077X](https://www.sciencedirect.com/science/article/pii/S0022314X1730077X)) | mr(n), reciprocal α | even n ≤ 42 | [Cited, secondary] Stankov 1811.01295 §1, search summary |
| Stankov 2019, arXiv [1811.01295](https://arxiv.org/abs/1811.01295) | min house over reciprocal α whose minimal polynomial divides a ≤ 8-term (anti)reciprocal polynomial of degree D ≤ min(1.5d, 210) | d ≤ 180, restricted class | [Cited] (heuristic class, not a complete search) |
| 2020–2026 | **no extension of m(n) beyond n = 28 found** | — | arXiv/web searches 2026-12-10 (3 queries) |

**Rhin–Wu's table** (as reprinted by Stankov 2018, Table 2; [Cited, secondary]): m(n) and the extremal polynomial, coefficients from the leading one.

| n | m(n) | m(n)^n | extremal minimal polynomial |
|---|---|---|---|
| 1 | 2 | 2 | x − 2 |
| 2 | 1.41421356 | 2 | x² − 2 |
| 3 | 1.15096392 | 1.524703 (= θ₀^{3/2}) | x³ + x² − 1 |
| 4 | 1.18375181 | 1.963553 | x⁴ + x³ + 1 |
| 5 | 1.12164517 | 1.775323 | x⁵ − x³ − x² + x + 1 |
| 6 | 1.07282986 | 1.524703 | P₃(x²) |
| 7 | 1.09284559 | 1.861708 | x⁷ + x⁶ + x³ − x − 1 (the PDF text drops a 0; re-derived in `BOYD-VERIFY.md`) |
| 8 | 1.07562047 | 1.791730 | x⁸ + x⁷ + x⁴ − x² + 1 |
| 9 | 1.04798219 | 1.524703 | P₃(x³) |
| 10 | 1.05907751 | 1.775323 | P₅(x²) |
| 11 | 1.05712485 | 1.842422 | x¹¹ + x¹⁰ + x⁷ + x⁶ − x⁴ + x² − 1 |
| 12 | 1.03577500 | 1.524703 | P₃(x⁴) |
| 13 | 1.05372001 | 1.974367 | x¹³ − x¹¹ + x⁹ − x⁷ − x⁶ + x⁵ + x⁴ − x³ − x² + x + 1 |
| 14 | 1.04539255 | 1.861708 | P₇(x²) |
| 15 | 1.02851905 | 1.524703 | P₃(x⁵) |
| 16 | 1.03712124 | 1.791730 | P₈(x²) |
| 17 | 1.03930211 | 1.925798 | coefficients 1 1 0 −1 −1 0 1 1 0 −1 −1 0 1 1 0 −1 −1 −1 |
| 18 | 1.02371001 | 1.524702 | P₃(x⁶) |
| 19 | 1.03641032 | 1.972890 | coefficients 1 1 0 0 1 1 0 0 1 1 0 −1 0 1 0 −1 0 1 0 −1 |
| 20 | 1.02911491 | 1.775323 | P₅(x⁴) |
| 21 | 1.02028875 | 1.524703 | P₃(x⁷) |
| 22 | 1.02816577 | 1.842422 | P₁₁(x²) |
| 23 | 1.02932014 | 1.943841 | coefficients 1 1 0 −1 −1 0 (×3) 1 1 0 −1 −1 −1 (Lind–Boyd form) |
| 24 | 1.01773032 | 1.524703 | P₃(x⁸) |
| 25 | 1.02322489 | 1.775323 | P₅(x⁵) |
| 26 | 1.02650865 | 1.974367 | P₁₃(x²) |
| 27 | 1.01574486 | 1.524703 | P₃(x⁹) |
| 28 | 1.02244440 | 1.861708 | P₇(x⁴) |

(The n = 17, 19, 23 rows wrap over two lines in the PDF text; they are re-derived and checked in `BOYD-VERIFY.md` §2.) Observations [Cited, Stankov 2018 §2]: every extremal polynomial has height 1 (for n ≥ 3); for composite n it is P_p(x^{n/p}) except n = 4, 8; for n ≡ 5 (mod 6) prime ≥ 17 it is the Lind–Boyd polynomial (x^{n+2} − x² − 1)/(x² − x + 1) (Stankov's Conjecture 2.5). Rhin–Wu conjectured the extremal polynomial always divides a polynomial with at most four monomials [Cited, Smyth §8.2].

**So the literature's verified range is n ≤ 28 for all α (Rhin–Wu 2007), even n ≤ 42 for reciprocal α (Wu–Zhang 2017).**

**Our extension** (`BOYD-VERIFY.md`, [Computed]): Boyd's bound verified for all n ≤ 40; m(n) determined for all n ≤ 37, matching every expectation in the literature (Wu 2010 for n = 29; Stankov's Conj. 2.3 for n = 32, 34, 35; Boyd (ii) for n = 30, 33, 36, 39) except one surprise: **m(31) = 2^{1/31} and m(37) = 2^{1/37}, attained only by x^n ∓ 2**, which answers Stankov 2018's question (§2: "is there any prime d ≠ 2 such that m_d(d) = 2?") with d = 31, 37. In it, m(n)^n ≥ θ₀^{3/2} with equality exactly at 3 ∣ n, i.e. Boyd's bound holds for n ≤ 28.

## 4. Sources, one line each

- Boyd, D. W., *The maximal modulus of an algebraic integer*, Math. Comp. 45 (1985) 243–249. [Not reached; AMS 403.]
- Rhin, G., Wu, Q., *On the smallest value of the maximal modulus of an algebraic integer*, Math. Comp. 76 (2007) 1025–1038. [Not reached; Table 2 via Stankov 2018.]
- Wu, Q., *The smallest Perron numbers*, Math. Comp. 79 (2010) 2387–2394. [Not reached.]
- Wu, Q., Zhang, ?, *On the smallest houses of reciprocal algebraic integers*, J. Number Theory (2017). [Not reached; via Stankov 2019; co-author's first name not seen.]
- Stankov, D., *The house of a reciprocal algebraic integer*, arXiv 1806.06424 (2018). [Read: intro, §2, Tables 1–2.]
- Stankov, D., *The reciprocal algebraic integers having small houses*, arXiv 1811.01295 (2019). [Read: abstract, §1–2.]
- Stankov, D., *Boyd's conjecture*, arXiv 1401.1688 (2014). [Read: §1, §4.] (About Conjecture (C) for Perron numbers via trinomials xⁿ − a·x − 1.)
- Pritsker, I. E., *House of algebraic integers symmetric about the unit circle*, arXiv 2101.06710 (2021). [Read: §1–2.]
- Smyth, C., *The Mahler measure of algebraic numbers: a survey*, arXiv math/0701397 (2008). [Read: §3, §7, §8.]
- Verger-Gaugry, J.-L., arXiv 1709.03771 (a claimed proof of Lehmer's conjecture; used here **only** for its restatement of Boyd's conjecture, Conjecture 6). [Read: that paragraph.]
- Dimitrov, V., *A proof of the Schinzel–Zassenhaus conjecture*, arXiv 1912.12545. [Via Pritsker §1 and `PRIOR-ART-HE.md`.]
