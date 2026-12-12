// Removes the console errors "Expected moveto path command … {{…}}" / "Expected length … {{…}}".
// Cause: a {{hole}} written straight into an SVG geometry attribute (d, x1, x2). The browser parses the raw
// template before the runtime fills the hole and logs a parse error for every such element.
// Fix: geometry goes through CSS instead, where an unfilled placeholder is silently ignored:
//   <path d="{{X}}"  →  <path style="d: path('{{X}}')"        (CSS d property; Chromium-based browsers)
//   race cursor <line x1/x2="{{lp.cx}}" …></line>  →  <path style="d: path('{{lp.cur}}')" …></path>, lp.cur built in renderVals.
// Works on built frames and on generator sources alike. node fix-svg-holes.js <file> ...   (idempotent)
'use strict';
const fs = require('fs');
for (const f of process.argv.slice(2)) {
  let s = fs.readFileSync(f, 'utf8'); const before = s;
  s = s.replace(/<path d="(\{\{[^"]*\}\})"/g, `<path style="d: path('$1')"`);
  s = s.replace(/<line x1="\{\{lp\.cx\}\}" y1="[^"]*" x2="\{\{lp\.cx\}\}" y2="[^"]*"([^>]*)><\/line>/g, `<path style="d: path('{{lp.cur}}')" fill="none"$1></path>`);
  if (s.includes("{{lp.cur}}") && !s.includes('lp.cur =')) {
    const a = 'const lp = { cx: gx(t).toFixed(1) };';
    if (!s.includes(a)) throw new Error(f + ': cursor anchor not found');
    s = s.replace(a, a + " lp.cur = 'M' + lp.cx + ' ' + RPT + ' V ' + (RLH - RPB);");
  }
  const left = (s.match(/\s(d|x1|x2|y1|y2|cx|cy|points)="[^"]*\{\{/g) || []).length;
  if (s !== before) fs.writeFileSync(f, s);
  console.log((s !== before ? 'fixed  ' : 'same   ') + f + (left ? `  ${left} geometry holes LEFT` : ''));
}
