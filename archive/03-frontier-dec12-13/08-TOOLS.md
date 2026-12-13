# Thread 8 — Tools and cloud research (TOOLS.md, 13 Dec 08:51–08:58)

AI-only. Research only: **nothing was bought, signed up for, installed or uploaded, and no project content was sent to an outside service** ([lean-team/TOOLS.md](../../boyd-cowork/explore/f345_code/lean-team/TOOLS.md) status). Prices are as read on 13 Dec 2026 and will change. An earlier, broader survey from 8 Dec is [research/TOOLS.md](../../research/TOOLS.md) (archive part 1).

## 1. The request (owner, 08:51)

> "have another opus agent investigate how we could utilise laya (or any other free jev cousin (or even paid if its worth it, we're using 200eur model per month now, so being stingey for a few euro makes no sense, i would say anything below 20eur/mon is a no brainer if its good and anything above 20 ask me)" (`COORD` summary list; spawn at `COORD 06:51Z`)

The coordinator's brief: no purchases, sign-ups or accounts; first work out what "laya" and "jev cousin" mean; evaluate against the project's four bottlenecks — (1) proof search for hard Lean lemmas (e.g. Theorem T's potential theory), (2) kernel time and RAM for `decide +kernel` certificate checks (5–17 GB per module on a 30 GB laptop), (3) heavy numerics, (4) new ideas for the k = 4/5 gaps. Price rule: under €20/month and good → recommend; above → "ask owner" (an **owner decision**, D-O15 in [DECISIONS.md](DECISIONS.md)).

## 2. Findings

- **"Laya"**: no AI maths tool of that name exists. Candidates: **Lea** (NYU-led open-source Lean agent backbone, arXiv 2611.08849), **Leanstral 1.5** (Mistral, free Apache-2.0 Lean prover), Aletheia (DeepMind, not public), Aleph Prover (not public). Reading chosen: "an AI Lean prover or assistant … free or cheap". "jev cousin" is unclear (typo for "dev", "Gem(ini)" or "(Alpha)Evolve"?).
- **Ranked recommendations** (TOOLS.md §1):
  1. **Free Lean automation not yet used (€0)**: `grind` (core Lean v4.36; used in 0 of 966 `.lean` files), LeanHammer, `canonical`, `lean-lsp-mcp` with local Loogle (needs the owner's OK from 8 Dec for `uv`). The coordinator added `grind` to the Lean team brief.
  2. **Hourly Linux cloud machine for kernel checks, hard cap €20/month**: Hetzner CCX53 (32 vCPU, 128 GB, €0.73/h excl. VAT, ≈23 h per €20) or OVH r2-120/r3-128. Lets 6–7 heavy modules build side by side. Owner must create the account; the script must **delete** the server (a stopped server still bills). Also enables Linux-only sandboxed `lake check --paranoid`.
  3. **Harmonic Aristotle**: best available prover, prices unpublished, terms allow training on inputs unless the owner opts out → **ask owner**; pilot only on lemmas that reveal nothing about the research.
  4–10: Leanstral (only after a training opt-out); OpenEvolve/ShinkaEvolve local pilot to search LP test functions, every result verified exactly; Gemini Deep Think / ChatGPT Pro (> €20, ask owner); AXLE (skip: uploads code, no RAM control); Gauss/AlphaProof/Aleph/Aletheia (watch); old open prover models (skip); Vast.ai/Lambda/auction boxes (skip).
- **Bottom line:** "No tool closes Theorem T's potential theory. Provers help with the leaves. The library still has to be built."
- For bottleneck 3 (numerics), the existing stack (python-flint/Arb, numpy/scipy) is "already right"; HiGHS and SoPlex exact-rational mode are optional additions.

## 3. Why it mattered for the frontier

The kernel-time problem became concrete the same morning: the k = 4/5 certificate pipeline in Lean was estimated at "about 850 hours of kernel time if run one at a time, about 250 h for k = 4 and 610 h for k = 5" (`COORD 08:13Z`); the coordinator called this "the strongest case yet for the cloud machine" and asked the owner three times (08:58, 10:13, 10:17; `COORD 06:58Z`, `08:13Z`, `08:17Z`) whether to set up the Hetzner box. **No answer is recorded** before this archive was written ([OPEN.md](OPEN.md)).
