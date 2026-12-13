# Common brief for archive-dec10-11 thread writers (read fully before starting)

Work and report in English.

## Project
AI-only research project (8–13 Dec 2026) on Boyd's guess: house(P)^d >= theta^{3/2} (theta = real root of x^3 = x + 1,
theta^{3/2} = 1.5247026) for every monic irreducible non-reciprocal, non-cyclotomic P in Z[x] of degree d; k = number of roots
inside the unit circle. Repo root: C:\Users\fresh prince\Desktop\coding\godel-monodromy  (call it ROOT).
Two bodies of work: LOCAL = ROOT/explore/BOYD-*.md (Code sessions up to 10 Dec) and COWORK = ROOT/boyd-cowork/ (a Cowork run
from Sat 12 Dec 04:15 Vilnius, then Code sessions from 12 Dec 07:13 Vilnius). ROOT/boyd-cowork/MERGED.md maps the two.
IMPORTANT DATING FACT: although this archive part is called "dec10-11", the f345 / Schur / wedge pipeline was actually built
on 12 Dec (by transcript timestamps); 10 Dec holds the LOCAL precursors; 11 Dec has no Boyd work. Always state TRUE dates.

## Output: an archive for future mathematicians (AI-only, unrefereed)
Archive part folder: ROOT/archive/02-pipeline-dec10-11/  . You write ONLY the files named in your task, inside
ROOT/archive/02-pipeline-dec10-11/threads/ , plus ONE extract file in
C:\Users\fresh prince\AppData\Local\Temp\claude\s\756875400341\scratchpad\extracts\ .
NEVER edit, move or delete any existing project file. Do not commit. Do not send anything to external services / web.
Do not kill any process. Heavy Lean and Arb jobs are running: keep >= 4 GB RAM free, run ONE process at a time,
stream-read big files (never load a 30 MB JSONL into memory at once; never `cat` it whole).

## Tools for transcripts
Transcripts (JSONL, timestamps in UTC; Vilnius local = UTC+2):
- project "C--":  C:\Users\fresh prince\.claude\projects\C--\<id>.jsonl
- project "GM":   C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding-godel-monodromy\<id>.jsonl
- subagents of a session: <project>\<id>\subagents\agent-*.jsonl
Readable dump script (stream-reads):
  python "C:/Users/fresh prince/AppData/Local/Temp/claude/s/756875400341/scratchpad/dump.py" FILE [--from 2026-12-12T05:00] [--to 2026-12-12T09:00] [--grep REGEX] [--max 3000] [--tools]
  Prints `L<line> <UTC ts> <role>/<kind>: text`. Use --grep and time windows to keep output small; pipe to head/grep; write
  big dumps to the scratchpad and read them in parts. user/text entries include messages from orchestrator sessions
  ("cross-session-message"). Reconstruct the line of research ONLY from visible material: assistant replies and reports,
  user/orchestrator messages, tool calls (--tools), and the files the agents wrote. Do NOT read or extract hidden
  model reasoning ("thinking" blocks) from transcripts; the script no longer prints them and you must not bypass that.

## Source-link convention (every claim must carry one)
- Project file: relative markdown link from ROOT/archive/02-pipeline-dec10-11/threads/ , e.g.
  [BOYD-F.md §4](../../../boyd-cowork/explore/BOYD-F.md) ; add "§n" or "line n" (use grep -n for line numbers).
- Transcript: `T:<project>/<first 8 chars of id> L<line> @ <UTC ts>Z` e.g. `T:C--/a0fd4d08 L304 @ 2026-12-10T07:07:39Z`.
  For subagents: `T:GM/454a3a68/agent-a5379dd6 L12 @ ...`.
- In prose, give times as Vilnius local (UTC+2), e.g. "10 Dec 09:07 (UTC+2)". File mtimes on disk are local (UTC+2)
  but many files were re-touched on 12 Dec; trust transcript timestamps and in-file dates over mtimes.

## Rules of honesty
- Never invent. If a step, motive or date is unclear in the sources, write "unclear in sources" and say what is missing.
- Quote short key passages (<= 2 lines each) verbatim in quotation marks with a source link.
- Keep status labels exact, using these words: PROVED-ON-PAPER (one AI session, unrefereed), REFEREED-BY-AI (second AI
  session checked), ARB-CHECKED (interval arithmetic), EXACT-RATIONAL, FLOAT-NUMERICAL, LEAN (machine-checked, say
  which file/theorem and whether sorry-free), REFUTED, OPEN. Note when a file's own summary disagrees with its body.
- Label the archive files: first line after the title must be
  "> AI-only research record, unrefereed. Written 13 Dec 2026 by an AI archivist from the sources linked below."

## Thread file template (one md per thread)
# <Thread title>
> AI-only ... (label line)
**Dates:** ... (true, UTC+2)  **Agents/sessions:** ... **Main files:** ...
## Question            (what was asked, by whom: owner / orchestrator / agent; quote the brief)
## Background going in (what was known/assumed at the start, with links)
## Reasoning sequence  (numbered steps, chronological: idea -> why -> what was tried -> what came out -> next move;
                        include failures and changes of mind; each step with timestamp + source link)
## Key quotes          (5–15 short verbatim quotes with links)
## Outcome             (what was established, with status labels; what stayed open)
## Dead ends           (short list, each with why it failed + link)
## Decisions           (short list: decision, by whom, reason, link)
## Sources             (list of files and transcript ranges used)

## Extract file (for the archivist's DEAD-ENDS.md / DECISIONS.md / RESULTS.md / README chronology)
scratchpad\extracts\<your-agent-name>.md with sections, one item per line:
## TIMELINE        `YYYY-MM-DD HH:MM UTC+2 | event | thread file | source`
## DEAD-ENDS       `- **<name>** | what was tried | why it failed | source`
## DECISIONS       `- **<decision>** | who, when | alternatives | reason | source`
## RESULTS         `- **<statement>** | proof route | certificate / log / code files (relative to ROOT) | status label | source`
## GLOSSARY        `term | one-line definition | file`
## CONTRADICTIONS  (between files, or summary vs body, or vs transcripts)
## TOP FINDINGS    (3 bullets: most important things a mathematician should know from your thread)

Final report to the caller: under 200 words: files written (with sizes), and the 3 top findings.
