try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Builds a side-notes frame for one tool frame.
// Usage: node notes.js <spec.json> <out.html> [height]
// spec: { "for": "Map.dc.html", "forTitle": "CORE · How it fits", "moved": "18:55",
//         "sections": [ { "h": "How to read it", "items": ["<html fragment>", ...] } ] }
// Items are moved verbatim from the frame (links kept). Section names used board-wide:
// "How to read it", "What it says", "Sources and method", "Caveats", "Links".
const fs = require('fs');
const [spec, out, hArg] = [JSON.parse(fs.readFileSync(process.argv[2], 'utf8')), process.argv[3], process.argv[4]];
const H = parseInt(hArg || spec.height || 800, 10);
const W = 440;
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const sec = spec.sections.filter(s => s.items && s.items.length).map(s => `
<div style="display: flex; flex-direction: column; gap: 8px">
<div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.06em; text-transform: uppercase; color: #8a8c93">${esc(s.h)}</div>
${s.items.map(i => `<div class="n" style="font-size: 13px; line-height: 19px; color: #575a63">${i}</div>`).join('\n')}
</div>`).join('\n');
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Notes · ${esc(spec.forTitle)}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
.n p{margin:0}
.n a{color:#0b4a86}
.n ul,.n ol{margin:0;padding-left:18px}
.n *{max-width:100%}
</style>
</helmet>
<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 24px 28px; background: #f2f0ea; border-left: 4px solid #c4c2bb; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #575a63; display: flex; flex-direction: column; gap: 20px">
<div style="display: flex; flex-direction: column; gap: 4px; border-bottom: 1px solid #d8d6cf; padding-bottom: 10px">
<div style="font-size: 12px; line-height: 16px; color: #8a8c93">◀ Notes for the frame on the left</div>
<div style="font-size: 16px; line-height: 22px; font-weight: 600; color: #1b1c20">${esc(spec.forTitle)}</div>
<div style="font-size: 11px; line-height: 15px; color: #8a8c93">Explanations moved here from that frame at ${esc(spec.moved)} Vilnius time, 8 Dec 2026, so the frame shows only the tool. Nothing was rewritten.</div>
</div>
${sec}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
fs.writeFileSync(out, require('./notes-style')(html)); // dark notes style, see notes-style.js
console.log('wrote', out, W + 'x' + H);
