// Renders every slide to shots/<id>.png at 1920x1080 with headless Edge (silent; no audio is played).
// Usage: node shots.js
const fs = require('fs'), path = require('path'), { execFileSync } = require('child_process');
const here = __dirname, out = path.join(here, 'shots');
fs.mkdirSync(out, { recursive: true });
const d = JSON.parse(fs.readFileSync(path.join(here, 'project/deck.json'), 'utf8'));
const css = fs.readFileSync(path.join(here, 'project/deck.css'), 'utf8');
const mandel = 'file:///' + path.join(here, '..', 'many-valued', 'mandel.png').replace(/\\/g, '/');
const edge = 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe';
for (const id of d.order) {
  let s = fs.readFileSync(path.join(here, 'project/slides', id + '.html'), 'utf8')
    .replace(/<aside>[\s\S]*?<\/aside>/, '')
    .replace('/_blob/ad3499889a67a6c2bad1545d3e8b996a', mandel)
    .replace(/<img class="vo"[^>]*>/, '<div class="vo" style="background:#3a3c43;color:#fbfaf7;font:500 20px monospace;display:flex;align-items:center;justify-content:center;">narration ▶</div>')
    .replace('<section ', '<section style="position:relative;width:1920px;height:1080px;overflow:hidden;" ');
  const f = path.join(out, id + '.html');
  fs.writeFileSync(f, `<!doctype html><html><head><meta charset="utf-8"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet"><style>*{margin:0;padding:0} ${css}</style></head><body>${s}</body></html>`);
  execFileSync(edge, ['--headless=new', '--disable-gpu', '--mute-audio', '--hide-scrollbars', '--window-size=1920,1080', '--virtual-time-budget=4000', `--screenshot=${path.join(out, id + '.png')}`, 'file:///' + f.replace(/\\/g, '/')], { stdio: 'ignore' });
  console.log(id, fs.existsSync(path.join(out, id + '.png')) ? 'ok' : 'MISSING');
}
