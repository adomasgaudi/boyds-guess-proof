# Common brief for archive part 4 (Lean) helpers — read fully before starting. Work and report in English.

## Project
AI-only, unrefereed research project (8–13 Dec 2026) on Boyd's guess: house(P)^d ≥ θ^{3/2}, θ the real root of
x³ = x + 1, for every non-reciprocal monic integer polynomial P of degree d with k roots inside the unit circle.
On 12 Dec evening the owner asked for "the Lean proofs for what we have"; a 10-agent Lean team (T1–T10, then
integrator T10b) built `lean/GodelMonodromy/BoydTeam/**` and `lean/GodelMonodromy/BoydAssembly2.lean` (v1→v25);
an auditor kept `lean-team/AUDIT.md`; phase 2 (architect, rewriters R1–R5d, graders G1/G2, INSIGHT, CURIOSITY,
ROUCHE, BEAUTY) built the clean tree `lean/GodelMonodromy/BoydClean/**`.

We are writing a research ARCHIVE so a future mathematician can trace every agent's chain of thinking: how each
idea arose, what was tried, what failed and why, which decisions were taken, step by step up to today's complete
and partial Lean proofs. Archive root: `C:\Users\fresh prince\Desktop\coding\godel-monodromy\archive\`; this part
is `archive/04-lean/`.

## Hard rules
- Write ONLY the new files you are assigned, inside `archive/04-lean/`. Never edit or create any other file in the
  repo (scratch work goes to `C:\Users\fresh prince\AppData\Local\Temp\claude\s\364031675911\scratchpad\work\<your-tag>\`).
- Do not build or run Lean, do not run numerical programs. Do not kill any process. Do not commit. Do not send
  anything to external services / the web.
- Heavy Lean and Arb jobs are running: keep ≥ 4 GB RAM free; use ONE process at a time; stream-read big files
  line by line (never load a 30 MB JSONL whole).
- NEVER INVENT. Every claim must come from a source file or transcript. When a step is unclear in the sources,
  write "unclear in the sources" and say what is missing. Quote theorem names and file paths exactly; verify a
  name exists with grep in `lean/GodelMonodromy/` before citing it as a theorem (mark "(name from report, not
  found in tree)" otherwise).
- Every file starts with: `> AI-only, unrefereed. Archive part 4 (Lean). Sources: ...` then a one-paragraph summary.

## Sources
- Reports: `boyd-cowork/explore/f345_code/lean-team/**` (T*.md, STATUS.md, AUDIT.md, VERIFY.md, HEAVY.txt,
  TREES.md, THEOREMT.md, K45CERTS.md, TOOLS.md, PHASE2-BRIEF.md, phase2/*.md), `boyd-cowork/explore/f345_code/LEAN-*.md`.
- Lean: `lean/GodelMonodromy/**` (read files, do not build).
- Transcripts (UTC timestamps): `C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding-godel-monodromy\`.
  The coordinator is `454a3a68-fa6a-4bc0-b79e-2849a30c0de7.jsonl` (34 MB, never load whole); its subagents are in
  `454a3a68-fa6a-4bc0-b79e-2849a30c0de7\subagents\agent-<id>.jsonl` (a few copies exist under other session
  folders; use the 454a3a68 ones). Helper (stream-reads, writes a readable narrative: assistant TEXT, THINK,
  TOOL calls, short RESULTs, USER/notification messages, with timestamps):
  `python -I "C:\Users\fresh prince\AppData\Local\Temp\claude\s\364031675911\scratchpad\extract.py" <in.jsonl> <out.md>`
  then read the out.md in chunks (Read with offset/limit or grep). Inputs from the coordinator to an agent appear
  as USER lines in the agent's file ("resume" messages, relayed audit findings).
- Time: transcripts are UTC; the machine and the md reports use local time FLEST = UTC+2. Give local time and
  say so ("12 Dec 22:08 local").
- Owner messages relevant to Lean (already extracted, local = UTC+2):
  `...scratchpad\owner_lean2.md` (read it; it is the source for owner decisions).

## Agent id map (subagents of 454a3a68; first message time UTC)
T1 acec23f472bccd55d · T2 a36cb95b1e08fb240 · T3 afced44b44e86b07a · T4 a8aa090b7a0f08801 · T5 a4a8e4f63d7be2948 ·
T6 aec3b0118c9d86d20 · T7 abc306cf2c1c73b18 · T8 a0b9a70086785b2e8 (+ T8 helper a4bbf85c672d064d7, Smyth-proof web
research afbf6b6dd0b2b0213) · T9 a82c9e73126f2d0a7 · T10 abdd2727a15bf7988 · T10b a600667c29d03b588 ·
Lean-assembly agent (wrote LEAN-ASSEMBLY.md / BoydAssembly.lean, 12 Dec 19:11Z) aa621142975049361 ·
ARCHITECT ac7208a1e6365ad14 · R1 a6b76e359dabf821a · R2 af95c301bfb5e61b0 · R3b ac8d4591398bc5518 ·
R4b a29ec978b41f1f6fb · R5 ae8dc1f6381e3b93c · R5b a8762db8ab4dc75c4 · R5c ad7a78cbec3da1c22 ·
R5d a709e1829094a9e0f · INSIGHT a426471f18dd479d2 · CURIOSITY a356e6793c37344ce · G1 a42d10a25cd738986 ·
G2 a7ca8cda1dbb75524 · ROUCHE ac90f7bf2a26cc849 · BEAUTY aa3b9b0367a158ff5 · split-trees re-run
afd10551ad295bb51 · cheap float predictions a3c97b0897bd44229 · reciprocal row to full Lean adebdde74ed074d4e ·
k4/k5 certificate bounds in kernel a7402415c594c5ed2 · referee of k=4 d=41 claim ae8225944fc0154be.
(R3, R4 have no own transcript in this list: find out from R1/R2 transcripts or R3.md/R4.md who wrote them.)

## What each archive file must contain
1. Header label + summary (what was achieved, in 4–8 lines).
2. Sources (files + transcript ids).
3. Chronology: timestamped steps (local time), each with: the idea/intent, what was tried, result (with exact
   theorem names, file paths, build/axiom outcomes), and WHY the next step was chosen. Include failures and
   their causes (timeouts, OOM, wrong statement, vacuity risks, API problems), and coordinator/owner/audit inputs
   that changed course.
4. Final state: what is proved (theorem names + paths), what remains as a hypothesis (exact field/def name), lessons.
5. Open questions / unclear points.
Use relative links from the file's location (e.g. `../../boyd-cowork/explore/f345_code/lean-team/T7.md`,
`../../lean/GodelMonodromy/BoydTeam/T7/`). Be detailed: a future mathematician must be able to reconstruct the
reasoning. Aim for depth over polish; tables are welcome.

## Your final message (to the archive lead; plain text, ≤ 1800 words)
- Files written, with byte sizes.
- DECISIONS: 5–20 entries `local time | who | decision | why | source`.
- DEAD-ENDS: 5–20 entries `what was tried | why it failed / was dropped | source`.
- GLOSSARY: 10–30 terms with one-line definitions (Lean names and math terms used in your part).
- TIMELINE: 5–20 dated events (local time).
- PROOF-STATUS facts you verified (row, theorem name, path, remaining hypothesis) — only if in your scope.
- Top 3 findings and any contradictions between sources.
