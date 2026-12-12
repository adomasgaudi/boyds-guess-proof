try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Builds the GOAL frame (project/Goal.dc.html) and its notes (project/Goal-notes.dc.html)
// from the orchestrator's log: every "/goal" the user typed and every "Stop hook feedback" verdict.
//
// Usage (from anywhere):
//   node board/goal/build-goal.js [log.jsonl or -] [frameHeight] [notesHeight]
// Defaults: the orchestrator log below, heights from the last measurement.
// Output, in board/goal/out/:
//   Goal.dc.html, Goal-notes.dc.html, GoalSrc-<file>.dc.html (one read-only frame per linked file;
//   frame links can only open claude.ai URLs, so the Goal links point at <board>#play-GoalSrc-<file>),
//   publish.json  (the publish_files list: as / path pairs), report.txt (checks + warnings).
// Then publish with publish_files (slug 19f537fd-baf6-47e5-a9e5-1a64af31b90c, mode patch, base_version = live)
// every entry of publish.json. A NEW GoalSrc frame also needs a boards entry: file a request in board/LAYOUT-REQUESTS.md.
// The checklist of what is missing is hand-kept in board/goal/checklist.json (see its _how).
const fs = require('fs');
const path = require('path');

const HERE = __dirname;
const ROOT = path.resolve(HERE, '..', '..');            // project root
const LOG = (process.argv[2] && process.argv[2] !== '-' && process.argv[2]) || 'C:/Users/fresh prince/.claude/projects/C--/bdff118c-4a51-4ac6-b917-eae72b257af8.jsonl';
const H = +(process.argv[3] || 1240);   // 21:49 measure: 1232 at 1600 px with fallback fonts (over-estimate)
const NH = +(process.argv[4] || 1240);  // notes measured 1143 at 440 px; same height as the Goal
const OUT = path.join(HERE, 'out');
const BOARD = 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b';
const SRC_H = 1600;                                        // height of each source-file frame (scrolls inside)
fs.mkdirSync(OUT, { recursive: true });
for (const f of fs.readdirSync(OUT)) if (/.dc.html$|^publish.json$/.test(f)) fs.unlinkSync(path.join(OUT, f)); // no stale frames left to publish

const vil = iso => new Intl.DateTimeFormat('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit', hour12: false }).format(new Date(iso));
const esc = s => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');

// ---- 1. read the log ----
const goals = [], hooks = [], clears = [], seen = new Set();   // "/goal clear" is a clear event, not a goal
for (const line of fs.readFileSync(LOG, 'utf8').split('\n')) {
  if (!line.includes('/goal') && !line.includes('Stop hook feedback')) continue;
  let e; try { e = JSON.parse(line); } catch { continue; }
  if (e.type !== 'user' || !e.message || seen.has(e.uuid)) continue;
  const c = e.message.content;
  if (typeof c !== 'string') continue;
  seen.add(e.uuid);
  const g = c.match(/<command-name>\/goal<\/command-name>[\s\S]*?<command-args>([\s\S]*?)<\/command-args>/);
  if (g) { const txt = g[1].trim(); (txt === 'clear' ? clears : goals).push({ t: e.timestamp, text: txt }); continue; }
  if (c.startsWith('Stop hook feedback')) {
    const m = c.match(/^Stop hook feedback:\s*\n\[([\s\S]*?)\]:\s*([\s\S]*)$/);
    if (m) hooks.push({ t: e.timestamp, goal: m[1], verdict: m[2].trim() });
  }
}
if (!goals.length || !hooks.length) { console.error('no /goal or no Stop hook feedback in', LOG); process.exit(1); }
goals.sort((a, b) => a.t.localeCompare(b.t));
hooks.sort((a, b) => a.t.localeCompare(b.t));
const goal = goals[goals.length - 1];
const last = hooks[hooks.length - 1];
const isMet = v => !/\bnot\b[^.]{0,20}\b(satisfied|met)\b|\bunsatisfied\b|\bnot yet\b/i.test(v.split('.')[0]) && /\b(satisfied|met)\b/i.test(v.split('.')[0]);
const met = isMet(last.verdict);
clears.sort((a, b) => a.t.localeCompare(b.t));
const cleared = clears.find(c => c.t > goal.t) || null;     // hook switched off after the latest goal
const warnings = [];
if (last.goal !== goal.text) warnings.push('latest hook judged a different goal text than the latest /goal: ' + JSON.stringify(last.goal));

// ---- 2. checklist + linked files ----
const cl = JSON.parse(fs.readFileSync(path.join(HERE, 'checklist.json'), 'utf8')).items;
const publish = [];
const linked = new Set();
for (const it of cl) {
  const abs = path.join(ROOT, it.file);
  it.exists = fs.existsSync(abs);
  it.isDone = it.done === true || (it.doneIfExists && fs.existsSync(path.join(ROOT, it.doneIfExists)));
  it.name = path.basename(it.file);
  it.frame = 'GoalSrc-' + it.name.replace(/\.md$/, '');
  it.href = BOARD + '#play-' + it.frame;
  if (it.exists) linked.add(it.file);
  it.after = it.exists && fs.statSync(abs).mtime.toISOString() > last.t ? vil(fs.statSync(abs).mtime.toISOString()) : null; // file changed after the verdict
  if (it.cite === 'verdict' && !last.verdict.includes(it.quote)) { console.error('FAIL quote not in latest verdict: ' + it.quote); process.exit(1); }
  if (it.cite === 'goal' && !goal.text.includes(it.quote)) { console.error('FAIL quote not in goal text: ' + it.quote); process.exit(1); }
}
for (const f of new Set((last.verdict.match(/[A-Z0-9][A-Z0-9-]*\.md/g) || [])))
  if (!cl.some(i => i.name === f)) warnings.push('verdict names ' + f + ' but no checklist item links it');
if (met && cl.some(i => !i.isDone)) warnings.push('verdict says MET but checklist items are still open');

// ---- 3. frame ----
const now = new Date().toISOString();
const endT = cleared ? cleared.t : now;                   // axis ends where the hook stopped (or now)
const firstSet = goals[0];
const t0 = Date.parse(firstSet.t), tN = Math.max(Date.parse(last.t), Date.parse(endT));
const rewords = goals.slice(1).map((g, i) => ({ t: vil(g.t), same: g.text === goals[i].text }));
const setLine = 'Set ' + vil(firstSet.t) + rewords.map(r => (r.same ? ' · set again ' : ' · reworded ') + r.t).join('') + (cleared ? ' · cleared ' + vil(cleared.t) : '');
const day = iso => new Date(iso).toLocaleDateString('en-GB', { timeZone: 'Europe/Vilnius', day: 'numeric', month: 'short' });

// verdict strip: one tick per hook check, time axis from the first /goal to the clear (or now)
const W = 1480, x = t => Math.round(((Date.parse(t) - t0) / (tN - t0)) * (W - 8)) + 4;
const ticks = hooks.map(h => `<div title="${esc(vil(h.t))}" style="position: absolute; left: ${x(h.t)}px; top: 0; width: 3px; height: 28px; background: ${isMet(h.verdict) ? '#1b1c20' : '#d55e00'}"></div>`).join('');
const marks = goals.map(g => `<div style="position: absolute; left: ${x(g.t)}px; top: -6px; width: 2px; height: 40px; background: #0072b2"></div>`).join('')
  + (cleared ? `<div style="position: absolute; left: ${x(cleared.t)}px; top: -6px; width: 4px; height: 40px; background: #575a63"></div>` : '');
const axisLabels = [[firstSet.t, 'left: 0', 'goal set '], [endT, 'right: 0', cleared ? 'cleared ' : 'now ']].map(([t, pos, w]) => `<div style="position: absolute; ${pos}; top: 36px; font-size: 14px; line-height: 18px; color: #575a63">${w}${vil(t)}</div>`).join('');

const KIND = {
  ours: { tag: 'OURS', bd: '4px solid #0072b2', bg: '#fbfaf7', tc: '#0072b2' },
  outside: { tag: 'OUTSIDE FACT', bd: '4px dashed #e69f00', bg: '#fdf6e9', tc: '#9a6200' },
};
const row = it => {
  const k = KIND[it.kind] || KIND.ours;
  const box = it.isDone ? '☑' : '☐';
  const col = it.isDone ? '#8a8c93' : '#1b1c20';
  const link = it.exists
    ? `<a href="${esc(it.href)}" target="_blank" rel="noopener" style="color: #0b4a86; font-family: 'IBM Plex Mono', monospace; font-size: 17px; line-height: 22px; text-decoration: underline; white-space: nowrap">${esc(it.name)} ↗</a>`
    : `<span style="color: #8a8c93; font-family: 'IBM Plex Mono', monospace; font-size: 17px">${esc(it.name)} · not written yet</span>`;
  const why = (it.cite === 'goal' ? 'goal text: ' : 'verdict: ') + '“' + esc(it.quote) + '”';
  const after = it.after ? ` · <span style="color: #1b1c20">file changed ${it.after}, after this verdict; not judged (goal cleared)</span>` : '';
  return `<div style="display: flex; align-items: flex-start; gap: 16px; padding: 10px 14px; margin-bottom: 8px; border-left: ${k.bd}; background: ${k.bg}"><span style="font-size: 28px; line-height: 32px; color: ${col}">${box}</span><div style="flex: 1 1 auto; min-width: 0; display: flex; flex-direction: column; gap: 2px"><div style="font-size: 23px; line-height: 30px; color: ${col}${it.isDone ? '; text-decoration: line-through' : ''}">${esc(it.label)}</div><div style="font-size: 14px; line-height: 19px; color: #575a63"><b style="color: ${k.tc}; letter-spacing: 0.06em">${k.tag}</b> · ${why}${after}</div></div>${link}</div>`;
};
const open = cl.filter(i => !i.isDone).length;
const openOurs = cl.filter(i => !i.isDone && i.kind !== 'outside').length;
const openOut = open - openOurs;

const head = title => `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${title}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
a:hover{opacity:.8}
</style>
</helmet>`;
const tail = (w, h) => `</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${w},"height":${h}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;

const stColor = met ? '#1b1c20' : '#d55e00';
const frame = `${head('Goal')}
<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 28px 56px 36px; background: #fbfaf7; border: 6px solid ${stColor}; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 22px">
<!--stamp--><div style="font-size: 14px; line-height: 18px; color: #575a63">Updated ${vil(now)} Vilnius time, ${day(now)} · from the orchestrator log · latest hook verdict ${vil(last.t)}, ${day(last.t)}${cleared ? ' · goal cleared by you ' + vil(cleared.t) : ''} · notes ▶</div><!--/stamp-->
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 24px"><div style="font-size: 18px; line-height: 22px; font-weight: 600; letter-spacing: 0.08em; color: #575a63">THE GOAL · your words</div><div style="font-size: 18px; line-height: 22px; color: #575a63">${esc(setLine)}</div></div>
<div style="font-size: 48px; line-height: 60px; font-weight: 500; letter-spacing: -0.01em; color: #1b1c20">“${esc(goal.text)}”</div>
<div style="display: flex; align-items: center; gap: 28px; flex-wrap: wrap">
<div style="padding: 10px 28px; background: ${stColor}; color: #ffffff; font-size: 56px; line-height: 68px; font-weight: 600; letter-spacing: 0.02em">${met ? 'MET' : 'NOT MET'}</div>
<div style="display: flex; flex-direction: column; gap: 6px"><div style="font-size: 24px; line-height: 32px; color: #1b1c20">Latest verdict ${vil(last.t)} · ${hooks.filter(h => isMet(h.verdict)).length} of ${hooks.length} hook checks met</div>${cleared ? `<div style="align-self: flex-start; padding: 4px 12px; border: 2px solid #575a63; font-size: 18px; line-height: 24px; font-weight: 600; color: #575a63">HOOK OFF · you cleared the goal at ${vil(cleared.t)}; no check has run since</div>` : `<div style="align-self: flex-start; padding: 4px 12px; border: 2px solid #0072b2; font-size: 18px; line-height: 24px; font-weight: 600; color: #0072b2">HOOK ON · checks every time the orchestrator stops</div>`}</div>
</div>
<div style="position: relative; width: ${W}px; max-width: 100%; height: 58px">${marks}${ticks}${axisLabels}</div>
<div style="border-left: 3px solid #c4c2bb; padding-left: 14px; font-size: 17px; line-height: 25px; color: #575a63"><b style="color: #1b1c20">The hook's words, ${vil(last.t)}:</b> ${esc(last.verdict)}</div>
<div style="display: flex; flex-direction: column"><div style="font-size: 18px; line-height: 22px; font-weight: 600; letter-spacing: 0.08em; color: #575a63; padding-bottom: 8px">STILL MISSING AT THAT VERDICT · ${open} of ${cl.length} · ${openOurs} ours, ${openOut} outside fact · each link opens the file as a board frame</div>${cl.map(row).join('')}</div>
</div>
${tail(1600, H)}`;

// ---- 4. notes ----
const p = s => `<div class="n" style="font-size: 13px; line-height: 19px; color: #575a63">${s}</div>`;
const sect = (t, body) => `<div style="display: flex; flex-direction: column; gap: 8px"><div style="font-size: 11px; line-height: 14px; font-weight: 600; letter-spacing: 0.06em; text-transform: uppercase; color: #8a8c93">${t}</div>${body}</div>`;
const notes = `${head('Notes · Goal')}
<div style="width: 100%; min-height: ${NH}px; box-sizing: border-box; padding: 24px 28px; background: #f2f0ea; border-left: 4px solid #c4c2bb; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #575a63; display: flex; flex-direction: column; gap: 20px">
<div style="display: flex; flex-direction: column; gap: 4px; border-bottom: 1px solid #d8d6cf; padding-bottom: 10px">
<div style="font-size: 12px; line-height: 16px; color: #8a8c93">◀ Notes for the frame on the left</div>
<div style="font-size: 16px; line-height: 22px; font-weight: 600; color: #1b1c20">GOAL</div>
<div style="font-size: 11px; line-height: 15px; color: #8a8c93">Built ${vil(now)} Vilnius time by board/goal/build-goal.js from the orchestrator log.</div>
</div>
${sect('What this is', p('The /goal you set is a Stop hook on the orchestrator: each time it tries to stop, a judge reads the goal against the conversation and either lets it stop (met) or re-prompts it (not met). It is the only hook allowed on this project.' + (cleared ? ' You cleared it at ' + vil(cleared.t) + ' Vilnius time (/goal clear), so no check has run since; the frame shows the last verdict before that.' : '')))}
${sect('Latest verdict, verbatim (' + vil(last.t) + ')', p(esc(last.verdict)))}
${sect('Every /goal you typed (Vilnius time)', goals.concat(clears).sort((a, b) => a.t.localeCompare(b.t)).map(g => p('<b>' + vil(g.t) + '</b> ' + (g.text === 'clear' ? '/goal clear: hook switched off' : '“' + esc(g.text) + '”'))).join(''))}
${sect('How to read the strip', p('One red tick per hook check that said not met (black if met), on a time axis from the first /goal to the latest check. Blue lines: when you set or reworded the goal. Thick grey line: when you cleared it.'))}
${sect('Still missing', p('Hand-kept list in board/goal/checklist.json, matched to the latest verdict: each row quotes the verdict words it comes from (the post row quotes the goal itself). Blue solid edge = our own work; orange dashed edge = an outside fact (other people’s results). A note says when a linked file changed after the verdict, which no check has judged. Each link opens that file, shown as a board frame (GoalSrc-…), in a new tab; the copy is as of the build time. Links work in Play or full screen.'))}
${sect('Refresh', p('<span style="font-family: \'IBM Plex Mono\', monospace">node board/goal/build-goal.js</span>, then publish the files in board/goal/out/publish.json.'))}
</div>
${tail(440, NH)}`;

// ---- 5. one read-only frame per linked file (frame links can only open claude.ai URLs, so each file is shown as a board frame) ----
const inl = s => esc(s)
  .replace(/`([^`]+)`/g, '<code style="font-family: \'IBM Plex Mono\', monospace; font-size: 0.9em">$1</code>')
  .replace(/\*\*([^*]+)\*\*/g, '<b>$1</b>')
  .replace(/(^|[^*])\*([^*\s][^*]*)\*/g, '$1<i>$2</i>')
  .replace(/\[([^\]]+)\]\((https?:[^)\s]+)\)/g, '<a href="$2" target="_blank" rel="noopener" style="color: #0b4a86">$1</a>')
  .replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, '$1');   // relative links cannot open on the canvas: keep the label only
function md(src) {
  const out = []; let list = null, table = null, fence = null;
  const flush = () => { if (list) { out.push('</ul>'); list = null; } if (table) { out.push('</table>'); table = null; } };
  for (const raw of src.replace(/\r/g, '').split('\n')) {
    const l = raw.replace(/\s+$/, '');
    let m;
    if (/^\s*```/.test(l)) {   // code block: kept as-is, wrapped so nothing runs off the right edge
      if (fence) { out.push(`<pre style="margin: 0; padding: 8px 12px; background: #f2f0ea; font-family: 'IBM Plex Mono', monospace; font-size: 13px; line-height: 19px; white-space: pre-wrap; overflow-wrap: anywhere">${esc(fence.join('\n'))}</pre>`); fence = null; }
      else { flush(); fence = []; }
      continue;
    }
    if (fence) { fence.push(l); continue; }
    if (/^\|/.test(l)) {
      if (/^\|[\s:|-]+\|$/.test(l)) continue;
      if (!table) { flush(); out.push('<table style="border-collapse: collapse; width: 100%; font-size: 14px; line-height: 20px">'); table = 1; }
      const cells = l.slice(1, -1).split(/(?<!\\)\|/).map(c => c.trim().replace(/\\\|/g, '|'));
      out.push('<tr>' + cells.map(c => `<td style="border-bottom: 1px solid #d8d6cf; padding: 4px 8px; vertical-align: top">${inl(c)}</td>`).join('') + '</tr>');
      continue;
    }
    if ((m = l.match(/^(\s*)[-*•] (.*)$/))) {
      if (table) flush();
      if (!list) { out.push('<ul style="margin: 0; padding-left: 22px">'); list = 1; }
      out.push(`<li style="margin-left: ${m[1].length * 8}px">${inl(m[2])}</li>`); continue;
    }
    flush();
    if (!l.trim()) continue;
    if ((m = l.match(/^(#{1,4}) (.*)$/))) { const s = [0, 28, 22, 18, 16][m[1].length]; out.push(`<div style="font-size: ${s}px; line-height: ${s + 8}px; font-weight: 600; color: #1b1c20; margin-top: 10px">${inl(m[2])}</div>`); continue; }
    if ((m = l.match(/^> ?(.*)$/))) { out.push(`<div style="border-left: 3px solid #c4c2bb; padding-left: 10px; color: #575a63">${inl(m[1])}</div>`); continue; }
    if (/^---+$/.test(l)) { out.push('<hr style="border: 0; border-top: 1px solid #d8d6cf; width: 100%">'); continue; }
    out.push(`<div>${inl(l)}</div>`);
  }
  flush();
  return out.join('\n');
}
const srcFrames = [];
for (const f of linked) {
  const it = cl.find(i => i.file === f);
  const st = fs.statSync(path.join(ROOT, f));
  const body = md(fs.readFileSync(path.join(ROOT, f), 'utf8'));
  const html = `${head(esc(it.name))}
<div style="width: 100%; height: ${SRC_H}px; box-sizing: border-box; padding: 20px 32px; background: #ffffff; border: 1px solid #d8d6cf; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 12px">
<!--stamp--><div style="font-size: 13px; line-height: 18px; color: #575a63">SOURCE FILE · <span style="font-family: 'IBM Plex Mono', monospace">${esc(f)}</span> · copy of the file as saved ${vil(st.mtime.toISOString())} Vilnius time · linked from the GOAL frame · scroll inside</div><!--/stamp-->
<div style="flex: 1 1 auto; min-height: 0; overflow-y: auto; display: flex; flex-direction: column; gap: 8px; font-size: 15px; line-height: 23px; padding-right: 12px">
${body}
</div>
</div>
${tail(1000, SRC_H)}`;
  const fn = it.frame + '.dc.html';
  fs.writeFileSync(path.join(OUT, fn), html);
  publish.push({ as: 'project/' + fn, path: path.join(OUT, fn) });
  srcFrames.push(fn);
}

fs.writeFileSync(path.join(OUT, 'Goal.dc.html'), frame);
let notesHtml = notes;
try { notesHtml = require(path.join(HERE, '..', 'declutter', 'notes-style.js'))(notes); } catch (e) { warnings.push('notes-style not applied: ' + e.message); }
fs.writeFileSync(path.join(OUT, 'Goal-notes.dc.html'), notesHtml);
publish.unshift({ as: 'project/Goal.dc.html', path: path.join(OUT, 'Goal.dc.html') }, { as: 'project/Goal-notes.dc.html', path: path.join(OUT, 'Goal-notes.dc.html') });
fs.writeFileSync(path.join(OUT, 'publish.json'), JSON.stringify(publish, null, 1));

const rep = [
  'goal (latest /goal, ' + vil(goal.t) + '): ' + goal.text,
  'hook: ' + (cleared ? 'OFF, goal cleared ' + vil(cleared.t) : 'ON'),
  'hook checks: ' + hooks.length + ', latest ' + vil(last.t) + ' -> ' + (met ? 'MET' : 'NOT MET'),
  'verdict: ' + last.verdict,
  'checklist: ' + cl.map(i => (i.isDone ? '[x] ' : '[ ] ') + i.label + ' -> ' + i.file + (i.exists ? '' : ' (missing)')).join(' | '),
  'source frames: ' + srcFrames.join(', '),
  'warnings: ' + (warnings.length ? warnings.join(' | ') : 'none'),
].join('\n');
fs.writeFileSync(path.join(OUT, 'report.txt'), rep + '\n');
console.log(rep);
