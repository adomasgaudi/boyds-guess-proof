# Sources and citation conventions (archive part 3)

AI-only, unrefereed archive. Written 13 Dec 2026 by an archive session (Claude Opus 5.5) from the files and transcripts listed here. Nothing here was read by a human mathematician.

## 1. Time convention

- All times in this archive are **local time, UTC+2** (the machine's zone), unless marked `Z`.
- Project files (`region.log`, `*.md` status lines, `drive6.log`) already use local time.
- Session transcripts store UTC (`...Z`). A transcript citation `[COORD 2026-12-13T06:30Z]` is 08:30 local.

## 2. Repository files

Links are relative to this folder (`archive/03-frontier-dec12-13/`). Short names used in the text:

| Short name | Path from this folder |
|---|---|
| `f345/` | [`../../boyd-cowork/explore/f345_code/`](../../boyd-cowork/explore/f345_code/) |
| `phase2/` | [`../../boyd-cowork/explore/f345_code/lean-team/phase2/`](../../boyd-cowork/explore/f345_code/lean-team/phase2/) |
| `explain/` | [`../../boyd-cowork/explore/f345_code/explain/`](../../boyd-cowork/explore/f345_code/explain/) |
| `search/` | [`../../boyd-cowork/explore/f345_code/search/`](../../boyd-cowork/explore/f345_code/search/) |
| `handoff/` | [`../../boyd-cowork/explore/f345_code/handoff/`](../../boyd-cowork/explore/f345_code/handoff/) |
| `boyd-stuck/` | [`../../video/explainers2/boyd-stuck/`](../../video/explainers2/boyd-stuck/) |

Key single files: [region.log](../../boyd-cowork/explore/f345_code/region.log) (proof lines), [SEARCH-LOG.md](../../boyd-cowork/explore/f345_code/search/SEARCH-LOG.md), [K4R.log](../../boyd-cowork/explore/f345_code/K4R.log), [drive6.log](../../boyd-cowork/explore/f345_code/search/drive6.log).

## 3. Session transcripts (JSONL)

Folder: `C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding-godel-monodromy\` (outside the repo). Subagent files are in `<session-id>\subagents\agent-<id>.jsonl`.

| Tag used here | File | Who |
|---|---|---|
| `COORD` | `454a3a68-fa6a-4bc0-b79e-2849a30c0de7.jsonl` (34.7 MB) | Coordinator session "Boyd: Theorem F for 3, 4, 5 roots inside". It talked to the owner, spawned every agent below, compacted twice (12 Dec 20:00 and 13 Dec 10:06). Its compaction summary of 13 Dec (`2026-12-13T08:06Z`) lists every owner message verbatim. |
| `SEARCH` | `454a3a68…/subagents/agent-ab7463d20a183200c.jsonl` | Fork S, the exact search (12 Dec 11:16 → still running 13 Dec) |
| `FORK3` | `…/agent-ac0242e26771d5c65.jsonl` | Fork 3, k = 5 downward campaign (75 → 73) |
| `CONF` | `…/agent-a561c2f2da4ef927f.jsonl` | Confinement fork (fc_*) |
| `OPUC` | `…/agent-a217f60bba00d9fb5.jsonl` | k = 4 idea agent OPUC, later the rigorous d = 41 prover |
| `PICK` / `KEYS` / `EQUI` / `GAS` | `…/agent-a42198b2274f9e2b1`, `…-abe9c132923474a4d`, `…-abced0e75cd0c7b31`, `…-a070c461f34a9ac24` | the other four k = 4 idea agents |
| `GAP` | `…/agent-a25bd5c93b3b3894a.jsonl` | Gap-pattern agent |
| `DECKS` | `…/agent-a96582aae5cd4afdd.jsonl` | Narrated presentations agent |
| `INSIGHT` | `…/agent-a426471f18dd479d2.jsonl` | Phase-2 insight agent |
| `CURIO` | `…/agent-a356e6793c37344ce.jsonl` | Curiosity agent |
| `TESTS` | `…/agent-a3c97b0897bd44229.jsonl` | Float-test agent (K4-TESTS) |
| `FABLEA` / `FABLEB` | `…/agent-a8ed3bf73c0140a31`, `…/agent-aeae37adfc65e9b30` | Fable A and Fable B |
| `K4R` | `…/agent-a30b3bb21fd112f23.jsonl` | Theorem R executor |
| `REF` | `…/agent-ae8225944fc0154be.jsonl` | Independent referee of the d = 41 proof |
| `TOOLS` | `…/agent-ace1f507ca15eb92f.jsonl` | Tools research agent |

Other session files of 12 Dec (`6c93cea2…`, `8125a0c8…`, `ae3e27ea…`) are earlier saves of the same coordinator conversation (their subagent folders hold copies of the same fork files); `COORD` is the complete one.

## 4. Limits of the record

- **Agents' private reasoning is not recoverable.** The transcripts contain `thinking` blocks, but every one checked is empty (redacted); for example, Fable A's file has 19 thinking blocks with 0 characters. The "chain of thinking" in this archive is therefore reconstructed from what agents wrote: their md reports, their messages to the coordinator, their scripts and logs, and the order of their file writes.
- **Owner messages** are quoted from the coordinator transcript and from its compaction summary (`COORD 2026-12-13T08:06Z`, section "All user messages"). Some owner messages ("no more numerical number crunching", "brains only from now on") appear only in that summary and in [explain/BRIEF.md](../../boyd-cowork/explore/f345_code/explain/BRIEF.md), not as separate user lines in the stream-read; their wording is taken from those two places.
- Where a source is unclear or two sources disagree, the archive says so (see [OPEN.md](OPEN.md) §5, "Contradictions").
