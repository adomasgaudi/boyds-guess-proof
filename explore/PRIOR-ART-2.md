# PRIOR-ART-2: is the multi-length hedgehog bound (Conjectures A/B of DIMITROV-CONSTANT) already known?

> 2026-12-08 · prior-art check for `explore/DIMITROV-CONSTANT.md` (Verdict, §1–§2). Only this file and new `FINDINGS.md` rows were written.

## Verdict

**Open and apparently unnoticed in print, with two blind spots.**
- No source I could read states Conjecture A (n spikes of length ≤ a and n of length ≤ b give d(K) ≤ ((aⁿ + bⁿ)/4)^{1/n}), Conjecture B, or any upper bound on a hedgehog's transfinite diameter that uses more than the longest spike.
- No source says either conjecture fails.
- No improvement of the Schinzel–Zassenhaus constant (log 2)/4 since Dimitrov 2019 was found.
- Every proof I read throws the spike lengths away, as DIMITROV-CONSTANT says. Dimitrov bounds every spike by the maximum. Pritsker first extends every segment to the same length, then spaces them equally.
- One published remark is adjacent but is not about the constant. Van Ittersum–Ringeling–Zudilin (2022) note that Dimitrov's capacity condition is "not necessarily sharp". They also note that Dubinin's symmetric hedgehog is far from optimal in the *Lehmer* analogue.
- **Blind spots.** Two sources most likely to contain a multi-length bound were unreadable: Dubinin's 2014 book (§4.4, Cor 4.7) and his 2018 chapter "Some unsolved problems about condenser capacities on the plane". Both sit behind a Springer login. Before anyone claims novelty, a human with library access should check them.
- **Confidence:** medium that Conjecture A is not stated in the Schinzel–Zassenhaus literature; low to medium that it is absent from the geometric-function-theory literature.

| Question | Answer | Confidence |
|---|---|---|
| 1. Is Conjecture A or B (or something implying it) a theorem? | Not found. The nearest result read, Akhmedzyanova–Dubinin 1999, gives inequalities for radial transformations and a geometric-mean star bound that appears to point the other way (a *lower* bound). Signs were lost in text extraction; see Q1. | medium (book and chapter unread) |
| 1b. Is it known to fail? | No source says so. | medium |
| 2. Has anyone improved (log 2)/4 in the binding case, or said Dubinin is the lossy step? | No improvement found. No one says Dubinin's max-length bound is the lossy step for this constant. Adjacent remark: van Ittersum–Ringeling–Zudilin 2022 (see Q2). | medium |
| 3. Does (log 2)/4 bind only for reciprocal α with circle conjugates? | **Confirmed.** Non-reciprocal: Smyth (log θ₀ = 0.2812), Dubickas 0.3096. Reciprocal with no circle roots: Dimitrov Thm 6 (log 2)/2, Pritsker log(1+√2)/2 = 0.4407. | high |

---

## Q1. Is a multi-length hedgehog bound already a theorem?

**What the sources say.**
- **Dubinin's theorem as used by Dimitrov** ([arXiv 1912.12545](https://arxiv.org/abs/1912.12545), §3, Theorem 3, read verbatim from the arXiv PDF text). d(K(a₁…aₙ)) ≤ (maxᵢ|aᵢ|ⁿ/4)^{1/n}, with equality iff the points form a regular n-gon. Dimitrov calls it "tantamount to the r → 0 limit case" of the Corollary on p. 270 of Dubinin 1985 (Math. USSR Sb. 52, 267–273; not read). That 1985 paper solves Gonchar's problem for slits "cutting to a common fixed length", i.e. equal lengths. Dimitrov's own pointers for other proofs: §4.4 of Dubinin's book, Baernstein, Haliste, and a MathOverflow discussion around Konyagin–Lev (none read).
- **Solynin 1998**, *Harmonic measure of radial line segments and symmetrization*, Sb. Math. 189:11, 1701–1718 ([mathnet](https://www.mathnet.ru/eng/sm361); abstract via search snippet only). It covers n radial segments all running between radii r₁ and r₂, compared with a symmetric configuration. Same length for every segment; no multi-length statement in the abstract.
- **Akhmedzyanova & Dubinin 1999**, *Radial transformations of sets, and inequalities for the transfinite diameter*, Izv. VUZ Mat. 1999 no. 4, 3–8 ([mathnet ivm590](https://www.mathnet.ru/eng/ivm590), [mathdoc](https://geodesic.mathdoc.fr/item/IVM_1999_4_a0)). I read the full-text PDF from mathnet via `pdftotext`, but the Cyrillic text and the inequality signs did not survive extraction. Only formulas are legible.
  - It defines radial transformations R(E), L(E), A(E) and M(E) of a set E about a point z₀. M(E) is the regular n-star whose spikes all have the geometric mean (∏ₖ L(θ + 2πk/n, E, z₀))^{1/n} of the radial measures of E on n equally spaced rays.
  - It proves d(E) ? d(M(E)) (Theorem 2) and, as eq. (5), d(E) ? ((1/4)·∏ₖ L(θ + 2πk/n, E, z₀))^{1/n}.
  - **The relation sign is missing.** A consistency check shows (5) must be a *lower* bound. Take n = 2 and E = [−b, a] on two opposite rays: the true value (a + b)/4 is at least √(ab)/2 by AM–GM, with strict inequality when a ≠ b. So "≤" is impossible.
  - So this paper does **not** contain Conjecture A. Its geometric-mean star bounds the capacity from below. (Inference from formulas plus that check, not from readable text; a Russian reader should confirm.)
  - It also has a Theorem 3 (eq. (4), lower bound for continua, base case l/4), and Theorems 4–5 on univalent functions.
  - Its 3 forward citations on mathnet could not be listed (loaded dynamically).
- **Betsakos, Solynin & Vuorinen**, *Conformal capacity of hedgehogs*, [arXiv 2205.08107](https://arxiv.org/abs/2205.08107) (first ~40k characters verbatim, rest machine summary). It studies how capacity changes as spikes move or change angle, with hyperbolic lengths preserved, using polarization. The setting is **conformal capacity in the unit disk**, not logarithmic capacity in the plane. Its open problems (5.5, 5.22, 5.27, 3.30) are not Conjecture A. I did not see whether it cites the 2018 chapter or the 1999 paper.
- **Van Ittersum, Ringeling & Zudilin**, *Hedgehogs in Lehmer's problem*, Bull. Aust. Math. Soc. 105 (2022) 236–242, [arXiv 2105.14837](https://arxiv.org/abs/2105.14837) (HTML v1 verbatim). Their only capacity bound for hedgehogs is Dubinin's max-length one ("t(K) ≤ 4^{−1/n} max_j |β_j|"). There is no multi-length formula.

**Could not read:**
- Dubinin, *Condenser Capacities and Symmetrization in Geometric Function Theory* (Birkhäuser 2014), §4.4 and Cor 4.7 (Springer login redirect).
- Dubinin, *Some unsolved problems about condenser capacities on the plane* (2018, [doi 10.1007/978-3-319-70154-7_5](https://doi.org/10.1007/978-3-319-70154-7_5)) (login redirect). This is the single most likely place for a stated open problem of this kind.
- MathOverflow q/64099 (fetch refused).
- Dubinin 1985; Baernstein's and Haliste's expositions.

**Assessment.** A statement "for given spike lengths, which directions maximise capacity?" is squarely in Dubinin–Solynin dissymmetrization territory. The alternating star is the zⁿ-preimage of a segment, so experts would see the formula at once. Conjecture A may therefore be known to specialists, or be an exercise in the 2014 book, without appearing anywhere I could read. Treat "apparently unnoticed" as "not found", not "new".

## Q2. Improvements of (log 2)/4, or remarks that Dubinin is the lossy step

- **Dimitrov 2019** (arXiv PDF text, §3–§5 read verbatim). He calls Dubinin "the simplest way to supply the Archimedean ingredient, also leading to the constant 2^{1/4}". He mentions alternatives only for *proving* Dubinin's theorem, not for sharpening it. His only improvements are:
  - Thm 6: reciprocal with no unit-circle roots gives (log 2)/2, because the hedgehog has "at most n, rather than 2n, non-overlapping spikes";
  - a refined max in the third clause of Thm 2 (totally p-adic case);
  - the remark that André's theorem could replace Bertrandias's "at the expense of worse numerical constants".

  There is no remark that spike lengths below the maximum could be used.
- **Pritsker 2021** ([arXiv 2101.06710](https://arxiv.org/abs/2101.06710), PDF text read). Theorem 1: reciprocal α with no conjugates on 𝕋 has house ≥ (1+√2)^{1/(2n)}, so c = log(1+√2)/2 = 0.44068. His Lemma 6 first extends **all** radial segments to the full annulus (equal length) and only then spaces them equally, citing Dubinin's Cor 4.7 ("cap(Ẽ) ≤ cap(E*)") and Solynin 1998 for harmonic measure. So he too discards length information. No general improvement is claimed. Circle roots are excluded by hypothesis.
- **Van Ittersum–Ringeling–Zudilin 2022** (§2, §4). The rotationally symmetric hedgehog, optimal for Dubinin, has Mahler measure 4, which "certainly loses to" the Lehmer hedgehog (1.914…). Dimitrov's t(K) ≥ 1 is "not necessarily sharp". This is about the Lehmer analogue, not the Schinzel–Zassenhaus constant.
- **Later work found, none improving the constant:**
  - Habegger–Schmidt, dynamical analogue ([arXiv 2111.01870](https://arxiv.org/abs/2111.01870), Forum Math. Sigma);
  - Cangini 2026, *A relative Schinzel–Zassenhaus bound for T² − 1* ([arXiv 2610.28782](https://arxiv.org/abs/2610.28782), abstract only);
  - Stankov's small-degree house tables ([arXiv 1806.06424](https://arxiv.org/abs/1806.06424), [1811.01295](https://arxiv.org/abs/1811.01295)), computational.
  - The Persiflage blog post on Dimitrov's proof ([galoisrepresentations.org](https://galoisrepresentations.org/2020/02/10/vesselin-dimitrov-on-schinzel-zassenhaus/)) and its two comments say nothing about the constant.
- **Could not read:**
  - McKee & Smyth, *Around the Unit Circle* (2021), ch. 4 "The Schinzel–Zassenhaus conjecture" (Springer login);
  - Cangini's Gruyère abstract (TLS error);
  - Philippou's master's thesis on Dimitrov's proof (unreadable PDF).

  Searches for 2022–2026 improvements of the constant returned nothing. Search is not exhaustive.

## Q3. Does (log 2)/4 bind only for reciprocal α with unit-circle conjugates?

**Confirmed from sources.**
- **Non-reciprocal α.** house(α)ⁿ ≥ M(α) ≥ θ₀ = 1.3247… by Smyth, so c ≥ log θ₀ = 0.2812 ([Wikipedia, Lehmer's conjecture](https://en.wikipedia.org/wiki/Lehmer%27s_conjecture), verified earlier). Dubickas's constant 0.3096 is stated verbatim in Dimitrov §5.1 and Pritsker §1 (refs Dubickas 1997, 2000). Dimitrov's proof itself reduces to the reciprocal case using Smyth; the blog post's "Step 0" says the same.
- **Reciprocal, no circle roots.** (log 2)/2 by Dimitrov Thm 6, verbatim above, and log(1+√2)/2 = 0.4407 by Pritsker Thm 1, verbatim.
- **Reciprocal with some conjugates on 𝕋.** Only Theorem 1, i.e. (log 2)/4, was found. No paper treats this subclass separately.
- **Unverified:** DIMITROV-CONSTANT's side remark that Salem numbers have n·log λ ≳ 1.6. I found no source for that figure.

## Sources read

**Read verbatim (text):**
- Dimitrov arXiv 1912.12545 v1 (full PDF text);
- Pritsker arXiv 2101.06710 v1 (full PDF text);
- van Ittersum–Ringeling–Zudilin arXiv 2105.14837 v1 (HTML);
- Betsakos–Solynin–Vuorinen 2205.08107 (partly);
- Cangini 2610.28782 (abstract);
- Persiflage blog post;
- Wikipedia "Vesselin Dimitrov".

**Read with damaged extraction:** Akhmedzyanova–Dubinin 1999 (formulas only, no signs or Russian text).

**Metadata or snippet only:** Solynin 1998; Stankov 2018.

**Not obtained:**
- Dubinin 2014 book;
- Dubinin 2018 chapter;
- Dubinin 1985;
- McKee–Smyth 2021 ch. 4;
- MathOverflow 64099;
- Cangini's Gruyère abstract;
- Philippou's thesis;
- Baernstein, Haliste.

## Recommendation

Before investing in a proof:
1. Get Dubinin 2014 §4.4 (Thm 4.x, Cor 4.7) and the 2018 unsolved-problems chapter, through a library or by emailing Dubinin or Solynin.
2. Have a Russian reader confirm the inequality directions in Akhmedzyanova–Dubinin 1999.
3. Run DIMITROV-CONSTANT's own falsification step (n = 4–6 numerics).

If all three come back clean, Conjecture A is a reasonable target. Even then it is likely a modest geometric-function-theory lemma. Its value lies in the constant improvement (0.1733 → 0.2229).
