# Declutter: tool in the frame, explanation in a notes frame beside it

User's request (8 Dec, ~18:45 Vilnius): "move out all explanations that separate the tool itself from explanations, so that I have it on the side but it's not cluttering the main view of the tool - so that it can be more minimalistic yet we don't lose the details or explanations just in case".

## The scheme (same for every frame)
- Every tool frame `X.dc.html` gets a notes frame `X-notes.dc.html`, 440 px wide, placed 40 px to its right (the layout owner places it; see `board/LAYOUT-REQUESTS.md`).
- Notes frames are built only by `node declutter/notes.js specs/X.json out/X-notes.dc.html <height>` from a spec. Sections, in this order, using only these names: "What it says", "How to read it", "Sources and method", "Caveats", "Links". Empty sections are dropped.
- Items are the removed HTML fragments **verbatim** (links and inline styles kept, outer `<p>` stripped is fine). Never rewrite, summarise or drop a sentence. If a removed sentence is split across two places, keep its words exactly.
- The tool frame's stamp line ends with ` · <b style="color: #1b1c20">notes ▶</b>` so the user knows notes exist.

## What stays in the tool frame
- The title (h1/h2 headline; a short headline may stay even if it is a sentence, but a subtitle paragraph under it moves).
- The stamp (last-updated line): time + the source file names. Anything else in it (parentheticals, "project files are local…", long caveats) moves.
- The marks and their own labels: cell text, row labels, axis labels, node labels, short status words, numbers, item titles in a list, links that ARE the item (e.g. a link tile, a source link on a row).
- A compact swatch legend (mark + one or two words each). Legend *sentences* move.
- Controls (buttons) and their one-word labels.
- Item-level content of lists that are the tool itself (e.g. each finding's text in the findings list, each decision row in the record). Do not empty the list.

## What moves to the notes frame
- Intro / subtitle paragraphs, "how to read" lines, scale definitions, method notes, caveats, provenance beyond the file names, "where we stand"-style commentary paragraphs, footnotes, "explained in ▶ deck" sentences (put them under Links), source-note blocks that describe rather than list.
- Judgment call: if a paragraph is the *content* the frame exists to show (e.g. a status summary the user reads as the tool), it stays. When unsure, move it; nothing is lost.

## Ours vs outside
- The user's rule: our findings and outside facts are shown in clearly different styles with a plain label. Never remove those labels or style differences from the tool.

## Process
- Work on copies in `board/declutter/out/` (originals of the live files are in `board/declutter/live/`). Edit with exact, unique string removals (a small node script is fine; `board/gen2/rep.js` does unique replacements). Do not touch `<script src="./support.js">`, the `data-props`/`$preview`, or `renderVals()` data other than strings you move.
- If explanation text lives in `renderVals()` data (a JS string rendered as a paragraph), remove it there and leave the markup hole rendering empty, or remove the hole too.
- Check the file still parses: `node -e` that extracts the `text/x-dc` script and runs `new Function(src+';return Component')` is enough, plus a diff against `live/`.
- Do NOT publish and do NOT edit anything outside `board/declutter/`. The coordinator publishes.
- Worked example: `live/ValueSpaces.dc.html` → `out/ValueSpaces.dc.html` + `specs/ValueSpaces.json` + `out/ValueSpaces-notes.dc.html`.
