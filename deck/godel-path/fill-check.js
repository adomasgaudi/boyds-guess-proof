// Fills §2–3 of deck/PATH-CHECK.md from godel-path/check.log. Usage (from deck/): node godel-path/fill-check.js
const fs = require('fs');
const log = fs.readFileSync('godel-path/check.log', 'utf8').trim().split(/\r?\n/);
const ids = ['cover', 'question', 'godel', 'iterate', 'plane', 'poly', 'lehmer', 'search', 'sz', 'hedgehog', 'theoremj', 'preprints', 'path', 'status'];
const dur = { cover: 18.5, question: 27.9, godel: 25.9, iterate: 34.0, plane: 35.4, poly: 43.1, lehmer: 31.6, search: 29.2, sz: 41.5, hedgehog: 37.1, theoremj: 33.0, preprints: 33.3, path: 31.0, status: 31.7 };
let t = '| Slide | Clip (s) | Tile = this slide’s clip | Autoplay attrs | Notes = narration | No number spoken | ≤ 60 visible words | No metaphor words | Screenshot |\n|---|---|---|---|---|---|---|---|---|\n';
for (const id of ids) {
  const r = log.filter(l => l.includes(' ' + id + ':'));
  const g = k => (r.find(l => l.includes(k)) || 'FAIL').split(' ')[0];
  const w = (r.find(l => l.includes('visible words')) || '').match(/(\d+) visible/);
  t += `| ${id} | ${dur[id]} | ${g('narration tile')} | ${g('autoplay')} | ${g('speaker notes')} | ${g('speaks no number')} | ${g('visible words')} (${w ? w[1] : '?'}) | ${g('metaphor')} | godel-path/shots/${id}.png |\n`;
}
const tail = log[log.length - 1];
let s = fs.readFileSync('PATH-CHECK.md', 'utf8');
s = s.replace(/## 2\. Every clip matches its slide[\s\S]*$/, `## 2. Every clip matches its slide

From \`node godel-path/check.js <clipsDir>\` on the published slide files: ${log.length - 1} checks, ${tail}. Each clip was rendered from its slide's own narration section (split by slide id, in the order of \`deck.json\`); the speaker notes are that text verbatim; the tile points at that slide's uploaded clip and still. Kokoro af_heart, speed 0.95, pronunciation lexicon for names; nothing was played aloud. Clip lengths from \`kokoro-lex-wav.mjs\`; every encode line ended \`None <seconds> <bytes>\`.

${t}
Construction mark removed from the cover: ${(log.find(l => l.includes('construction mark')) || 'FAIL').split(' ')[0]}. Final publish: version 1796852810-44cf, 2026-12-09 23:46 Vilnius.

## 3. Screenshots

The live deck shows "Sign in to view this page" in the Browser pane, so every slide was rendered locally at 1920×1080 from the published slide files with headless Edge (\`node godel-path/shots.js\`, audio muted): \`deck/godel-path/shots/<id>.png\`, all 14 present and looked at. The narration tile shows as a dark placeholder there. Not checked: live Present-mode autoplay with sound (needs the user's signed-in browser).
`);
fs.writeFileSync('PATH-CHECK.md', s);
console.log('ok');
