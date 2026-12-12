# LIT-TOOLS-FACTS — source facts for six page-2 board frames

Compiled 2026-12-08 (read-only pass). Every URL below is copied from the named project file; none added. "no URL in files" = the files give none.

## 0. File modification times (`ls -l`, Git Bash, Vilnius time, all 2026-12-08)

| File | Modified |
|---|---|
| rethink/RETHINK-1.md | 16:19 |
| lit/LITMAP.md, lit/refs.bib | 16:20 |
| review/REVIEW-1-lit-core.md | 16:30 |
| research/MATHPOCALYPSE.md, research/TOOLS.md | 16:31 |
| research/ALPOGE.md | 16:32 |
| ledger/LEDGER.md | 16:33 |
| review/REVIEW-1-response.md | 16:39 |
| audit/ADVICE-AUDIT-1.md | 16:42 |
| explore/PRIOR-ART-1.md | 16:45 |
| HANDOFF.md (root; used for RETHINK status) | 16:50 |
| dimitrov/STATUS.md | 16:51 |
| tooling/ADOPTION.md | 17:00 |
| lean/README.md | 17:01 |
| explore/WEYL-FEASIBILITY.md | 17:07 |
| explore/PRIOR-ART-2.md | 17:54 |
| lean/RUNLOG.md | 17:56 |

No RETHINK-2, REVIEW-2 or ADVICE-AUDIT-2 exists (searched rethink/, review/, audit/ and the whole project).

---

## A. Literature: novelty checks

### PRIOR-ART-1 (EXPLORE-1 directions 1–3)

| Claim checked | Verdict | Deciding source(s) |
|---|---|---|
| Dir 1: doubled liar at p=1 is x↦1−x² (= Grim's Emphatic Liar (1−x)², golden-ratio repeller) | **known** (Grim 1993) | Grim 1993 §III https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf (refs.bib: doi 10.1109/91.251925, https://philarchive.org/rec/GRISAC-3) |
| Dir 1: logistic-map liar | **known** (Grim 1993 §V "Fuzzy Logistic", credits Hellerstein) | same PDF |
| Dir 1: escape-time pictures of paradox, compared to Julia/Mandelbrot | **known** (real 2-sentence planes, not complex) | Mar & Grim 1991 https://pgrim.org/articles/patternandchaos.pdf (refs.bib: https://philarchive.org/archive/MARPAC) |
| Dir 1: Julia set of z² = circle; period-2 bulb at c=−1, born at c=−3/4 | **known** (textbook) | https://en.wikipedia.org/wiki/Julia_set · https://en.wikipedia.org/wiki/Mandelbrot_set |
| Dir 1: "Julia set of z²−1 is the basilica" (name) | **unread/unverified** (Wikipedia "Basilica (fractal)" page 404) | — |
| Dir 1: product conjunction for self-referential sentences | **known** (x∧y=xy in print; appendix x₁=x₁³ claim unverified) | Vezerides & Kehagias 2003 https://arxiv.org/abs/cs/0309046 |
| Dir 1: one-parameter liar family p ∈ [0,1] = segment c ∈ [−1,0] of M; "truth-teller's Julia set is the circle"; independent-copies justification | **apparently new** but trivial; overall Dir 1 verdict **known in other words** (high confidence) | absence from searches; main risk: Grim's 1998 book unread |
| Dir 2: Galois = monodromy for parameterised roots | **known** (Harris 1979, Hermite) | Sottile & Yahl survey https://arxiv.org/abs/2108.07905 (Harris itself not read) |
| Dir 2: fixed points colliding = fold bifurcation | **known** | https://en.wikipedia.org/wiki/Saddle-node_bifurcation |
| Dir 2: fuzzy self-ref systems as polynomial equations | **known** | https://arxiv.org/abs/cs/0309046 |
| Dir 2: complex value for the liar | **known** (Spencer-Brown, Kauffman; LITMAP C1, C4, C5) | LITMAP rows (C5: https://mdpi.com/1099-4300/19/7/347) |
| Dir 2: consistent values form a branched cover with Galois monodromy (S₃ for tripled liar); in-range branch point a=8/9 | **partly new** (medium confidence; application new, math classical) | no hit in searches |
| Dir 3: entropy of toral automorphism = log Mahler measure; periodic-point count \|det(Aⁿ−I)\|; Lehmer ⟺ small entropy | **known** | Lind & Schmidt https://arxiv.org/abs/1803.05862 · Lind 2005 https://arxiv.org/abs/math/0303279 |
| Dir 3: Kronecker, Lehmer value, Smyth bound | **known** | https://en.wikipedia.org/wiki/Lehmer%27s_conjecture |
| Dir 3: "least chaotic" / "chaos is quantised" phrasing | **known** (current, Oct 2026) | Chervonyi, Gukov & Luong https://arxiv.org/abs/2610.30277 |
| Dir 3: affine x↦Kx+c same counts as x↦Kx | known-standard, no source found; to be proved in write-up | — |
| Dir 3 overall | **known in other words** (high confidence) | above |

PRIOR-ART-1 unread: *The Philosophical Computer* (1998; chapter "The Chaotic and Logistic Liars", no full text found); Hellerstein *Isle of Paradox* 1992; Harris 1979; Everest & Ward 1999; philarchive copies (HTTP 403).

### PRIOR-ART-2 (Dimitrov-constant Conjectures A/B, multi-length hedgehog bound)

| Claim checked | Verdict | Deciding source(s) |
|---|---|---|
| Conj A/B (or anything implying them) is a theorem | **apparently new / not found** (medium; low–medium for geometric-function-theory lit) | Dimitrov 2019 https://arxiv.org/abs/1912.12545 (uses max-length Dubinin bound only); van Ittersum–Ringeling–Zudilin https://arxiv.org/abs/2105.14837; Betsakos–Solynin–Vuorinen https://arxiv.org/abs/2205.08107 (conformal capacity in disk, not this) |
| Akhmedzyanova–Dubinin 1999 geometric-mean star bound | read with damaged extraction; inferred to be a **lower** bound, so not Conj A (Russian reader needed) | https://www.mathnet.ru/eng/ivm590 · https://geodesic.mathdoc.fr/item/IVM_1999_4_a0 |
| Solynin 1998 radial segments | equal lengths only (abstract/snippet only) | https://www.mathnet.ru/eng/sm361 |
| Conj known to fail | **no source says so** (medium) | — |
| (log 2)/4 improved since 2019, or Dubinin named as lossy step | **no improvement found**; adjacent remark only (Dimitrov's condition "not necessarily sharp", Lehmer analogue) | https://arxiv.org/abs/2105.14837; Pritsker https://arxiv.org/abs/2101.06710 (also discards lengths); Habegger–Schmidt https://arxiv.org/abs/2111.01870; Cangini https://arxiv.org/abs/2610.28782; Stankov https://arxiv.org/abs/1806.06424, https://arxiv.org/abs/1811.01295; Persiflage blog https://galoisrepresentations.org/2020/02/10/vesselin-dimitrov-on-schinzel-zassenhaus/ |
| (log 2)/4 binds only for reciprocal α with circle conjugates | **known / confirmed** (high) | Smyth via https://en.wikipedia.org/wiki/Lehmer%27s_conjecture; Dimitrov Thm 6 (arXiv 1912.12545); Pritsker Thm 1 (arXiv 2101.06710) |
| Salem numbers n·log λ ≳ 1.6 (side remark) | **unverified**, no source found | — |

PRIOR-ART-2 unread and why:
- Dubinin, *Condenser Capacities and Symmetrization* (Birkhäuser 2014) §4.4, Cor 4.7 — Springer login redirect. No URL in files.
- Dubinin 2018 chapter "Some unsolved problems about condenser capacities on the plane" — Springer login; https://doi.org/10.1007/978-3-319-70154-7_5. Named "single most likely place" for the open problem.
- Akhmedzyanova–Dubinin 1999 — Russian text and inequality signs lost in extraction.
- Dubinin 1985 (Math. USSR Sb. 52), Baernstein, Haliste — not obtained.
- McKee & Smyth 2021 ch. 4 — Springer login. MathOverflow q/64099 — fetch refused. Cangini Gruyère abstract — TLS error. Philippou thesis — unreadable PDF.
- Recommendation in file: library access / email Dubinin or Solynin; Russian reader; n=4–6 numerics.

---

## B. LITMAP / refs.bib links

Top-5 must-reads (LITMAP "Top 5"):

| Work | Link (from LITMAP or refs.bib) |
|---|---|
| Hájek, Paris & Shepherdson 2000 (E3) | doi:10.2307/2586541 · https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/liar-paradox-and-fuzzy-logic/8E1EA9414B24DF2052D0E5E42EA29282 |
| Restall 1993, Arithmetic and truth in Ł∞ (E2) | https://consequently.org/writing/arithluk/ |
| Bacon 2013 (E6) | doi:10.1007/s11225-012-9373-3 · https://philarchive.org/archive/BACCPA-3 |
| Field 2008 (F5) | https://ndpr.nd.edu/reviews/saving-truth-from-paradox/ (NDPR review; ISBN 978-0-19-923075-4) |
| Gupta & Belnap 1993 (A4) | https://plato.stanford.edu/archives/spr2023/entries/truth-revision/ (SEP, used to verify) |
| Kauffman & Varela 1980 (C3) | no URL in files |
| Kauffman 2017, Iterant algebra (C5) | https://mdpi.com/1099-4300/19/7/347 |
| Abramsky et al. 2015 (H1) | doi:10.4230/LIPIcs.CSL.2015.211 · https://arxiv.org/abs/1502.03097 |
| Runners-up: Roberts 2023 (G3); Popescu–Traytel 2021 (I3) | https://arxiv.org/abs/2110.00239 · https://link.springer.com/article/10.1007/s10817-021-09599-8 |

One representative per cluster:

| Cluster | Representative | Link |
|---|---|---|
| A Revision / dynamical | Grim 1993 (A9) | https://philarchive.org/rec/GRISAC-3 (doi 10.1109/91.251925) |
| B Kripke / grounded | Kripke 1975 (B1) | no URL in files (no B row has a URL) |
| C Imaginary values / LoF | Kauffman 2017 (C5) | https://mdpi.com/1099-4300/19/7/347 |
| D Paraconsistent arithmetic | Priest 1979 LP (D1) | no URL in files (no D row has a URL) |
| E Łukasiewicz / probabilistic | HPS 2000 (E3) | https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/liar-paradox-and-fuzzy-logic/8E1EA9414B24DF2052D0E5E42EA29282 |
| F Substructural | Field 2008 (F5) | https://ndpr.nd.edu/reviews/saving-truth-from-paradox/ |
| G Lawvere / diagonal | Roberts 2023 (G3) | https://arxiv.org/abs/2110.00239 |
| H Quantum / sheaf / complex | Abramsky et al. 2015 (H1) | https://arxiv.org/abs/1502.03097 |
| I Formalized incompleteness | Saitou & Noguchi 2026 (I1) | https://arxiv.org/abs/2609.13780 |
| J Proof-assistant trust | de Moura 2026-10-15 (J2) | https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/ |

Extra:
- Grim 1993 "Chaotic Liar" (tent map, §V): https://pgrim.org/articles/self-referenceandchaosinfuzzylogic.pdf (PRIOR-ART-1); https://philarchive.org/rec/GRISAC-3 (LITMAP/refs.bib).
- Dimitrov 2019, Schinzel–Zassenhaus: https://arxiv.org/abs/1912.12545 (PRIOR-ART-2 only; not in LITMAP or refs.bib).
- Dubinin hedgehog works: not in LITMAP/refs.bib. In PRIOR-ART-2: 2018 chapter https://doi.org/10.1007/978-3-319-70154-7_5; Akhmedzyanova–Dubinin 1999 https://www.mathnet.ru/eng/ivm590; 2014 book and 1985 paper: no URL in files. Hedgehog papers: van Ittersum–Ringeling–Zudilin https://arxiv.org/abs/2105.14837; Betsakos–Solynin–Vuorinen https://arxiv.org/abs/2205.08107.

---

## C. Research files: label → URL

### research/MATHPOCALYPSE.md (timeline 2026-10-06 → 12-08)
- "Mathpocalypse" name, Sky News/Yahoo → https://uk.news.yahoo.com/openai-sparks-mathpocalypse-publishes-full-190300992.html
- Wikipedia "OpenAI bulk release" → https://en.wikipedia.org/wiki/OpenAI_bulk_release_of_mathematical_papers
- Unrelated namesake project → https://github.com/graph-theory-AI/mathpocalypse-project
- 10-06 OpenAI 722 manuscripts / 10-07 withdraws 3, revises 14 → https://retractionwatch.com/2026/10/08/openai-withdraws-preprints-722-manuscripts-unsolved-math-problems/
- 10-07 AHM boycott call → https://the-decoder.com/some-mathematicians-call-for-openai-boycott-after-ai-generated-proofs-flood-their-field/
- 10-12 crypto panic (Fortune) → https://fortune.com/2026/10/12/ai-cryptography-openai-crypto/
- 10-26 local smoothing, Yang–Mills existence, ETH → https://en.wikipedia.org/wiki/List_of_mathematical_discoveries_made_with_artificial_intelligence
- 11-06 Aaronson–Ambainis (Turturean) → https://arxiv.org/pdf/2611.09773
- 11-20 Alpöge RH note + Lean → https://www.scientificamerican.com/article/anthropic-mathematician-claims-to-prove-riemann-hypothesis-most-famous-problem-in-all-of-math/ · https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis
- 11-21 Lean FRO + Mathlib certification → https://leanprover-community.github.io/blog/posts/riemann-hypothesis/ · https://x.com/leanprover/status/2124159121645801562 · https://thenextweb.com/news/lean-mathlib-certify-riemann-hypothesis-proof-alpoge-claude
- 11-21→26 Sutherland record (GRH = Dirichlet only) → https://math.mit.edu/~drew/grh/
- 11-25 Sernau 76k / 300k versions → Wikipedia RH page (above)
- 11-27 Schiller audit → https://arxiv.org/abs/2611.37492
- RH reactions (Maynard, Bridson…) → https://arxiv.org/pdf/2611.38553 · https://arxiv.org/pdf/2611.38669 · https://arxiv.org/abs/2612.00887
- 12-02 invariant subspace (Claude) → https://interestingengineering.com/culture/claude-counterexample-hilbert-space-invariant-subspace-problem
- 12-02/03 Cohen–Lenstra (DeepMind/Pagano) → https://cryptobriefing.com/google-deepmind-cohen-lenstra-conjecture-gemini-4/
- 12-04 smooth 4D Poincaré disproof (OpenAI) → https://thenextweb.com/news/openai-smooth-4d-poincare-conjecture-disproof · https://cryptoslate.com/openais-proof-against-a-major-four-dimensional-math-conjecture-passes-independent-verification/
- 12-07/08 abc / Vojta (Alpöge, statements only) → https://aiweekly.co/alerts/anthropics-alpge-claims-claude-aided-abc-vojta-proofs · https://maccus.fr/en/abc-conjecture-claude/
- 12-05/06 resolution of singularities → Wikipedia list (above), WEAK
- AHM → https://www.ahmath.org/ · https://blog.danromik.com/on-the-ahms-awkward-position-on-rh
- 25 Fields medallists' letter → https://explainx.ai/blog/fields-medalists-ai-math-declaration-openai-2026 (secondary only)
- CNN "Did AI kill math?" 12-08 → https://keyt.com/news/national-world/cnn-other/2026/12/08/did-ai-kill-math-how-the-field-has-changed-forever/
- Palladium "Mathematics Has Been Conquered" 12-05 → https://www.palladiummag.com/2026/12/05/mathematics-has-been-conquered/
- Axios 11-04 / WBUR / Gizmodo → https://axios.com/2026/11/04/ai-math-hope-human-intellect · https://www.wbur.org/onpoint/2026/10/13/ai-steamrolling-math-solve · https://gizmodo.com/nyu-mathematician-embroiled-in-ai-controversy-says-the-machines-have-won-the-game-is-up-2000810605

### research/ALPOGE.md
- Strong PNT is Math Inc./Gauss (citation fix) → https://math-inc.github.io/strongpnt · https://aiwiki.ai/wiki/math_inc_gauss
- abc/Vojta X post + statements-only tarball → https://x.com/__alpoge__/status/2130080183470411888 · https://maccus.fr/en/abc-conjecture-claude/ · https://explainx.ai/blog/levent-alpoge-abc-conjecture-vojta-claude-lean-statements-only-claimed-vs-verified-december-2026
- Sernau grh-lean → https://github.com/lsernau/grh-lean
- Lean FRO joint statement → https://leanprover-community.github.io/blog/posts/riemann-hypothesis/
- Sutherland verification → https://math.mit.edu/~drew/grh/
- Xena checklist 11-12 → https://xenaproject.wordpress.com/2026/11/12/and-the-proof-is-checked-in-lean/
- Four-page note → https://alpo.ge/remark.pdf
- RH page / TechCrunch → https://en.wikipedia.org/wiki/Alp%C3%B6ge's_proof_of_the_Riemann_hypothesis · https://techcrunch.com/2026/11/20/ai-claimed-a-solution-to-the-167-year-old-riemann-hypothesis-and-a-human-did-too/
- Bio → https://en.wikipedia.org/wiki/Levent_Alp%C3%B6ge · https://officechai.com/stories/levent-alpoge-riemann-hypothesis/ · https://www.scientificamerican.com/article/who-is-levent-alpoege-the-reclusive-genius-behind-ais-math-conquest/
- Navier–Stokes (Buckmaster) → https://github.com/tristanbuckmaster/navier-stokes/
- Jul 2026 Jacobian claim → https://e.vnexpress.net/news/tech/personalities/meet-levent-alpoge-the-elusive-princeton-phd-tackling-longstanding-math-problems-with-ai-5151996.html
- Harvard thesis / PhD / positions → https://www.eurekalert.org/news-releases/773523 · https://mathgenealogy.com/id.php?id=264243 · https://www.math.harvard.edu/people/alpoge-levent · https://alpo.ge/
- "Legions of Claude agents" (method) → https://hexagonmath.org/2611.00637

### research/TOOLS.md (practitioners and tools)
- Anthropic FLT run → https://www.anthropic.com/research/formalizing-fermats-last-theorem · Buzzard https://xenaproject.wordpress.com/2026/09/04/flt-anthropic-has-beaten-me-to-it/ · Prove2Me https://arxiv.org/abs/2608.28433, https://prove2.me/
- Lean FRO con-leche / `lake check --paranoid` / comparator in core → https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/ · https://lean-lang.org/doc/reference/latest/ValidatingProofs/ · archived comparator https://github.com/leanprover/comparator
- Erdős community (GPT-5.2 Pro → Aristotle) → https://arxiv.org/abs/2601.07421 · https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/ · Tao quote (secondary) https://www.theneurondaily.com/p/ai-cracks-legendary-erdos-problems
- DeepMind "AlphaProof Nexus" → https://arxiv.org/abs/2605.22763 · name (secondary) https://medium.com/@beatwad/alphaproof-nexus-how-deepminds-ai-is-cracking-mathematical-problems-that-have-stumped-humans-for-eccdd2433b84
- Math, Inc. Gauss → https://www.math.inc/gauss · https://github.com/math-inc/strongpnt
- Harmonic Aristotle → https://arxiv.org/abs/2510.01346
- Axiom AxiomProver/AXLE → https://eweek.com/news/axiomprover-solves-open-math-conjecture · https://axios.com/2026/05/26/axiom-ai-math-journal · https://leanprover-community.github.io/archive/stream/219941-Machine-Learning-for-Theorem-Proving/topic/AxiomProver.20solves.20Putnam.202025.html
- Terence Tao → https://academy.openai.com/public/blogs/terence-tao-ai-is-ready-for-primetime-in-math-and-theoretical-physics-2026-03-06 · "used Claude Code" (unverified) https://eu.36kr.com/en/p/4042643106075778
- LeanMarathon / Paper2Lean / Numina Fuse → https://arxiv.org/abs/2606.05400 · https://arxiv.org/abs/2611.26272 · https://arxiv.org/abs/2610.33860
- lean-lsp-mcp → https://github.com/oOo0oOo/lean-lsp-mcp (old copy https://github.com/project-numina/lean-lsp-mcp)
- lean4-skills → https://github.com/cameronfreer/lean4-skills
- LeanArchitect / FLT blueprint → https://arxiv.org/abs/2601.22554 · https://imperialcollegelondon.github.io/FLT/blueprint.pdf
- Hales on Tao's blog → https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/
- Mathlib AI policy → https://mathlib.org/contribute/index.html
- Not fetched → https://arxiv.org/abs/2604.03789

---

## D. TOOLS.md recommendations: adoption state (ADOPTION 17:00, RUNLOG 17:56)

| TOOLS §5 # | Recommendation | State now |
|---|---|---|
| 1 | `lake comparator` + `lake check --paranoid` | **Adopted, weaker mode.** Comparator PASS 42 s (13/13 theorems), negative control REJECTED; `lake check` PASS 48 min 55 s. All `--inadvisably-no-sandbox` (bwrap Linux-only, no WSL). Sandboxed attempt "could not start". **`--paranoid` run: logged with placeholder result `__PARANOID__` — no result recorded yet (in progress or pending).** |
| 2 | Challenge files + comparator.json, frozen | **Adopted** for Starter (4) + ProductLiar (9). Caveat: statement author = prover (written after proofs). LehmerParadox not yet frozen/imported. |
| 3 | lean-lsp-mcp | **Waiting on user's OK** (needs uv; search queries leave machine). |
| 4 | Statement DAG | **Adopted**: `lean/STATEMENTS.md`, 29 declarations, generated. |
| 5 | Mechanical immutability | **Adopted**: `check_frozen.sh` + `FROZEN.sha256`; tamper test caught. |
| 6 | Human audit card | **Needs the user** (~10 min: Defs/*.lean + Challenge docstrings). |
| 7 | lean4-skills | **Waiting on user**; low added value. |
| 8 | Blueprint | **Partly**: `paper` column in STATEMENTS.md; full LeanArchitect not worth it. |
| 9 | External provers | **User decision**; not recommended now. |
| extra | WSL + bubblewrap (sandboxed runs) / Docker | **User decision** (admin, ~11 GB, ~25 min). |
| extra | axioms check all decls, one-command `check_all.sh` | **Adopted**. |

Two outside targets that died:
- **Dimitrov (lean-eval `dimitrov`, Schinzel–Zassenhaus)** — already solved: accepted 2026-09-19 for Ivan Bogatyy (Codex, GPT-6), an "attributed adaptation" of mlgraham's submission. Source: https://raw.githubusercontent.com/leanprover/lean-eval-submissions/refs/heads/main/results/bogatyy.json . Lesson: check `leanprover/lean-eval-submissions` `results/<login>.json` (~90 files, no aggregate) before committing to any lean-eval/AnnalsChallenge problem. (The open-math spin-off, improving Dimitrov's *constant*, stays live: PRIOR-ART-2.)
- **Weyl bound from machine-checked GRH (`annals_dirichlet_weyl_bound`)** — verdict "don't commit weeks to it": the hard step (uniform Lindelöf from GRH) is public in https://github.com/AIOvernight/rh-implies-lindelof, GRH side in https://github.com/lsernau/grh-lean, so it is ~a page of glue; news value gone (Lindelöf-from-RH in ≥4 repos, e.g. https://github.com/finndoolan-m/rh-lindelof; tracker https://github.com/ChatAndBuild/conjectures lists it tier U); high scoop risk. Also makes TARGETS-2 #3 (Lamzouri–Li–Soundararajan) likely taken: https://github.com/ChatAndBuild/conjectures/blob/main/docs/LITERATURE_STATUS.md . Rules: https://github.com/leanprover/lean-eval . Lesson: check results files and GRH-consequence trackers first; reuse of Apache-2.0 code is allowed in practice.

---

## E. Critique files

**What changed since 17:05 Vilnius:** nothing in these files. REVIEW-1-response (16:39), RETHINK-1 (16:19), LEDGER (16:33), ADVICE-AUDIT-1 (16:42) all predate 17:05; no RETHINK-2 or newer review/audit exists. (board/HANDOFF.md marks frame `KnowCritique-rc69`, 17:08, as "Current for review/, rethink/, ledger/".)

**REVIEW-1-response:** 23 findings (1 fatal, 7 serious, 15 minor). Fixed 21, already fixed in P1 2, rejected 0; F5 point 3 and F10 partly rejected. Key: G1 verdict = "S ≅ revision theory → restatement + formalization" (F3); O-4 ill-posed in product topology (F1). LAWVERE.md and COVER.md unchanged.

**LEDGER:** 40 rows. By id prefix: T 7 · M 3 · X 3 · P 4 · D 8 · S 1 · G 5 · W 9. By kind column: framing 13 · definition 9 · trusted code 5 · policy 4 · axiom 3 · metatheory 3 · trusted code+definition 2 · definition/framing 1. By status: open 17 · accepted 11 (+1 "accepted, checked for starter") · mitigated 6 · to-verify 3 · closed 2 (D5/D6). §8 theorem→row map still "_none yet_".

**ADVICE-AUDIT-1:** 41 items: followed 17 · partly 18 · not followed 3 (all board items, queued: Archive page #40, growing findings list #39, Bertin encoding #41) · can't tell 3. Top gaps: those 3; idle agents/unarchived sessions; stale goal in STRATEGY/HANDOFF; Sonnet used for ledger after Opus promised; wins not relayed.

**RETHINK-1's 8 proposals — status per files (HANDOFF.md 16:50, math/, ADOPTION):**

| P | Proposal | Status per files |
|---|---|---|
| P1 | Covering reading of self-reference | **Done**: `math/COVER.md` (16:27); G-1.1 confirmation by user still open (HANDOFF item 12) |
| P2 | Close P-track, write first, time-box O-4 | **Accepted by user** ("Decision 1: yes", "Decision 2: yes, one try on Fable"); WRITEUP.md started; O-4 done (`math/O4.md`) |
| P3 | Proportional verification + computational checks | **Adopted as rule** (HANDOFF §4); comparator confirmed (RUNLOG); explore/*.js checks exist |
| P4 | GL fixed-point uniqueness explains P-track | **Partly**: noted in COVER §6 and FINDINGS F103 |
| P5 | Missing neighbours (half-negation, Yablo, Deutsch CTC) | **Partly**: half-negation added to CORE (Remark 1.2a, R1-F20); Deutsch/Berry-phase lit check pending (HANDOFF item 6) |
| P6 | Cut process overhead / board cadence | **User decided "no, keep the board live"** (audit #21); still listed in HANDOFF item 12 |
| P7 | Re-pick Lean targets | **Pending** (HANDOFF item 7); Lean so far did Starter, ProductLiar, LehmerParadox instead |
| P8 | One outside expert read | **Pending, user decision** (HANDOFF item 12) |
