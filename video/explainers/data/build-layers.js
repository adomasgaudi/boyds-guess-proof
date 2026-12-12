// Word-level layers for every scored video: where "you", I/we, contractions, turns, because/so and questions fall,
// sentence lengths in order, plus per-step picture change (from storyboard frames / our mp4s, see picture.py).
// Usage: node data/build-layers.js <txtDir>   (txtDir: YouTube transcripts "[m:ss] text", from deck/video-quality/measure.js)
const fs = require('fs'), path = require('path');
const ROOT = path.resolve(__dirname, '..', '..', '..');
const src = fs.readFileSync(path.join(ROOT, 'deck/video-quality/measure.js'), 'utf8');
const OURS = eval(src.match(/const OURS = (\[[\s\S]*?\n\]);/)[1]);
const count = (t, re) => (t.match(re) || []).length;
eval(src.match(/function narrText[\s\S]*?\n}\n/)[0]);
const SLOP = eval('(' + src.match(/const SLOP = (\{[\s\S]*?\n\});/)[1] + ')');
const D = JSON.parse(fs.readFileSync(path.join(ROOT, 'deck/video-quality/data.json'), 'utf8'));
// Freeze the comparison to the original study's 41 videos (data.v1.json); later remakes are scored by their maker and excluded.
const ORIG = new Set(JSON.parse(fs.readFileSync(path.join(ROOT, 'deck/video-quality/data.v1.json'), 'utf8')).items.map(x => x.id));
D.items = D.items.filter(x => ORIG.has(x.id));
const txtDir = process.argv[2];
const CLS = {
  you: /^(you|your|you're|you've|you'll|you'd|yourself|yours)$/,
  me: /^(i|i'm|i've|i'll|i'd|me|my|we|we're|we've|we'll|us|our|let's)$/,
  contr: /^(\w+n't|\w+'(re|ve|ll|d|m)|(it|that|there|what|let|he|she|here|who|where|how)'s)$/,
  turn: /^(but|however|yet|except|although|though|actually|instead)$/,
  cause: /^(because|so|therefore|since|hence|thus)$/,
};
function layer(words) { // words: [{w, t}] with t in seconds
  const L = { you: [], me: [], contr: [], turn: [], cause: [], q: [], sent: [] };
  let sl = 0, sStart = null;
  for (const { w, t } of words) {
    const lw = w.toLowerCase().replace(/[’]/g, "'").replace(/^[^a-z0-9']+|[^a-z0-9']+$/g, '');
    for (const k in CLS) if (CLS[k].test(lw)) L[k].push(+t.toFixed(1));
    sl++; if (sStart == null) sStart = t;
    if (/[.?!]["”']?$/.test(w)) { L.sent.push([+sStart.toFixed(1), sl]); if (/\?["”']?$/.test(w)) L.q.push(+t.toFixed(1)); sl = 0; sStart = null; }
  }
  return L;
}
const out = {};
for (const it of D.items) {
  let words = [], dur = it.duration_s;
  if (it.group !== 'ours') {
    const lines = fs.readFileSync(path.join(txtDir, it.id + '.txt'), 'utf8').split('\n').map(l => { const m = l.match(/^\[(\d+):(\d+)\] (.*)$/); return m ? { t: +m[1] * 60 + +m[2], s: m[3] } : null; }).filter(Boolean);
    lines.forEach((l, i) => { const ws = l.s.split(/\s+/).filter(Boolean), t1 = i + 1 < lines.length ? lines[i + 1].t : l.t + ws.length * 0.35;
      ws.forEach((w, j) => words.push({ w, t: l.t + (t1 - l.t) * j / ws.length })); });
  } else {
    const o = OURS.find(o => o.id === it.id); if (!o) { console.error('no narr', it.id); continue; }
    const ws = narrText(o).text.split(/\s+/).filter(Boolean);
    ws.forEach((w, j) => words.push({ w, t: dur * j / ws.length })); // uniform: our narration has no word timings
  }
  const punct = it.group === 'ours' || !/unpunctuated/.test(it.source || '');
  const L = layer(words); if (!punct) { L.q = null; L.sent = null; }
  // set-piece phrases ("AI tics", measure.js SLOP list) by character offset -> word -> time; fragment beats need punctuation
  const text = words.map(x => x.w).join(' '), starts = []; let c = 0; for (const x of words) { starts.push(c); c += x.w.length + 1; }
  const at = (ci) => { let lo = 0, hi = starts.length - 1; while (lo < hi) { const m = (lo + hi + 1) >> 1; if (starts[m] <= ci) lo = m; else hi = m - 1; } return +words[lo].t.toFixed(1); };
  L.tic = [];
  for (const k in SLOP) { if (SLOP[k]) for (const re of SLOP[k]) { const r = new RegExp(re.source, re.flags.includes('g') ? re.flags : re.flags + 'g'); let m; while ((m = r.exec(text))) { L.tic.push(at(m.index)); if (!m[0].length) r.lastIndex++; } } }
  if (punct) for (const [t0, n] of (L.sent || [])) if (n <= 3) L.tic.push(t0);
  L.tic.sort((a, b) => a - b);
  L.wb = new Array(150).fill(0); for (const x of words) L.wb[Math.min(149, Math.floor(x.t / dur * 150))]++;
  out[it.id] = { g: it.group, short: it.short, title: it.title, dur, words: words.length, punct, overall: it.m.overall, L };
}
fs.writeFileSync(path.join(__dirname, 'layers.json'), JSON.stringify(out));
const s = Object.values(out); console.log(s.length, 'items;', s.filter(x => x.punct).length, 'punctuated');
