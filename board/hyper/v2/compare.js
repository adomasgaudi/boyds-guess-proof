// Compare candidate representations: how well does each 5-D space show groups?
const { pca, varimax, ward, cut, silhouette, eta2 } = require("./lib.js");
const E = require("./emb.json"); const { L } = require("./labels-v2.js"); const P = require("../prompts-raw-v2.json").prompts;
const ids = E.ids, n = ids.length;
// TF-IDF (V1 rules) with optional bigrams
const STOP = new Set("the and for that this with you are not but have has was were what why how who can could should would will just also all any its it's i'd i'm dont don't than then them they their there these those from into onto out our ours your yours about more most some such very much only like make made want need let lets let's does did done doing been being get got one two three use used using here now still again another other each every where when which while same too yes nah okay uh did isn't i've we've we'll you're it's".split(" "));
const stem = (w) => w.replace(/'s$/, "").replace(/(ies)$/, "y").replace(/([^s])s$/, "$1");
const tok = (s) => (s.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").match(/[a-z][a-z0-9']{2,}/g) || []).filter((w) => !STOP.has(w)).map(stem).filter((w) => w.length >= 3 && !STOP.has(w));
function tfidf(bi, lab) { const docs = ids.map((i) => { const t = tok(P[i].text + (lab ? " " + L[i][1].replace(" - ", " ") : "")); return bi ? t.concat(t.slice(1).map((w, j) => t[j] + "_" + w)) : t; });
  const df = new Map(); docs.forEach((d) => new Set(d).forEach((w) => df.set(w, (df.get(w) || 0) + 1)));
  const vocab = [...df].filter(([w, c]) => c >= 2 && c <= n / 2).map(([w]) => w); const col = new Map(vocab.map((w, j) => [w, j]));
  return docs.map((doc) => { const tf = new Map(); doc.forEach((w) => col.has(w) && tf.set(w, (tf.get(w) || 0) + 1)); const v = new Array(vocab.length).fill(0); for (const [w, c] of tf) v[col.get(w)] = (1 + Math.log(c)) * Math.log(n / df.get(w)); const nr = Math.hypot(...v) || 1; return v.map((x) => x / nr); }); }
const topic = ids.map((i) => L[i][0]);
function ari(a, b) { const key = (x) => String(x); const ct = new Map(), ra = new Map(), rb = new Map(); a.forEach((x, i) => { const k = key(x) + "|" + key(b[i]); ct.set(k, (ct.get(k) || 0) + 1); ra.set(x, (ra.get(x) || 0) + 1); rb.set(b[i], (rb.get(b[i]) || 0) + 1); });
  const c2 = (m) => (m * (m - 1)) / 2; let s = 0; for (const v of ct.values()) s += c2(v); let sa = 0, sb = 0; for (const v of ra.values()) sa += c2(v); for (const v of rb.values()) sb += c2(v); const e = (sa * sb) / c2(a.length); return (s - e) / ((sa + sb) / 2 - e); }
const CANDS = { "tfidf words (V1)": tfidf(false, true), "tfidf words+bigrams, no labels": tfidf(true, false), "emb text": E.text, "emb label+text": E.label };
for (const [name, X] of Object.entries(CANDS)) for (const rot of [false, true]) {
  const p = pca(X, 5); let S = p.scores; if (rot) S = varimax(S).Y;
  const m = ward(S); let best = null; const sils = [];
  for (let k = 3; k <= 15; k++) { const lab = cut(m, n, k); const s = silhouette(S, lab).mean; sils.push(k + ":" + s.toFixed(3)); if (!best || s > best.s) best = { k, s, lab }; }
  const et = [0, 1, 2, 3, 4].map((a) => eta2(S.map((r) => r[a]), best.lab));
  let s2 = 0, c = 0; for (let a = 0; a < 5; a++) for (let b = a + 1; b < 5; b++) { s2 += silhouette(S.map((r) => [r[a], r[b]]), best.lab).mean; c++; }
  const sizes = []; best.lab.forEach((l) => (sizes[l] = (sizes[l] || 0) + 1));
  console.log(`${name}${rot ? " +varimax" : ""}: share5 ${(100 * p.shares.reduce((s, x) => s + x, 0)).toFixed(1)}% [${p.shares.map((x) => (100 * x).toFixed(1)).join(" ")}] | k*=${best.k} sil5=${best.s.toFixed(3)} sil2avg=${(s2 / c).toFixed(3)} eta2=[${et.map((x) => x.toFixed(2)).join(" ")}] ARI(topics)=${ari(best.lab, topic).toFixed(2)} sizes ${sizes.join(",")}\n   ${sils.join(" ")}`);
}
