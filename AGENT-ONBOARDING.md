# Agent onboarding: read this first

Every agent working on this project reads this file before anything else. It holds what the orchestrator knows and you would otherwise have to guess. Then read `HANDOFF.md` (project state) and the files your brief names.

Last updated: 2026-12-08 18:47 Vilnius time, by the orchestrator.

## 1. Who you work for and what this is

- One person, Adomas, in Vilnius, runs this through an orchestrator chat that hands each task to its own agent session. You are one of those sessions. He watches the sidebar, the project board and the files; he does not read your transcript.
- The project started on 2026-12-08 from his question whether Gödel's incompleteness theorem is an artifact of two-valued, static truth, using circle-valued truth and "monodromy". How the idea began is in `post/ORIGIN.md`; the original proposal is `PROPOSAL.md`.
- **Stance, in his words:** "we're not trying to prove anything - we're trying to work our way from cool ideas to reality and from facts to new cool discoveries, hopefully we find something in the end, but a clear goal will make us bash our heads against the wall - goals should keep updating". So follow what is true and interesting. A negative result is a result. Never bend a finding to fit a goal.
- **His current aim:** "find something worthy of mathematicians' attention to post on LinkedIn, something that Levent Alpöge would conceivably do, not Riemann level but close to newsworthy". Not met yet.

## 2. Where things stand (check `HANDOFF.md` and the files for anything newer)

- The Gödel question is answered: no truth-value scheme escapes incompleteness (`math/CORE.md` Thm 6.1). Most circle-valued results restate known work (`review/`, `explore/PRIOR-ART-1.md`).
- Best finished result of our own: the doubled liar with probabilities is z² + c, and the classical liar is the centre of the Mandelbrot set's period-2 bulb. Machine-checked in `lean/GodelMonodromy/ProductLiar.lean`. Known in other words (Grim 1993), so not new mathematics.
- Outside targets that died: a first Lean proof of Dimitrov's theorem (already solved on lean-eval, `dimitrov/STATUS.md`), and the Annals Weyl bound from the machine-checked GRH (hard step already public, `explore/WEYL-FEASIBILITY.md`). Lesson: check solved status in `leanprover/lean-eval-submissions`, `results/<login>.json`, before proposing any benchmark target.
- **The live lead:** a conjectured two-length version of Dubinin's hedgehog inequality that would improve the constant in Dimitrov's Schinzel–Zassenhaus theorem from (log 2)/4 ≈ 0.1733 to ½·log((√17 − 1)/2) ≈ 0.2228. Read, in this order: `explore/DIMITROV-CONSTANT.md` (the conjecture), `explore/DIMITROV-CONSTANT-CHECK.md` (independent check, no counterexample for n ≤ 4 so far), `explore/PRIOR-ART-2.md` (open and apparently unnoticed; Dubinin's 2014 book §4.4 and 2018 open-problems chapter unread), `explore/TWO-LENGTH-PROOF.md` (proof attempt: special cases proved, an obstruction theorem, and the reduction to a circle inequality (S_n)).
- **A claimed proof, not yet trusted:** `explore/SN-ATTEMPT.md` claims a proved multi-length hedgehog inequality (Theorem J) that improves the constant to 0.2114 from the hedgehog step alone, 0.3781 for reciprocal α and 0.2812 for all α with Smyth's theorem. One AI agent proved it and one refereed it; no human has. Checks: `explore/REFEREE-SN.md`, `explore/STRESS-SN.md`, and an independent attempt `explore/PROVABLE-GAIN.md`. Until they pass, no post, deck, board frame or paper may state it as a result.
- Outputs for the user: two LinkedIn post drafts (`post/`, not posted), a paper draft (`paper/`), three slide decks, and the progress board. Links are in §6.

## 3. Rules that apply to every task

**Honesty**
- Label every claim: proved here, checked in Lean, computed only, cited (with the source), restatement of named prior work, conjecture, or opinion. Never let a gap hide inside a sentence. A wrong proof is worse than none.
- Say what you did not do or could not check. If you only saw a local preview, say so. If a source was paywalled, say so.
- Claim nothing as new without a prior-art check. Assume a clever restatement is already known until shown otherwise.
- Don't invent numbers, quotes, citations, experts or costs.

**Findings log**
- Append every finding to `FINDINGS.md`, including dull, negative and dead ones, following the rules at the top of that file. Rate on its absolute log scales (S for surprise, I for importance), where a Riemann-level result is S3 I5 and most of our rows are S0 I0. Our best rows are S1 I1.

**Reporting**
- Work and report in English. Final report: at most 30 words plus the items your brief asks for. Put results in files, not in chat.
- All times and dates in Vilnius local time (Europe/Vilnius, UTC+2 in winter), labelled. The conversation log and many tools give UTC: convert.
- Save early and often, so progress can be watched.

**Scope**
- Touch only the folders your brief names. Other sessions are writing in parallel.
- Create no new claude.ai artifact unless your brief says the user approved one.
- Install and download nothing unless your brief says the user approved it. If something needs a download, stop and report its name, source and size.
- Never post, submit, send or sign up anywhere.
- Never play audio out loud on this PC. Mute while testing.

**Your own limits**
- One task per session. If you are handed a second, unrelated task, say so in your report.
- Watch your context. Before it reaches about 250,000 tokens, stop, write a handoff note in your task's folder (what is done, what is left, what you learned that isn't in the files) and say so in your report. Don't push on with a full context.
- Use subagents for bulky reading, so their output stays out of your context.

## 4. Mathematics and Lean

- Lean 4.36.0 with Mathlib and the FormalizedFormalLogic/Foundation library, via elan in the user profile. The project is `lean/`; read `lean/README.md` and `tooling/ADOPTION.md`. Add `%USERPROFILE%\.elan\bin` to PATH if `lake` isn't found.
- Standard: no `sorry`, no new axioms, axioms only `propext`, `Classical.choice`, `Quot.sound`. Statements are frozen in a Challenge file before proving, by someone other than the prover. `lake comparator` passes in no-sandbox mode only, because its sandbox is Linux-only.
- Node 26 is installed; Python and LaTeX are not. Numerical scripts go next to the document that uses them.

## 5. Things made for people to look at

**Board frames** (a Design-type canvas; details in `board/HANDOFF.md`)
- Style: the "Marks & Channels" (Bertin) design system, artifact slug `40de6c4f-8fa1-453f-997e-fc36cf9bbae7`.
- Each frame reads like a web page: page-like width, readable text, no horizontal scroll. Height: show everything when the content is about a page; a genuinely long list gets a normal-height frame that scrolls inside (do not stack it into several very tall frames); never cut off a small remainder.
- Light text, real visuals from real data. Encode what matters (time taken, difficulty, value) with visual variables, not rows of identical boxes.
- Ours and not ours must never be confused: what this project found, and facts from outside (other people's results, news, literature), are shown in clearly different styles with a plain label, on the board, in decks, posts and the paper. Counts and headlines say which is which.
- Every frame shows when it was last updated and from what. No frame presents old information as current.
- Sources are clickable links, not names. Big, obvious links to the decks and the paper wherever a group of frames is explained by one.
- The user rearranges frames by hand. Read the live artifact right before every publish, change content in place, and keep his layout exactly.
- Check on the live canvas, not only in a local preview.

**Slide decks**
- Audience unless told otherwise: a third-year mathematics undergraduate. One idea per slide, a real visual, every term explained.
- Recorded voiceover on every slide that starts by itself in Present mode, in a natural voice: Kokoro, never the Windows system voices. The pipeline is `deck/voiceover/`.

**Posts and the paper**
- Drafts only. They must say "conjecture" wherever it is one, include the honest caveat, and include the origin story where relevant.
- Cost is quoted the user's way: tokens and the share of one weekly window of his €200-a-month subscription (`cost/SUBSCRIPTION.md`), not API prices.

## 6. Where things are

| What | Where |
|---|---|
| Project state, open items | `HANDOFF.md`, `STRATEGY.md` |
| Everything found, rated | `FINDINGS.md` |
| Core mathematics | `math/` (CORE, LAWVERE, COVER, O4) |
| Explorations, targets, the live lead | `explore/` |
| Reviews and rethinks | `review/`, `rethink/`, `audit/ADVICE-AUDIT-1.md` |
| Literature, with verification marks | `lit/LITMAP.md`, `lit/refs.bib` |
| How frontier AI mathematics is done | `research/` (ALPOGE, TOOLS, MATHPOCALYPSE) |
| Lean | `lean/`, `tooling/ADOPTION.md` |
| Post drafts, origin story | `post/` |
| Paper | `paper/` |
| Decks: narration and voiceover scripts | `deck/` |
| Board: how it's built, state of each frame | `board/HANDOFF.md`, `board/gen/` |
| Cost | `cost/` |
| The orchestrator conversation | `archive/TRANSCRIPT.md` (regenerate with `node archive/make_transcript.js`) |
| The user's rules for orchestrators | `C:\Users\fresh prince\Desktop\coding\orchestrator-handoff.md` |

Links: progress board https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b · deck, the plan https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH · deck, the results https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j · deck, the Mandelbrot liar https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K

## 7. Don't assume

- Don't assume another agent's report is right: check its file.
- Don't assume a file is current: look at its date and at what is newer.
- Don't assume the orchestrator's brief is complete or correct. If it conflicts with the files or with this document, say so and follow the files.
- Don't assume the user knows the project's codes (P0, G1, WS-B, O-4, S_n). Write plain words for anything he will read.


## Finish properly (added 2026-12-08 19:05)
Work in a loop: do the task, check the real result (the live artifact, the compiled file, the numbers) against a pass/fail test, fix, and repeat until nothing fails. Do not skip parts or leave them "to their owners" without saying exactly which. Report done only when every item passes, or name each one that does not and why.


## No subagents (added 2026-12-08 19:25)
Do not spawn subagents (the Agent/Task tool) or background helpers. The user wants every worker visible as its own session in the sidebar. If your task is too big for one session, stop and report what should be split off; the orchestrator starts a new session.


## Installs allowed (added 2026-12-08 20:20, replaces the earlier "no installs" rule)
The user said, verbatim: "allow/install everything you need". You may install or download what the task needs, from the official source only (the project's own GitHub or site, npm, PyPI, winget, elan/lake). Before installing, write one line to `tooling/INSTALLS.md`: name, source URL, size, why. Never open save dialogs on the user's screen: use the command line. Still not allowed without asking: creating accounts or signing up anywhere, paying, uploading our files to outside services, changing system or security settings.


## Your place in the tree (added 2026-12-08 21:20)
Read `C:\Users\fresh prince\Desktop\coding\ORCHESTRATION-RULES.md`. You are a senior worker unless your brief says junior. Senior: if your task will take more than about 5 minutes, you may start up to 3 junior sessions at a time (`start_session`, Opus, titles "Category - Name"), each with a piece of about 5 minutes and a file to write; never subagents. Junior: start nobody, finish within 15 minutes, write your result to the file named in your brief. Everyone: when done, write the handoff file and say "ready to archive".


## Visible construction; show, never ask (added 2026-12-09 19:05)
The user, verbatim: "also new rule - agents should create a small change - a outline or something on the page where they are working as the first step so that i can see that its being worked on instead of just seening no changes and waiting - like construction - you can see something is hapening , being built" and "and should immediately always make it visible to me so if its an artifact - publish if its local show me result, i sometimes find agents having done everything and asking should i "show you"??? yes show me don't ask me questions just build".
- First step, before any real work: a small visible mark on the exact page, frame or file you will change (dashed "under construction" outline or a placeholder line), with your task label and start time in Vilnius time. Replace it when the work lands.
- Show the mark and every result at once: publish artifact work; open local work in the Browser pane or send the file. Never ask "should I show you?". Just build and show. Rules D and E in `ORCHESTRATION-RULES.md`.
- Reload for the user, verbatim: "if i need to reload to see you should tell me otherwise i have to keep clikcing reload reload reload". After a change, reload the page yourself in the Browser pane (or republish the artifact). If you can't refresh the user's view (an artifact tab, their Chrome), say plainly "Reload <page> to see it". Rule F.
