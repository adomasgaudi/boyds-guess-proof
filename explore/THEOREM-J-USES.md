# THEOREM-J-USES: where else does Theorem J give something new?

> 2026-12-08, 20:29–20:43 Vilnius time. Session "Scout - Theorem J Uses" (brief: `board/BRIEFS-WAITING-MATH.md`; move 3 / (d) of `explore/NEXT-TARGET.md`).
> **Read for this file:** `AGENT-ONBOARDING.md`, `explore/NEXT-TARGET.md`, `explore/SN-ATTEMPT.md` §1–§3.5, `explore/PRIOR-ART-3.md`; the arXiv HTML full text (fetched with curl into my scratchpad, converted to text; no PDFs, no browser) of 2608.00774, 2111.01870, 2611.32713, 2402.15369, 2610.19828, 2502.13068, 2610.28782, 2609.01747, 2105.14837, 2306.17628, 2205.08107 (grep only), and the abstract pages of 2101.06710 (grep of HTML), 2608.27047 and 2206.08154 (titles/abstracts only).
> **Searches:** arXiv API (abstracts) for "Dubinin" (all 15 hits), "hedgehog AND capacity", "transfinite diameter AND Dimitrov", "radial slits AND capacity", "Ruzsa conjecture", "pseudo-polynomial", "Pólya–Carlson", "Schinzel–Zassenhaus"; OpenAlex for Ruzsa's conjecture and for works citing Delaygue 2026. Semantic Scholar was rate-limited (429): **not used**.
> **Scripts (Node, run from `explore/`):** `theorem-j-ruzsa.js` (→ `theorem-j-ruzsa.log`) and the independent check `theorem-j-ruzsa-check.js` (→ `theorem-j-ruzsa-check.log`, own quadrature, no shared code).
> **Labels:** [Proved] argument written here · [Source] read in the named paper · [Computed] numbers from the scripts · [Opinion] · [Not checked].
> **Standing caveat:** Theorem J itself is proved by one agent and refereed by one agent, no human (`SN-ATTEMPT.md`, `REFEREE-SN.md`). Everything below inherits that.

## Verdict

**One genuine new use found; every paper named in the brief is a dead end.**

1. **Ruzsa's conjecture, Delaygue's partial case (Bull. LMS 2026, arXiv 2502.13068). Theorem J extends it.** Delaygue proves that a primary pseudo-polynomial with growth < e is a polynomial sequence when its generating series has **at most two singular directions**. The two comes only from Dubinin's equal-length bound (e·4^{−1/r} < √e iff r ≤ 2). Theorem J, fed the actual distances of the singularities, gives [Proved here, given Theorem J and Delaygue's other steps]:
   - **three singular directions suffice when one of the three nearest singularities has modulus ≥ 0.427** (the other two may sit anywhere outside |x| = 1/e, which the growth condition already forces);
   - **any number r of directions suffices when all but two have nearest singularity of modulus ≥ R_r**, with R_4 = 0.622, R_5 = 0.753, R_6 = 0.854, R_8 = 1.010, R_10 = 1.131, R_20 = 1.533 [Computed, table in §2];
   - in general, an explicit one-line test on the moduli (Corollary RZ below).
   Value [Opinion]: a modest, honest extension of a 2026 partial result on an open conjecture; specialist interest only (I1 at most). It loses only ~3% against the true limit of Delaygue's method for three directions (J threshold 0.862 vs numerical exact ~0.886, §2). Not checked whether Delaygue or Dubinin's 2014 book already has an unequal-length star bound (PRIOR-ART-2 lists the book §4.4 as unread).
2. **Habegger–Schmidt 2021 (2111.01870), the "Quill Hypothesis".** J could in principle weaken their numerical hypothesis q·log C(f) < log 4, which they call an artifact of Dubinin's theorem. But both later papers make this moot: Habegger–Schmidt 2026 (2608.00774) drops the hypothesis for the periodic case by avoiding Dubinin altogether, and Mello 2026 (2611.32713, Theorem E) gets the better global bound D^{−1−o(1)} for every polynomial of this shape. Only explicit constants would remain. **Not worth doing.** [Source; the "J could weaken it" part is Opinion, not computed]
3. **Everything else: no use.** Mello does not use capacity at all; Habegger–Schmidt 2026 avoids Dubinin; both pseudo-Anosov papers cite Dimitrov only as context; the remaining Dubinin/Dimitrov users either have one spike, two spikes (where the exact segment bound beats J), or ask a question J cannot change. Table in §1.

**Recommendation [Opinion]:** spend at most one short session on item 1: a referee pass of Corollary RZ, a prior-art check (Dubinin 2014 §4.4, Delaygue's other papers, the one OpenAlex work citing Delaygue), and a note to the user that this is a footnote-level result, not a LinkedIn headline. It does give Theorem J a second, independent application outside Schinzel–Zassenhaus, which strengthens any write-up of J.

## 1. Per-paper check

| # | Paper | Uses Dubinin / a hedgehog? | Spike lengths unequal? | Does J improve it? | Status |
|---|---|---|---|---|---|
| 1 | Delaygue, *On Ruzsa's conjecture on congruence preserving functions*, [2502.13068](https://arxiv.org/abs/2502.13068) v2 (10 Mar 2026), Bull. LMS 2026 ([doi](https://doi.org/10.1112/blms.70332)) | Yes: Theorem E (Dubinin) bounds the hedgehog ⋃[0, 1/αᵢ] of the singularities, Lemma 2.1 [Source] | Yes: one spike per singular direction, length 1/(modulus of the nearest singularity); only the shortest is pinned by the growth bound | **Yes**: from "≤ 2 directions" to "≤ 3 directions with one at modulus ≥ 0.427", and the general test RZ [Proved here + Computed] | **Live, modest** |
| 2 | Habegger–Schmidt 2021, [2111.01870](https://arxiv.org/abs/2111.01870) | Yes: Prop. 3.2 applies Dubinin to a hedgehog of q·dⁿ + m quills [Source] | Yes: q·dⁿ post-critical quills and m = 2D conjugate quills, all bounded by one max | In principle (Quill Hypothesis), not computed [Opinion] | Superseded by #3 and #4 |
| 3 | Habegger–Schmidt 2026, *Dynamical canonical heights and finite trees*, [2608.00774](https://arxiv.org/abs/2608.00774) | **No**: "We also avoid using Dubinin's Theorem"; it bounds trees from Hubbard trees via Vandermonde determinants, with non-explicit constants c(f) [Source, §1 and Prop. 2.1/Cor. 4.2] | – | No | Dead |
| 4 | Mello, *Dobrowolski-type lower bounds for canonical heights…*, [2611.32713](https://arxiv.org/abs/2611.32713) | **No**: Dobrowolski's p-adic congruence method; "capacity" occurs only in a reference title [Source, grep + §1] | – | No | Dead |
| 5 | Lanneau–Liechti–Tsang, [2402.15369](https://arxiv.org/abs/2402.15369) | No: cites Dimitrov only for the Liechti equivalence (symplectic vs antisymplectic spectral radii) [Source, §1] | – | No | Dead |
| 6 | Dehornoy–Lanneau–Liechti–Perroud, [2610.19828](https://arxiv.org/abs/2610.19828) | No: same context citation [Source, §1] | – | No | Dead |
| 7 | Cangini, *A relative SZ bound for T² − 1*, [2610.28782](https://arxiv.org/abs/2610.28782) | Yes, via Habegger–Schmidt Prop. 3.4 [Source] | No: the post-critical set sits in the single quill [−1, 0], q = 1, where Dubinin is exact (a segment) | No | Dead |
| 8 | *A lower bound for the Call–Silverman height in cyclotomic extensions*, [2609.01747](https://arxiv.org/abs/2609.01747) | Uses a segment through two points; Remark 5.2 says Dubinin's hedgehog gives the same bound [Source] | Yes, two points | **No**: for two spikes a ≥ b the segment gives (a+b)/4, J2 gives a(1 − 1/E); at b = a/2 that is 0.375a vs 0.398a, at b → 0 it is 0.25a vs 0.293a. J is worse [Computed by hand from SN-ATTEMPT J2] | Dead |
| 9 | van Ittersum–Ringeling–Zudilin, *Hedgehogs in Lehmer's problem*, [2105.14837](https://arxiv.org/abs/2105.14837) | Yes, asks for the minimal "Mahler measure" ∏max(1, \|βⱼ\|) of a capacity-1 hedgehog [Source] | Yes | No: they show the minimum is 1 (the analytic Lehmer question is trivial). J only gives lower bounds, of polynomial order in the spike count [Opinion, rough, not computed] | Dead |
| 10 | Pritsker, [2101.06710](https://arxiv.org/abs/2101.06710) | Mentions Dubinin in the sketch of Dimitrov's proof; the main tool is Robinson's theorem with weighted Chebyshev constants [Source, abstract + grep] | – | No: its 0.4407 (no circle roots) already beats J's 0.378 | Dead (main text not read) |
| 11 | Liechti, *Minimal spectral radii of skew-reciprocal integer matrices*, [2306.17628](https://arxiv.org/abs/2306.17628) | No [Source, grep] | – | Theorem R gives the lower bound 2g·log ρ(A) ≥ 0.378 for A ∈ Sp(2g, ℤ) not of finite order (reciprocal factor: Theorem R; non-reciprocal pair: Smyth gives ≥ 0.562). That is Theorem R restated, nothing new, and shou's preprint gives 0.372 [Proved here, routine] | Dead (restatement) |
| 12 | Jatar–Ng [2608.27047](https://arxiv.org/abs/2608.27047); Krishna [2206.08154](https://arxiv.org/abs/2206.08154) | Dubinin's *dual mean value conjecture* (Smale), a different Dubinin result [Source, titles/abstracts] | – | No | Dead |
| 13 | Betsakos–Solynin–Vuorinen, *Conformal capacity of hedgehogs*, [2205.08107](https://arxiv.org/abs/2205.08107) | Condenser capacity of hedgehogs inside the disc, not logarithmic capacity [Source, abstract + grep] | – | Not applicable as it stands [Opinion] | Dead |

**General lesson [Computed + Opinion].** J beats Dubinin only with **three or more** spikes of **unequal** lengths. With one spike Dubinin is exact; with two, the exact maximum is the straight segment, (a+b)/4, which beats J. Any further hunt should look for Dubinin applications with ≥ 3 directions and a natural length spread.

## 2. The new use: Ruzsa's conjecture with more singular directions

### 2.1 Delaygue's argument [Source, 2502.13068 §2]
- (a_n) primary pseudo-polynomial (a_{n+p} ≡ a_n mod p for all primes p), limsup |a_n|^{1/n} < e. By Perelli–Zannier, f = Σa_n xⁿ is D-finite with radius ρ > 1/e.
- If f has singular directions θ₁, …, θ_r, then x⁻¹f(1/x) continues to ℂ minus the hedgehog K = ⋃[0, 1/αᵢ], αᵢ the nearest singularity in direction θᵢ (Lemma 2.1).
- Pólya: limsup |det H_n(f)|^{1/n²} ≤ τ(K). Lemma 2.2 + PNT: a nonzero det H_n(f) has |det H_n| ≥ exp(n²/2 + o(n²)).
- So **τ(K) < √e forces f rational**, and then Zannier gives a polynomial sequence.
- Dubinin: τ(K) ≤ 4^{−1/r}·max 1/|αᵢ| < 4^{−1/r}·e, which is < √e iff r ≤ 2. Hence "at most two singular directions".

### 2.2 Theorem J with a real exponent [Proved here: SN-ATTEMPT's proof, unchanged]
For a hedgehog of capacity d with spikes of lengths L_k (any directions, any number), **every real n > 0** and every λ > max_k (L_k/d)ⁿ give

  (1/n)·Σ_k m((L_k/d)ⁿ/λ) ≥ 2π·log(λ/(λ − 1)),  m(ρ) = 2∫₀^ρ (arcsin s)/s ds.

*Why n need not be an integer:* SN-ATTEMPT §3.2 takes F = ∏(1 − w z̄ⱼ)^{qⱼ} with qⱼ = n·pⱼ, principal branches, Σpⱼ = 2. Nothing in §2 or §3.1–3.2 uses integrality: the argument slope is Σqⱼ/2 = n, the substitution t = ψ(u) has dt = n du, Lemma L is for any interval. (SN-ATTEMPT §3.4 already uses the same freedom as its "γ-variant".) The sanity rows in `theorem-j-ruzsa.log` confirm that, scanned over real n, J reproduces Dubinin for r = 1, 2, 3, 4, 6 equal spikes (to the scan resolution) [Computed].

### 2.3 Corollary RZ [Proved here, given Theorem J, Perelli–Zannier, Pólya, Delaygue's Lemma 2.2 and Zannier]
*Let (a_n) be a primary pseudo-polynomial with limsup |a_n|^{1/n} < e. Let its generating series have singular directions θ₁, …, θ_r with nearest singularities of moduli ρ₁, …, ρ_r, and put u_k = 1/(√e·ρ_k). If for some real n > 0 and some λ > max_k u_kⁿ*

  *(1/n)·Σ_k m(u_kⁿ/λ) < 2π·log(λ/(λ − 1)),*

*then (a_n) is a polynomial sequence.*

*Proof.* Suppose τ(K) = d ≥ √e. Then L_k/d ≤ 1/(√e ρ_k) = u_k. Since m is increasing, the hypothesis contradicts §2.2. So τ(K) < √e, and Delaygue's §2.4 finishes word for word. ∎

**Explicit cases.**
- **r = 3** [Proved, with numbers from `theorem-j-ruzsa-check.js`]: take n = 3/2 and let λ ↓ e^{3/4} (the worst case puts two spikes at length e, i.e. u = √e). With the third spike at length c·e the condition is (2/3)[2π log 2 + m(c^{3/2})] < 2π·log(e^{3/4}/(e^{3/4} − 1)) = 4.01718. It holds for c < 0.86167. **So three singular directions suffice when one nearest singularity has modulus ≥ 1/(0.8617·e) = 0.4269.** With margin: at c = 0.85 the gap is 0.0249; at c = 0.8 it is 0.128. Two independent quadratures agree on m(1) = π log 2 to 10⁻¹².
- **Two directions free, r − 2 far away** [Computed, `theorem-j-ruzsa.js`, scan over n and λ]:

| r | largest c (short spikes ≤ c·e) | short directions need nearest singularity modulus ≥ |
|---|---|---|
| 3 | 0.8622 | 0.427 |
| 4 | 0.5915 | 0.622 |
| 5 | 0.4885 | 0.753 |
| 6 | 0.4308 | 0.854 |
| 8 | 0.3644 | 1.010 |
| 10 | 0.3253 | 1.131 |
| 20 | 0.2400 | 1.533 |

- One free direction, r − 1 far: r = 3 needs modulus ≥ 0.393, r = 4 needs ≥ 0.479. Three free directions never work (e·4^{−1/3} > √e, and J equals Dubinin for equal spikes).

**How much J loses [Computed].** For r = 3 with spikes (e, e, c·e), I maximised the true capacity numerically over all directions and weights (Schwarz–Christoffel chart of SN-ATTEMPT §1.1, Nelder–Mead, 6–10 restarts per spike order). The method's true limit is c ≈ 0.886 (modulus ≥ 0.415); J gives 0.862. At J's threshold the numerical maximum capacity is 1.6356 < √e = 1.6487, as J requires. The numerical maximum is a lower estimate of the true maximum (finite restarts), so 0.886 is an upper estimate of the exact threshold.

**What this does not do.** It does not touch the general conjecture: Delaygue notes the known bound on the number of singularities is huge near growth e, and a counterexample may have many singular directions at modulus near 1/e. J only removes directions whose singularities are farther out.

## 3. Check loop

| # | Check | Result |
|---|---|---|
| 1 | Every brief paper read where it cites Dubinin/Dimitrov (2608.00774, 2611.32713, 2402.15369, 2610.19828) | ✔ full HTML text, grep + relevant sections |
| 2 | "Other papers using Dubinin with unequal lengths" searched | ✔ arXiv API (8 queries), OpenAlex; ✘ Semantic Scholar (rate-limited), Google Scholar, zbMATH citations not tried |
| 3 | J reproduces Dubinin for equal spikes (sanity) | ✔ r = 1, 2, 3, 4, 6 to 4–5 digits |
| 4 | J's r = 3 threshold confirmed by an independent script | ✔ 0.86167 (fixed n = 3/2) vs 0.8622 (scan) |
| 5 | J never claims less capacity than a real hedgehog has | ✔ at c = 0.3…0.8 and at c\*: numerical max capacity < √e whenever J refutes |
| 6 | Real exponent n allowed in J | ✔ re-read SN-ATTEMPT §2–§3.2; no integrality used. **Needs the referee to confirm.** |
| 7 | Corollary RZ uses Delaygue's steps unchanged | ✔ only Theorem E is replaced; strict inequality τ < √e preserved |
| 8 | Novelty of Corollary RZ | **Not checked** beyond Delaygue v2 itself and OpenAlex (1 citing work: a function-field analogue, title only). Dubinin 2014 §4.4 unread |
| 9 | Habegger–Schmidt 2021 improvement quantified | **Not done**: judged moot (superseded), Opinion |

## 4. Not done / could not check
- No PDFs downloaded or opened; all reading was arXiv HTML or abstract pages. Pritsker 2101.06710 was grepped, not read.
- No specialist prior-art check of unequal-length star capacity bounds (Dubinin's book, Solynin's papers).
- The numerical "exact envelope" is an optimisation, not a certified maximum.

## 5. Science tools and skills (added 20:50 Vilnius, at the user's request relayed by the Math orchestrator)
- **Available in this session:** the PubMed connector (search, metadata, full text), the bioRxiv/medRxiv connector, a clinical-trials connector and a ChEMBL connector. The only research skill is `deep-research`, which works by spawning subagents. That is not allowed here (onboarding "No subagents"), so it was **not used**. `SearchSkills` for "literature search / mathematics / arXiv" found nothing more.
- **Used:** PubMed, two searches.
  - "Dubinin capacity" gave 867 hits. The first ones are chemistry papers on the Dubinin–Radushkevich adsorption isotherm, for example [10.1016/j.ijbiomac.2020.01.203](https://doi.org/10.1016/j.ijbiomac.2020.01.203). None is about logarithmic capacity.
  - "Schinzel Zassenhaus OR Ruzsa conjecture OR transfinite diameter" gave 1 hit: Green–Ruzsa on the arithmetic Kakeya conjecture ([10.1007/s10998-018-0270-z](https://doi.org/10.1007/s10998-018-0270-z)). It is not relevant.
- **Not usable:** bioRxiv/medRxiv has no keyword search and covers biology and medicine only. The connectors themselves say pure mathematics is out of their scope.
- **Verdict:** the science tools in this session cover only biomedicine and chemistry. They add nothing to this mathematics search, so the arXiv API and OpenAlex results in §1 stand.
