// After upload_asset: node set-blobs.js assets/blobs.json  (blobs.json = {"PostDraft5.mp4":"/_blob/…", ...}, the urls VERBATIM from the upload result)
// Points the <video src>/<poster> of PostDraft5 and Videos at the uploaded assets (the canvas does not serve ./file.mp4 to media elements; SKILL.md: assets go by their /_blob url).
const fs = require('fs'), path = require('path');
const map = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'));
for (const f of ['PostDraft5.dc.html', 'Videos.dc.html']) {
  const p = path.join(__dirname, 'out', f); let h = fs.readFileSync(p, 'utf8');
  for (const [name, url] of Object.entries(map)) { const a = `"./${name}"`; if (h.includes(a)) { h = h.split(a).join(`"${url}"`); console.log(f, name, '→', url); } }
  if (/(src|poster)="\.\/[^"]+\.(mp4|jpg)"/.test(h)) { console.error('FAIL still a ./ media path in', f); process.exitCode = 1; }
  fs.writeFileSync(p, h);
}
