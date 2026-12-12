// Per-session activity split, last actions and final deliverable from the session logs; findings with time and agent.
// Usage: node activity.js  (reads tl.json, data.json, ../race/race-data.json, ../../FINDINGS.md, ../gen3/status.json; writes act.json)
const fs = require('fs'), P = 'C:/Users/fresh prince/.claude/projects/C--/';
const D = require('./tl.json'), DATA = require('./data.json');
const DAY0 = Date.parse('2026-12-07T22:00:00Z'), M = (t) => +((t - DAY0) / 60e3).toFixed(1);
const files = fs.readdirSync(P).filter((x) => x.endsWith('.jsonl'));
const CAT = (name) => /^(Write|Edit|MultiEdit|NotebookEdit)$/.test(name) ? 'write'
 : /^(Bash|PowerShell|TaskStop|Monitor)$/.test(name) ? 'run'
 : /^(Read|Grep|Glob|WebFetch|WebSearch|ToolSearch)$/.test(name) || /read_file|list_files|get_artifact|read_artifact|search/i.test(name) && !/Browser|chrome/.test(name) ? 'read'
 : /Claude_Browser|claude-in-chrome|claude-artifacts|computer-use|visualize/.test(name) ? 'browse'
 : /start_session|SendMessage|send_message|Agent$|Workflow/.test(name) ? 'delegate'
 : 'other';
const short = (s, n = 70) => (s.length > n ? s.slice(0, n - 1) + '…' : s);
const lastOf = (name, inp) => {
 inp = inp || {};
 if (inp.description) return short(inp.description);
 if (inp.file_path) return (/^(Write|Edit)/.test(name) ? 'edits ' : 'reads ') + inp.file_path.split(/[\\/]/).slice(-2).join('/');
 if (inp.title && /start_session/.test(name)) return 'starts ' + inp.title;
 if (inp.to && /SendMessage/.test(name)) return 'messages ' + (inp.summary || 'a session');
 if (inp.pattern) return 'searches ' + short(inp.pattern, 40);
 if (inp.action) return name.split('__').pop() + ' ' + inp.action;
 return name.split('__').pop();
};
const out = { sessions: {}, findings: [] };
const firstRow = {}; // finding number -> {t, id}
const wanted = new Set(D.tl.map((s) => s.id));
for (const s of D.tl) {
 const f = files.find((x) => x.startsWith(s.id)); if (!f) continue;
 const ev = [];
 for (const line of fs.readFileSync(P + f, 'utf8').split('\n')) {
  if (!line) continue; let e; try { e = JSON.parse(line); } catch { continue; }
  const t = +new Date(e.timestamp), m = e.message; if (!t || !m) continue;
  if (e.type === 'assistant' && Array.isArray(m.content)) {
   const tu = m.content.filter((c) => c.type === 'tool_use');
   if (tu.length) {
    const c = tu[tu.length - 1]; ev.push({ t, k: 'tool', cat: CAT(c.name), last: lastOf(c.name, c.input) });
    for (const x of tu) { const js = JSON.stringify(x.input || {}); for (const mm of js.matchAll(/\| (F\d{3}) \| 2026-12-0\d \|/g)) if (!firstRow[mm[1]] || firstRow[mm[1]].t > t) firstRow[mm[1]] = { t, id: s.id }; }
   } else {
    const txt = m.content.filter((c) => c.type === 'text').map((c) => c.text).join(' ');
    ev.push({ t, k: m.stop_reason === 'end_turn' ? 'end' : 'say', txt });
   }
  } else if (e.type === 'user') ev.push({ t, k: 'in' });
 }
 ev.sort((a, b) => a.t - b.t);
 const seg = []; const last = []; let fin = '';
 for (let i = 0; i < ev.length - 1; i++) {
  const a = ev[i], dt = ev[i + 1].t - a.t; if (dt <= 0) continue;
  if (a.k === 'end') continue;
  const cat = a.k === 'tool' ? a.cat : 'think', d = Math.min(dt, 10 * 60e3);
  const p = seg[seg.length - 1], am = M(a.t), bm = M(a.t + d);
  if (p && p[2] === cat && am - p[1] < 0.15) p[1] = bm; else if (bm > am) seg.push([am, bm, cat]);
  if (a.k === 'tool') { const L = last[last.length - 1]; if (!L || (am - L[0] >= 1 && L[1] !== a.last)) last.push([am, a.last]); }
 }
 for (const e of ev) if (e.k === 'end' && e.txt) fin = e.txt;
 const link = (fin.match(/https:\/\/claude\.ai\/artifact\/[A-Za-z0-9]+/) || [''])[0];
 const path = (fin.match(/`?((?:board|explore|lean|post|paper|deck|math|research|review)\/[\w./-]+\.(?:md|html|lean|tex|mp4|json))`?/) || ['', ''])[1];
 out.sessions[s.id.slice(0, 8)] = { seg: seg.filter((x) => x[1] - x[0] >= 0.1), last: last.slice(-40).map(([m, x]) => [m, short(x, 52)]), link, path };
}
// findings: race-data (up to 19:07) for the early rows, the first log that wrote the row for later ones
const race = require('../race/race-data.json').findings;
const status = require('../gen3/status.json');
const rows = fs.readFileSync('../../FINDINGS.md', 'utf8').split('\n').filter((l) => /^\| F\d{3} \|/.test(l));
const seen = new Set();
for (const l of rows) {
 const c = l.split('|').map((x) => x.trim()); const n = c[1]; if (seen.has(n)) continue; seen.add(n);
 const S = +c[c.length - 3] || 0, I = +c[c.length - 2] || 0, kind = c[5] || '';
 const r = race.find((x) => x.n === n); let t = null, id = null;
 if (r && (r.t || r.born)) { t = Date.parse(r.t || r.born); id = r.session || null; if (!id && r.who) { const c = D.tl.filter((x) => x.title === r.who && x.first <= t + 60e3).sort((a, b) => b.first - a.first)[0]; if (c) id = c.id; } } else if (firstRow[n]) { t = firstRow[n].t; id = firstRow[n].id; }
 if (!t) continue;
 const st = status[n]; const ours = !/external/.test(kind);
 const isNew = !!(st && st.novelty && st.novelty[1] === true && !/superseded/.test(kind));
 out.findings.push({ n, m: M(t), id: id ? id.slice(0, 8) : null, S, I, ours, isNew, text: short(c[3], 120) });
}
fs.writeFileSync('act.json', JSON.stringify(out));
console.log('sessions', Object.keys(out.sessions).length, 'findings', out.findings.length, 'with agent', out.findings.filter((f) => f.id && DATA.ss.some((s) => s.id === f.id)).length, 'new', out.findings.filter((f) => f.isNew).map((f) => f.n).join(','), 'size', JSON.stringify(out).length);
