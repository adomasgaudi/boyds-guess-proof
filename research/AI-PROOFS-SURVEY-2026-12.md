Status: survey of AI-assisted proofs, proof claims and near-claims, Dec 2025 → 12 Dec 2026. Compiled 12 Dec 2026 by one AI session (Claude Opus 5.5) from fresh web reads. Social posts, forums, video and news are included (section 6b), and every item has a source type and a CLAIM / NEAR-CLAIM label (section 6c). No human has checked it. No outside claim or near-claim covers our Lehmer / Schinzel–Zassenhaus / Boyd-house results, and none is stronger (section 5). Watch out for two name clashes: "Boyd's conjecture" (Pisot ∪ Salem closed) and "Boyd's Mahler measure conjectures" (L-value identities).

# AI-assisted proofs and claimed proofs: a sourced survey (Dec 2025 – 12 Dec 2026)

## 0. How to read this

**Source tags (one per line or row):**
- **[P]**: primary source read today, 12 Dec 2026: an arXiv abstract page, the lab's own GitHub README or file, the Lean community blog, Sutherland's MIT page, or Zenodo. Reads went through web fetches; some long pages were cut off, and those cases are noted.
- **[W]**: only the Wikipedia page *List of mathematical discoveries made with artificial intelligence* (last edited 11 Dec 2026) or another Wikipedia article. That is second-hand.
- **[S]**: secondary press or aggregator only (Crypto Briefing, MACCUS, Neoteo, CryptoSlate, Intelligence Progress, Interesting Engineering, Pebblous, The Outpost, Nacionale, and similar). Second-hand. Several of these sites are themselves AI-written.
- **[R]**: taken from this repo's earlier notes (`research/MATHPOCALYPSE.md`, `research/ALPOGE.md`, both 8 Dec 2026). Not re-read today unless another tag is also given.

**Verification ladder** (used in the "Verified?" column):
- **V-human**: named outside experts checked the mathematics, or an independent human proof exists.
- **V-formal**: an outside party rebuilt the formal proof and checked that the statement matches.
- **F-self**: the claimant says a formal proof exists, but no outside build is reported.
- **Paper**: a paper only, with no outside check.
- **Claim**: an announcement or statements only.
- **Withdrawn** or **Disputed**.

**"Last 8 weeks"** means 17 Oct to 12 Dec 2026. Those entries are marked ★.

**Source type** (where the claim first appeared; section 6c gives it for every item):
- **social**: an X, Mastodon or Bluesky post;
- **forum**: Hacker News, Reddit, Zulip or Discord;
- **video**: YouTube;
- **blog**: a personal or lab blog, or a dev.to post;
- **news**: press;
- **preprint**: arXiv, Zenodo, a GitHub PDF or a working paper;
- **paper**: refereed;
- **formal**: a Lean or other formal proof that is public;
- **stmt-only**: formal statements with `sorry`.

**Claim kind:**
- **CLAIM**: a full result is asserted.
- **NEAR-CLAIM**: a partial result, a conditional one, "reduced to X", "we believe we have", a teaser, or announced but unreleased.

---

## 1. Anthropic and people at Anthropic

| # | Date | Claim | Who / AI role | Evidence released | Verified? | Red flags | Source |
|---|---|---|---|---|---|---|---|
| A1 ★ | 20 Nov 2026 | **Riemann Hypothesis**, plus GRH for Dirichlet L-functions | Levent Alpöge (Anthropic) with internal Claude. He set the strategy; Claude agents wrote the Lean. | Lean 4: 175,187 files, 17,374,215 lines, no comments. Built on Lean/Mathlib v4.33.1. Short re-proofs by Luke Sernau (Anthropic), 25 Nov: about 76k lines (compact) and about 300k lines (readable, with `GUIDE.md`), Lean v4.35.0, Mathlib `56a00585`, axioms `propext`/`Classical.choice`/`Quot.sound` only. **No paper.** The README says "No mathematician has read it through." | **V-formal (strongest in this survey).** The Lean FRO and Mathlib Initiative joint statement of 21 Nov "certif[ies] that both the statement and the proof of the Riemann Hypothesis are correct". The basis was dozens of reproduced builds, `comparator` and `con-leche --compare` against Mathlib's `RiemannHypothesis`, and the Lean kernel, con-leche, con-ron and others run on an inert export. Sutherland (MIT) logged nanoda (28 min), the Lean kernel (48 h), paranoid mode (72 h), comparator (64 h), `lake comparator` (123 h, "Your solution is okay!"), lean4lean (all modules), and a byte-identical sandboxed rebuild. All checks finished on 27 Nov. | (1) The certificate covers **RH only**. "GRH" here means Dirichlet L-functions, not Dedekind, Hecke or automorphic L-functions (Sutherland). (2) **Disputed:** J. L. Nielsen (PhilArchive, many versions) points out that the hypothesis bundle on the route uses `anyGeometry := fun _ _ _ => True` rather than `geoOf`. E. Schiller's independent build (arXiv 2611.37492, 27 Nov) **confirms** that the constant-`True` predicate is reached and `geoOf` is not, but does not accept that this invalidates the proof, and says his paper "is not a certification". No response from Alpöge or the Lean FRO found. (3) Same AI wrote the whole proof; humans wrote the statement (Mathlib's). (4) Original build was unsandboxed; one `.olean` is non-deterministic. (5) No refereed human account. Reported write-ups: Rubinstein outline; Y. Li, 665 pp; B. Liu, 698 pp [W]. (6) The Clay Institute keeps its two-year rule [W]. | [P] [Lean blog](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/); [P] [Sutherland](https://math.mit.edu/~drew/grh/); [P] [lsernau/grh-lean](https://github.com/lsernau/grh-lean); [P] [arXiv 2611.37492](https://arxiv.org/abs/2611.37492); [S] Nielsen via [PhilArchive](https://philarchive.org/rec/NIEIOT-2); [W] [article](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis) |
| A2 ★ | 7 Dec 2026 | **abc over number fields** ("uniform, optimal to first order", with Szpiro), effective Roth and subspace theorems, effective Mordell and Shafarevich, **Vojta** (hence Bombieri–Lang), effective Zilber–Pink for mixed Shimura varieties, a second proof of GRH (Stepanov method, Artin/Dedekind), a "candidate" absolute shtuka, and Skolem decidability | Alpöge and an unnamed colleague, "heavily heavily using Claude". Alpöge says the key was "the right definition". | `statements_only.tar.gz`: 41 Lean files, 7,424 lines, **every proof `sorry`**. No file for the shtuka. The key definition is not public. Release "soon", with no date. | **Claim.** No outside check. Sutherland: "Until we have proofs, these should all be regarded as unverified claims." Bartel: no "reason to celebrate". Nothing released 8–12 Dec. | Statements only. The claimant wrote the statements, and examiners did not compile them or check the hand-built definitions. Alpöge apologised for "some garbage still in there". Press counts of the claims differ (seven vs eight). Effective constant for ε = 1 reportedly a tower 2^(2^(2^90)) [S]. | [S] [MACCUS](https://maccus.fr/en/abc-conjecture-claude/), [Neoteo](https://www.neoteo.com/en/alpoges-claude-assisted-abc-conjecture-proof-claim-lean-files-hold-statements-not-proofs), [The Outpost](https://theoutpost.ai/news-story/mathematician-claims-eight-major-math-breakthroughs-with-ai-but-releases-no-proofs-34853); [W] [Alpöge](https://en.wikipedia.org/wiki/Levent_Alp%C3%B6ge); X post per MACCUS (not opened) |
| A3 ★ | 2 Dec 2026 (proof dated 14 Nov) | **Invariant subspace problem, negative on ℓ²**: a bounded operator with no non-trivial closed invariant subspace | Anthropic internal Claude. The paper's author line reads "Claude (Anthropic)". The Lean was also written by Claude. Anthropic staff "read and confirmed the argument". | 5-page paper plus Lean in [anthropics/formal-math/isp-hilbert-spaces](https://github.com/anthropics/formal-math/tree/main/isp-hilbert-spaces). `Statement.lean` is 38 lines and imports only Mathlib. Lean 4.34.1. The README steps are PrintAxioms, Comparator and nanoda. `DEVIATIONS.md` lists **12 paper/Lean divergences** (R1–R7, F1–F5). | **F-self**: an outside kernel (nanoda) was run by the lab. **No outside mathematician's verdict** found. A Tao "63-minute walkthrough" is reported only by an aggregator [S, unconfirmed]. | The README itself says "no machine checks that Statement.lean says what the paper says". The paper's Theorem 1.1 is human-checked, not machine-checked [S]. Conflicts with the 2023 Enflo and Neville preprints. Same AI wrote both the proof and the Lean. | [P] repo folder, Statement.lean, DEVIATIONS.md; [S] [Pebblous](https://blog.pebblous.ai/blog/invariant-subspace-problem-claude-counterexample/en/), [IE](https://interestingengineering.com/culture/claude-counterexample-hilbert-space-invariant-subspace-problem) |
| A4 ★ | 20 Nov 2026 | Navier–Stokes finite-time blow-up without forcing | Alpöge and T. Buckmaster; Anthropic and OpenAI models | 79-page working paper; Lean on Buckmaster's GitHub (about 2,270 files, about 600k lines) [W] | **Paper**: no outside verdict. | Priority fight with OpenAI's 8 Sep claim. Buckmaster alleges OpenAI accessed his private work [W]. | [W]; [R] |
| A5 ★ | 23 Nov 2026 | **VP ≠ VNP over every field** | Anthropic (Claude), in parallel with OpenAI (separate paper) | Anthropic: 70-page paper plus 324-file Lean in anthropics/formal-math `vp-vnp/`. OpenAI: 30-page paper plus Lean. | **F-self**: no outside verdict found. | Two labs racing on the same result; priority claims (OpenAI says 6 Nov). | [P] repo listing (folder exists); [W] |
| A6 ★ | 5 Oct, 26 Oct, 1 Dec 2026 | Deterministic subquadratic 3SUM and subcubic APSP (with Alman and Vassilevska Williams); "ETH is false" (3-SAT in 2^o(n)); quasi-polynomial **quantum algorithms for lattices** | Anthropic internal models | arXiv 2610.06783 plus Lean (3SUM). Lean folders `eth/` and `lattices/` in formal-math. Lattices: X post plus working paper. | **F-self / Paper.** ETH: a team including the hypothesis's authors is reviewing [W]. | Claims that would affect cryptography, with no outside check. | [P] formal-math folder list; [W] |
| A7 | 4 Sep 2026 | **Fermat's Last Theorem formalised** (known theorem) | Claude, largely autonomous over 11 days, on a harness from Tianyi Peng's group (Prove2Me). Humans wrote only the goal statement. | About 13M lines of Lean. Standard axioms. Comparator against Mathlib's FLT statement. | **V-formal**: statement is Mathlib's, comparator-checked. Buzzard: "extraordinary autoformalization achievement"; his own blog post is titled "Anthropic has beaten me to it" [S]. | Not new mathematics. Not human-explorable. | [S] [Anthropic post](https://www.anthropic.com/research/formalizing-fermats-last-theorem) (search snippet only), [TNW](https://thenextweb.com/news/anthropic-claude-fermat-last-theorem-lean-buzzard) |
| A8 | Jul–Aug 2026 | **Jacobian conjecture false in dimension 3** (explicit map, Jacobian −2, not injective); Hadamard matrices for 12 orders; elliptic curves of rank ≥ 30 and ≥ 31; complex structure on S⁶ (alpo.ge/s6.pdf); Carathéodory C^∞ counterexample; zeta zeros on the critical line 41.6% → 67.25% | Alpöge (with A. Mathew, Voinov, Reynolds-Haertle, A. Howell, J.-P. Smith, Engel); "Jarred Sumner and Anthropic" for zeta (Wikipedia's link here looks wrong) | Jacobian: explicit polynomial map on X. Zeta: anthropics/formal-math `zeta23/` plus Lamzouri's arXiv 2609.02882. | **Jacobian: V-human** (arithmetic checked by several mathematicians; follow-up counterexamples, e.g. van den Essen arXiv 2609.17795). **Zeta 67.25%: V-human** (Lamzouri reviewed it and gave a simpler proof). S⁶: **Paper/claim**. | Jacobian is an explicit object, the easiest kind to check. S⁶ is self-published. | [W]; [S] [Nacionale](https://www.nacionale.com/en/articles/what-is-jacobian-conjecture-alpoge-claude-counterexample-before-riemann-hypothesis) |
| A9 ★ | 6 Nov 2026 | **Aaronson–Ambainis conjecture** | D. Turturean with a non-public Anthropic model | arXiv 2611.09773 plus Lean (physical-superintelligence/aaronson-ambainis) | **V-human (partial)**: independent exposition by Blanc, Docter, Strassle and Tan (arXiv 2611.11626) [W] | none noted | [W] |

## 2. OpenAI

| # | Date | Claim | AI role | Evidence | Verified? | Red flags | Source |
|---|---|---|---|---|---|---|---|
| O1 | 6 Oct 2026 | **Bulk release** ("mathpocalypse"): the README says **736 manuscripts in 376 families**; press said 722 on 372–377. Includes ω ≤ 9/4, partial BSD and Hodge, the symmetric and general **Mahler volume-product conjectures** (family 087), and Bernoulli-convolution singularity at **reciprocals of quartic Salem numbers** (family 153). | Unreleased internal model, about 3 h per result, about 4,000 problems tried [R] | github.com/openai/math with `CONTENTS.md` (655 kB; I read it in full today). About 40–50% had Lean. | **Withdrawn ×3** (Hodge sign error, within days) and **revised ×14** [R][W]. Shpilka exposition of ω ≤ 9/4 (ECCC 2026/281) [W]. Most of the rest unreviewed. | Bulk release with about half unverified. Some Lean "appear[s] to prove weaker results" than the papers [R]. AHM boycott call. Wikipedia's rows for ω disagree (upper bound 9/4 vs "best possible"). | [P] [CONTENTS.md](https://raw.githubusercontent.com/openai/math/refs/heads/main/CONTENTS.md); [R]; [W] |
| O2 ★ | 4–5 Dec 2026 | **Smooth 4D Poincaré conjecture false**: exotic S⁴, "infinitely many" (Khovanov route and nonabelian-monopole route) | Unreleased internal model; "AI alone, the lab says" | 6 manuscripts plus `SmoothPoincare.lean` (theorem `smooth_dimension_four_false`, monopole route only). PR #7 merged 5 Dec. | **V-formal for existence of one exotic S⁴ only.** Is It Solved rebuilt it on 5 Dec (receipt d02985e9d68f, standard axioms). Qiuyu Ren (Stanford blog, 5 Dec): "The Lean statement of S4PC appears all right to me". Manolescu (via Nature): "new ideas". Wedrich: checking "just started". | The Khovanov route and "infinitely many" are **not formalised**. The OpenAI PR says Lean and Comparator were not run while preparing it [S]. One aggregator reports that OpenAI's Dan Roberts said OpenAI "has not achieved that result". **Not confirmed; probably garbled.** Alpöge reportedly has similar unposted results. | [S] [Intelligence Progress](https://intelligenceprogress.com/discoveries/smooth-poincare-conjecture-4d), [CryptoSlate](https://cryptoslate.com/openais-proof-against-a-major-four-dimensional-math-conjecture-passes-independent-verification/); [W] (cites Nature d41586-026-03994-0, not opened) |
| O3 ★ | 24 Nov 2026 | ω = 9/4 + o(1), element-distinctness circuit bounds, strongly polynomial LP, a "polynomial Hirsch" row whose cited paper is titled "Superpolynomial graph diameter…", Strassen spectrum geometry | Internal model | 111-page paper plus Lean (ω); working papers | **Paper / F-self** | The Wikipedia row's title contradicts the cited paper's title (Hirsch). | [W] |
| O4 | 8 Sep and 26 Oct 2026 | Navier–Stokes existence and smoothness (8 Sep); Yang–Mills existence part (26 Oct); local smoothing (59 pp plus Lean); "ETH is false" | Internal models | Papers; Yang–Mills repo yang-mills-group/OpenAI-YM-20261028 | Navier–Stokes: **Disputed** (priority). Yang–Mills: Wikipedia says it was verified by a team led by David Gross (Shepherding Committee statement, 9 Nov) **[W only, not read]**. | Priority dispute; the verification claim is second-hand. | [W] |
| O5 | Jan–Aug 2026 | Erdős problems (see section 6); **unit distance conjecture counterexample** (20 May; Gowers would have "recommended acceptance" for the Annals); cycle double cover (16 Jul; expositions by Oum and Geelen); ten-proofs (1 Aug: non-sofic group, Ehrhart upper bound, CVP hardness, …); Crouzeix via GPT-5.6 Sol (S. Jin, 27 Jul); Sendov via GPT-5.6 Pro (L. Mazur, 3 Aug; streamlined by Tao) | GPT-5.x / GPT-6 Astra | Papers; openai/ten-proofs (10 Lean files) | Unit distance, Crouzeix (Greenbaum, Townsend and Crouzeix judged it correct; an independent human proof by Lorist and Schwenninger) and cycle double cover: **V-human**. Ehrhart: the Sienicki audit found it "incomplete, possible gaps". Sendov: review pending. | none for the V-human items | [P] [ten-proofs](https://github.com/openai/ten-proofs) (listing); [S] [Quanta 3 Aug](https://www.quantamagazine.org/why-the-legendary-erdos-problems-are-falling-to-ai-20260803/); [W] |

## 3. Google DeepMind

| # | Date | Claim | AI role | Evidence | Verified? | Red flags | Source |
|---|---|---|---|---|---|---|---|
| G1 ★ | 2–3 Dec 2026 | **Cohen–Lenstra for 5-torsion**: average size of Cl[5] for imaginary quadratic fields is 2 (191 pp). Second moment of 3-torsion (70 pp). | Sole author Carlo Pagano steering DeepMind's "Cogentic" agents on internal Gemini 4 (harness by Cai, Gupta, Jiang, Liaw, Mehta, Velegkas, Wang). Aletheia2 rewrote the manuscripts. Results "obtained semi-autonomously". | PDFs in google-deepmind/superhuman/`cohen_lenstra` (not arXiv). Lean was absent on 5 Dec; **two Lean tarballs are now listed** (not built by anyone I can find). | **F-self.** No named outside mathematician has assessed it (MACCUS, 5 Dec). | Lean scope: 3-torsion covers imaginary fields only; `cor_d5_quintic_asymptotic` proves a rescaled limit, not the classical bijection. A sensationalist "261-page proof verified" headline (36kr). | [P] repo listing; [S] [MACCUS](https://maccus.fr/en/deepmind-cohen-lenstra/), [Crypto Briefing](https://cryptobriefing.com/google-deepmind-cohen-lenstra-conjecture-gemini-4/) |
| G2 ★ | 21 Oct 2026 | **Lehmer's problem, high degree** (*directly relevant, see section 5*): irreducible polynomials with Mahler measure **below Boyd's limit point α₁ ≈ 1.255434 for every target even degree 12 ≤ d ≤ 2000** (991 of 995 records from a five-parameter "Generalised Boyd" family); improves 6 published minima (d = 178, 188, 190, 202, 242, 250) | Y. Chervonyi, S. Gukov, T. Luong (DeepMind/Caltech). A Gemini agent (Antigravity, Mathematica, cloud clusters) "prototypes numerical and symbolic solvers… launches parallel searches". | arXiv **2610.30277** (cs.AI, v1 only) plus dataset `mahler_dataset_d10_2000.csv`. No Lean. | **Paper**: computational. Irreducibility via Mathematica, M via `numpy.roots` (floating point); root counts on the circle via Sturm. | **No polynomial below Lehmer's 1.17628.** States "evidence in favor of Lehmer's conjecture". M is computed in floating point, and there are no irreducibility certificates. | [P] [arXiv](https://arxiv.org/abs/2610.30277) (abstract plus part of the HTML) |
| G3 ★ | 24–25 Nov 2026 | VC-dimension of polygon visibility = 6; Hadwiger covering in 3D; unconditional factoring in L[1/3, O(1)] | Gemini 4 "Carbon" (with Aiger, Har-Peled, Žužić); Cogentic | arXiv 2611.31760 plus Lean (sarielhp/vc_vis_6); arXiv 2611.32334 plus Lean; factoring: working paper | **F-self / Paper** | Factoring claim has no outside check. | [W] |
| G4 | Jan–May 2026 | Erdős sweep: 4 solved plus 9 rediscovered (arXiv 2601.22401); 9 of 353 open problems plus 44 of 492 OEIS conjectures (arXiv 2605.22763, "a few hundred dollars" per problem); AlphaEvolve Ramsey lower bounds (arXiv 2603.09172); AlphaProof Nexus | Gemini / AlphaEvolve-like agents | arXiv; Lean for some | Tao wiki grades per problem (section 6) | Rediscoveries | [S] Quanta; [W] |

## 4. Meta and academic groups

| # | Date | Claim | Who / AI | Evidence | Verified? | Red flags | Source |
|---|---|---|---|---|---|---|---|
| M1 | 2 Oct 2026 | 6 papers, 5 on open questions (e.g. a 384-element counterexample to Kida 2024; an ellipsoid-fitting threshold; a 3D evolution-algebra counterexample) | Meta, Muse Spark 1.1/1.2 in the consumer chat. Papers mark which passages AI drafted. | Not identified: no titles or arXiv ids in the coverage | **Paper** | Too little detail to identify or reproduce | [S] [Crypto Briefing](https://cryptobriefing.com/meta-ai-six-papers-open-math-problems/) |
| M2 ★ | 25–28 Oct 2026 | **h1**: a minimal Lean agent loop. PutnamBench 670/672. **8 of 236 open Formal Conjectures problems** proved (a van der Waerden variant of Erdős 138, a variant of Erdős 337, 3 OEIS, an AME(9,10) state, Written on the Wall II #100 and #314). | FAIR (Moalla, Rammal, Patel, Munos, Kempe), using **GPT-5.6 Sol** as prover | arXiv 2610.35962; 9 Lean files (niketp03/atlas-fc-verified); standard axioms | **V-formal** (proof-level) per WhatAIFound; "No independent check is recorded" | The Erdős 138 variant is already implied by Campos–Fox–Schildkraut (Aug 2026); one OEIS item had a 2020 proof sketch. The loop found **misformalised targets**, including a 4D Poincaré variant missing a Hausdorff hypothesis. | [S] [WhatAIFound](https://whataifound.org/finding/2026-09-14-h1-formal-conjectures-open-problems) |
| U1 ★ | early Dec, reported 11 Dec 2026 | **Saari's conjecture (four-body problem)** | A. Mitra and P. Cao (NCSA, Illinois) with Codex, Google Antigravity and Claude Code ("non-stop… about nine days") | github.com/am610/SAARI; project site. No paper. | **Claim/Paper**: no outside mathematician cited | Campus news only; AI cross-checks only | [S] [Daily Illini](https://dailyillini.com/news-stories/science-technology/2026/12/11/ui-researchers-prove-56-year-old-math-conjecture-with-ai/) |
| U2 ★ | 5–6 Dec 2026 | Resolution of singularities in positive and mixed characteristic | **Anonymous**, "Lean-verified", sent for posting by Bhatt and Kollár | math.ias.edu/~bhatt/resolutions (not opened) | **Pending** | Anonymous; AI involvement "Unknown" | [W] |
| U3 | Sep 2026 | Köthe disproof; Ibragimov–Iosifescu disproof; N-conjecture (n = 4); Dittert; eternal domination | T. Adamczewski / Epoch AI with GPT-6 Astra (with Böhmler, Marczinzik, Klostermeyer) | Lean repos github.com/tadamcz/* ; arXiv 2609.07996, 2609.11500 | **F-self** with public Lean | none noted | [W] |
| U4 ★ | 3 Dec 2026 | **Reciprocal perturbation bound** \|log M(XⁿP ± P*) − log M(P)\| ≤ πk²/(n−k), "a uniform Salem–Boyd bound" (*relevant, see section 5*) | Yi Yu (NYU) directing an **automated pipeline** (Claude Opus 5.5, gpt-6.2-sol, gpt-6.2-astra), AI-reviewed | Zenodo 10.5281/zenodo.24775828: PDF plus .tex | **Paper**: "written proof, AI-reviewed, not formalized in Lean; no human peer review" | AI wrote and reviewed it. The PDF filename starts `ext_wikipedia_…`. | [P] [Zenodo](https://zenodo.org/records/24775828) |
| U5 | 2025–Sep 2026 | **"Boyd's conjecture" (Pisot ∪ Salem closed) proved AND Lehmer's conjecture disproved** | M. Amara; no AI stated | arXiv 2509.21402 (French, 31 pp; v1 Sep 2025, v2 30 Sep 2026) | **Claim**: no community acceptance found | An extraordinary claim with no check. **Name clash with our "Boyd's guess"** (section 5). | [P] [arXiv](https://arxiv.org/abs/2509.21402) |
| U6 ★ | 20 Oct 2026 | Relative dynamical Schinzel–Zassenhaus bound for T² − 1 (Dimitrov's method) | A. Cangini; no AI stated | arXiv 2610.28782 (37 pp) | **Paper** | none | [P] [arXiv](https://arxiv.org/abs/2610.28782) |

## 5. Relevance to our problems (Lehmer, Schinzel–Zassenhaus, Boyd's guess, Mahler measure, Pisot/Salem, capacity, abc → heights)

**Bottom line: as of 12 Dec 2026, nobody has publicly claimed our results or anything stronger.** No one claims Boyd's 1985 house bound R^d ≥ θ^{3/2}, a reciprocal-side capacity argument, or a Lehmer or Schinzel–Zassenhaus improvement by AI. Checks made today:

1. **Wikipedia's AI-discoveries list** (edited 11 Dec): no entry on Lehmer, Mahler measure, Salem/Pisot, Schinzel–Zassenhaus, abc or heights. The one "capacity" hit is Dinitz–Garg–Goemans (network flows), which is unrelated. [W]
2. **openai/math `CONTENTS.md`, read in full** (655 kB, 374 family headers): **no** hits for Lehmer, Mahler *measure*, Schinzel, Zassenhaus, house, Boyd, transfinite diameter, logarithmic capacity or Weil height. Near misses:
   - family 153 (Bernoulli convolutions singular at 1/(quartic Salem number));
   - family 087 (the **Mahler volume-product** conjecture, a different "Mahler");
   - family 009 (Bogomolov–Pop, a different "Bogomolov");
   - family 076 (ultraflat Littlewood polynomials). [P]
3. **anthropics/formal-math** (6 projects), **openai/ten-proofs** (10), **google-deepmind/superhuman** (top level): no match. [P] The contents of DeepMind's `aletheia/` and `leap/` folders were not opened.
4. **Web searches** on Lehmer, Schinzel–Zassenhaus and the house with AI or 2026 turned up only the items below.

**Items that touch our area:**
- **G2 (DeepMind, arXiv 2610.30277): the closest.** It is a *construction* side result: small Mahler measure at high degree, accumulating at α₁ from below. It proves no lower bound and finds nothing below Lehmer's number. It says the house bound "would not improve, since Dimitrov's constant already exceeds m(L)". **It does not compete with Boyd's guess.** Its released dataset (996 polynomials, d ≤ 2000) is a free stress test for our reciprocal-side bounds. Those polynomials are about 82% on the unit circle, so their house^d is large, and our bound should hold on them with room to spare. Checking that is cheap. One caveat: their M values are floats.
- **U4 (Yi Yu, Zenodo): same genre as ours. NEAR-CLAIM (a subfamily only).** An AI pipeline, AI-reviewed, no Lean, no human. It is a Salem–Boyd-type perturbation bound for M(XⁿP ± P*), and it does not touch the house. **There are two records four days apart with different constants:**
  - 30 Nov, [zenodo 24700553](https://zenodo.org/records/24700553): π²k²/(2(n−k)), with M > √2 once n ≥ k + 24k².
  - 3 Dec, [zenodo 24775828](https://zenodo.org/records/24775828): πk²/(n−k), with n ≥ k + 10k².

  Neither record mentions the other. That is a version-drift red flag. It is not a competitor, but it is a preview of how our own release will be read. [P, both records]
- **Alfarano, Bianucci, Lalín, Ringeling, arXiv 2608.00615** (1 Aug, v2 13 Nov; published in J. Math. Artif. Intell. 1 (2026)): "Machine learning the arithmetic of **Boyd's Mahler measure conjectures**". It is about Boyd's 1998 identities m(x + 1/x + y + 1/y + k) = r_k L′(E_k, 0), studied with Claude-assisted statistics on 250k values of k. **Not a claim; empirical.** Unrelated to lower bounds, but a **third "Boyd" name clash**. [P]
- **MV2 / Munim, "Lehmer's problem in October 2026"** (GitHub plus dev.to, 14–15 Oct): an AI-agent-written survey with an exact Kronecker test and certified M enclosures in Python. "Nothing here claims progress on the conjecture itself." **Not a claim.** [P]
- **Searches of X, Reddit, Hacker News, Mastodon, Bluesky, Zulip and YouTube** (via web search) for Lehmer, Mahler measure, Salem, Schinzel–Zassenhaus and the house with AI found **no social-media claim or teaser** in our area. Limit: X and Reddit are poorly indexed, and X posts return HTTP 402 to fetches.
- **U5 (Amara, arXiv 2509.21402): a human claim** to prove "Boyd's conjecture" and disprove Lehmer. That "Boyd's conjecture" is **S ∪ T closed**, not our R^d ≥ θ^{3/2}. If it were true, Lehmer would fail, but our house conjecture would not be directly contradicted. No acceptance found. Treat it as noise, but **never write "Boyd's conjecture" unqualified.**
- **U6 (Cangini)**: a human relative dynamical Schinzel–Zassenhaus bound, which confirms that Dimitrov's method is still active. Not AI.
- **A2 (Alpöge abc/Vojta)**: abc with effective constants would give effective height inequalities, but **abc does not imply Lehmer or Boyd**. Small-height questions are a different axis. Moreover, nothing is checkable: no fetched source lists the 41 file names, so we cannot rule out a height-type statement among them. Follow-up: read the Waterloo listing math.uwaterloo.ca/~mrubinst/alpoge_41_statements/ (not opened).
- **Background, not AI:**
  - Dimitrov's Schinzel–Zassenhaus proof (2019);
  - Pritsker's house results for reciprocal integers (arXiv 2101.06710);
  - an old claimed Lehmer and Schinzel–Zassenhaus "proof" (arXiv 1709.03771), which specialists found to contain a "fatal error" (Amoroso, arXiv 1809.10600). This shows the field's prior for such claims. [P search snippets]

**Residual risk.** Labs hold unposted results: Alpöge's 4D results were known to Nature but not posted. Also, about 3,600 of OpenAI's roughly 4,000 attempted problems are not in the release. Silence is therefore not proof that nobody else has the result. Re-check the three lab repos and the Wikipedia list before any release.

## 6. Individuals and the Erdős-problem programme

- **Tao's community wiki** "AI contributions to Erdős problems" uses categories 1(a) AI standalone, 1(b) AI alongside literature, 1(c) AI building on literature, 1(d) AI with humans, plus secondary roles. Statuses: 🟢 full, 🟡 partial, 🔴 incorrect, ⚪ unverified. **It froze on 30 Jun 2026** ("no longer updated"). Visible 1(a) tally: 61 rows (19 🟢, 22 🟡, 9 ⚪, 10 🔴, 1 mixed). Examples:
  - #728 (4 Jan, GPT-5.2 Pro plus Aristotle Lean; Tao: "lowest hanging fruit")
  - #1051 (Aletheia, Lean)
  - #741 and #125 (DeepMind prover, Lean)
  - #619 (Claude Fable 5, Codex, GPT-5.5, Lean)
  - #1196 (GPT-5.4 Pro; paper with Tao, Lichtman, Barreto, Price)

  Rediscovery cautionary case: #333 (Claude Opus 4.5 plus GPT-5.2 Pro, Dec 2025), already in Erdős–Newman 1977. 🔴 entries include #11, #233, #358, #888, #616, #1041, #7 and #848. [P, page truncated at about 40k of 84k characters]
- **Tao on RH (20 Nov blog post)**: ranked that week's three AI results by how "digested" they were, and said the RH proof "appears to use the full power of modern developments on the Langlands program". [S; blog not opened today, recorded in [R]]
- **Quanta (3 Aug 2026)**: Alon: "there is no point anymore". Bloom warns of "100- to 200-page papers" no human has read. [P]
- **Others with AI**: Mazur (Sendov), Jin (Crouzeix), Grinsztajn (Borsuk in dimension 63, GPT-5.5 Pro), Rybin (Dinitz–Garg–Goemans), Turturean (Aaronson–Ambainis), Peng's group (FLT harness), Adamczewski/Epoch (section 4 U3). All [W].

## 6b. Social posts, forums, video, and near-claims (added after the owner's request)

| Item | Date | Source type | Kind | What | Status / note | Source |
|---|---|---|---|---|---|---|
| Alpöge RH note | 20 Nov | social (X) + blog (4-page note) | CLAIM, worded as "we believe": "Together with Claude, I believe we have found a proof of the Riemann Hypothesis" | First appearance of A1 | Lean certified the next day | [S] [Al Jazeera](https://www.aljazeera.com/news/2026/11/21/riemann-hypothesis-has-the-worlds-most-famous-maths-problem-been-cracked); [S] [Science](https://www.science.org/content/article/ai-may-have-solved-math-s-greatest-mystery-can-humans-understand-answer) |
| Alpöge on HN | about 24 Nov | forum (HN, 109 points, quoting his X posts) | — | "I decided to only present Lean". He says the AI write-up "hit 250,000+ pages". Rubinstein's 240-page draft is linked. | Self-description of method | [P] [HN 50620250](https://news.ycombinator.com/item?id=50620250); [S] HN [50589618](https://news.ycombinator.com/item?id=50589618) |
| Masullo GRH (human, no AI) | 20 Nov | blog post by Vakil (AMS president) | NEAR-CLAIM ("current draft") | 12 years of human work, posted the same day as Alpöge | No outside check | [S] [TechCrunch](https://techcrunch.com/2026/11/20/ai-claimed-a-solution-to-the-167-year-old-riemann-hypothesis-and-a-human-did-too/) |
| Holtz conditional RH | 2 Dec | preprint arXiv 2612.03144 (6 pp) | **NEAR-CLAIM (conditional)**: RH follows if a weighted prime-power inequality (Condition A) holds; A is left open | ChatGPT "Astra 6.2 Max" acknowledged for research and writing | Unreviewed | [S] [XenoSpectrum](https://xenospectrum.com/en/riemann-hypothesis-fourth-power-criterion/) (arXiv not opened) |
| Alpöge abc etc. | 7 Dec, 6:21 pm ET | social (X) + stmt-only | **NEAR-CLAIM** (announced, unreleased; "it'll be out soon") | A2 | `sorry` everywhere | [S] see A2; X trending page [x.com/i/trending/2130100297926381861](https://x.com/i/trending/2130100297926381861) (not readable) |
| Alpöge 4D results | before 5 Dec | news (Nature, second-hand) | **NEAR-CLAIM** (obtained, chose not to post) | Similar to O2 | Unposted | [S] via Intelligence Progress; [W] says Lean code released 7 Dec, unconfirmed |
| Yang–Mills, OpenAI + Alpöge/Sussman | 26 Oct; Quanta 9 Dec | preprint + formal (OpenAI shepherd repo) + news | **NEAR-CLAIM**: short-distance construction only; mass gap untouched. Sigma-model mass gap (OpenAI, ~250 pp) is a CLAIM. Alpöge–Sussman ~1,400 pp, short distances only. | Imbrie: step two "a bit of a cop-out"; Dybalski: step one "quite substantial" | Experts checking | [S] [explainx summary of Quanta](https://explainx.ai/blog/ai-yang-mills-partial-solution-quanta-what-is-proved-what-is-not-december-2026) (Quanta not opened) |
| OpenAI "quasi-RH" zero-free region | 6 Oct | preprint (bulk release) | **NEAR-CLAIM** (partial: a boundary pushed to 0.875) | Inside O1 | Unreviewed | [S] [MindStudio](https://www.mindstudio.ai/blog/openai-722-math-proofs-release) |
| Partial BSD (rank ≤ 1), partial Hodge (CM abelian varieties) | 6 Oct | preprint | NEAR-CLAIM (special cases); 3 Hodge-related papers **withdrawn** | Inside O1 | [R]; [S] ProofSearch tracker (JS app, did not render) |
| Google Research: symmetric q-stability | 10–11 Dec | preprint arXiv 2612.11578 + formal (google-research/symmetric-q-stability-lean) + social (Rohan Paul on X) | CLAIM for q ∈ [1/2, 9]; a counterexample at q = 10 | **656,221 Lean files, about 1.78 billion lines, 169.7 GiB**, checked in 30 pieces; mostly machine-generated numerical certificates. Gemini 4 agents in Antigravity; AI not credited as authors. | Lab only; no outside build reported | [S] [AlphaSignal](https://alphasignal.ai/news/google-research-uses-gemini-to-formally-prove-a-170-gib-math-conjecture), [X post](https://x.com/rohanpaul_ai/status/2130803324287062311) (not readable) |
| Gemini weak form of a 1995 sample-compression conjecture ("$344") | late 2026 | news | **NEAR-CLAIM** (the full O(d) form is still open) | — | Page refused fetch (403) | [S] search snippet only |
| Spectral isometry conjecture (Mathieu–Schick 2002) | 28–29 Oct | preprint arXiv 2610.40470 + formal (GitHub Actions log) | CLAIM | Colbrook and Stepaniants (Cambridge). Proof "found by GPT-6 Astra after a sequence of simple prompts"; the paper is "a human digestion". | Authors' Lean only | [S] [MACCUS](https://maccus.fr/en/ai-spectral-isometry-conjecture/) |
| 3D Ghys conjecture | 15 Oct | news (Weibo / ITHome) | CLAIM, "helped prove" | Shanghai AI Lab (Xu Disheng), Shusheng-S2 model; formal check by PKU (Dong Bin, Liu Ruochuan) with SHEAF | No peer review; no Lean | [S] [Trending on Weibo](https://www.trendingonweibo.com/hotwords/chinese-ai-model-ghys-conjecture-proof/) |
| Janisch–Lehéricy probability conjecture (open 23 years) | about 22 Nov | social (X) | CLAIM | GPT-6.2 Astra; Lean on GitHub | Post not readable (HTTP 402); search snippet only | [S] [X](https://x.com/MaximilianJani/status/2126033809342959752) |
| Aaronson–Ambainis | 9 Nov | social (X) | — | Aaronson believes the proof "on a Lean certificate and experts' word". A 5-page human re-proof by three Stony Brook researchers was put on GitHub. | Supports A9 at tier 1 | [S] [X](https://x.com/zaibatsu/status/2119833404929667117) (snippet only) |
| Connes rigidity disproof (OpenAI ten-proofs) | Aug | preprint | CLAIM, **reported invalid**: the AI "silently used a group with an infinite center" | Counterexample to the counterexample | — | [S] arXiv 2608.29595 ("GPT, the Counterexample Machine"; snippet only) |
| Lean Zulip debate | Nov–Dec | forum (Zulip, second-hand) | — | Warnings against presenting a verified Lean artefact as an accepted theorem; tools to map RH's structure | — | [S] [HackerNoon](https://hackernoon.com/beyond-human-grasp-ai-science-and-the-mind); Zulip itself not reached |
| YouTube explainers on RH | 21 Nov – 4 Dec | video (at least 9) | — | Titles: "Machine-Checked, Not Yet Understood", "No Human Has Read the Proof Yet", "passed an independent check" | No new facts; titles only | [S] e.g. [sPei5g-bWkQ](https://www.youtube.com/watch?v=sPei5g-bWkQ), [4tqx9hgDu88](https://www.youtube.com/watch?v=4tqx9hgDu88) |
| Reddit | — | forum | — | No r/math thread found by web search | Not indexed | — |
| Bluesky / Mastodon (mathstodon) | — | social | — | Nothing found by web search | Not indexed | — |

## 6c. Index: every item with source type and claim kind

| ID | First appearance (date, source type) | Kind |
|---|---|---|
| A1 RH | 20 Nov, social + blog note → formal same day | CLAIM (formally certified) |
| A2 abc/Vojta/… | 7 Dec, social + stmt-only | NEAR-CLAIM (announced, unreleased) |
| A3 invariant subspace | 2 Dec, preprint + formal | CLAIM |
| A4 Navier–Stokes (Alpöge–Buckmaster) | 20 Nov, preprint + formal | CLAIM |
| A5 VP ≠ VNP | 23 Nov, preprint + formal | CLAIM |
| A6 3SUM/APSP; ETH; lattices | 5 Oct preprint; 26 Oct preprint; 1 Dec social + preprint | CLAIM ×3 |
| A7 FLT formalisation | 4 Sep, blog + formal | CLAIM (known theorem) |
| A8 Jacobian; zeta 67.25%; S⁶; Hadamard; rank 30/31 | Jul–Aug, social (X) / preprint | CLAIM |
| A9 Aaronson–Ambainis | 6 Nov, preprint + formal | CLAIM |
| O1 bulk release | 6 Oct, preprint ×736 + formal (about half) | CLAIM ×many; NEAR-CLAIM for partial BSD, partial Hodge and quasi-RH; 3 withdrawn |
| O2 4D Poincaré | 4 Dec, preprint + formal (existence only) | CLAIM (formal part) + NEAR-CLAIM ("infinitely many", Khovanov route) |
| O3 ω = 9/4, LP, Hirsch | 24 Nov, preprint (+ formal for ω) | CLAIM |
| O4 Navier–Stokes (OpenAI) | 8 Sep, blog/news | CLAIM (disputed) |
| O4 Yang–Mills | 26 Oct, preprint + formal | NEAR-CLAIM (short-distance only) |
| O5 unit distance, cycle double cover, Crouzeix, Sendov, ten-proofs | May–Aug, blog / preprint / formal | CLAIM; Connes rigidity reported invalid |
| G1 Cohen–Lenstra 5-torsion | 2–3 Dec, preprint (GitHub) → formal later | CLAIM (p = 5); 3-torsion second moment is a bound; 7-torsion NEAR-CLAIM (announced, unfinished) |
| G2 Lehmer high degree | 21 Oct, preprint + dataset | CLAIM (constructions); explicitly not a Lehmer claim |
| G3 VC-dim 6, Hadwiger 3D, factoring L[1/3] | 24–25 Nov, preprint (+ formal) | CLAIM |
| G4 Erdős sweep, AlphaEvolve Ramsey | Jan–May, preprint | CLAIM (per problem) |
| q-stability | 10–11 Dec, preprint + formal + social | CLAIM (q ∈ [1/2, 9]) |
| M1 Meta six papers | 2 Oct, blog/news | CLAIM (unidentified) |
| M2 h1 | 25–28 Oct, preprint + formal | CLAIM ×8 |
| U1 Saari | early Dec, news + repo | CLAIM |
| U2 resolution of singularities | 5–6 Dec, preprint (posted by Bhatt) | CLAIM (anonymous) |
| U3 Epoch / Astra set | Sep, preprint + formal | CLAIM |
| U4 Yi Yu (two records) | 30 Nov and 3 Dec, preprint (Zenodo) | NEAR-CLAIM (subfamily) |
| U5 Amara | Sep 2025 / Sep 2026, preprint | CLAIM (human, unaccepted) |
| U6 Cangini | 20 Oct, preprint | CLAIM (human) |
| Holtz | 2 Dec, preprint | NEAR-CLAIM (conditional RH) |
| Masullo | 20 Nov, blog (Vakil) | NEAR-CLAIM (human draft) |
| Spectral isometry | 28–29 Oct, preprint + formal | CLAIM |
| Ghys 3D | 15 Oct, news | CLAIM |
| Janisch | about 22 Nov, social | CLAIM |
| 1995 sample compression | late 2026, news | NEAR-CLAIM (weak form) |
| Alfarano et al. (Boyd's Mahler-measure identities) | 1 Aug, preprint → paper | neither (empirical) |

## 7. Trust ranking (highest first)

1. **Independently verified by humans** (outside experts checked it, or there is an independent human proof): Crouzeix (Jin/GPT-5.6; Lorist–Schwenninger independent proof); zeta zeros 67.25% (Lamzouri); Jacobian counterexample (explicit map, checked by several mathematicians); unit distance counterexample (Gowers, Tao); cycle double cover (Oum, Geelen expositions); Aaronson–Ambainis (independent exposition); Erdős 🟢 Lean entries.
2. **Formally certified by an outside party, with statement fidelity checked by humans**: **RH** (Lean FRO plus Mathlib Initiative; many kernels; but the mathematics is unrefereed and the `anyGeometry := True` dispute is open); FLT formalisation (comparator against Mathlib, Buzzard); 4D Poincaré, *existence of one exotic S⁴ only* (Is It Solved build; Ren on the statement).
3. **Formal proof public, rebuilt by the lab or a tracker, statement fidelity not independently confirmed**: invariant subspace (12 listed deviations); h1's eight problems; VC-dim 6; Hadwiger 3D; VP ≠ VNP; Epoch/Astra Lean set; GRH beyond RH (Dirichlet only).
4. **Lean claimed but not rebuilt by outsiders**: Cohen–Lenstra (tarballs just appeared); ω = 9/4; 3SUM/APSP; ETH; resolution of singularities (anonymous).
5. **Paper only**: Navier–Stokes (both, disputed priority); Yang–Mills existence (verification only second-hand); lattice quantum algorithms; L[1/3] factoring; Saari; Meta's six; Yi Yu (Zenodo); DeepMind Lehmer dataset (computational, floats); S⁶.
6. **Claim only / statements only**: Alpöge abc/Vojta/Mordell/Zilber–Pink (`sorry` everywhere); Alpöge's unposted 4D results; Amara (Boyd closed plus Lehmer false).
7. **Withdrawn or shown wrong**: OpenAI's 3 Hodge manuscripts (and 14 revised); Erdős 🔴 entries; OpenAI's Connes rigidity disproof (reported invalid, arXiv 2608.29595 [S]); 1709.03771 (Lehmer, human, "fatal error").

**Items added in section 6b, placed in the tiers above:**
- tier 3: spectral isometry (public Lean by the authors); symmetric q-stability (1.78B lines of Lean, lab-built only);
- tier 4: Ghys 3D (formal check by PKU, as reported);
- tier 5: Holtz (conditional), Masullo (draft), Saari, Janisch (social post only);
- tier 6: Alpöge's unposted 4D results, Gemini's weak 1995 form.

**Near-claims never outrank the full claim they point at.** A conditional or partial result counts only for what it actually proves.

## 8. Lessons for presenting our AI-only results

Each lesson comes from a failure or success seen above.

1. **Put the status line first, in Sernau's style.** For example: "AI-only. No mathematician has read it. Machine-checked parts: X. Numerical parts: Y." The grh-lean README did this and drew no backlash for it. The press attacked releases that left it out (A3's "checked in Lean" overstatement, O2's "passes independent verification" overstatement).
2. **Name the conjecture unambiguously.** Write "Boyd's 1985 house conjecture: house(α)^d ≥ θ^{3/2} for non-reciprocal α". Other texts already use these names for other things:
   - "Boyd's conjecture" means S ∪ T closed (U5);
   - "Boyd's Mahler measure conjectures" means L-value identities (arXiv 2608.00615);
   - "Mahler conjecture" means volume products (O1, family 087).

   A title clash will be misread as an overclaim or a duplicate.
13. **One version, one record.** Yi Yu's two Zenodo records four days apart state different constants and do not cite each other. If we revise, version the same record and keep a changelog.
14. **Label near-claims as such.** Holtz ("if Condition A holds"), the Yang–Mills short-distance step and Alpöge's "out soon" were all reported by some outlets as full solutions. Our conditional results (Theorem T given R4) need the condition in the *title* line, not only in the body.
3. **The statement is the risk, not the proof.** Every live dispute is about *what* was proved: Nielsen's `True` predicate, Poincaré existence-only, Cohen–Lenstra's rescaled limit, h1's misformalised targets, OpenAI's "weaker results". Keep `Challenge.lean` (Mathlib-only imports, written or reviewed by a different session than the prover), use `comparator`, and print axioms. **New:** before release, audit the dependency closure for definitions that are constant `True`, closed by `rfl`, or degenerate witnesses. Schiller's traversal is the model.
4. **Publish a DEVIATIONS file.** Anthropic's ISP `DEVIATIONS.md`, listing 12 paper/Lean gaps, is the most honest artefact in the survey. Our `MERGED.md` section 3 (disagreements) already does this. Keep it in the public release.
5. **Scope every claim to what is checked.** Lean currently covers Theorem J, not J_G. Theorem T is conditional on R4 and on Haliste (second-hand). The d ≤ 40 search uses float pruning. Write each as its own tagged line (P-ref / CERT / LEAN / NUM / COND), as Sutherland scoped "GRH = Dirichlet only".
6. **Never release statements only, and never a batch with unverified items.** Look at A2 (abc, `sorry`) and O1 (3 withdrawn, boycott). Release one result at a time, verified parts first.
7. **"AI-refereed" is not "refereed".** U4 labels itself "AI-reviewed". Ours must say "checked by an independent AI session" every time. MERGED.md already does this, so keep the wording.
8. **One named human expert is worth more than any number of kernels.** The top trust tier is exactly the cases with a Lamzouri, a Greenbaum–Townsend–Crouzeix or an Oum/Geelen. Target one specialist in Mahler measure or Salem numbers for the shortest self-contained piece: the s ≤ 0.748 step, or Theorem T with its 0.8% margin.
9. **Numerics: certify, don't float.** DeepMind's M values come from `numpy.roots`. Our exact BigInt search for d ≤ 21 and Arb balls are already better. Say so, and give survivors with exact certificates.
10. **Check novelty and credit prior conjectures.** #333 and the Erdős rediscoveries embarrassed their authors. Rhin–Wu 2007 already conjectured m(31) and has the d = 29 candidate (see the LIT-FIRSTHAND hand-over). Cite them up front.
11. **Disclose the process**: the models, harness, compute, failed attempts and which passages are AI-drafted. Meta marks drafted passages, and Yi Yu lists the models. The 25 Fields medallists' letter and the AHM attack opacity and attribution, not correctness.
12. **Keep a human-readable proof short.** Critics of RH attack incomprehensibility (Granville, Radziwiłł, Sarnak [W]), not correctness. A 10–20 page write-up beside the Lean is what earns credit.

## 9. Top 10 claims (by significance × evidence), and which matter to us

| Rank | Claim (date) | Who | Evidence | Trust tier (sec. 7) | Matters to us? |
|---|---|---|---|---|---|
| 1 | Riemann Hypothesis in Lean (20 Nov) | Alpöge + Claude; Sernau short version | 17.4M → 76k lines of Lean; certified by the Lean FRO and Mathlib Initiative | 2 (`True`-predicate dispute open) | **Method only**: model for our Challenge, comparator, multi-kernel and axiom pipeline, and for lesson 3's audit |
| 2 | 4D smooth Poincaré false (4 Dec) | OpenAI internal model | 6 manuscripts; Lean for existence of one exotic S⁴ | 2 (existence only) / 5 (rest) | Method: scope discipline (lesson 5) |
| 3 | abc over number fields, Vojta, effective Mordell, … (7 Dec) | Alpöge + colleague + Claude | 41 statement files, all `sorry` | 6 | **Watch**: abc gives effective heights but not Lehmer or Boyd. Read the 41 file names to rule out a height statement. Negative model for release (lesson 6). |
| 4 | Invariant subspace counterexample on ℓ² (2 Dec) | Anthropic / Claude | 5-page paper, Lean, 12 listed deviations | 3 | Method: the DEVIATIONS file (lesson 4) |
| 5 | Cohen–Lenstra 5-torsion (2–3 Dec) | Pagano + DeepMind Cogentic / Gemini 4 | 191 + 70 pp; Lean tarballs just posted | 4 | No (class groups) |
| 6 | FLT fully formalised (4 Sep) | Claude, Peng harness | 13M lines of Lean, comparator | 2 | Method: comparator against a Mathlib statement |
| 7 | OpenAI bulk release (6 Oct) | OpenAI | 736 manuscripts, about 40–50% with Lean; 3 withdrawn | mixed, 1–7 | Checked in full: **no Lehmer, SZ, house or Boyd entry.** Salem appears only in family 153 (Bernoulli convolutions). Negative model for release. |
| 8 | Navier–Stokes blow-up (8 Sep OpenAI; 20 Nov Alpöge–Buckmaster) | both labs | papers; Lean for Alpöge–Buckmaster | 5, disputed | No |
| 9 | VP ≠ VNP (23 Nov) | Anthropic and OpenAI separately | papers plus Lean | 3 | No |
| 10 | Lehmer's problem: M < α₁ for all even d in 12–2000 (21 Oct) | Chervonyi, Gukov, Luong (DeepMind) + Gemini agent | arXiv 2610.30277 plus CSV dataset; floats; no Lean | 5 | **YES, the closest outside work.** Construction side only. No polynomial below Lehmer's number, no house or Boyd's-guess claim. **Not a competitor; use the dataset as a test set.** Cite it. |

**What matters to us, in order:** #10 (the DeepMind Lehmer paper: cite it, and test our bounds on its dataset), #3 (Alpöge abc: confirm that none of the 41 statements is about heights or Lehmer), and #1 and #4 (the verification and presentation pipeline to copy). Off-table but relevant: U4, Yi Yu's AI-pipeline Salem–Boyd perturbation bound (same genre as ours, no conflict), and U5, Amara's unaccepted "Boyd conjecture + Lehmer false" (a name clash to avoid).

## 10. Gaps in this survey

- **Not opened:**
  - Tao's blog posts and the reported ISP walkthrough;
  - the Nature articles;
  - the X posts by Alpöge and Anthropic;
  - Buzzard's blog;
  - the Waterloo listing of the 41 abc statements;
  - Qiuyu Ren's blog;
  - the Bhatt resolution page;
  - DeepMind's `aletheia/` and `leap/` folders;
  - the PDFs and CSV of 2610.30277 and the Zenodo PDF.
- **Social and forum sources**: X posts return HTTP 402 to fetches, so they are cited from search snippets and from press quotes. Reddit, Mastodon, Bluesky and Discord are not indexed by the search tool, and nothing turned up there. Zulip was reached only through secondary reports.
- **Partly read**: Tao's Erdős wiki was cut off at about 40k of 84k characters; Wikipedia's RH article at about 40k of 125k; the HTML of arXiv 2610.30277 at about 40k of 203k.
- **Unconfirmed**: the Dan Roberts "not achieved" statement on Poincaré (one aggregator, probably garbled); the Yang–Mills "verified by Gross's team"; the Tao ISP walkthrough.
- **Dates in secondary sources often disagree** by a day (US vs UTC time zones, arXiv posting vs announcement). Where they did, I used the primary page's date.
