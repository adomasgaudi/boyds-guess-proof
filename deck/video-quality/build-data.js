// Merge rubric.json + measured.json + scores.js + sources.json -> data.json (the file the page loads).
// Usage: node build-data.js [status text]   (omit the text to drop the "under construction" banner)
const fs = require('fs'), path = require('path');
const R = JSON.parse(fs.readFileSync(path.join(__dirname, 'rubric.json'), 'utf8'));
const M = JSON.parse(fs.readFileSync(path.join(__dirname, 'measured.json'), 'utf8'));
const SRC = JSON.parse(fs.readFileSync(path.join(__dirname, 'sources.json'), 'utf8'));
const { K, S, P, KP } = require('./scores.js');
const criteria = R.criteria.slice();
const NS = K.length + KP.length;
criteria.push({ id: 'visual_mean', name: 'Pictures (mean of the 4 picture scores)', short: 'pictures', type: 'subjective', better: 'high', how: 'Average of Picture matches the words, Beauty and craft, Picture made from real data and Visual depth.', why: 'One number for how good the pictures are, separate from the script.' });
criteria.push({ id: 'overall', name: 'Overall (mean of the ' + NS + ' scores)', short: 'overall', type: 'subjective', better: 'high', how: 'Plain average of the ' + NS + ' 0–5 scores. No weights.', why: 'A single number for sorting; the separate scores say why. Since 12 Dec 2026 it includes three picture scores (craft, real data, depth), so a still but beautiful computed picture is no longer scored below a busy one.' });
const items = M.map(r => {
  const sc = S[r.id]; const m = Object.assign({}, r.m);
  const pc = P[r.id];
  if (sc) { K.forEach((k, i) => m[k] = sc.s[i]); if (pc) { KP.forEach((k, i) => m[k] = pc.p[i]); if (pc.visuals != null) m.visuals = pc.visuals; }
    const all = K.concat(pc ? KP : []).map(k => m[k]); m.overall = +(all.reduce((a, b) => a + b, 0) / all.length).toFixed(2);
    if (pc) m.visual_mean = +((m.visuals + m.craft + m.real_data + m.depth) / 4).toFixed(2); }
  const tech = sc && sc.tech ? sc.tech.slice() : [];
  if (r.group !== 'ours' && r.replay_peak) tech.push('Most-replayed moment (YouTube heat map, after the first 30 s): ' + r.replay_peak);
  return { id: r.id, title: r.title, short: (sc && sc.short) || r.short || r.title.slice(0, 20), group: r.group, url: r.url, duration_s: r.duration_s, source: r.source,
    summary: sc ? sc.sum : '', techniques: tech, failures: sc && sc.fail ? sc.fail : [], why: (pc && pc.why) || undefined, m };
});
const status = process.argv[2] ? { label: 'Under construction.', text: ' ' + process.argv[2] } : null;
const data = { updated: new Date().toISOString().slice(0, 10), status,
  lede: 'Twenty-six videos from eight channels and eighteen of our own decks and videos, measured and scored on one rubric. Pick any two criteria as axes. Circles are YouTube videos; diamonds are ours. Revised 12 December: three picture scores added (beauty and craft, picture made from real data, visual depth), and how often the picture changes is now context, not a target.',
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
