// For each worker file of a parallel run, count leaves whose prefix hash (a1..a4) matches w mod W, for several W.
const fs = require('fs'), zlib = require('zlib');
const base = process.argv[2], Wmax = +process.argv[3];
function h4(a) { let h = 17; for (let j = 1; j <= 4; j++) h = (Math.imul(h, 1000003) + a[j] * 2654435761) | 0; h ^= h >>> 15; h = Math.imul(h, 0x2c1b3c6d); h ^= h >>> 12; return h; }
const md = (h, W) => ((h % W) + W) % W;
let T = 0, B = 0;
for (let w = 0; w < Wmax; w++) {
  const f = `${base}.w${w}.jsonl.gz`, f2 = `${base}.w${w}.jsonl`;
  let txt;
  if (fs.existsSync(f)) txt = zlib.gunzipSync(fs.readFileSync(f)).toString();
  else if (fs.existsSync(f2)) txt = fs.readFileSync(f2, 'utf8'); else continue;
  let bad = 0; let tot = 0, pos = 0;
  while (pos < txt.length) {
    let e = txt.indexOf('\n', pos); if (e < 0) e = txt.length;
    if (e > pos + 2) {
      const head = txt.slice(pos + 1, Math.min(e, pos + 80)).split(',', 5).map(Number); // [1,a1,a2,a3,a4]
      const a = [1, head[1], head[2], head[3], head[4]];
      tot++; const h = h4(a);
      if (md(h, Wmax) !== w) bad++;
    }
    pos = e + 1;
  }
  T += tot; B += bad;
}
console.log(base,'W',Wmax,'leaves',T,'leaves with wrong hash for this W',B);
