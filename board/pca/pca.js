// PCA map of every finding the Findings frame (surprise × proof-level grid) holds.
// node pca.js <live Findings.dc.html> > pca.json
// Features per finding: surprise (ordinal), proof level (ordinal), closeness of known work (ordinal + "not searched" flag),
// expert review, ours vs outside, area (folder of the source), kind (FINDINGS.md kind column), order found (ID number),
// and the finding text (TF-IDF, reduced to 8 latent dimensions by SVD).
// Each column is standardised (mean 0, sd 1); then each feature group is scaled so it carries the same total variance (1),
// so a group with many one-hot columns (area, kind, text) does not outweigh a single ordinal scale. Constant columns drop out.
// PCA = eigen-decomposition (Jacobi) of the covariance matrix of that weighted, standardised table.
const load = require("./load.js");
const { D, AN, F } = load(process.argv[2] || "../griddoubled/out/Findings.dc.html");

// ---- rows ----
const AREA = { explore: "explore", math: "math", review: "review", board: "board", lean: "lean", lit: "lit", paper: "paper" };
const kindOf = k => /^restatement|· restatement|\brestatement\b/.test(k) ? "restatement" : (k.split(/[ ·(]/)[0] === "numerical" ? "observed" : k.split(/[ ·(]/)[0]);
const rows = D.map(r => {
  const f = F[r[0]];
  const top = f.src.split("/")[0].split(/[ .;]/)[0];
  return {
    id: r[0], text: r[1], src: f.src, kindRaw: f.kind, date: f.date,
    y: r[3], p: r[4], x: r[5], L: r[6], lip: r[12], expert: r[11],
    outside: r[6] === 5 ? 1 : 0, example: 0,
    area: r[6] === 5 && !AREA[top] ? "outside" : (AREA[top] || "other"),
    kind: kindOf(f.kind),
    order: parseInt(r[0].slice(1), 10) + (r[0].includes("′") ? 0.5 : 0),
    why: [r[7], r[9], r[8]].filter(Boolean).join(" · "),
  };
});
AN.forEach((a, i) => rows.push({
  id: "X" + (i + 1), text: a[0] + ". " + a[4], src: "outside example (Findings frame, for scale)", kindRaw: "external", date: "",
  y: a[1], p: a[2], x: a[3], L: 6, lip: 0, expert: 0, outside: 1, example: 1, area: "outside", kind: "external", order: null, why: a[4],
}));
const N = rows.length;

// ---- text: TF-IDF → 8 latent dimensions ----
const STOP = new Set("the and for with that this from are was were not but its it's has have had all any can one two only into than then they them their which when where what who our ours also more most less each every some such over under about above below same other there here does done been being would could should will may might very just yet still now new old per via its".split(" "));
const toks = t => (t.toLowerCase().normalize("NFKD").replace(/[̀-ͯ]/g, "").match(/[a-z][a-z0-9]{2,}/g) || [])
  .filter(w => !STOP.has(w)).map(w => w.replace(/(ies)$/, "y").replace(/([^s])s$/, "$1"));
const docs = rows.map(r => toks(r.text));
const df = {}; docs.forEach(d => new Set(d).forEach(w => df[w] = (df[w] || 0) + 1));
const vocab = Object.keys(df).filter(w => df[w] >= 3 && df[w] <= N / 2).sort();
const vi = Object.fromEntries(vocab.map((w, i) => [w, i]));
const T = docs.map(d => {
  const v = new Float64Array(vocab.length), tf = {};
  d.forEach(w => { if (w in vi) tf[w] = (tf[w] || 0) + 1; });
  for (const w in tf) v[vi[w]] = (1 + Math.log(tf[w])) * Math.log(N / df[w]);
  const n = Math.hypot(...v) || 1; return Array.from(v, x => x / n);
});
center(T);
// SVD of T via eigen-decomposition of the N×N Gram matrix
const G = T.map(a => T.map(b => dot(a, b)));
const gE = jacobi(G);
const KT = 8;
const textDims = gE.vectors.slice(0, KT).map((u, k) => u.map(x => x * Math.sqrt(Math.max(gE.values[k], 0))));
// word loadings of each text dimension (for naming)
const textWords = gE.vectors.slice(0, KT).map(u => {
  const w = vocab.map((_, j) => rows.reduce((s, _, i) => s + u[i] * T[i][j], 0));
  const ord = w.map((v, j) => [v, vocab[j]]).sort((a, b) => b[0] - a[0]);
  return { plus: ord.slice(0, 6).map(o => o[1]), minus: ord.slice(-6).reverse().map(o => o[1]) };
});

// ---- feature table ----
const ours = rows.filter(r => r.x >= 0 && r.x <= 3);
const meanClose = ours.reduce((s, r) => s + r.x, 0) / ours.length;
const meanOrder = rows.filter(r => r.order !== null).reduce((s, r) => s + r.order, 0) / rows.filter(r => r.order !== null).length;
const groups = [];
const col = (group, name, f) => { let g = groups.find(g => g.name === group); if (!g) groups.push(g = { name: group, cols: [] }); g.cols.push({ name, v: rows.map(f) }); };
col("surprise", "surprise level", r => r.y);
col("proof level", "proof level", r => r.p);
col("closeness", "closeness: further from known work", r => r.x >= 0 && r.x <= 3 ? r.x : meanClose);
col("closeness", "closeness: not searched", r => r.x === 5 ? 1 : 0);
col("expert review", "expert review", r => r.expert);
col("ours vs outside", "outside (not ours)", r => r.outside);
const AREAS = ["explore", "math", "review", "board", "lean", "lit", "paper", "other", "outside"];
AREAS.forEach(a => col("area", "area: " + a, r => r.area === a ? 1 : 0));
const KINDS = ["proved", "observed", "external", "negative", "opinion", "lean", "restatement"];
KINDS.forEach(k => col("kind", "kind: " + k, r => r.kind === k ? 1 : 0));
col("order found", "order found (finding ID)", r => r.order === null ? meanOrder : r.order);
for (let k = 0; k < KT; k++) col("text", "text " + (k + 1) + ": " + textWords[k].plus.slice(0, 3).join(", ") + " vs " + textWords[k].minus.slice(0, 3).join(", "), (r, i) => textDims[k][i]);

const cols = [], dropped = [];
for (const g of groups) {
  const live = g.cols.filter(c => sd(c.v) > 1e-12);
  g.cols.filter(c => sd(c.v) <= 1e-12).forEach(c => dropped.push(c.name + " (same value for every finding)"));
  const w = live.length ? 1 / Math.sqrt(live.length) : 0;
  live.forEach(c => { const m = mean(c.v), s = sd(c.v); cols.push({ group: g.name, name: c.name, w, v: c.v.map(x => (x - m) / s * w) }); });
}
const P = cols.length;
const C = cols.map(a => cols.map(b => a.v.reduce((s, x, i) => s + x * b.v[i], 0) / (N - 1)));
const E = jacobi(C);
const total = E.values.reduce((s, v) => s + v, 0);
const share = E.values.map(v => v / total);
// sign convention: PC1 positive towards higher proof level, PC2 positive towards higher surprise
const pc = [0, 1].map(k => E.vectors[k].slice());
const ip = cols.findIndex(c => c.name === "proof level"), iy = cols.findIndex(c => c.name === "surprise level");
if (pc[0][ip] < 0) pc[0] = pc[0].map(x => -x);
if (pc[1][iy] < 0) pc[1] = pc[1].map(x => -x);
const score = rows.map((_, i) => pc.map(u => cols.reduce((s, c, j) => s + c.v[i] * u[j], 0)));
// loadings as correlation of each (unweighted) feature with the component score
const loadings = pc.map((u, k) => cols.map((c, j) => ({ name: c.name, group: c.group, w: u[j], r: corr(c.v, score.map(s => s[k])) }))
  .sort((a, b) => Math.abs(b.r) - Math.abs(a.r)));

// group shares of each component (sum of squared weights per group)
const groupShare = pc.map(u => { const g = {}; cols.forEach((c, j) => g[c.group] = (g[c.group] || 0) + u[j] * u[j]); return g; });

// ---- shuffle baseline: each group's columns permuted across rows together, 20 times ----
let rng = 12345; const rand = () => (rng = (rng * 1103515245 + 12345) % 2147483648) / 2147483648;
const base = [];
for (let t = 0; t < 20; t++) {
  const perm = {}; groups.forEach(g => { const p = rows.map((_, i) => i); for (let i = N - 1; i > 0; i--) { const j = Math.floor(rand() * (i + 1)); [p[i], p[j]] = [p[j], p[i]]; } perm[g.name] = p; });
  const V = cols.map(c => perm[c.group].map(i => c.v[i]));
  const Cs = V.map(a => V.map(b => a.reduce((s, x, i) => s + x * b[i], 0) / (N - 1)));
  const Es = jacobi(Cs); const ts = Es.values.reduce((s, v) => s + v, 0);
  base.push([Es.values[0] / ts, Es.values[1] / ts]);
}

// ---- k-means on PC1..PC2 (standardised by sd) for cluster marks ----
const K = +(process.env.K || 6);
const sx = sd(score.map(s => s[0])), syy = sd(score.map(s => s[1]));
const pts = score.map(s => [s[0] / sx, s[1] / syy]);
let best = null;
for (let rep = 0; rep < 30; rep++) {
  let cen = []; const used = new Set();
  while (cen.length < K) { const i = Math.floor(rand() * N); if (!used.has(i)) { used.add(i); cen.push(pts[i].slice()); } }
  let lab = [];
  for (let it = 0; it < 100; it++) {
    lab = pts.map(p => { let b = 0, bd = 1e9; cen.forEach((c, k) => { const d = (p[0] - c[0]) ** 2 + (p[1] - c[1]) ** 2; if (d < bd) { bd = d; b = k; } }); return b; });
    cen = cen.map((c, k) => { const m = pts.filter((_, i) => lab[i] === k); return m.length ? [mean(m.map(p => p[0])), mean(m.map(p => p[1]))] : c; });
  }
  const sse = pts.reduce((s, p, i) => s + (p[0] - cen[lab[i]][0]) ** 2 + (p[1] - cen[lab[i]][1]) ** 2, 0);
  if (!best || sse < best.sse) best = { sse, lab, cen };
}
const clusters = best.cen.map((c, k) => {
  const m = rows.map((r, i) => [r, i]).filter(([, i]) => best.lab[i] === k);
  const cnt = f => { const o = {}; m.forEach(([r]) => { const v = f(r); o[v] = (o[v] || 0) + 1; }); return Object.entries(o).sort((a, b) => b[1] - a[1]).slice(0, 4); };
  return { k, n: m.length, cx: c[0] * sx, cy: c[1] * syy, area: cnt(r => r.area), kind: cnt(r => r.kind), p: cnt(r => r.p), y: cnt(r => r.y), outside: m.filter(([r]) => r.outside).length,
    sample: m.slice(0, 400).map(([r]) => r.id + " " + r.text.slice(0, 90)) };
});

console.log(JSON.stringify({
  n: N, nFindings: D.length, nExamples: AN.length, vocab: vocab.length, textDims: KT, features: P, dropped,
  share: share.slice(0, 6), baseline: { mean: [mean(base.map(b => b[0])), mean(base.map(b => b[1]))], max: [Math.max(...base.map(b => b[0])), Math.max(...base.map(b => b[1]))] },
  groupShare, loadings, textWords,
  rows: rows.map((r, i) => ({ ...r, pc1: score[i][0], pc2: score[i][1], cl: best.lab[i] })), clusters,
  cols: cols.map(c => ({ group: c.group, name: c.name, z: c.v.map(x => +(x / c.w).toFixed(3)) })),
}, null, 1));

// ---- helpers ----
function mean(a) { return a.reduce((s, x) => s + x, 0) / a.length; }
function sd(a) { const m = mean(a); return Math.sqrt(a.reduce((s, x) => s + (x - m) ** 2, 0) / (a.length - 1)); }
function corr(a, b) { const ma = mean(a), mb = mean(b); let s = 0, sa = 0, sb = 0; for (let i = 0; i < a.length; i++) { s += (a[i] - ma) * (b[i] - mb); sa += (a[i] - ma) ** 2; sb += (b[i] - mb) ** 2; } return s / Math.sqrt(sa * sb || 1); }
function dot(a, b) { let s = 0; for (let i = 0; i < a.length; i++) s += a[i] * b[i]; return s; }
function center(M) { const m = M[0].map((_, j) => mean(M.map(r => r[j]))); M.forEach(r => r.forEach((_, j) => r[j] -= m[j])); }
function jacobi(S) {
  const n = S.length, A = S.map(r => Float64Array.from(r)), V = Array.from({ length: n }, (_, i) => { const r = new Float64Array(n); r[i] = 1; return r; });
  for (let sweep = 0; sweep < 100; sweep++) {
    let off = 0; for (let i = 0; i < n; i++) for (let j = i + 1; j < n; j++) off += A[i][j] ** 2;
    if (off < 1e-22) break;
    for (let p = 0; p < n; p++) for (let q = p + 1; q < n; q++) {
      if (Math.abs(A[p][q]) < 1e-15) continue;
      const th = (A[q][q] - A[p][p]) / (2 * A[p][q]);
      const t = Math.sign(th || 1) / (Math.abs(th) + Math.sqrt(th * th + 1)), c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (let k = 0; k < n; k++) { const akp = A[k][p], akq = A[k][q]; A[k][p] = c * akp - s * akq; A[k][q] = s * akp + c * akq; }
      for (let k = 0; k < n; k++) { const apk = A[p][k], aqk = A[q][k]; A[p][k] = c * apk - s * aqk; A[q][k] = s * apk + c * aqk; }
      for (let k = 0; k < n; k++) { const vkp = V[k][p], vkq = V[k][q]; V[k][p] = c * vkp - s * vkq; V[k][q] = s * vkp + c * vkq; }
    }
  }
  const idx = [...Array(n).keys()].sort((a, b) => A[b][b] - A[a][a]);
  return { values: idx.map(i => A[i][i]), vectors: idx.map(i => V.map(r => r[i])) };
}
