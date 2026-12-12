// Second, independent PCA: rebuilds the TF-IDF matrix from the written rules and finds the top five components by
// power iteration with deflation on the d x d covariance matrix (pca.js uses Jacobi on the n x n Gram matrix).
// Compares variance shares and scores with pca.json, then a shuffled-word baseline. Usage: node check-pca.js
const { L, SKIP } = require("./labels.js");
const P = require("./prompts-raw.json").prompts, ref = require("./pca.json");
const STOP = new Set("the and for that this with you are not but have has was were what why how who can could should would will just also all any its it's i'd i'm dont don't than then them they their there these those from into onto out our ours your yours about more most some such very much only like make made want need let lets let's does did done doing been being get got one two three use used using here now still again another other each every where when which while same too yes nah okay uh did isn't i've we've we'll you're it's".split(" "));
function words(s) {
  const out = [];
  for (let w of s.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").match(/[a-z][a-z0-9']{2,}/g) || []) {
    if (STOP.has(w)) continue;
    if (w.endsWith("'s")) w = w.slice(0, -2); if (w.endsWith("ies")) w = w.slice(0, -3) + "y"; else if (/[^s]s$/.test(w)) w = w.slice(0, -1);
    if (w.length >= 3 && !STOP.has(w)) out.push(w);
  }
  return out;
}
const ids = P.map((_, i) => i).filter((i) => !SKIP.includes(i));
const docs = ids.map((i) => words(P[i].text.replace(/^Spoken on a voice call, by a caller who may not know of the latest messages above:\s*/, "") + " " + L[i][1].replace(" - ", " ")));
const n = docs.length; let df, V, d, at;
function build(docs) {
  df = {}; for (const dd of docs) for (const w of new Set(dd)) df[w] = (df[w] || 0) + 1;
  V = Object.keys(df).filter((w) => df[w] >= 2 && df[w] <= n / 2).sort(); d = V.length; at = Object.fromEntries(V.map((w, j) => [w, j]));
  const X = docs.map((doc) => { const v = new Array(d).fill(0), c = {}; for (const w of doc) if (w in at) c[w] = (c[w] || 0) + 1; for (const w in c) v[at[w]] = (1 + Math.log(c[w])) * Math.log(n / df[w]); const s = Math.sqrt(v.reduce((a, x) => a + x * x, 0)) || 1; return v.map((x) => x / s); });
  for (let j = 0; j < d; j++) { let m = 0; for (const r of X) m += r[j]; m /= n; for (const r of X) r[j] -= m; }
  return X;
}
function top5(X) {
  const C = Array.from({ length: d }, () => new Float64Array(d));
  for (const r of X) for (let a = 0; a < d; a++) if (r[a]) for (let b = 0; b < d; b++) C[a][b] += r[a] * r[b];
  let tr = 0; for (let a = 0; a < d; a++) tr += C[a][a];
  const out = [];
  for (let k = 0; k < 5; k++) {
    let v = Float64Array.from({ length: d }, (_, j) => Math.sin(j + 1 + k)), lam = 0;
    for (let it = 0; it < 3000; it++) { const w = new Float64Array(d); for (let a = 0; a < d; a++) { let s = 0; const Ca = C[a]; for (let b = 0; b < d; b++) s += Ca[b] * v[b]; w[a] = s; }
      const nr = Math.hypot(...w); const nv = w.map((x) => x / nr); const diff = nv.reduce((s, x, j) => s + (x - v[j]) ** 2, 0); v = nv; lam = nr; if (diff < 1e-24) break; }
    for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) C[a][b] -= lam * v[a] * v[b];
    out.push({ lam, share: lam / tr, scores: X.map((r) => r.reduce((s, x, j) => s + x * v[j], 0)) });
  }
  return out;
}
const X = build(docs), dReal = d, mine = top5(X); let fail = 0;
const corr = (a, b) => { const ma = a.reduce((s, x) => s + x, 0) / a.length, mb = b.reduce((s, x) => s + x, 0) / b.length; let sab = 0, sa = 0, sb = 0; a.forEach((x, i) => { sab += (x - ma) * (b[i] - mb); sa += (x - ma) ** 2; sb += (b[i] - mb) ** 2; }); return sab / Math.sqrt(sa * sb); };
console.log(`prompts ${n} (pca.json ${ref.n}), words ${dReal} (pca.json ${ref.vocab})`); if (n !== ref.n || dReal !== ref.vocab) fail++;
mine.forEach((c, k) => { const r = ref.comps[k]; const dz = Math.abs(c.share - r.share); const cr = Math.abs(corr(c.scores, r.scores)); const ok = dz < 1e-6 && cr > 0.999999;
  if (!ok) fail++; console.log(`PC${k + 1}: share ${(100 * c.share).toFixed(4)}% vs ${(100 * r.share).toFixed(4)}%  |corr| ${cr.toFixed(8)}  ${ok ? "PASS" : "FAIL"}`); });
// shuffled baseline: all words pooled and dealt back at random into prompts of the same lengths, 20 runs
let seed = 7; const rnd = () => ((seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648);
const base = [[], [], [], [], []];
for (let run = 0; run < 20; run++) { const pool = docs.flat(); for (let i = pool.length - 1; i > 0; i--) { const k = Math.floor(rnd() * (i + 1)); [pool[i], pool[k]] = [pool[k], pool[i]]; }
  let o = 0; const sd = docs.map((dd) => pool.slice(o, (o += dd.length))); top5(build(sd)).forEach((c, k) => base[k].push(c.share)); }
base.forEach((b, k) => console.log(`shuffled PC${k + 1}: mean ${(100 * b.reduce((s, x) => s + x, 0) / b.length).toFixed(2)}%, max ${(100 * Math.max(...b)).toFixed(2)}%  (real ${(100 * ref.comps[k].share).toFixed(2)}%)`));
console.log(fail ? `FAIL (${fail})` : "ALL PASS"); process.exitCode = fail ? 1 : 0;
