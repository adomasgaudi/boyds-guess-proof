# Update check: "Claude Science for this project" deck

2026-12-09, 19:44–20:20 Vilnius, worker "Deck - Update Claude Science". Artifact https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR, live version `1796840338-ab8a` (same artifact, no new one). Local copy: `deck/science/` (project files, `preview.html`, `check.js`, `assets.json`, clips in `clips/`). Narration: `deck/NARRATION-SCIENCE.md`.

## What changed
- **Superseded and removed:** slide "plugins" (12 life-science plugins) → replaced by **"tried"**: what happened when our agents tried Claude Science from Claude Code (plugin not available; life-science connectors reachable but off topic). Sources `explore/DUBININ-SOURCES-2.md`, `explore/THEOREM-J-USES.md` §5.
- **now:** "about 40 Node scripts" → what actually produced results: Lean (Theorem J, He check; default kernel only, `--paranoid` not run), 61 Node scripts in `explore/`, open papers via pdftotext, AI referees; "no human mathematician has checked any of it" (`RESULTS.md`, `lean/RUNLOG.md`).
- **use1:** counterexample search for the two-length inequality (now a corollary of Theorem J) → independent recheck of the certificates behind 0.3794 and Theorem K (`explore/KAPPA-BOUND.md` §3, §6; `kappa-check.log` "ALL CHECKS PASSED").
- **use2:** "two sources behind a Springer login" → read without Claude Science: open papers, 2018 chapter, book pages via preview; Theorem J not found; Exercise 4.4(7) asks Conjecture A for four spikes; some pages still unread.
- **use3:** figure with the stale conjecture 0.2228 → Dimitrov 0.1733 (every α, outside), shou 0.3723 (reciprocal, preprint, outside), ours 0.3794 (reciprocal, given Theorem J, AI-refereed; dashed = ours) (`RESULTS.md` row 2).
- **compare, limits, trial:** updated to the test result; trial now = recompute the reciprocal-bound certificate in Python (opinion, not tried).
- Every slide: fewer words (42–57 visible), one idea each, honest labels (outside / ours / not tried). Look (Marks & Channels CSS) and order kept.
- Narration rewritten for all 11 slides (old text spoke numbers such as "Use four", "twelve", "zero point one seven three three"), so all 11 clips were regenerated. History/etymology added: plugin, kernel, certificate, exercise, review; Lean (de Moura, Microsoft Research); the two Dubinins.

## Checks

| # | Check | Result | How checked |
|---|---|---|---|
| 1 | Construction mark published first, removed at the end | PASS | Published 19:44 (version `1796838285-273f`); removed in `1796840338-ab8a`; `check.js` "construction mark removed" |
| 2 | Claims match files | PASS | Each slide's numbers and statements read against `RESULTS.md` rows 1, 2, 6, `lean/RUNLOG.md` (comparator unsandboxed PASS, `--paranoid` placeholder), `explore/KAPPA-BOUND.md`, `explore/kappa-check.log`, `explore/DUBININ-SOURCES-2.md`, `explore/THEOREM-J-USES.md` §5, `ls explore/*.js` = 61; `where python` = only the WindowsApps stub |
| 3 | Superseded content removed | PASS | No slide mentions conjecture 0.2228, the n ≤ 4 search, "about 40" scripts, or the 12-plugin list |
| 4 | One idea, ≤ 60 visible words per slide | PASS | `node check.js clips`: 42–57 words (source line excluded) |
| 5 | Narration speaks no numbers, no metaphor words | PASS | `check.js` regexes (digits, number words, "one", "first", "both", "half"…; metaphor list) on every `.tts.txt` |
| 6 | Kokoro voice, lexicon, even pace | PASS | `kokoro-lex-wav.mjs`, af_heart, speed 0.95, project lexicon + `science/extra-lex.json` (He, Qijun, revoir, Vladivostok); 134–166 words a minute; peaks −0.6 to −2.2 dBFS; phonemes checked for Dubinin, He Qijun, Vladivostok, revoir |
| 7 | Clip per slide, starts by itself | PASS | `check.js`: each tile points at its own slide's asset ids (`assets.json`), `data-video-sound="on"`, `data-video-loop="off"`, no `data-video-start`; speaker notes = narration text |
| 8 | Clips encoded with sound | PASS (log) | `make-all.ps1 -WavsReady` printed `None <seconds> <bytes>` for all 11 (17–39 s). Not listened to |
| 9 | Live files = local files | PASS | `list_files` sha256 of `deck.json` and all 11 slides equal local `sha256sum`; `plugins.html` removed |
| 10 | Every slide screenshotted | PASS (local) | Local preview `deck/science/preview.html` in the Browser pane, all 11 slides; one fix made (chart labels clear of the axis). Live deck not seen: Browser pane not signed in to claude.ai |
| 11 | Audio muted on this PC | PASS | Nothing was played; rendering writes files only; deck page and preview never started a clip |

**Not checked:** the live deck on screen and Present-mode autoplay (sign-in), and how the clips sound (nobody has listened). Old clip assets remain in the artifact's asset store, unreferenced.
