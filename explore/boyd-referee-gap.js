// Coverage audit of a parallel run that was started with W1 workers and resumed with W2 workers.
// usage: node gap.js <runbase> <prefixes.json> <W1> <W2>
// Reports depth-4 prefixes (a1..a4) that CERTAINLY were explored by no worker whose leaves were certified.
const fs = require('fs'), zlib = require('zlib');
const [base, pf, W1, W2] = [process.argv[2], process.argv[3], +process.argv[4], +process.argv[5]];
function h4(a) { let h = 17; for (let j = 0; j < 4; j++) h = (Math.imul(h, 1000003) + a[j] * 2654435761) | 0; h ^= h >>> 15; h = Math.imul(h, 0x2c1b3c6d); h ^= h >>> 12; return h; }
const md = (h, W) => ((h % W) + W) % W;
const cmp = (x, y) => { for (let i = 0; i < 4; i++) if (x[i] !== y[i]) return x[i] - y[i]; return 0; };
const lastP1 = {}, firstP2 = {}, cntP1 = {}, cntP2 = {}, other = {};
for (let w = 0; w < Math.max(W1, W2); w++) {
  const f = `${base}.w${w}.jsonl.gz`; if (!fs.existsSync(f)) continue;
  const txt = zlib.gunzipSync(fs.readFileSync(f)).toString(); let pos = 0;
  cntP1[w] = 0; cntP2[w] = 0; other[w] = 0;
  while (pos < txt.length) {
    let e = txt.indexOf('\n', pos); if (e < 0) e = txt.length;
    if (e > pos + 2) {
      const p = txt.slice(pos + 1, Math.min(e, pos + 80)).split(',', 5).map(Number).slice(1, 5);
      const h = h4(p), in1 = md(h, W1) === w, in2 = md(h, W2) === w;
      if (in1 && !in2) { cntP1[w]++; if (firstP2[w]) other[w]++; lastP1[w] = p; }
      else if (in2 && !in1) { cntP2[w]++; if (!firstP2[w]) firstP2[w] = p; }
      else if (!in1 && !in2) other[w]++;
    }
    pos = e + 1;
  }
}
const pref = JSON.parse(fs.readFileSync(pf, 'utf8'));
let gap = 0, gapEx = [], poss = [];
for (const q of pref) {
  const h = h4(q), v = md(h, W1), u = md(h, W2);
  if (v === u) continue;
  const notP1 = v >= W2 || (firstP2[v] ? cmp(q, firstP2[v]) > 0 : false);
  const notP2 = u < W1 && (lastP1[u] ? cmp(q, lastP1[u]) < 0 : false);
  const pP1 = v >= W2 || (lastP1[v] ? cmp(q, lastP1[v]) >= 0 : true); const pP2 = u < W1 && (firstP2[u] ? cmp(q, firstP2[u]) <= 0 : true); if (pP1 && pP2) poss.push(q);
  if (notP1 && notP2) { gap++; if (gapEx.length < 3) gapEx.push(q); }
}
console.log(JSON.stringify({ base, W1, W2, cntP1, cntP2, leavesMatchingNeither_or_P1afterP2: other, depth4Prefixes: pref.length, certainlyUnexplored: gap, possiblyUnexplored: poss.length, examples: gapEx }));
fs.writeFileSync(process.argv[6] || "poss.json", JSON.stringify(poss));
