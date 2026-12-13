# TOOLS: outside AI provers, Lean tools and compute for the Boyd project (13 Dec 2026)

Status: research only. Nothing was bought, signed up for, installed or uploaded. No project content was sent
to any outside service (only generic web searches and public pages were read). The owner decides.
AI-written; facts checked against the linked pages on 13 Dec 2026. Prices change, so recheck before paying.
Earlier, broader survey: `research/TOOLS.md` (8 Dec 2026). This file is about our four bottlenecks.

## 0. What "laya" and "jev cousin" most likely mean

No AI math tool called "Laya" exists. The only "Laya" found is an unrelated decision model
([convaiinnovations/laya](https://huggingface.co/convaiinnovations/laya)). Candidates considered:

| Candidate | What it is | Fit |
|---|---|---|
| **Lea** (NYU-led, [arXiv 2611.08849](https://arxiv.org/abs/2611.08849), Nov 2026, NeurIPS 2026) | Open-source "agent backbone" for Lean: LeaChat, LeaOverleaf; LSP, Loogle, SafeVerify wired in | Best sound match ("Lea" ~ "lay-a"). New and open source |
| **Leanstral 1.5** (Mistral, [announcement](https://mistral.ai/news/leanstral-1-5/), Jul 2026) | Free, Apache-2.0 Lean 4 prover model with a free API | Good match for "free" |
| **Aletheia** (Google DeepMind, [arXiv 2602.10177](https://arxiv.org/pdf/2602.10177)) | Math research agent on Gemini Deep Think | Sound match; not public |
| **Aleph Prover** (Logical Intelligence, [page](https://logicalintelligence.com/aleph-prover-final.html)) | Lean prover, top PutnamBench | Not publicly available |
| Lean Copilot / LLMLean / Llama | LLM tactic suggestion in Lean | Weak match |

"jev cousin" is unclear. It could be a typo for "dev", or "Gem(ini)", or "(Alpha)Evolve". All of these mean
"a similar tool".

**Reading chosen:** "an AI Lean prover or assistant such as Lea, Leanstral or Aristotle, or any similar tool,
free or cheap". Math-research AIs (Deep Think, AlphaEvolve and its open copies) are covered too, because
the owner asked about bottleneck 4.

## 1. Ranked recommendations (top 3 first)

Price rule: under €20/month and good means **recommend**. Above €20/month means **ask owner**. Prices exclude
VAT unless marked. Lithuanian VAT is 21 %.

| Rank | Tool | Cost | Bottleneck it helps | Verdict | Exact next step |
|---|---|---|---|---|---|
| **1** | **Free Lean automation we are not using: `grind` (in core Lean v4.36), LeanHammer, `canonical`, plus `lean-lsp-mcp` with local Loogle** | €0 | 1 (medium) | **Recommend** | One agent: add `grind` as the first try before hand proofs (0 of 966 `.lean` files use it today). Then test whether LeanHammer and canonical build against Lean/Mathlib v4.36.0. lean-lsp-mcp still needs the owner's OK from 8 Dec (needs `uv`). Run it with `--loogle-local` and LeanSearch turned off so no query leaves the laptop |
| **2** | **Hourly Linux cloud machine for kernel checks, capped at €20/month: Hetzner Cloud CCX53 (32 vCPU, 128 GB) or OVH r2-120 / r3-128 (120–128 GB)** | €0.46–0.73/h. €20 buys about 23 h of CCX53 or 35 h of r2-120, VAT included | 2 (high), 3 (medium) | **Recommend with a hard €20 cap.** A server that stays on, or more than about 25 h a month: **ask owner** | Owner creates the account (the agent may not). Then an agent writes `lean-team/cloud-check.sh`: create the server, install elan, `lake exe cache get`, build the heavy modules side by side, copy the logs back, **delete the server**. Benchmark one 17 GB module first |
| **3** | **Harmonic Aristotle** (Lean prover service, fills `sorry`s), pilot on trial credits | Trial or promo credits are free. Paid prices are not published: **ask owner** | 1 (medium to high) | **Ask owner.** The terms let Harmonic train on inputs unless you opt out | Owner signs up, turns training off in account settings, and approves which lemma may be sent. Agent runs `aristotle submit` on 1–2 Mathlib-only lemmas that reveal nothing about the research, e.g. a general capacity lemma |
| 4 | Leanstral 1.5 (Mistral), free API or Mistral Vibe | €0 | 1 (low to medium) | **Recommend only after the owner opts out of training.** Otherwise skip | Owner makes a free Mistral account, enables Labs models, and turns training off in the Admin Console. Agent tries it on the same non-sensitive lemma as Aristotle, to compare |
| 5 | OpenEvolve / ShinkaEvolve (open-source copies of AlphaEvolve), run locally | Code free. Tokens: a local model is free, an API model costs money | 4 (medium), 3 (low to medium) | **Recommend** a small pilot with a local or already-paid model | Agent wraps one existing exact LP or test-function search (e.g. `confine_lp.py`) as an evaluator. It runs ShinkaEvolve locally with a model already on the machine, verifies every result exactly, and spends nothing |
| 6 | Gemini Deep Think (Google AI Ultra, $100 or $200 a month) or ChatGPT Pro ($200) | Above €20 | 4 (medium) | **Ask owner** | Only if the owner wants a second "idea" model next to Claude. Try the $100 Ultra tier for one month on the k = 4 / k = 5 gap write-up |
| 7 | Axiom AXLE (cloud Lean checking utilities) | Free | 2 (low) | **Skip for now** | Nothing. It does not fix our RAM problem and uploads code |
| 8 | Math Inc Gauss, AlphaProof (Nexus), Aleph Prover, Aletheia | Waitlist or not public | 1, 4 | **Watch** | Optional: owner applies for Gauss early access ([math.inc/gauss](https://www.math.inc/gauss)) if a big Theorem T formalisation becomes the plan |
| 9 | Open prover models run locally (Goedel-Prover-V2/V3, Kimina, DeepSeek-Prover-V2), Lean Copilot, LLMLean, Lea | Free | 1 (low) | **Skip** | Nothing. See §2 |
| 10 | Vast.ai, Lambda, Hetzner auction boxes | Varies | 2 | **Skip** | Nothing. Vast.ai hosts are untrusted, Lambda is GPU-only, and auction boxes have old slow cores |

## 2. Details by tool

### 2.1 AI provers and Lean tools (bottleneck 1)

**Realistic expectation.** The hard part of Theorem T is missing *library*: capacity, Green functions,
conformal maps, Haliste ([THEOREMT.md](THEOREMT.md) §1). That is likely thousands of lines of new Mathlib-style
theory. Every prover below is good at closing a stated lemma when the background exists. None will build a
missing theory alone, except possibly Gauss, which is closed and needed human outlines. So provers help with
the *leaves* (algebra steps D2–D4, inequality lemmas, small estimates), not with the potential-theory core.

| Tool | What it does | Cost | Integration | Value for us | Risks | Verdict |
|---|---|---|---|---|---|---|
| **`grind`** (core Lean) | SMT-style tactic: congruence closure, linear arithmetic, ring normalisation | Free, already installed | Use as a tactic. Agents try it first | Medium. Zero current use, so cheap wins are likely on algebra glue | None | **Recommend** |
| **LeanHammer** ([repo](https://github.com/JOSHCLUNE/LeanHammer), [paper, ICLR 2026](https://arxiv.org/abs/2506.07477)) | Premise selection (LeanPremise) plus Aesop, Lean-auto and the Duper prover; first general hammer for Lean | Free | Lake dependency. Version match with v4.36 not confirmed | Medium on Mathlib-style goals | A dependency in our build; premise server may be remote, so check | **Recommend a test**, in a scratch project first |
| **canonical** ([paper](https://arxiv.org/abs/2504.06239)) | Type-inhabitation solver; suggests proof terms | Free | Lake dependency | Low to medium (logic and structural goals) | Same as above | Test with LeanHammer |
| **lean-lsp-mcp** ([repo](https://github.com/oOo0oOo/lean-lsp-mcp)) | MCP server: goals, diagnostics, LeanSearch, Loogle, Lean Hammer, state search for Claude Code | Free | `claude mcp add lean-lsp uvx lean-lsp-mcp`; local Loogle needs about 13 GB RAM for indexing | Medium: agents see goals without a full rebuild | Remote search queries reveal lemma names. Use local Loogle and switch remote tools off (`LEAN_MCP_DISABLED_TOOLS`) | **Recommend** (owner's OK from 8 Dec still pending) |
| **Harmonic Aristotle** ([SDK 3.8.0, 10 Dec 2026](https://pypi.org/project/aristotlelib/)) | Fills `sorry`s and proves properties. CLI `aristotle submit … --project-dir`, credit-based. Wrote most formalised Erdős solutions ([Xena](https://xenaproject.wordpress.com/2025/12/05/formalization-of-erdos-problems/)) | Prepaid credits; prices not public. No standing free tier; promo credits expire in 30 days ([terms §9, 26 Oct 2026](https://www.harmonic.fun/legal/terms/)). A secondary report says new users get $500 ([source](https://solanacompass.com/news/harmonics-aristotle-adds-rust-formal-verification-with-solana-programs-a-first-target)), unconfirmed | Upload a project directory (limit 100 MB; skips `.git` and build output). Our `lean/` with Vendor may need trimming. Runs take tens of minutes | Medium to high on stated leaves; best accessible prover | **Privacy:** terms §5.2 give Harmonic a perpetual licence to inputs and let it **train on them unless you opt out** (going forward only). California law, arbitration. Lean/Mathlib version they support may lag v4.36 | **Ask owner** |
| **Leanstral 1.5** ([Mistral](https://mistral.ai/news/leanstral-1-5/), [HF](https://huggingface.co/mistralai/Leanstral-1.5-119B-A6B)) | Apache-2.0 prover, 119B MoE (6.5B active). PutnamBench 587/672, about $4 per problem | API free. Open weights need about 4 GPUs (vLLM), so not our laptop | `vibe --agent lean`, or as a model behind lean-lsp-mcp | Low to medium: competition-strong; research-level unknown | Free Experiment plan **may train on API data**; opt-out toggle exists ([Mistral help](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)) | Recommend only after the opt-out |
| **Lea** ([arXiv 2611.08849](https://arxiv.org/abs/2611.08849)) | Open agent backbone (LeaChat, LeaOverleaf) | Free; repo link not found | It is a harness, like our own Claude Code team | Low: we already have a stronger harness | Unknown models and endpoints | Skip |
| Numina-Lean-Agent ([arXiv 2601.14027](https://arxiv.org/abs/2601.14027)) | Claude Code + Numina-Lean-MCP; Putnam 2025 12/12 | Free code; needs Claude, Gemini, OpenAI and AXLE keys | Ideas to borrow (its MCP tools) | Low to medium | Sends queries to several services | Skip; borrow ideas only |
| Goedel-Prover-V2 / V3, Kimina, DeepSeek-Prover-V2 ([Goedel V2](https://github.com/Goedel-LM/Goedel-Prover-V2), [V3 announcement](https://x.com/parksimon0808/status/2128945025480597656)) | Open-weights whole-proof models. V2 trained on Lean 4.9-era Mathlib; V3 (27B, 4 Dec 2026) says it will be open-sourced | Free | Local GPU. RTX 5060 8 GB fits only the 8B model, quantised | Low: old Mathlib names, competition-style | Private when run locally | Skip (revisit V3 when weights appear) |
| Lean Copilot / LLMLean | Tactic suggestion inside Lean; Lean Copilot lists v4.36 on [Reservoir](https://reservoir.lean-lang.org/@lean-dojo/LeanCopilot/versions) | Free | Lake dependency plus native model | Low: Claude agents already do this better | Big native dependency | Skip |
| Gauss, AlphaProof Nexus, Aleph, Seed-Prover | Strongest closed systems | Waitlist, internal, or not sold | n/a | Possibly high, but unavailable | Full upload of research | Watch |

### 2.2 Kernel time and RAM (bottleneck 2)

The problem: `decide +kernel` modules need 5–17 GB each, the laptop has 30 GB, so builds run one at a time and
get killed (see [HEAVY.txt](HEAVY.txt)). A bigger box lets 6–7 heavy modules build **side by side** (`lake build`
runs modules in parallel when RAM allows). That is where the hours go away. Kernel checking of one declaration
is single-threaded, so per-core speed matters more than core count. A newer AMD EPYC core beats an old Xeon.
Benchmark first.

Prices read live on 13 Dec 2026 (excl. VAT; "incl." = with 21 % VAT):

| Machine | vCPU / RAM | €/hour | €/hour incl. | Hours per €20 | Notes |
|---|---|---|---|---|---|
| Hetzner Cloud **CCX53** | 32 / 128 GB | 0.7267 | 0.88 | about 23 | Dedicated AMD vCPUs, Helsinki or Nuremberg, hourly, no setup fee ([Hetzner](https://www.hetzner.com/cloud/general-purpose/)) |
| Hetzner Cloud CCX63 | 48 / 192 GB | 1.1626 | 1.41 | about 14 | For the integer search too |
| Hetzner Cloud CCX43 | 16 / 64 GB | 0.3766 | 0.46 | about 44 | Only 2× the laptop RAM |
| OVH Public Cloud **r2-120** | 8 / 120 GB | 0.461 | 0.56 | about 36 | Cheapest per GB; older CPUs ([OVH prices](https://www.ovhcloud.com/en-ie/public-cloud/prices/)). €200 trial credit for new accounts |
| OVH r2-240 | 16 / 240 GB | 0.906 | 1.10 | about 18 | |
| OVH r3-128 | 16 / 128 GB | 0.53 | 0.64 | about 31 | Newer generation |
| Hetzner dedicated AX102 | 16 / 128 GB | 0.415 (+€129 setup) or €259/month | | n/a | Strong single-core (7950X3D), but a monthly server: **ask owner** ([Hetzner AX](https://www.hetzner.com/dedicated-rootserver/matrix-ax/)) |
| Hetzner server auction | 128–256 GB from €128–165/month | n/a | | n/a | Old Xeon E5 or i7 cores: slow kernel, **skip** ([auction](https://www.hetzner.com/sb/)) |

Bonus: a Linux box also runs the **sandboxed** `lake comparator` / `lake check --paranoid` (bubblewrap), which
fails on our Windows machine (see `board/page2/LIT-TOOLS-FACTS.md` §D).
Risks: the code goes to a rented server in an EU data centre, with standard GDPR terms. That is not an AI
service and nothing trains on it. Cost risk: a stopped Hetzner or OVH server **still bills**. Only deleting it
stops billing, so the script must delete it. Set a billing alert or limit.
Skipped: Vast.ai (CPU-only offers vary; hosts are strangers, which is a privacy risk; [docs](https://docs.vast.ai/documentation/instances/pricing)),
Lambda (GPU-only, and Lean does not use GPUs), AXLE (a free cloud Lean checker, but no control over RAM or
versions, and it uploads code; [release post](https://axiommath.ai/research/releasing-axle)).

Free, in-house first: kernel memory falls a lot when certificates avoid structural recursion on big
structures. Papers report this (e.g. `Fin.foldl` reduces badly in the kernel ([arXiv 2607.08692](https://arxiv.org/pdf/2607.08692))),
and one 2026 certificate paper needed 143 GiB for full kernel replay ([arXiv 2606.16688](https://arxiv.org/pdf/2606.16688)).
Splitting into one-cell declarations, which T6 already did, is the same lesson.

### 2.3 Heavy numerics (bottleneck 3)

The free stack is already right: python-flint (FLINT/Arb), numpy/scipy (see `tooling/INSTALLS.md`). Additions
worth a look, all free and open source: HiGHS (MIT, fast LP), and SoPlex in exact rational mode (Apache-2.0,
part of SCIP), for LP certificates that need no floating-point trust. The only real gap is cores. The same hourly
cloud box (CCX63: 48 vCPU for about €1.41/h incl. VAT) covers exact integer search bursts under the same €20 cap.

### 2.4 New ideas for the k = 4 / k = 5 gaps (bottleneck 4)

| Tool | Cost | Value | Risk | Verdict |
|---|---|---|---|---|
| **ShinkaEvolve** (Sakana, Apache-2.0, [arXiv 2509.19349](https://arxiv.org/abs/2509.19349)) / **OpenEvolve** ([HF blog](https://huggingface.co/blog/codelion/openevolve)) | Free code; tokens extra. A local model is free and private | Medium. Evolutionary search for auxiliary functions and LP test functions, scored by our exact evaluator. This is the AlphaEvolve pattern that improved bounds in [Georgiev, Gómez-Serrano, Tao, Wagner](https://tagteam.harvard.edu/hub_feeds/3899/feed_items/16691196) | With a cloud model, the evaluator code goes out | **Recommend a local pilot** |
| AlphaEvolve on Google Cloud (GA since [10 Jul 2026](https://cloud.google.com/blog/products/ai-machine-learning/alphaevolve-is-available-for-everyone)) | Price not published; enterprise Google Cloud | Medium | Code goes to Google; enterprise terms | **Ask owner**; low priority, use the open copies first |
| Gemini Deep Think (Google AI Ultra $100 or $200 a month, [Google I/O 2026](https://blog.google/products-and-platforms/products/google-one/google-ai-subscriptions)) | Above €20 | Medium: a second, different reasoner on the gap write-ups, as in the Erdős workflow (GPT Pro, then Aristotle) | Unpublished ideas go to Google; check the consumer data settings | **Ask owner** |
| ChatGPT Pro ($200 a month) | Above €20 | Medium | Same, with OpenAI | **Ask owner** |

## 3. Bottom line

- **Free and do now:** `grind`, LeanHammer and canonical tests, and lean-lsp-mcp with local Loogle. Also a local
  ShinkaEvolve pilot.
- **Cheap, with the owner's account:** an hourly 128 GB Linux box, capped at €20/month. This is the single biggest
  help for the many-hours kernel builds.
- **Owner decides (privacy or price):** Aristotle (best prover we can get, but the terms allow training unless you
  opt out), Leanstral (free, same opt-out), Deep Think or ChatGPT Pro (above €20).
- **No tool closes Theorem T's potential theory.** Provers help with the leaves. The library still has to be
  built (THEOREMT.md).

Not verified: Aristotle's credit prices and the Lean version it supports; whether LeanHammer and canonical build on
v4.36.0; Goedel-Prover-V3 weights; EUR prices for Google AI plans; actual per-core speed of OVH r2/r3 against
Hetzner CCX for Lean (benchmark before choosing).
