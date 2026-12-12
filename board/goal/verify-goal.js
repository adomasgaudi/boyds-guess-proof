// Checks a Goal frame (live or local) against the orchestrator log and checklist.json. Prints PASS/FAIL lines.
// Usage: node board/goal/verify-goal.js <folder holding project/Goal.dc.html, project/canvas.json and the GoalSrc files> [log.jsonl or -] [measuredHeight]
//   live:  read_file paths [project/canvas.json, project/Goal.dc.html, project/Goal-notes.dc.html, project/GoalSrc-*.dc.html] -> pass the folder that holds project/
//   measuredHeight: content height of Goal.dc.html at 1600 px (local fallback-font measure, an over-estimate), default 1232.
const fs = require('fs'), path = require('path');
const LIVE = process.argv[2];
const LOG = (process.argv[3] && process.argv[3] !== '-' && process.argv[3]) || 'C:/Users/fresh prince/.claude/projects/C--/bdff118c-4a51-4ac6-b917-eae72b257af8.jsonl';
const MEAS = +(process.argv[4] || 1232) * 0.95;           // local measure runs 5-10% tall (HANDOFF §1.4); allow 5%
const BOARD = 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b';
const vil = iso => new Intl.DateTimeFormat('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit', hour12: false }).format(new Date(iso));
const unesc = s => s.replace(/&quot;/g, '"').replace(/&#39;/g, "'").replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&');

const goals = [], hooks = [], clears = [];
for (const line of fs.readFileSync(LOG, 'utf8').split('\n')) {
  if (!line.includes('/goal') && !line.includes('Stop hook feedback')) continue;
  let e; try { e = JSON.parse(line); } catch { continue; }
  if (e.type !== 'user' || typeof e.message?.content !== 'string') continue;
  const c = e.message.content;
  const g = c.match(/<command-name>\/goal<\/command-name>[\s\S]*?<command-args>([\s\S]*?)<\/command-args>/);
  if (g) (g[1].trim() === 'clear' ? clears : goals).push({ t: e.timestamp, text: g[1].trim() });
  else if (c.startsWith('Stop hook feedback')) { const m = c.match(/\]:\s*([\s\S]*)$/); if (m) hooks.push({ t: e.timestamp, v: m[1].trim() }); }
}
for (const a of [goals, hooks, clears]) a.sort((x, y) => x.t.localeCompare(y.t));
const goal = goals.at(-1), last = hooks.at(-1), cleared = clears.find(c => c.t > goal.t);
const first = last.v.split('.')[0];
const met = !/\bnot\b[^.]{0,20}\b(satisfied|met)\b|\bunsatisfied\b|\bnot yet\b/i.test(first) && /\b(satisfied|met)\b/i.test(first);

const html = fs.readFileSync(path.join(LIVE, 'project/Goal.dc.html'), 'utf8');
const text = unesc(html);
const canvas = JSON.parse(fs.readFileSync(path.join(LIVE, 'project/canvas.json'), 'utf8'));
const cl = JSON.parse(fs.readFileSync(path.join(__dirname, 'checklist.json'), 'utf8')).items;
const res = [];
const ck = (name, ok, info = '') => res.push((ok ? 'PASS ' : 'FAIL ') + name + (info ? ' · ' + info : ''));

const q = text.match(/“([^”]*)”/);
ck('goal text verbatim', q && q[1] === goal.text, q ? '' : 'no quote found');
ck('verdict MET/NOT MET matches latest hook', text.includes(met ? '>MET<' : '>NOT MET<'), (met ? 'MET' : 'NOT MET') + ' at ' + vil(last.t));
ck('latest verdict time in stamp and headline', text.includes('latest hook verdict ' + vil(last.t)) && text.includes('Latest verdict ' + vil(last.t)), vil(last.t));
ck('verdict text verbatim on frame', text.includes(last.v), last.v.length + ' chars');
ck('hook count', text.includes('of ' + hooks.length + ' hook checks'), hooks.length + ' checks in log');
ck('hook on/off state', cleared ? text.includes('HOOK OFF') && text.includes('cleared the goal at ' + vil(cleared.t)) : text.includes('HOOK ON'), cleared ? 'cleared ' + vil(cleared.t) : 'on');
const stamp = (html.match(/Updated (\d\d:\d\d) Vilnius/) || [])[1];
ck('update stamp present', !!stamp, stamp || 'none');
for (const it of cl) {
  const qq = (it.cite === 'goal' ? 'goal text: ' : 'verdict: ') + '“' + it.quote + '”';
  ck('row "' + it.label + '" quotes its source', text.includes(it.label) && text.includes(qq) && (it.cite === 'goal' ? goal.text : last.v).includes(it.quote));
  ck('row "' + it.label + '" styled ' + it.kind, text.includes((it.kind === 'outside' ? 'OUTSIDE FACT' : 'OURS') + '</b> · ' + qq));
}
{ const so = [...html.matchAll(/border-left: 4px solid (#[0-9a-f]{6})/g)].map(m => m[1]), da = [...html.matchAll(/border-left: 4px dashed (#[0-9a-f]{6})/g)].map(m => m[1]);
  const nO = cl.filter(i => i.kind !== 'outside').length, nX = cl.length - nO;
  ck('ours and outside styled apart', so.length === nO && da.length === nX && !so.some(c => da.includes(c)), `ours: ${so.length} solid ${[...new Set(so)]}, outside: ${da.length} dashed ${[...new Set(da)]} (colours after the design-system pass)`); }
const links = [...new Set([...html.matchAll(/<a [^>]*href="([^"]+)"/g)].map(m => m[1]).filter(h => /^https?:/.test(h)))];
ck('has file links', links.length > 0, links.length + ' distinct');
for (const l of links) {
  const m = l.match(/^https:\/\/claude\.ai\/artifact\/4Cuw8QSFQ5ZkRrg4c92j2b#play-(.+)$/);
  if (!m) { ck('link ' + l + ' is a board frame link (HANDOFF §11)', false); continue; }
  const f = m[1] + '.dc.html', live = fs.existsSync(path.join(LIVE, 'project', f));
  ck('link ' + m[1] + ': file live', live);
  ck('link ' + m[1] + ': placed on canvas', !!canvas.boards[f], canvas.boards[f] ? `x ${canvas.boards[f].x} y ${canvas.boards[f].y}` : 'no boards entry (request in LAYOUT-REQUESTS.md)');
  if (live) { const s = fs.readFileSync(path.join(LIVE, 'project', f), 'utf8'); const st = (s.match(/copy of the file as saved (\d\d:\d\d)/) || [])[1]; ck('link ' + m[1] + ': source copy stamped', !!st, st ? 'saved ' + st : ''); }
}
const b = canvas.boards['Goal.dc.html'];
ck('placed on canvas', !!b, b ? `x ${b.x} y ${b.y} ${b.w}×${b.h} page ${b.page || 'now'}` : 'no boards entry yet');
const pv = +(html.match(/"height":(\d+)/) || [])[1];
ck('not cut off ($preview)', pv >= MEAS, `$preview ${pv} ≥ ${Math.round(MEAS)}`);
ck('not cut off (canvas h)', b && b.h >= MEAS && b.h === pv, b ? `canvas h ${b.h}, $preview ${pv}` : '');
ck('width 1600, no horizontal scroll', b && b.w === 1600 && !/overflow-x:\s*(auto|scroll)/.test(html));
console.log(res.join('\n'));
process.exitCode = res.some(r => r.startsWith('FAIL')) ? 1 : 0;
