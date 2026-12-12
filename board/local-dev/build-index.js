// Builds board/local-dev/index.html: one card per frame that will be published, with a rendered thumbnail.
// node build-index.js [--no-shots]   (needs the local server on :8795 for the screenshots)
'use strict';
const fs = require('fs'), path = require('path'), { execFileSync } = require('child_process');
const B = path.resolve(__dirname, '..'), T = path.join(__dirname, 'thumbs');
const CHROME = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const FF = 'ffmpeg';
const D = require('./index-data.js');
const SRC = [['appmock', 'Live App Mockups batch'], ['update-all', 'Update All batch']];
const liveDir = path.join(B, 'update-all', 'live');
const shots = !process.argv.includes('--no-shots');
fs.mkdirSync(T, { recursive: true });
const hm = d => d.toLocaleTimeString('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit' });
const esc = s => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const cards = [], missing = [];
for (const [dir] of SRC) {
  const o = path.join(B, dir, 'out');
  for (const f of fs.readdirSync(o).filter(f => f.endsWith('.dc.html'))) {
    const stem = f.replace('.dc.html', '');
    const key = dir + '/' + stem.replace(/-(5zxt|rc69|aqvo)(?=-notes$|$)/, '');
    const meta = D.f[key];
    if (!meta) { missing.push(key); continue; }
    const html = fs.readFileSync(path.join(o, f), 'utf8');
    const pv = (html.match(/"\$preview":\{"width":(\d+),"height":(\d+)\}/) || [0, 1200, 900]).slice(1).map(Number);
    const isNew = dir === 'appmock' || !fs.existsSync(path.join(liveDir, f));
    const status = meta[0] === 'archive' ? 'archived' : isNew ? 'new' : 'changed';
    const m = fs.statSync(path.join(o, f)).mtime;
    const thumb = `thumbs/${dir}-${stem}.jpg`;
    cards.push({ dir, f, stem, group: meta[0], title: meta[1], line: meta[2], status, time: hm(m), w: pv[0], h: pv[1], thumb });
  }
}
if (missing.length) { console.error('no title for: ' + missing.join(', ')); process.exitCode = 1; }
// thumbnails: top of the frame at its own width, scaled to 560 px wide
if (shots) for (const c of cards) {
  const png = path.join(T, `${c.dir}-${c.stem}.png`), jpg = path.join(__dirname, c.thumb);
  const H = Math.min(c.h, Math.round(c.w * 0.62));
  try {
    execFileSync(CHROME, ['--headless=new', '--disable-gpu', '--hide-scrollbars', '--mute-audio', `--window-size=${c.w},${H}`, '--virtual-time-budget=6000', `--screenshot=${png}`, `http://localhost:8795/${c.dir}/out/${c.f}`], { stdio: 'ignore', timeout: 60000 });
    execFileSync(FF, ['-loglevel', 'error', '-y', '-i', png, '-vf', 'scale=560:-2', '-q:v', '4', jpg], { stdio: 'ignore', timeout: 60000 });
    fs.unlinkSync(png);
  } catch (e) { console.error('shot failed', c.f, e.message.slice(0, 80)); }
}
const TAG = { new: ['New', '#2563eb', '#eff6ff'], changed: ['Changed', '#0b0b0c', '#f3f3f4'], archived: ['Archived', '#b91c1c', '#fef2f2'] };
const card = c => `<a class="card${c.status === 'archived' ? ' arch' : ''}" href="/${c.dir}/out/${c.f}">
<div class="shot"><img src="/local-dev/${c.thumb}" alt="${esc(c.title)}, top of the frame" loading="lazy" width="560" height="${Math.round(560 * Math.min(c.h, c.w * 0.62) / c.w)}"></div>
<div class="body"><span class="tag" style="color:${TAG[c.status][1]};background:${TAG[c.status][2]}">${TAG[c.status][0]} · ${c.time}</span>
<span class="t">${esc(c.title)}</span><span class="l">${esc(c.line)}</span></div></a>`;
const now = hm(new Date());
const sections = D.groups.map(([g, name, sub]) => {
  const cs = cards.filter(c => c.group === g); if (!cs.length) return '';
  return `<section><h2>${name} <span class="n">${cs.length}</span></h2><p class="sub">${sub}</p><div class="grid">${cs.map(card).join('\n')}</div></section>`;
}).join('\n');
const page = `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Board frames waiting to publish</title>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600&amp;family=Geist+Mono:wght@400;500&amp;display=swap">
<style>
:root{--bg:#ffffff;--rail:#fafafa;--hover:#f3f3f4;--fg:#0b0b0c;--fg2:#4b4b4f;--fg3:#8a8a90;--line:#e6e6e8;--blue:#2563eb}
*{box-sizing:border-box}body{margin:0;background:var(--rail);color:var(--fg);font:15px/1.5 Geist,'Helvetica Neue',system-ui,sans-serif}
header{background:var(--bg);border-bottom:1px solid var(--line);padding:28px 40px 22px}
h1{margin:0;font-size:26px;line-height:32px;font-weight:600}
.lede{margin:6px 0 0;color:var(--fg2);max-width:820px}
.meta{margin-top:10px;font:12px/16px 'Geist Mono',monospace;color:var(--fg3)}
main{padding:8px 40px 60px;max-width:1500px}
section{margin-top:32px}h2{margin:0;font-size:18px;font-weight:600}.n{font:500 13px 'Geist Mono',monospace;color:var(--fg3);margin-left:6px}
.sub{margin:2px 0 14px;color:var(--fg2);font-size:14px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(280px,1fr));gap:16px}
.card{display:flex;flex-direction:column;background:var(--bg);border:1px solid var(--line);border-radius:8px;overflow:hidden;color:inherit;text-decoration:none;transition:border-color .15s}
.card:hover{border-color:var(--blue)}.card:hover .t{color:var(--blue)}
.card.arch{border-color:#fecaca}
.shot{background:var(--hover);border-bottom:1px solid var(--line);aspect-ratio:560/347;overflow:hidden}
.shot img{display:block;width:100%;height:auto}
.body{padding:12px 14px 14px;display:flex;flex-direction:column;gap:4px}
.tag{align-self:flex-start;font:500 11px/16px 'Geist Mono',monospace;padding:1px 7px;border-radius:4px}
.t{font-size:16px;font-weight:600;line-height:22px}.l{font-size:13px;line-height:18px;color:var(--fg2)}
@media (max-width:640px){header,main{padding-left:16px;padding-right:16px}}
</style></head><body>
<header><h1>Board frames waiting to publish</h1>
<p class="lede">Every frame that goes onto the Gödel board in the next publish (after 02:00), shown as it looks on this PC. Click a card to open the frame.</p>
<div class="meta">${cards.length} frames · ${cards.filter(c => c.status === 'new').length} new · ${cards.filter(c => c.status === 'changed').length} changed · ${cards.filter(c => c.status === 'archived').length} archived · built ${now} Vilnius · not on the live board yet</div></header>
<main>${sections}</main></body></html>
`;
fs.writeFileSync(path.join(__dirname, 'index.html'), page);
console.log(cards.length, 'cards');
