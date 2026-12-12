// Builds board/UPDATE-ALL-CHECK.md: one row per frame on every page of the batch canvas.
// node check.js [live-after-dir]   (with a live-after dir, "live = local" compares sha256 of each sent file)
'use strict';
const fs = require('fs'), path = require('path'), crypto = require('crypto'), { execFileSync } = require('child_process');
const D = __dirname, OUT = path.join(D, 'out'), LIVE = path.join(D, 'live');
const AFTER = process.argv[2] ? path.resolve(process.argv[2]) : null;
const c = JSON.parse(fs.readFileSync(path.join(OUT, 'canvas.json'), 'utf8'));
const sha = p => crypto.createHash('sha256').update(fs.readFileSync(p)).digest('hex');
const pageName = Object.fromEntries(c.pages.map(p => [p.id, p.name]));
// per-frame notes: sources and what was fixed (short)
const N = JSON.parse(fs.readFileSync(path.join(D, 'check-notes.json'), 'utf8'));
const STICKY = { 'Record.dc.html': 'sticky (sort + topic bar)', 'Findings.dc.html': 'sticky (Show row + filter line); matrix scrolls by design', 'AgentTimelineV2.dc.html': 'sticky (play bar, overflow clip)', 'RecordRace.dc.html': 'sticky (play bar + toggle)', 'TimelineMockA.dc.html': 'sticky (since 19:28)', 'TimelineMockB.dc.html': 'sticky (since 19:28)', 'TimelineMockC.dc.html': 'sticky (since 19:28)', 'Videos.dc.html': 'video controls on each video', 'PostDraft5.dc.html': 'video controls on the video' };
const rows = [];
const files = Object.keys(c.boards).sort((a, b) => (c.boards[a].page || 'now').localeCompare(c.boards[b].page || 'now') || c.boards[a].y - c.boards[b].y || c.boards[a].x - c.boards[b].x);
// measure everything in one go per width
const byW = {};
for (const f of files) { const p = fs.existsSync(path.join(OUT, f)) ? path.join(OUT, f) : path.join(LIVE, f); if (!fs.existsSync(p)) continue; (byW[c.boards[f].w] = byW[c.boards[f].w] || []).push(p); }
const M = {};
for (const [w, ps] of Object.entries(byW)) {
  for (let i = 0; i < ps.length; i += 12) {
    const o = execFileSync('node', [path.join(D, 'measure.js'), w, ...ps.slice(i, i + 12)], { encoding: 'utf8', timeout: 600000 });
    for (const line of o.trim().split('\n')) { const m = line.match(/^(\S+)\s+h=(\d+) sw=(\d+)/); if (m) M[m[1]] = { h: +m[2], sw: +m[3] }; }
  }
}
let fails = 0;
for (const f of files) {
  const b = c.boards[f], changed = fs.existsSync(path.join(OUT, f)), src = changed ? path.join(OUT, f) : path.join(LIVE, f);
  if (!fs.existsSync(src)) { rows.push([pageName[b.page || 'now'], f, '–', 'file not downloaded', '–', '–', '–', '–', 'FAIL']); fails++; continue; }
  const html = fs.readFileSync(src, 'utf8');
  const st = (html.match(/(Updated|Checked|updated)[^<·]{0,40}?(\d\d:\d\d)/) || [])[2] || '–';
  const n = N[f] || {};
  const arch = /^ARCHIVE/.test(b.title);
  const m = M[f] || {};
  const scrolls = b.is_interactive && /overflow-y: auto|overflow: auto/.test(html);
  const fitsH = scrolls ? true : (m.h != null ? m.h <= b.h : false);
  const pv = (html.match(/"\$preview":\{"width":(\d+),"height":(\d+)\}/) || []).slice(1).map(Number);
  const pvOk = pv.length ? pv[0] === b.w && pv[1] === b.h : true;
  const noSide = m.sw != null ? m.sw <= b.w + 1 : false;
  const fit = `${scrolls ? 'scrolls inside' : (m.h != null ? `${m.h} ≤ ${b.h}` : 'not measured')}${pvOk ? '' : ` · $preview ${pv.join('×')} ≠ ${b.w}×${b.h}`} · ${noSide ? 'no sideways scroll' : `width ${m.sw} > ${b.w}`}`;
  const sticky = STICKY[f] || 'no controls';
  let live = 'waits for publish';
  if (!changed) live = 'unchanged (live file kept)';
  if (AFTER && changed) { const a = path.join(AFTER, f); live = fs.existsSync(a) && sha(a) === sha(src) ? 'live = local (sha256)' : 'DIFFERS'; }
  const stale = n.fixed || (changed ? 'see build script' : 'checked, nothing stale');
  const ok = fitsH && pvOk && noSide && live !== 'DIFFERS' && !n.fail;
  if (!ok) fails++;
  rows.push([pageName[b.page || 'now'], f + (arch ? ' (ARCHIVE)' : ''), n.src || '–', stale + (n.fail ? ` · **${n.fail}**` : ''), st, fit, sticky, live, ok ? 'PASS' : 'FAIL']);
}
const now = new Date().toLocaleTimeString('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit' });
let md = `# UPDATE-ALL-CHECK: every frame on every page of the Gödel board\n\nTask "Board - Update All". Table generated ${now} Vilnius, 8 Dec, by \`board/update-all/check.js\` from the batch canvas (\`board/update-all/out/canvas.json\`, built on live version 1796764546-9938). Facts applied: \`board/update-all/FACTS.md\`. Heights measured in headless Chrome with the real web fonts (\`measure.js\`), not on the live canvas.\n\n**${files.length} frames · ${rows.filter(r => r[8] === 'PASS').length} PASS · ${fails} FAIL.** "live = local" ${AFTER ? 'checked against the live files read after publishing.' : 'waits for the publish (after 02:00 Vilnius).'}\n\n| Page | Frame file | Sources | Stale items fixed | Stamp | Not cut off / no sideways scroll | Controls | Live = local | Result |\n|---|---|---|---|---|---|---|---|---|\n`;
md += rows.map(r => '| ' + r.map(x => String(x).replace(/\|/g, '/')).join(' | ') + ' |').join('\n') + '\n';
fs.writeFileSync(path.join(D, '..', 'UPDATE-ALL-CHECK.md'), md + (fs.existsSync(path.join(D, 'check-tail.md')) ? '\n' + fs.readFileSync(path.join(D, 'check-tail.md'), 'utf8') : ''));
console.log(files.length, 'frames', fails, 'FAIL');
