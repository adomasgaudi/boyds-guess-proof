// Independent re-computation for check g (written separately from embed.mjs / lib.js / model.js / build-v2.js).
// From the raw prompts (prompts-raw-v2.json) and the titles (labels-v2.js) it recomputes, by different code:
//   embeddings  : tokenizer + model called directly, mean pooling by attention mask, unit length (not the pipeline helper)
//   5 components : power iteration with deflation on the 384 x 384 covariance matrix (not Jacobi on the Gram matrix)
//   Ward         : naive centroid form, merge cost na*nb/(na+nb)*|ca-cb|^2 recomputed from members (not Lance-Williams)
// and compares with the numbers inside out/HyperTopicsV2.dc.html and stats-v2.json.
// Usage: node check-v2.mjs <transformers.node.mjs path>
import { createRequire } from "module"; import { pathToFileURL, fileURLToPath } from "url"; import fs from "fs"; import path from "path";
const require = createRequire(import.meta.url); const here = path.dirname(fileURLToPath(import.meta.url));
const { AutoTokenizer, AutoModel } = await import(pathToFileURL(process.argv[2]).href);
const raw = JSON.parse(fs.readFileSync(path.join(here, "..", "prompts-raw-v2.json"), "utf8")).prompts;
const { L, SKIP } = require("./labels-v2.js");
const keep = raw.map((p, i) => i).filter((i) => !SKIP.includes(i));
const textOf = (i) => { let t = raw[i].text.replace(/^\[pasted\] /, "").replace(/^Spoken on a voice call, by a caller who may not know of the latest messages above:\s*/, "").trim(); if (!t) t = "(screenshot)"; return L[i][1].replace(" - ", ": ") + ". " + t; };
const tok = await AutoTokenizer.from_pretrained("Xenova/all-MiniLM-L6-v2"); const model = await AutoModel.from_pretrained("Xenova/all-MiniLM-L6-v2", { dtype: "fp32" });
const X = [];
for (const i of keep) { const inp = await tok(textOf(i), { truncation: true }); const out = await model(inp); const h = out.last_hidden_state; const [, T, Hd] = h.dims; const m = inp.attention_mask.data;
  const v = new Float64Array(Hd); let cnt = 0; for (let t = 0; t < T; t++) { const w = Number(m[t]); cnt += w; for (let d = 0; d < Hd; d++) v[d] += w * h.data[t * Hd + d]; }
  let nr = 0; for (let d = 0; d < Hd; d++) { v[d] /= cnt; nr += v[d] * v[d]; } nr = Math.sqrt(nr); X.push(Array.from(v, (x) => x / nr)); }
const n = X.length, D = X[0].length;
// covariance and power iteration
const mu = new Float64Array(D); X.forEach((r) => r.forEach((x, j) => (mu[j] += x / n))); const Xc = X.map((r) => r.map((x, j) => x - mu[j]));
const Cv = Array.from({ length: D }, () => new Float64Array(D)); for (const r of Xc) for (let a = 0; a < D; a++) { const ra = r[a]; if (!ra) continue; for (let b = 0; b < D; b++) Cv[a][b] += ra * r[b]; }
let tr = 0; for (let a = 0; a < D; a++) tr += Cv[a][a];
const comps = [], eig = [];
for (let k = 0; k < 5; k++) { let v = Array.from({ length: D }, (_, j) => Math.sin(j + 1 + k)); let lam = 0;
  for (let it = 0; it < 5000; it++) { const w = new Float64Array(D); for (let a = 0; a < D; a++) { let s = 0; for (let b = 0; b < D; b++) s += Cv[a][b] * v[b]; w[a] = s; }
    for (const c of comps) { const p = c.reduce((s, x, j) => s + x * w[j], 0); for (let j = 0; j < D; j++) w[j] -= p * c[j]; }
    const nr = Math.hypot(...w); const nv = Array.from(w, (x) => x / nr); const diff = Math.min(nv.reduce((s, x, j) => s + (x - v[j]) ** 2, 0), nv.reduce((s, x, j) => s + (x + v[j]) ** 2, 0)); v = nv; lam = nr; if (diff < 1e-26) break; }
  comps.push(v); eig.push(lam); }
const pca10share = eig.reduce((s, x) => s + x, 0) / tr;
const Z = Xc.map((r) => comps.map((c) => c.reduce((s, x, j) => s + x * r[j], 0)));
// naive Ward
function wardCut(P, kmin, kmax) { const m = P.length, dd = P[0].length; let cl = P.map((p, i) => [i]); const cut = {};
  const cen = (g) => { const c = new Array(dd).fill(0); g.forEach((i) => P[i].forEach((x, j) => (c[j] += x / g.length))); return c; };
  while (cl.length > 1) { if (cl.length <= kmax && cl.length >= kmin) cut[cl.length] = cl.map((g) => g.slice());
    const cs = cl.map(cen); let bi = 0, bj = 1, bc = Infinity;
    for (let i = 0; i < cl.length; i++) for (let j = i + 1; j < cl.length; j++) { const a = cl[i].length, b = cl[j].length; let s = 0; for (let t = 0; t < dd; t++) s += (cs[i][t] - cs[j][t]) ** 2; const c = (a * b) / (a + b) * s; if (c < bc - 1e-15) { bc = c; bi = i; bj = j; } }
    cl[bi] = cl[bi].concat(cl[bj]); cl.splice(bj, 1); }
  const lab = {}; for (const k in cut) { const g = cut[k].sort((a, b) => b.length - a.length || Math.min(...a) - Math.min(...b)); const l = new Array(m); g.forEach((gg, c) => gg.forEach((i) => (l[i] = c))); lab[k] = l; } return lab; }
function sil(P, l) { const m = P.length, k = Math.max(...l) + 1; let tot = 0; for (let i = 0; i < m; i++) { const s = new Array(k).fill(0), c = new Array(k).fill(0); for (let j = 0; j < m; j++) if (j !== i) { s[l[j]] += Math.sqrt(P[i].reduce((q, x, t) => q + (x - P[j][t]) ** 2, 0)); c[l[j]]++; }
  if (!c[l[i]]) continue; const a = s[l[i]] / c[l[i]]; let b = Infinity; for (let q = 0; q < k; q++) if (q !== l[i] && c[q]) b = Math.min(b, s[q] / c[q]); tot += (b - a) / Math.max(a, b); } return tot / m; }
function choose(P, kmin, kmax) { const labs = wardCut(P, kmin, kmax); let b = null; const all = []; for (let k = kmin; k <= kmax; k++) { const s = sil(P, labs[k]); all.push([k, s]); if (!b || s > b.s + 1e-12) b = { k, s, l: labs[k] }; } return { ...b, all }; }
// the five axes: first five components, sign so that the long tail is positive (sum of cubes > 0)
let Y = Z.map((z) => z.slice(0, 5)); for (let a = 0; a < 5; a++) if (Y.reduce((q, y) => q + y[a] ** 3, 0) < 0) Y.forEach((y) => (y[a] = -y[a]));
const share5 = eig.slice(0, 5).reduce((s, x) => s + x, 0) / tr, shares = eig.slice(0, 5).map((x) => x / tr);
const cl = choose(Y, 3, 15);
// sub-groups: groups of >= 12, splits into 2..4 parts of >= 3, best silhouette kept if >= 0.30
const subs = new Array(n).fill(-1);
for (let c = 0; c < cl.k; c++) { const mem = cl.l.map((x, i) => (x === c ? i : -1)).filter((i) => i >= 0); if (mem.length < 12) continue; const P = mem.map((i) => Y[i]); const labs = wardCut(P, 2, 4); let b = null;
  for (let k = 2; k <= 4; k++) { const l = labs[k]; const sizes = [...Array(k).keys()].map((q) => l.filter((x) => x === q).length); if (Math.min(...sizes) < 3) continue; const sv = sil(P, l); if (!b || sv > b.s + 1e-12) b = { s: sv, l }; }
  if (b && b.s >= 0.3) mem.forEach((i, t) => (subs[i] = b.l[t])); }
const eta = [0, 1, 2, 3, 4].map((a) => { const m = Y.reduce((s, y) => s + y[a], 0) / n; let t = 0, bb = 0; Y.forEach((y) => (t += (y[a] - m) ** 2)); for (let c = 0; c < cl.k; c++) { const g = Y.filter((_, i) => cl.l[i] === c); const gmn = g.reduce((s, y) => s + y[a], 0) / g.length; bb += g.length * (gmn - m) ** 2; } return bb / t; });
// compare with the frame's own data
const html = fs.readFileSync(path.join(here, "..", "out", "HyperTopicsV2.dc.html"), "utf8"); const F = JSON.parse(html.match(/this\.D = (\[.*?\]);\n/)[1]); const FG = JSON.parse(html.match(/this\.G = (\[.*?\]);\n/)[1]);
const S = JSON.parse(fs.readFileSync(path.join(here, "stats-v2.json"), "utf8"));
let maxY = 0; F.forEach((r, i) => r[8].forEach((x, a) => (maxY = Math.max(maxY, Math.abs(x - Y[i][a])))));
const sameCl = F.every((r, i) => r[10] === cl.l[i]);
const sameSub = F.every((r, i) => r[11] === subs[i]);
const res = { prompts: n, framePrompts: F.length, embDims: D, share5: [share5, S.share5], shares: [shares, S.shares], clK: [cl.k, S.clK], eta: [eta, S.eta],
  maxAbsCoordDiff: maxY, groupAssignmentsIdentical: sameCl, subGroupAssignmentsIdentical: sameSub, groupSizes: FG.map((g, c) => [g.count, cl.l.filter((x) => x === c).length]), silhouette5: [cl.s, S.sil5] };
const tol = { coord: 2e-3, share: 1e-4, eta: 1e-3, silhouette: 1e-4 };
const pass = res.prompts === res.framePrompts && Math.abs(share5 - S.share5) < tol.share && shares.every((x, k) => Math.abs(x - S.shares[k]) < tol.share) && cl.k === S.clK && sameCl && sameSub && maxY < tol.coord && eta.every((x, k) => Math.abs(x - S.eta[k]) < tol.eta) && Math.abs(cl.s - S.sil5) < tol.silhouette;
console.log(JSON.stringify({ ...res, tolerance: tol, PASS: pass }, null, 1));
