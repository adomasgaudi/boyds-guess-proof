// TF-IDF of every prompt + PCA (first five components) by Jacobi eigen-decomposition of the n x n Gram matrix.
// Usage: node pca.js [--nolabels] > pca.json    (reads prompts-raw.json and labels.js)
const { L, SKIP } = require("./labels.js");
const P = require("./prompts-raw.json").prompts;
const NOLAB = process.argv.includes("--nolabels");
const STOP = new Set("the and for that this with you are not but have has was were what why how who can could should would will just also all any its it's i'd i'm dont don't than then them they their there these those from into onto out our ours your yours about more most some such very much only like make made want need let lets let's does did done doing been being get got one two three use used using here now still again another other each every where when which while same too yes nah okay uh did isn't i've we've we'll you're it's".split(" "));
const stem = (w) => w.replace(/'s$/, "").replace(/(ies)$/, "y").replace(/([^s])s$/, "$1");
const tok = (s) => (s.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").match(/[a-z][a-z0-9']{2,}/g) || []).filter((w) => !STOP.has(w)).map(stem).filter((w) => w.length >= 3 && !STOP.has(w));
const idx = P.map((_, i) => i).filter((i) => !SKIP.includes(i));
const docs = idx.map((i) => { const p = P[i]; const lab = L[i][1].replace(" - ", " "); const t = p.text.replace(/^Spoken on a voice call, by a caller who may not know of the latest messages above:\s*/, ""); return tok(t + (NOLAB ? "" : " " + lab)); });
const n = docs.length, MINDF = +(process.env.MINDF || 2);
const df = new Map(); docs.forEach((d) => new Set(d).forEach((w) => df.set(w, (df.get(w) || 0) + 1)));
const vocab = [...df].filter(([w, c]) => c >= MINDF && c <= n / 2).map(([w]) => w).sort();
const col = new Map(vocab.map((w, j) => [w, j])), d = vocab.length;
let X = docs.map((doc) => { const tf = new Map(); doc.forEach((w) => col.has(w) && tf.set(w, (tf.get(w) || 0) + 1)); const v = new Float64Array(d); for (const [w, c] of tf) v[col.get(w)] = (1 + Math.log(c)) * Math.log(n / df.get(w)); const nr = Math.hypot(...v) || 1; return v.map((x) => x / nr); });
const mean = new Float64Array(d); X.forEach((v) => v.forEach((x, j) => (mean[j] += x / n))); X = X.map((v) => v.map((x, j) => x - mean[j]));
// Gram matrix and Jacobi
const G = X.map((a) => X.map((b) => a.reduce((s, x, j) => s + x * b[j], 0)));
function jacobi(A) { const m = A.length; A = A.map((r) => r.slice()); const V = A.map((_, i) => A.map((_, j) => (i === j ? 1 : 0)));
  for (let sweep = 0; sweep < 100; sweep++) { let off = 0; for (let p = 0; p < m; p++) for (let q = p + 1; q < m; q++) off += A[p][q] ** 2; if (off < 1e-22) break;
    for (let p = 0; p < m; p++) for (let q = p + 1; q < m; q++) { if (Math.abs(A[p][q]) < 1e-15) continue;
      const th = (A[q][q] - A[p][p]) / (2 * A[p][q]); const t = Math.sign(th || 1) / (Math.abs(th) + Math.sqrt(th * th + 1)); const c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (let k = 0; k < m; k++) { const akp = A[k][p], akq = A[k][q]; A[k][p] = c * akp - s * akq; A[k][q] = s * akp + c * akq; }
      for (let k = 0; k < m; k++) { const apk = A[p][k], aqk = A[q][k]; A[p][k] = c * apk - s * aqk; A[q][k] = s * apk + c * aqk; }
      for (let k = 0; k < m; k++) { const vkp = V[k][p], vkq = V[k][q]; V[k][p] = c * vkp - s * vkq; V[k][q] = s * vkp + c * vkq; } } }
  return { vals: A.map((r, i) => r[i]), V }; }
const { vals, V } = jacobi(G);
const order = vals.map((v, i) => [v, i]).sort((a, b) => b[0] - a[0]);
const total = vals.reduce((s, v) => s + Math.max(v, 0), 0);
const K = 5, comps = [];
for (let k = 0; k < K; k++) { const [lam, i] = order[k]; let sc = V.map((r) => r[i] * Math.sqrt(lam));
  if (sc.reduce((s, x) => s + x ** 3, 0) < 0) sc = sc.map((x) => -x); // sign: long tail positive
  const load = new Float64Array(d); X.forEach((v, r) => v.forEach((x, j) => (load[j] += x * sc[r] / lam)));
  const words = vocab.map((w, j) => [w, load[j]]).sort((a, b) => b[1] - a[1]);
  comps.push({ k: k + 1, eigen: lam, share: lam / total, scores: sc, top: words.slice(0, 8).map((x) => x[0]), bottom: words.slice(-8).reverse().map((x) => x[0]) }); }
console.log(JSON.stringify({ n, vocab: d, minDf: MINDF, labelsInText: !NOLAB, total, ids: idx, comps: comps.map((c) => ({ ...c, scores: c.scores.map((x) => +x.toFixed(6)) })), shares10: order.slice(0, 10).map(([v]) => v / total) }, null, 1));
