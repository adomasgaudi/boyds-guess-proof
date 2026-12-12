// Helpers for "Board - Update All". Exact, counted replacements on live frame copies.
'use strict';
const fs = require('fs'), path = require('path');
const LIVE = path.join(__dirname, 'live'), OUT = path.join(__dirname, 'out');
fs.mkdirSync(OUT, { recursive: true });

function now() { // Vilnius HH:MM from the system clock
  return new Date().toLocaleTimeString('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit' });
}
function load(name) { // prefer an already-edited out/ copy, else a given base, else live
  return fs.readFileSync(path.join(LIVE, name), 'utf8');
}
function rep(html, pairs, name) {
  for (const [a, b, n] of pairs) {
    const cnt = html.split(a).length - 1;
    const want = n || 1;
    if (cnt !== want) throw new Error(`${name}: pattern found ${cnt}× (want ${want}): ${a.slice(0, 120)}`);
    html = html.split(a).join(b);
  }
  return html;
}
const MONO = `font-family: 'Geist Mono', monospace; font-size: 0.9em; color: #4b4b4f`;
function src(list) { return list.map(s => `<span style="${MONO}">${s}</span>`).join(', '); }
function stamp(t, sources, extra) {
  return `<!--stamp--><div style="font-size: 12px; line-height: 17px; color: #4b4b4f; border-bottom: 1px solid #e6e6e8; padding-bottom: 8px"><b style="color: #0b0b0c">Updated ${t} Vilnius time, 8 Dec 2026</b> · from ${src(sources)}.${extra || ''} · <b style="color: #0b0b0c">notes ▶</b></div><!--/stamp-->`;
}
function replaceStamp(html, t, sources, extra, name) {
  const m = html.match(/<!--stamp-->[\s\S]*?<!--\/stamp-->/g);
  if (!m || m.length !== 1) throw new Error(name + ': stamp block count ' + (m ? m.length : 0));
  return html.replace(m[0], stamp(t, sources, extra));
}
function setHeight(html, oldH, newH, name) {
  html = rep(html, [[`"height":${oldH}}`, `"height":${newH}}`]], name);
  const re = new RegExp(`min-height: ${oldH}px`);
  if (re.test(html)) html = html.replace(re, `min-height: ${newH}px`);
  return html;
}
function save(name, html) { fs.writeFileSync(path.join(OUT, name), html); console.log('wrote out/' + name, html.length); }
module.exports = { LIVE, OUT, now, load, rep, src, stamp, replaceStamp, setHeight, save };
