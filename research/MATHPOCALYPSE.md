# The "mathpocalypse": AI and mathematics, 2026-10-08 → 2026-12-08

_Compiled 2026-12-08 from web sources. Every item has a date and a link. Tags: **[FACT]** = shown by a primary source or several independent reports; **[CLAIM]** = announced by the party itself and not yet checked by outsiders; **[OPINION]** = reaction or commentary; **[WEAK]** = only from a model summary of a truncated page or from low-quality aggregators. Nothing here is filled in from memory. Sources were read through web fetches on 2026-12-08, and some pages (both Wikipedia articles) were only partly read verbatim._

## Summary (read this)

1. **Riemann Hypothesis, machine-checked.** On 2026-11-20 Levent Alpöge (Anthropic) released a Lean proof of RH (and GRH for Dirichlet L-functions) of about 17 M lines, made with Claude. On 2026-11-21 the Lean FRO and the Mathlib Initiative **certified that the statement and the proof are correct**. **[FACT]** No human-readable proof has passed peer review yet. One preprint questions a trivially true predicate in the dependency chain, and that question is still open. **[CLAIM, open]**
2. **The term itself.** "Mathpocalypse" was first used for **OpenAI's 2026-10-06 dump of 722 AI-written manuscripts on 372–377 open problems**. About half had Lean proofs. 3 were withdrawn within a day (a sign error) and 14 were revised. **[FACT]**
3. **The flood keeps going.** In the week of Dec 2–8, Anthropic claimed a counterexample to the invariant subspace problem, DeepMind and Pagano claimed Cohen–Lenstra 5-torsion, OpenAI claimed a disproof of the smooth 4D Poincaré conjecture, and Alpöge claimed abc and Vojta (only the statements have been posted so far). These are **all claims**. Poincaré has an outside Lean build of the *existence* part only.
4. **Backlash is organised.** The Association for Human Mathematics (founded September; ~1,000–1,200 members by its own count) called the October dump "a demonstration of power" and asked mathematicians to stop working with OpenAI. In September, 25 Fields medallists had signed a warning letter. **[FACT]**
5. **Lesson for this project:** in every big case, the trust question was not "does it compile?". It was **"is the formal statement the intended one, and are the witnesses non-trivial?"** That is exactly this project's Challenge-file rule.

---

## What "mathpocalypse" means

- The name used by press and mathematicians for **OpenAI's 2026-10-06 bulk release** of AI-generated math papers. Later it also covered the wider wave of AI proofs of famous problems. **[FACT]**
  - Sky News (via Yahoo UK, updated 2026-10-08): the announcement "has been described as the 'mathpocalypse'." <https://uk.news.yahoo.com/openai-sparks-mathpocalypse-publishes-full-190300992.html>
  - Fortune, 2026-10-12: The Economist called it "judgment day for mathematics", and others dubbed it "The Mathpocalypse". Fortune's main subject is crypto fears. <https://fortune.com/2026/10/12/ai-cryptography-openai-crypto/>
  - Wikipedia spells it "mathocalypse" and cites a Scott Aaronson blog post, "The Mathocalypse" (2026-10-07), plus The Conversation (2026-10-08). **[WEAK: not fetched; the earliest use I found, but I can't say who coined it]** <https://en.wikipedia.org/wiki/OpenAI_bulk_release_of_mathematical_papers>
- Unrelated namesake: a GitHub pilot project that uses open LLMs to find errors in published math papers. <https://github.com/graph-theory-AI/mathpocalypse-project>

---

## Events, by importance and surprise

### 1. Alpöge–Claude proof of the Riemann Hypothesis (2026-11-20 →)
| Date | Event | Tag | Source |
|---|---|---|---|
| 11-20 | Alpöge posts a short note ("I believe I have, working with Claude, discovered a proof of the Riemann Hypothesis") and a Lean library of ~17 M lines (Wikipedia: ~17.4 M; 175,187 files). Claims RH + GRH. | FACT (release) / CLAIM (scope) | [SciAm](https://www.scientificamerican.com/article/anthropic-mathematician-claims-to-prove-riemann-hypothesis-most-famous-problem-in-all-of-math/), [Wikipedia](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis) |
| 11-21 | **Lean FRO + Mathlib Initiative joint statement:** "We hereby certify that both the statement and the proof of the Riemann Hypothesis are correct." Basis: dozens of reproduced builds; theorem compared with Mathlib's `RiemannHypothesis` via `comparator` and `con-leche --compare`; export checked by several kernels (Lean kernel, con-leche, con-ron). Covers Mathlib's RH, not GRH. | FACT | [Lean blog](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/), [X post](https://x.com/leanprover/status/2124159121645801562), [TNW](https://thenextweb.com/news/lean-mathlib-certify-riemann-hypothesis-proof-alpoge-claude) |
| 11-21 → 11-26 | Andrew Sutherland (MIT) keeps a public record: all modules compile with zero errors, and a sandboxed rebuild gives a byte-identical export. GRH scope is **Dirichlet L-functions only** (not Dedekind/Hecke/automorphic). | FACT | [Sutherland record](https://math.mit.edu/~drew/grh/) via [TNW](https://thenextweb.com/news/lean-mathlib-certify-riemann-hypothesis-proof-alpoge-claude) |
| 11-25 | Luke Sernau (Anthropic) releases cut-down versions: a 76k-line compact one and a 300k-line "readable" one (Apache licence). | FACT | [Wikipedia](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis) |
| 11-27 | Eryk Schiller, arXiv 2611.37492: an independent build and audit. Axioms are only propext/Choice/Quot.sound. He looks at J. L. Nielsen's critique that the geometric witnesses are degenerate and that a predicate on the dependency route is the constant `True`. He finds the certificate is reached but "we do not establish that the geometric certificate is removable", and says the paper "is not a certification of the claimed proof". | CLAIM (critique), open | [arXiv](https://arxiv.org/abs/2611.37492) |
| — | Alpöge on X: "the Lean is full of garbage obviously, but compiles." | FACT (quote) | via [Wikipedia](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis) |
| 12-04 | Clay Institute reportedly says its two-year waiting rule for the prize still applies. | WEAK | Wikipedia summary |
| to 12-07 | No complete human-readable account is published in a journal. Long human write-ups (~665–698 pp, by B. Liu and Y. Li) are reported. | FACT (no journal) / WEAK (write-ups) | [Wikipedia](https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis) |

Reactions **[OPINION]**: Maynard: "a historic milestone" if correct. Bridson (Clay): "an announcement of historic significance". Tao: the first version "appears to use the full power of modern developments on the Langlands program". Nuccio: it "basically contains all number theory produced in the last 50 years". Sutherland: "a human triumph". The AHM: "no human being can reasonably claim to be responsible for, or even to understand, such a document". Sources are the Wikipedia article and SciAm/TNW above. A whole genre of arXiv meta-papers followed, e.g. [2611.38553](https://arxiv.org/pdf/2611.38553), [2611.38669](https://arxiv.org/pdf/2611.38669) and [2612.00887](https://arxiv.org/abs/2612.00887).

### 2. OpenAI's bulk release: the original "mathpocalypse" (2026-10-06)
| Date | Event | Tag | Source |
|---|---|---|---|
| 10-06 | OpenAI posts **722 manuscripts on 372 problems** (Wikipedia: 377 topics) on GitHub (`openai/math`). The model is internal and unreleased; ~3 h per result; ~4,000 problems tried. About half had Lean proofs; some formalisations "appear to prove weaker results" than the papers claim. Named items include partial BSD (rank ≤1), partial Hodge (CM abelian varieties), a quasi-RH zero-free region, unique games, ω≈2.25, and a Hadwiger disproof. | FACT (release) / CLAIM (results) | [Retraction Watch](https://retractionwatch.com/2026/10/08/openai-withdraws-preprints-722-manuscripts-unsolved-math-problems/), [Wikipedia](https://en.wikipedia.org/wiki/OpenAI_bulk_release_of_mathematical_papers) |
| 10-07 | OpenAI **withdraws 3** Hodge-related manuscripts (a sign error broke one argument and two papers that depended on it) and **revises 14**, after "an audit". About 50% of results were released unconfirmed, on its advisory group's advice. | FACT | [Retraction Watch](https://retractionwatch.com/2026/10/08/openai-withdraws-preprints-722-manuscripts-unsolved-math-problems/) |
| 10-07 | The AHM statement calls it "a demonstration of power" and asks mathematicians to "discontinue their work with OpenAI". | FACT | same; [the-decoder](https://the-decoder.com/some-mathematicians-call-for-openai-boycott-after-ai-generated-proofs-flood-their-field/) |
| 10-12 | Crypto panic: an unnamed Johns Hopkins expert: "We might lose public key cryptography". Fortune itself says the papers "don't describe a scary new way to hack", and markets barely moved. | FACT (reporting) / OPINION | [Fortune](https://fortune.com/2026/10/12/ai-cryptography-openai-crypto/) |
| 10-26 | More OpenAI claims: local smoothing (59 pp + Lean); the existence part of Yang–Mills (Wikipedia says an independent team led by David Gross verified it; the mass gap is still open); ETH disproof proposals by OpenAI *and* Anthropic. | CLAIM (Yang–Mills: WEAK-verified) | [Wikipedia list](https://en.wikipedia.org/wiki/List_of_mathematical_discoveries_made_with_artificial_intelligence) |

Reactions **[OPINION]**: Duminil-Copin (Fields): "They have annihilated my field of research." Moshkovitz called one preprint "so horribly written". Townsend (Cornell) expects more errors and says OpenAI should have released the Lean-verified ones first. Sutherland called the withdrawals "the responsible thing" but said mathematicians are "unhappy with how OpenAI has behaved". Gowers was "shocked". Sources: Retraction Watch, Wikipedia, Sky above.

### 3. The December wave: four headline claims in one week
| Date | Claim | Who | Verification status | Source |
|---|---|---|---|---|
| 12-02 | **Invariant subspace problem, negative answer** on Hilbert space: a bounded operator on ℓ² with no non-trivial closed invariant subspaces. A 5-page paper credited to "Claude, Anthropic"; the proof is dated 11-14. | Anthropic (internal model) | Lean development reportedly accepted by the Lean kernel and two external checkers, with no extra axioms. **No outside expert verdict.** Conflicts with the 2023 Enflo and Neville preprints. | [Interesting Engineering](https://interestingengineering.com/culture/claude-counterexample-hilbert-space-invariant-subspace-problem) |
| 12-02/03 | **Cohen–Lenstra 5-torsion**: average size equals 2 (191 pp), plus a 3-torsion second moment (70 pp). Sole author Carlo Pagano; the arguments came from DeepMind's "Cogentic" agents on internal Gemini 4. | Google DeepMind | Lean said to exist, but **not public** as of 12-03. | [Crypto Briefing](https://cryptobriefing.com/google-deepmind-cohen-lenstra-conjecture-gemini-4/) |
| 12-04 | **Smooth 4D Poincaré conjecture disproved**: an exotic 4-sphere. 6 manuscripts plus Lean. OpenAI calls them "raw research data". | OpenAI (internal model) | Is It Solved's independent build (12-05) accepts `smooth_dimension_four_false` with only standard axioms. **The Lean covers only the existence of one exotic S⁴**, not "infinitely many" or the Yamabe claims. Wedrich: "We've just started to look at the details." Alpöge reportedly reached similar results. | [TNW](https://thenextweb.com/news/openai-smooth-4d-poincare-conjecture-disproof), [CryptoSlate](https://cryptoslate.com/openais-proof-against-a-major-four-dimensional-math-conjecture-passes-independent-verification/) |
| 12-07/08 | **abc (over number fields), Vojta, effective Roth/Mordell** (some reports add effective Zilber–Pink): Alpöge and an unnamed colleague, "heavily using Claude", announced on X. He says the key was "the right definition". | Alpöge (Anthropic) | **CLAIM only.** Reports say just a *statements-only* Lean archive is public so far, with no proofs yet and "some garbage" by his own account. No outside check. | [aiweekly](https://aiweekly.co/alerts/anthropics-alpge-claims-claude-aided-abc-vojta-proofs), [MACCUS](https://maccus.fr/en/abc-conjecture-claude/), [Wikipedia list](https://en.wikipedia.org/wiki/List_of_mathematical_discoveries_made_with_artificial_intelligence) **[aggregators]** |
| 12-05/06 | Resolution of singularities in positive/mixed characteristic. | anonymous | pending | Wikipedia list **[WEAK]** |

### 4. Other November claims (all **CLAIM**, from the [Wikipedia list](https://en.wikipedia.org/wiki/List_of_mathematical_discoveries_made_with_artificial_intelligence); entries after 11-06 are **[WEAK]**)
- 11-06: Aaronson–Ambainis conjecture, D. Turturean with a non-public Anthropic model; arXiv + Lean ([arXiv 2611.09773](https://arxiv.org/pdf/2611.09773)).
- 11-20: Navier–Stokes without forcing, Alpöge & Buckmaster, a 79-page working paper; unverified. OpenAI's 09-08 Navier–Stokes claim is also still unverified and its priority is disputed.
- 11-23: VP ≠ VNP over every field (Anthropic and OpenAI, separate papers with Lean).
- 11-24: OpenAI: matrix-multiplication exponent 9/4 (111 pp, Lean), strongly polynomial LP, and the polynomial Hirsch conjecture.
- 11-24/25: Gemini 4 "Carbon": VC-dimension of polygon visibility, 3D Hadwiger covering (arXiv + Lean).
- 12-01: Anthropic: quasi-polynomial quantum algorithms for lattices. **[WEAK]** This one matters for crypto if it is real.

### 5. Organised reactions and commentary
- **AHM** (founded Sept 2026): ~1,200 members by its own site and "more than 1,000" per CNN; members pledge not to work with AI companies or publish AI text. It criticised the RH announcement but accepted researchers' right to use tools. [ahmath.org](https://www.ahmath.org/), [CNN via KEYT, 2026-12-08](https://keyt.com/news/national-world/cnn-other/2026/12/08/did-ai-kill-math-how-the-field-has-changed-forever/). Dan Romik's critique of the AHM's RH stance (body not readable): [blog](https://blog.danromik.com/on-the-ahms-awkward-position-on-rh).
- **25 Fields medallists' letter** (Tao, 2026-09-11, "A Severe Misalignment of AI in Mathematics"; before the window, but it is the backdrop): objects to labs racing on famous problems and to attribution and plagiarism problems; does not reject AI-assisted maths. Some outlets say "28"; most say 25. **[WEAK: secondary only]** e.g. [explainx](https://explainx.ai/blog/fields-medalists-ai-math-declaration-openai-2026).
- **CNN, 2026-12-08**, "Did AI kill math?": Yang-Hui He calls 2026 "perhaps the most impressive year for math since Euclid"; says a small number of AI proofs have been retracted or found wrong. [KEYT](https://keyt.com/news/national-world/cnn-other/2026/12/08/did-ai-kill-math-how-the-field-has-changed-forever/)
- **Palladium, 2026-12-05**, Geoff Anders, "Mathematics Has Been Conquered" **[OPINION]**: estimates OpenAI's Navier–Stokes cost at $10–40 M and Anthropic's RH cost at "closer to $100 million"; calls the proofs "brute force" with "slop". [Palladium](https://www.palladiummag.com/2026/12/05/mathematics-has-been-conquered/)
- Also: Axios, 2026-11-04 (Margalit: AI "freed humans to explore harder concepts") [link](https://axios.com/2026/11/04/ai-math-hope-human-intellect); WBUR On Point, 2026-10-13 [link](https://www.wbur.org/onpoint/2026/10/13/ai-steamrolling-math-solve); Gizmodo: "the machines have won, the game is up" (quoting Buckmaster) [link](https://gizmodo.com/nyu-mathematician-embroiled-in-ai-controversy-says-the-machines-have-won-the-game-is-up-2000810605).
- A Royal Society meeting on AI and maths at the end of October (300 in person, 700 online) is **[WEAK]**: aggregator only.

### 6. Trust infrastructure (already in this repo: `lit/LITMAP.md` J1–J4, `insights/VIDEO-vthcxnTMSe4.md`)
- 2026-10-09: Hales's guest post on Tao's blog about Lean reliability and AI. 2026-10-15: Lean ships verified kernels (`lake check --paranoid`). 2026-11-24: Adem B10's video passes 2 of 5 fake proofs through `lake check` and 5 of 5 through `lake build`, but `comparator` catches all 5. The RH certification (11-21) used exactly these tools: comparator plus multiple kernels.

---

## What was verified vs. disputed vs. retracted

| Item | Status 2026-12-08 |
|---|---|
| RH (Mathlib statement) via Lean | **Verified formally** (Lean FRO/Mathlib certification, many kernels). Not peer-reviewed as mathematics; Nielsen/Schiller's "trivial `True` predicate" question is open. |
| GRH | Only for Dirichlet L-functions, per Sutherland; the joint statement doesn't cover it. |
| Smooth 4D Poincaré disproof | **Existence of one exotic S⁴ formally checked** by an outside build; the rest of the claims are unreviewed. |
| Invariant subspace, Cohen–Lenstra, abc/Vojta, VP≠VNP, ω=9/4, Navier–Stokes ×2 | **Claims.** Cohen–Lenstra's Lean is not public; Navier–Stokes is disputed. |
| Yang–Mills existence (Oct 26) | Wikipedia says an independent team verified it **[WEAK]**. |
| OpenAI Oct dump | **3 withdrawn, 14 revised**; ~half had no Lean at release; some Lean proved weaker statements. |

## What it means for a project like this one

1. **Compiling is not enough; the statement is the risk.** Every live dispute (Nielsen's `True` predicate, OpenAI's "weaker results", Poincaré's Lean covering only existence) is about *what was proved*, not whether the kernel accepted it. This project's `Challenge.lean` rule (statement written by someone other than the prover and checked with `comparator`) is the same method the Lean FRO used to certify RH. Keep it and make it mandatory.
2. **Report the scope honestly.** A results table should say exactly which statement Lean covers, as Sutherland did for GRH. Overclaiming (Cohen–Lenstra "proof" vs "average", "infinitely many" spheres) is what draws fire.
3. **Multiple kernels are now normal practice.** The RH certification used the Lean kernel, con-leche and con-ron. Using `lake check --paranoid` and recording the toolchain is cheap insurance.
4. **Readability is the new bottleneck.** Critics (the AHM, Granville/Radziwiłł per Wikipedia) attack incomprehensibility, not correctness. A short human-readable write-up beside the Lean (this project's WRITEUP/P4) is what earns credit.
5. **Release in small batches, verified first.** OpenAI's bulk dump with half unverified led to retractions and a boycott call. Release only Lean-checked results, one at a time, with a five-question card each.
6. **Novelty risk.** With labs sweeping open problems weekly, check the [Wikipedia list](https://en.wikipedia.org/wiki/List_of_mathematical_discoveries_made_with_artificial_intelligence) and arXiv before claiming any result is new.
