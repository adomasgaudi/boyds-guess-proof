# Progress board (claude.ai Design canvas)

- URL: https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b
- Artifact slug: `19f537fd-baf6-47e5-a9e5-1a64af31b90c` (made from the Design type `bcd2878f-a88d-4094-a616-8e39d8a5fd8a`)
- Built 2026-12-08 (P0). The content comes from PLAN.md §4–5, lit/LITMAP.md, ledger/LEDGER.md and math/CORE.md (verdict line).

## Files on the canvas (`project/`)
| File | Frame |
|---|---|
| `Lean.dc.html` | TECHNICAL: build state (lean/README.md), theorem status (paper vs Lean), and the full Starter.lean code. Update it when Lean files or CORE theorems change. |
| `Map.dc.html` | CORE overview map (centre of the Now page): placed nodes and lines; frames around it carry the cluster name in their title. |
| `Main.dc.html` | 1 · Status at a glance: workstream cards A–H. Edit the `ws` array in its script (state: done / working / needs / idle). |
| `Timeline.dc.html` | 2 · Phase timeline. Move the "current" flag in `phase(..., true)`. |
| `NeedsYou.dc.html` | 3 · Needs you (blockers). Currently: the Lean install. |
| `Findings.dc.html` | 4 · Key findings: at most 5 rows. |
| `Decisions.dc.html` | 5 · Decisions D1–D7. |
| `Strategy.dc.html` | 6 · Strategy (20,000-mile view), from `STRATEGY.md`. |
| `Agents.dc.html` | 7 · Agents: one row per agent with its status mark, model and task. |
| `ValueSpaces.dc.html` | 8 · S¹ vs ℤ/2 vs [0,1] (CORE §5.1). |
| `Archive.dc.html` | Archive page: finished agents with their output paths, plus a pointer to HANDOFF.md. |
| `ResAlpoge.dc.html`, `ResMathpoc.dc.html`, `ResTools.dc.html` | "Research report" page: one frame per file in `research/` (ALPOGE, MATHPOCALYPSE, TOOLS). Placeholders until those files have content; check them on every update. |
| `Transcript.dc.html` | Archive page: full orchestrator transcript from `archive/TRANSCRIPT.md`, generated verbatim (HTML-escaped), scrolls in Play (`is_interactive`). Regenerate it when the file changes. |
| `canvas.json` | Layout index. Keep every key when you edit it. |

## How to update
1. Read the live file first with `read_file` (slug above, path `project/<file>`). Someone may have edited it by hand.
2. Make small changes with `edit_version` (slug, base_version from `get_artifact`, path `project/<file>`). Replace whole files with `publish_files` (mode `patch`).
3. Style: the "Marks & Channels" design system (https://claude.ai/artifact/91bawBwaVZCX7MgzorSeUW), with its tokens installed at `project/ds/marks-channels/tokens.json`. Square data marks, `cat-1` blue = working/open, ink = done, `context` grey = not started, `cat-4` vermillion = blocker. Model tags: Opus `cat-1`, Sonnet `cat-3`, Fable filled `cat-2` with an ink border. Frames are 1200 or 560 wide and stacked in two columns.

## Pages (since 2026-12-08 14:42 UTC)
1. **Live project map** (id `now`): map, spine, Lean, findings (full FINDINGS.md log, scrolls in Play), value spaces, strategy, running agents.
2. **Research: AI and math today** (`research`): ResAlpoge, ResMathpoc, ResTools.
3. **Knowledge archive** (`archive`): KnowMath (every numbered result + O-4 verdict + open problems), KnowLit (Q1–Q4, clusters, must-reads, explore/*.js), KnowCritique (REVIEW-1, RETHINK-1, ledger, methods). Condensed, not verbatim.
4. **Team and process** (`process`): AgentTimeline (real start/end times), finished agents, decisions, old status, condensed conversation log (full text stays in archive/TRANSCRIPT.md).
6. **Research paper draft (not submitted)** (`paper`): one frame, `Paper.dc.html`, generated from `paper/main.tex` by `node paper/build-html.js <node_modules with mathjax-full@3.2.2>` (also writes `paper/paper.html`). Maths is inline SVG. The canvas caps frames at 8000 px, so the paper is read in Play (it scrolls). To update: edit `main.tex`, rerun the script, read the live `canvas.json`, publish `project/Paper.dc.html` only.

## Generators (scratchpad, re-run to refresh)
- Agent times live in `gen/agents.js` (start = orchestrator launch, end = file mtime or "done" message). `gen/build.js` rebuilds AgentTimeline, Agents and Findings from it plus FINDINGS.md (`findings.json`). `gen/build2.js` rebuilds the Know* frames from `archive.json`.
- Bertin encoding: bar length = minutes, shade = top surprise S of the agent's findings, square size = findings with I ≥ 2, dashed = running, hatched = no findings. Difficulty is not measured.

## Refresh 2026-12-08 15:08 UTC (and a layout change by hand)
- Someone removed pages 3 and 4 in the editor. Their frames now live as copies: the knowledge archive (`KnowMath-aqvo`, `KnowLit-5zxt`, `KnowCritique-rc69`, plus new `KnowExplore`) is on page 2, and team and process (`AgentTimeline-dvew`, `Archive-8e7u`, `Decisions-g1vp`, `Main-wgaa`, `Transcript-jqyo`, plus new `AuditCost`) is at the bottom of page 1. Keep this layout; update the copy files, not the old names. Page 5 (post draft) is owned by another session.
- `Timeline.dc.html` is now DIRECTION (goal, route so far, TARGETS-2 targets, next steps). The P0–P4 spine is retired. `Strategy.dc.html` is now RESULTS (23 outcomes by kind).
- Generators: `gen/build4.js` reads `refresh.json` (a condensed state file made by a fresh agent from HANDOFF/STRATEGY/explore/lean/audit/cost).
