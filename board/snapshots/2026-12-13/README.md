# Board snapshot, 13 Dec 2026 ~10:45 (AI-only, unrefereed unless marked)

State: proved every k for d ≤ 32 (exact search); k = 2, 3 all d; k = 4 at d = 41 (coupled bound, Arb-proved 10:20, AI referee 10:34: SOUND WITH FIXES) and d ≥ 44; k = 5 d ≥ 75; k ≥ d/3; k = 1; reciprocal. Open: k = 4 at 33–40, 42–43; k = 5 at 33–74. Lean (BoydAssembly2 v25) fully kernel-checks |P(0)| ≥ 2, k ≥ d/3, k = 1 for d ≥ 32, the search for d ≤ 9, k = 2 at d = 32–41; everything else is a stated hypothesis.

| File | What |
|---|---|
| proved-region-k-vs-d.svg | k × d grid (d ≤ 100, >100 column) coloured by proof level, from the scrubber's last step; k ≥ 6 from the search, Smyth and the wedge row |
| lean-progress-per-row.svg | % of each row's logical steps formalised (lean-team/STATUS.md per-row table, before → now) with what is still trusted |
| open-degrees-over-time.svg | open degrees (d ≤ 100) per row k = 1..5 over the scrubber's 81 steps |
| lean-coverage-over-time.svg | share of (k, d) cells (k = 1..5, d ≤ 100) in Lean / fully kernel-checked, k = 3 stages in the kernel, 9 milestones from STATUS.md |
| agents-over-time.svg | Claude Code log files with ≥ 1 event per local hour (sessions and subagents, all projects; background Lean/Arb jobs not counted) |
| data.json | every series behind the graphs |
| HistoryGraphs-1213.dc.html | copy of the new artboard on the design board (artifact 5f8d92f4…) |
| build.py, agents_hourly.py | the generators (paths point at a session scratchpad; kept for the record) |

Sources: scrubber data on artifact 5f8d92f4-1d59-426d-996d-a089dd252a25; f345_code/lean-team/STATUS.md, K45CERTS.md, T6.md, TREES.md, AUDIT.md; K4-OPUC-REFEREE.md; region.log; search/SEARCH-LOG.md. "14 of 48" k = 2 certificates comes from the coordinator's 10:45 state (T6.md said 13 at its last write).
