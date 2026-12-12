// Refreshes the sha/size column of the "Board - Live App Mockups" section in READY-TO-PUBLISH.md after the SVG fix.
const fs = require('fs'), c = require('crypto'), path = require('path');
const B = path.resolve(__dirname, '..'), P = path.join(B, 'READY-TO-PUBLISH.md');
let s = fs.readFileSync(P, 'utf8');
const a = s.indexOf('<!-- BEGIN Board - Live App Mockups -->'), b = s.indexOf('<!-- END Board - Live App Mockups -->');
if (a < 0 || b < 0) throw new Error('section not found');
let sec = s.slice(a, b), n = 0;
sec = sec.replace(/\| `board\/appmock\/out\/([^`]+)` \| `project\/[^`]+` \| ([0-9a-f]{12}) \| ([0-9]+) KB \|/g, (m, f, old, kb) => {
  const buf = fs.readFileSync(path.join(B, 'appmock', 'out', f));
  const h = c.createHash('sha256').update(buf).digest('hex').slice(0, 12); if (h !== old) n++;
  return m.replace(old, h).replace(kb + ' KB', Math.round(buf.length / 1024) + ' KB');
});
const t = new Date().toLocaleTimeString('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit' });
const note = `\n\n**Updated ${t} Vilnius by "Board - Update All"** (executive's request): the {{…}} placeholders in SVG \`d\` attributes logged console errors when a frame loads. AppCopy and AppMockA–D, F, G now draw their icons through CSS (\`style="d: path('…')"\`), applied by \`board/update-all/fix-svg-holes.js\` to these files and to \`board/appmock/build.js\` and \`frameD.js\` (a rebuild keeps it). The sha values above are the fixed files; originals in \`board/update-all/bak-svg/\`.`;
if (!sec.includes('fix-svg-holes.js')) sec = sec.replace(/\n\nDo \*\*not\*\* send/, note + '\n\nDo **not** send');
fs.writeFileSync(P, s.slice(0, a) + sec + s.slice(b));
console.log('sha rows changed:', n, '| note added:', sec.includes('fix-svg-holes.js'));
