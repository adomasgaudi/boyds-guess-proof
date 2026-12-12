// Renders slides to shots/<id>.png at 1920x1080 with headless Edge (silent, --mute-audio).
// Usage: node shots.js [--t=<ms>] [--out=<dir>] [id ...]   --t: virtual time after the slide appears (default 90000 = final state)
const fs = require('fs'), path = require('path'), { execFileSync } = require('child_process');
const args = process.argv.slice(2), opt = k => (args.find(a => a.startsWith(`--${k}=`)) || '').split('=')[1];
const here = __dirname, out = opt('out') || path.join(here, 'shots'), T = Number(opt('t') || 90000);
fs.mkdirSync(out, { recursive: true });
const d = JSON.parse(fs.readFileSync(path.join(here, 'project/deck.json'), 'utf8'));
const css = fs.readFileSync(path.join(here, 'project/deck.css'), 'utf8');
const edge = 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe';
const only = args.filter(a => !a.startsWith('--'));
d.order.forEach((id, i) => {
  if (only.length && !only.includes(id)) return;
  let s = fs.readFileSync(path.join(here, 'project/slides', id + '.html'), 'utf8')
    .replace(/<aside>[\s\S]*?<\/aside>/, '')
    .replace(/<img class="vo"[^>]*>/, '<div class="vo" style="background:#3a3c43;color:#ece9e2;font:500 20px monospace;display:flex;align-items:center;justify-content:center;">narration ▶</div>')
    .replace('<section ', `<section style="position:relative;width:1920px;height:1080px;overflow:hidden;counter-set:page ${i};" `);
  const f = path.join(out, id + '.html');
  fs.writeFileSync(f, `<!doctype html><html><head><meta charset="utf-8"><link href="https://fonts.googleapis.com/css2?family=STIX+Two+Text:ital,wght@0,400..700;1,400..700&family=JetBrains+Mono:wght@400;500&display=swap" rel="stylesheet"><style>*{margin:0;padding:0} ${css}</style></head><body>${s}</body></html>`);
  execFileSync(edge, ['--headless=new', '--disable-gpu', '--mute-audio', '--hide-scrollbars', '--window-size=1920,1080', `--virtual-time-budget=${T}`, `--screenshot=${path.join(out, id + '.png')}`, 'file:///' + f.split(path.sep).join('/')], { stdio: 'ignore' });
  console.log(id, fs.existsSync(path.join(out, id + '.png')) ? 'ok' : 'MISSING');
});
