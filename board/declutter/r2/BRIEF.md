# Brief for a declutter worker (round 2)

Work and report in English. Project root: C:\Users\fresh prince\Desktop\coding\godel-monodromy. Work ONLY inside board/declutter/r2/.

User's request: "move out all explanations that separate the tool itself from explanations so that i have it on the side but its not clutering the main view of the tool". Round 1 left these frames untouched; the user says the board is "still clearly overcrowded with explanations".

Read first: board/declutter/RULES.md (the scheme: what stays, what moves, verbatim rule, notes frame sections), then board/DECLUTTER-NOTES.md (a block-by-block move list already written for your frames — use it as the starting list, but check it against the live file, which may have changed, and be STRICTER: when unsure, move).

Inputs: r2/live/<Name>.dc.html are the live published files (do not edit them). Rendered text dump: r2/<Name>.txt (regenerate with `node dump.js <file>`).

For each of your frames:
1. Copy live/<Name>.dc.html to out/<Name>.dc.html and remove each explanation fragment with exact unique string replacements (a small node script; fail if a fragment is not found exactly once). Keep support.js, data-props/$preview, markup structure. Append ` · <b style="color: #1b1c20">notes ▶</b>` to the stamp line.
2. Write specs/<Name>.json (format: see ../specs/ValueSpaces.json and ../notes.js header; "moved": current Vilnius HH:MM; forTitle = the frame's title) with every removed fragment verbatim, then `node ../notes.js specs/<Name>.json out/<Name>-notes.dc.html <height>`. Height estimate: 120 + 30 per section + per item (ceil(visible chars/55)*19 + 8), rounded up to 10.
3. Check loop (repeat until both pass):
   a. `node ../verify.js <Name>` run from r2/ must print `missing 0` (every removed word is in the notes).
   b. `node dump.js out/<Name>.dc.html` and read every line: list any remaining text that explains (method, sources beyond file names in the stamp, how-to-read, caveats, "built by", long captions, commentary) rather than being the tool (title, short stamp, controls, legends, data, labels, and for post drafts the post text itself). If any, go back to step 1.
   c. The component script still parses: extract the `text/x-dc` script and run `new Function(src+';return Component')`, then call renderVals() on an instance with DCLogic stubbed.
4. Do NOT publish and do NOT edit anything outside r2/. The coordinator publishes.

Report (under 60 words): per frame, fragments moved, notes height, and anything you left in on purpose and why. Also write r2/<Name>-report.md with the list of moved fragments (first 10 words each) and the final step-3b list (should be empty).
