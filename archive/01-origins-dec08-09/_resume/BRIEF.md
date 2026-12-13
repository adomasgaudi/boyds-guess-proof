# Common brief for archive thread writers (part 1: 8–9 Dec 2026)

Work and report in English.

## Context
AI-only research project. It began 8 Dec 2026 as "Gödel × monodromy" (can Gödel-style self-reference be reread with complex / circle-valued / dynamical truth values?) and, by 9–13 Dec, drifted into Lehmer / Schinzel–Zassenhaus / Dimitrov territory and finally Boyd's guess (house(P)^d ≥ θ^{3/2} for non-reciprocal monic integer P, θ the real root of x³=x+1). The human owner ("Adomas", called "the owner" in the archive — do not use his name) ran an orchestrator Claude session that delegated every task to separate agent sessions. We are writing an archive so a future mathematician can trace each agent's chain of thinking: how each idea arose, what was tried, what failed and why, which decisions were taken.

## Your inputs
- Digest files: `C:\Users\fresh prince\AppData\Local\Temp\claude\s\035941217990\scratchpad\dig\<name>` — one per agent session, lines like `[MM-DD HH:MM] USER/AI/WRITE/EDIT/Bash/SPAWN/MSG/WRAP/EVENT: …`. **All digest timestamps are UTC**; local time (owner's, Vilnius) is UTC+2. File mtimes in the repo are local time. In your output write times as `8 Dec 14:24 UTC`.
  - USER = the brief the agent received (from the orchestrator) or a human message. In the orchestrator sessions, USER lines are the human owner. In worker sessions the first USER is the orchestrator's brief, NOT the owner — unless it quotes "the user's words, verbatim".
  - The header of each digest gives `session=<uuid>` and the full source JSONL path. The model's private thinking is redacted in the raw logs; "thinking" = the agent's visible text, briefs and reports.
- Repo files: `C:\Users\fresh prince\Desktop\coding\godel-monodromy\` (the md artefacts the agents wrote). Read them — they hold the actual math. Do not read anything under `lean/.lake/`.
- If you need more detail than a digest gives, you may stream-read the raw JSONL named in the digest header with a small Python script that reads line by line (never load a whole large file; never `cat` a >2 MB file).

## Rules (hard)
- Write ONLY the new files named in your task, inside `C:\Users\fresh prince\Desktop\coding\godel-monodromy\archive\01-origins-dec08-09\`. Never edit any other file. No git commits. No network / external services. Do not kill any process. Keep RAM use small (one process at a time, stream-read). Heavy Lean/Arb jobs are running on this machine.
- Never invent. Every factual claim gets a source: a repo path (relative to repo root, as a markdown link from the archive file, i.e. `../../explore/X.md`) and/or a session reference `session <first 8 chars of uuid> @ 8 Dec 14:24 UTC`. If the sources are unclear or contradictory, say so explicitly ("unclear from sources").
- Quote short excerpts only (≤ 2 sentences each) of agents' own words to show reasoning.
- Label: the first line under the title of every file must be: `> AI-only, unrefereed research record. Claims below were produced and checked only by AI agents unless marked as the human owner's.`
- Mark the human owner's own words/decisions as **[owner]**. Orchestrator decisions as [orchestrator]. Agent conclusions as [agent: <session title>].
- Math: use plain Unicode/LaTeX-lite, state theorems precisely as the sources state them, including hypotheses and constants. Note the evidence level the source claims (proved on paper / numerically observed / Lean-checked / referee-checked / conjecture).

## Thread file format
```
# <NN> — <Thread title>
> AI-only … (label line)

**Window:** … UTC · **Sessions:** list (title — uuid8) · **Key artefacts:** links

## Question
## Reasoning sequence   (numbered, timestamped steps; who did what, why; short quotes)
## Outcome            (what stood at end of 9 Dec; evidence level)
## Dead ends in this thread   (bullet: what, why it failed, source)
## Decisions in this thread   (bullet: time, who [owner]/[orchestrator]/[agent], what, why, source)
## Open questions handed forward
## Sources             (sessions with full JSONL path; repo files)
```

## Your final reply (to the session that started you)
Keep under 400 words: the file(s) you wrote, 3–5 key findings, and any source gaps. Dead ends and decisions go in the file sections, which the parent will merge.
