# TOOLS — what the most advanced agentic mathematicians use (as of 2026-12-08)

## Summary (read this)

- **The stack that leads is Lean 4 + Mathlib with frontier LLM agents in a multi-agent harness.** Anthropic's FLT run used "dozens of Claude agents" on Prove2Me plus a Claude Code harness ([Anthropic](https://www.anthropic.com/research/formalizing-fermats-last-theorem)). Erdős-problem solvers pair a reasoning model (GPT-5.2 Pro) with a Lean prover (Harmonic's Aristotle) ([arXiv 2601.07421](https://arxiv.org/abs/2601.07421)).
- **What made the big runs work is project state, not more agents.** FLT's first attempt "lost track of the project's state". It worked once it had a **graph of statements, statements kept in separate files from proofs, and a plain-language description of every statement** ([Anthropic](https://www.anthropic.com/research/formalizing-fermats-last-theorem)). Research harnesses add contract-scoped roles: construct / audit / prove / repair ([LeanMarathon](https://arxiv.org/abs/2606.05400)).
- **The verification gold standard is now built into Lean.** Since v4.35.0, `lake comparator` checks a frozen Challenge file, and `lake check --paranoid` rechecks with five kernels ([de Moura](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/), [Lean reference](https://lean-lang.org/doc/reference/latest/ValidatingProofs/)). Experts also demand a **human audit of statements and definitions** ([Hales on Tao's blog](https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/)).
- **The most common failure is mis-formalization, not false proofs** ([Alexeev, Xena](https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/)).
- **For this project:** the plan already has the right verification ideas, and the project is on v4.36.0, so the tools exist. It lacks the agent tooling (Lean LSP over MCP) and a statement-graph project state. Top 3 changes are at the end (§5).

Sources are linked inline. **[P]** = practitioners report doing it (primary or first-hand). **[V]** = vendor or marketing claim, not independently checked. **[S]** = secondary press only.

---

## 1. Who uses what

| Who | Models / agents | Prover / library | Harness | Verification | Evidence |
|---|---|---|---|---|---|
| **Anthropic (Tianyi Peng et al.): Fermat's Last Theorem, Sep 2026** | Internal research model "roughly comparable to Claude Fable 5.1", ~6 B output tokens, dozens of agents | Lean 4 + Mathlib, ~13 M lines, 29,500 theorems used | **Prove2Me** (statement DAG, statements kept in separate files from proofs, plain-language statement descriptions) + a Claude Code multi-agent harness. Human input was short high-level nudges | Only the 3 standard axioms. A comparator matches Mathlib's FLT statement. Buzzard reran the comparator and hand-inspected all non-definition, non-proof code | **[P]** [Anthropic](https://www.anthropic.com/research/formalizing-fermats-last-theorem), [Buzzard](https://xenaproject.wordpress.com/2026/09/04/flt-anthropic-has-beaten-me-to-it/), [Prove2Me paper](https://arxiv.org/abs/2608.28433) |
| **Lean FRO (Joachim Breitner): con-leche verified kernel** | Claude (Fable and Opus), supervised | Lean | not described | Kernel proven consistent; ships in `lake check --paranoid` | **[P]** [de Moura](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/) |
| **Erdős-problem community (Barreto, Alexeev, Sothanaphan, Somani; Tao curates)** | GPT-5.2 Pro for the informal argument → **Aristotle** (Harmonic) for the Lean proof. Aristotle is also rerun to simplify proofs | Lean 4 + Mathlib | Human operator passes text between the two systems | Lean kernel; humans write the informal paper afterwards. Tao calls these "lowest hanging fruit" | **[P]** [arXiv 2601.07421](https://arxiv.org/abs/2601.07421), [Xena guest post](https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/); Tao quote via **[S]** [theneurondaily](https://www.theneurondaily.com/p/ai-cracks-legendary-erdos-problems) |
| **Google DeepMind: AI-driven formal proof search ("AlphaProof Nexus")** | A "most capable agent" plus a basic generate/verify agent; AlphaEvolve used for problem variants | Lean | Subagents under Lean compiler feedback; the user supplies a Lean statement with `sorry` | Lean kernel. Solved 9/353 open Erdős problems and 44/492 OEIS conjectures, at "a few hundred dollars" per problem | **[P]** [arXiv 2605.22763](https://arxiv.org/abs/2605.22763); the name "Nexus" is from **[S]** [Medium](https://medium.com/@beatwad/alphaproof-nexus-how-deepminds-ai-is-cracking-mathematical-problems-that-have-stumped-humans-for-eccdd2433b84) |
| **Math, Inc.: Gauss** | Proprietary agent | Lean 4: strong PNT (~25k lines), sphere packing (~200k lines claimed) | Needs "natural language scaffolding supplied by human mathematicians" | Public repos you can build | **[V]** [math.inc/gauss](https://www.math.inc/gauss), [strongpnt repo](https://github.com/math-inc/strongpnt). Closed beta |
| **Harmonic: Aristotle** | Proprietary; formal + informal reasoning | Lean 4 | Web/API. Fills `sorry`s, autoformalizes | Lean kernel | **[V]** [arXiv 2510.01346](https://arxiv.org/abs/2510.01346). Has "written the majority" of formalized Erdős solutions **[P]** [Xena](https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/) |
| **Axiom Math: AxiomProver + AXLE** | Proprietary | Lean | AXLE = cloud Lean infrastructure | SafeVerify (per Zulip) | **[V]/[S]** [eWeek](https://eweek.com/news/axiomprover-solves-open-math-conjecture), [Axios](https://axios.com/2026/05/26/axiom-ai-math-journal), [Zulip](https://leanprover-community.github.io/archive/stream/219941-Machine-Learning-for-Theorem-Proving/topic/AxiomProver.20solves.20Putnam.202025.html) |
| **Terence Tao** | ChatGPT for code, images, literature search, calculations, testing ideas | Lean to "keep AI honest" | Not described as an agent harness | Lean | **[P]** interview: [OpenAI Academy](https://academy.openai.com/public/blogs/terence-tao-ai-is-ready-for-primetime-in-math-and-theoretical-physics-2026-03-06). The claim that he used Claude Code is **[S] only** ([36kr](https://eu.36kr.com/en/p/4042643106075778)), unverified |
| **Research harnesses (academia)** | Models not stated in abstracts | Lean 4 + Mathlib | **LeanMarathon:** construct/audit/prove/repair agents on one evolving blueprint file; orchestrator then CI-gated DAG rounds. **Paper2Lean:** dependency graph → statement agent → semantic-check-and-repair agent → prover → integration. **Numina Fuse:** orchestrator + specialists + parallel children, with blueprint and dependency-graph views for the human | "Adversarial review" fixes target fidelity **before** proving (LeanMarathon). Semantic check + human review (Paper2Lean) | **[P]** [2606.05400](https://arxiv.org/abs/2606.05400), [2611.26272](https://arxiv.org/abs/2611.26272), [2610.33860](https://arxiv.org/abs/2610.33860) |

Not covered here (sibling files): Levent Alpöge's Lean-only RH/GRH work (`research/ALPOGE.md`) and the Oct–Dec 2026 events (`research/MATHPOCALYPSE.md`).

## 2. Tools in detail

### 2.1 Agent ↔ Lean interface
- **lean-lsp-mcp** (Oliver Dressler, MIT). The canonical repo is [oOo0oOo/lean-lsp-mcp](https://github.com/oOo0oOo/lean-lsp-mcp); [project-numina](https://github.com/project-numina/lean-lsp-mcp) is an older copy. It gives agents goal states, diagnostics, hover, `lean_multi_attempt` (try several tactics at one spot), and search (`lean_leansearch`, `lean_loogle`, `lean_leanfinder`, `lean_state_search`, `lean_hammer_premise`). One command for Claude Code: `claude mcp add lean-lsp uvx lean-lsp-mcp`. External searches are rate-limited to 3 per 30 s. Run `lake build` first. **[P]** (README)
- **lean4-skills** (Cameron Freer, MIT): a Claude Code plugin with `/lean4:` commands (draft, formalize, prove, autoprove, disprove, checkpoint, review, golf …). Checkpoint = build + axiom check + commit. **Prove/autoprove keep declaration headers immutable**; only formalize may change statements. **[P]** ([GitHub](https://github.com/cameronfreer/lean4-skills))
- **Blueprints:** [LeanArchitect](https://arxiv.org/abs/2601.22554) (Avigad, Welleck et al.) generates a LaTeX blueprint and dependency graph from annotations in Lean code. It "exposes latent inconsistencies". FLT (Buzzard) uses a blueprint ([FLT blueprint](https://imperialcollegelondon.github.io/FLT/blueprint.pdf)).
- **Prove2Me** ([site](https://prove2.me/), [paper](https://arxiv.org/abs/2608.28433)): a public collaborative platform; "missions" feed a public library (Formalpedia). No source repo was found.

### 2.2 Verification ladder (Lean's official reference)
From the [Lean reference, Validating a Lean Proof](https://lean-lang.org/doc/reference/latest/ValidatingProofs/) and [de Moura, 2026-10-15](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/), **[P]**:
1. `lake build` with no errors. Does not catch a `sorry` inside a dependency.
2. `#print axioms` ⊆ {propext, Classical.choice, Quot.sound}.
3. `lean4checker --fresh` (replays the .oleans).
4. **Gold standard: `lake comparator`** with a trusted **Challenge** file (statements with `sorry`) and a Solution file; add `--paranoid` in adversarial settings. In core since **v4.35.0**; the standalone [comparator repo](https://github.com/leanprover/comparator) is archived. Its config lists `challenge_module`, `solution_module`, `theorem_names`, `permitted_axioms`, and optionally `definition_names` and `external_kernels`.
5. **`lake check`** (sandboxed recheck with leanchecker) and **`lake check --paranoid`** (official kernel + nanoda, lean4lean, con-leche, con-ron + a hardened-allocator run). This *is* the "second kernel" step.
- This matches the project's video finding that `lake check` caught only 2/5 fakes (`insights/VIDEO-vthcxnTMSe4.md`). `lake check` rechecks the *proof* only; it can't see a wrong *statement*. Only the comparator with an independent Challenge file catches that.
- `Lean.trustCompiler` (native evaluation) was **removed in v4.35.0**, so `native_decide` proofs cannot be checked externally.
- Residual risks the reference names: human error in the Challenge file, sandbox security, and a bug shared by all checkers.
- ⚠ The standalone comparator README needs `landrun` and `lean4export`, and its sandbox notes are Linux-only. **Whether `lake comparator` / `lake check` sandboxing works on Windows is unverified.**

### 2.3 What experts add on top of tooling
- **Hales (on Tao's blog, 2026-10-09):** never believe a proof until the kernel has checked it. A **human audit of the statement and definitions** is required, and "massively easier" than checking the proof. Use the comparator to support that audit. Cross-check with several kernels on different OS and hardware. AI-produced foundations are "dangerous unless carefully audited". **[P]** ([post](https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/))
- **Buzzard on FLT:** reran the comparator himself, and had an agent list every line that is neither a definition nor a proof, then read those (~100 lines; they defined a tactic). **[P]** ([Xena](https://xenaproject.wordpress.com/2026/09/04/flt-anthropic-has-beaten-me-to-it/))
- **Alexeev:** mis-formalization was "more frequent than I had expected". Three kinds: typos (`m ≠ 0` written for `n ≠ 0`), missing hypotheses (an AI found a trivial counterexample), and a human missing an easy solution. **[P]** ([Xena](https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/))
- **Mathlib policy:** disclose AI tools in PRs and add the `LLM-generated` label. Authors must understand all of it. No LLM-written Zulip or GitHub comments. Unsupervised AI code "fails to meet that bar by a large margin". **[P]** ([mathlib.org/contribute](https://mathlib.org/contribute/index.html))

## 3. Practitioners vs marketing

| Reported by practitioners (checkable) | Vendor / press only |
|---|---|
| FLT run: repo public, Buzzard rebuilt it and ran the comparator | Gauss sphere-packing "largest formalization in history" (Math, Inc.) |
| Erdős #728 workflow (GPT-5.2 Pro → Aristotle), arXiv writeup | Axiom "first in mathematical history", 12/12 Putnam (the last 4 solved after the deadline) |
| Lean `lake check --paranoid`, comparator in core (Lean FRO) | Aristotle MiniF2F 90% (Harmonic) |
| DeepMind 9/353 Erdős (arXiv) | "Tao used Claude Code" (36kr only) |
| Tao: "assistants, not peers"; easy Erdős cases are "lowest hanging fruit" | Speed claims for con-leche beyond the blog's numbers |

## 4. Compared with this project (HANDOFF.md, PLAN.md §4)

| Area | Best practice (source above) | This project now | Gap |
|---|---|---|---|
| Verification ladder | comparator + Challenge file, `lake check --paranoid`, human statement audit | All five questions are planned (PLAN §4), but `lean/Challenge/`, `comparator.json` and `RUNLOG.md` don't exist yet. "Second kernel" is left vague | **Medium**: the tools already ship in v4.36.0 (≥ 4.35.0); just use them |
| Statement author ≠ prover | LeanMarathon audit-before-prove; lean4-skills makes headers immutable | Rule written (Q3) | Small: enforce it mechanically (a hook or check that Challenge files are unchanged) |
| Agent ↔ Lean feedback | lean-lsp-mcp (goals, diagnostics, multi-attempt, loogle/leansearch) | Agents run `lake build` (158 s) through the shell | **Large**: slow loop, no goal states, no Mathlib/Foundation search |
| Project state | Statement DAG + plain-language description per statement + statements apart from proofs (Prove2Me) | Markdown hand-offs (HANDOFF, LEDGER with "where used: pending") | Medium: the ledger could *be* the statement DAG |
| Blueprint | LeanArchitect / blueprint linking paper ↔ Lean | `math/CORE.md` is prose, not linked to Lean names | Medium (grows in P2/P3) |
| Roles | construct / audit / prove / repair (LeanMarathon); adversarial review | WS-G adversarial review already planned | Little gap; already close to best practice |
| `native_decide` | Can't be checked externally since v4.35 | Already banned (Q1) | None |
| Mis-formalization hunt | Alexeev's three kinds; AI hunts for trivial counterexamples | "Silly-case hunt" planned | Small: add a `/disprove`-style step (try to prove the negation or find a trivial instance) |
| Prover services | Aristotle, Gauss, AxiomProver | Not used | Optional; each needs sign-up, external upload, user OK |

## 5. Changes, ranked by value ÷ effort

1. **Replace the vague "second kernel" with `lake check --paranoid` and use the built-in `lake comparator`.** High value, low effort. Both ship in Lean ≥ 4.35.0, so v4.36.0 has them ([de Moura](https://leodemoura.github.io/blog/2026-10-15-lean-now-ships-with-verified-kernels/)). This answers open item #9 and makes the `check-lean-claim` install (item #12) largely unnecessary. First check: does sandboxing work on Windows? If not, run it in WSL, or use `--inadvisably-no-sandbox` and record that as a weaker PASS in RUNLOG.
2. **Write `lean/Challenge/*.lean` + `comparator.json` now, from CORE.md, by the reviewer, before any P2 proving**, with a plain-language docstring per definition and a negation/trivial-instance hunt on each statement. High value, low-to-medium effort. It is the step every serious team does first ([LeanMarathon](https://arxiv.org/abs/2606.05400), [Hales](https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/), [Alexeev](https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/)).
3. **Give Lean-writing agents lean-lsp-mcp** (`claude mcp add lean-lsp uvx lean-lsp-mcp`). High value for P2/P3; low effort but **needs the user's OK** (downloads third-party MIT code via uv). It gives goal states, fast diagnostics, `multi_attempt` and loogle/leansearch over Mathlib + Foundation, instead of 158 s builds ([README](https://github.com/oOo0oOo/lean-lsp-mcp)).
4. **Turn the ledger into a statement DAG**: one row per Lean declaration with a plain-language statement, its dependencies and a status, and keep statement files apart from proof files. Medium value, low effort. This is the change that made FLT work ([Anthropic](https://www.anthropic.com/research/formalizing-fermats-last-theorem)).
5. **Make statements immutable for provers mechanically**: a check that `lean/Challenge/` and declaration headers didn't change in a proving session (the lean4-skills rule). Medium value, low effort.
6. **Human audit card:** before G2/G3, the user (or Buzzard-style, an agent listing every non-definition/non-proof line, then a human reads them) signs off on statements and definitions. Medium value, low effort.
7. **Consider lean4-skills** (MIT) for prove/checkpoint/golf loops. Medium value; needs the user's OK; overlaps with the project's own rules.
8. **LeanArchitect blueprint** linking CORE.md ↔ Lean names. Useful once P2/P3 exist; medium effort.
9. **External provers (Aristotle, AxiomProver, Gauss):** low priority. They need sign-up and data upload (user decision), and the project's theorems are small enough for Claude agents plus MCP.

Not verified: Windows support for `lake comparator` / `lake check` sandboxing; exact v4.36.0 release notes; full LeanMarathon/Paper2Lean model details (abstracts only); [arXiv 2604.03789](https://arxiv.org/abs/2604.03789) (fetch failed).
