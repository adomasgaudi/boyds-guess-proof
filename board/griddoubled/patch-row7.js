// Board - Grid Add Doubled: RESULTS row 7 chips in the frame's results table, to match RESULTS.md (9 Dec 2026).
const fs = require("fs"); const f = process.argv[2]; let h = fs.readFileSync(f, "utf8");
const lines = h.split("\n"); const i = lines.findIndex(l => l.includes("Doubled Dimitrov constant (log 2)/2 for all α</b>"));
if (i < 0) throw new Error("row 7 not found");
const nov = lines[i + 1], chk = lines[i + 2];
if (!nov.includes(">STATEMENT ONLY<") || !chk.includes(">NOT PROVED IN LEAN<")) throw new Error("row 7 cells not as expected");
lines[i + 1] = nov.replace(/border: 1\.5px dashed #8a8a90;">STATEMENT ONLY<\/span><span([^>]*)>[^<]*</, 'border: 1.5px solid #8a8a90;">KNOWN · SAME THEOREM</span><span$1>He + shou, Nov 2026; ours is a second route (F371)<');
const pill = 'display: inline-block; padding: 1px 6px; font-size: 10px; line-height: 14px; font-weight: 600; letter-spacing: 0.03em; border-radius: 2px; white-space: nowrap; background: #ffffff; color: #4b4b4f; border: 1.5px solid #cfcfd3;';
lines[i + 2] = chk.replace('<span style="display: flex; flex-wrap: wrap; gap: 4px">', `<span style="display: flex; flex-wrap: wrap; gap: 4px"><span style="${pill}">PROVED ON PAPER</span>`).replace(/assembly stopped part-way: 44 of 76 ported files build/, "statement frozen; assembly stopped part-way: 44 of 76 ported files build");
h = lines.join("\n"); fs.writeFileSync(f, h); console.log("row 7 patched");
