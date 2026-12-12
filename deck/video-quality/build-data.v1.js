// Merge rubric.json + measured.json + scores.js + sources.json -> data.json (the file the page loads).
// Usage: node build-data.js [status text]   (omit the text to drop the "under construction" banner)
const fs = require('fs'), path = require('path');
const R = JSON.parse(fs.readFileSync(path.join(__dirname, 'rubric.json'), 'utf8'));
const M = JSON.parse(fs.readFileSync(path.join(__dirname, 'measured.json'), 'utf8'));
const SRC = JSON.parse(fs.readFileSync(path.join(__dirname, 'sources.json'), 'utf8'));
const { K, S } = require('./scores.js');
const criteria = R.criteria.slice();
criteria.push({ id: 'overall', name: 'Overall (mean of the 17 scores)', short: 'overall', type: 'subjective', better: 'high', how: 'Plain average of the seventeen 0–5 scores. No weights.', why: 'A single number for sorting; the separate scores say why.' });
const items = M.map(r => {
  const sc = S[r.id]; const m = Object.assign({}, r.m);
  if (sc) { K.forEach((k, i) => m[k] = sc.s[i]); m.overall = +(sc.s.reduce((a, b) => a + b, 0) / sc.s.length).toFixed(2); }
  const tech = sc && sc.tech ? sc.tech.slice() : [];
  if (r.group !== 'ours' && r.replay_peak) tech.push('Most-replayed moment (YouTube heat map, after the first 30 s): ' + r.replay_peak);
  return { id: r.id, title: r.title, short: (sc && sc.short) || r.short || r.title.slice(0, 20), group: r.group, url: r.url, duration_s: r.duration_s, source: r.source,
    summary: sc ? sc.sum : '', techniques: tech, failures: sc && sc.fail ? sc.fail : [], m };
});
const status = process.argv[2] ? { label: 'Under construction.', text: ' ' + process.argv[2] } : null;
const data = { updated: new Date().toISOString().slice(0, 10), status,
  lede: 'Twenty-six videos from eight channels and fifteen of our own decks and videos, measured and scored on one rubric. Pick any two criteria as axes. Circles are YouTube videos; diamonds are ours.',
  groups: R.groups, criteria, presets: R.presets, sources: SRC, items };
fs.writeFileSync(path.join(__dirname, 'data.json'), JSON.stringify(data, null, 1));

// group medians for the write-up
const med = a => { a = a.filter(x => x != null).sort((x, y) => x - y); return a.length ? (a.length % 2 ? a[a.length >> 1] : (a[a.length / 2 - 1] + a[a.length / 2]) / 2) : null; };
const good = items.filter(i => i.group !== 'ours'), ours = items.filter(i => i.group === 'ours');
const rows = criteria.map(c => { const g = good.map(i => i.m[c.id]), o = ours.map(i => i.m[c.id]); const f = x => x == null ? '–' : (+x.toFixed(2)); const gv = g.filter(x => x != null), ov = o.filter(x => x != null);
  return [c.id, f(med(g)), gv.length ? f(Math.min(...gv)) + '–' + f(Math.max(...gv)) : '–', f(med(o)), ov.length ? f(Math.min(...ov)) + '–' + f(Math.max(...ov)) : '–', (items.find(i => i.id === 'boyd').m[c.id] ?? '–')]; });
console.log('criterion | channels median | range | ours median | range | Boyd');
rows.forEach(r => console.log(r.join(' | ')));
console.log('\nper channel overall:'); R.groups.forEach(g => { const a = items.filter(i => i.group === g.id); if (a.length) console.log(g.name, +med(a.map(i => i.m.overall)).toFixed(2), 'wpm', med(a.map(i => i.m.wpm)), 'you', med(a.map(i => i.m.you_rate)), 'contr', med(a.map(i => i.m.contr_rate)), 'scene', med(a.map(i => i.m.scene_change))); });
console.log('\nranked:'); items.slice().sort((a, b) => b.m.overall - a.m.overall).forEach(i => console.log(i.m.overall, i.group, i.short));
