// Local layout preview: every slide at 1920x1080 with deck.css (not the real Slides viewer). node preview.js
const fs = require('fs'), path = require('path');
const d = JSON.parse(fs.readFileSync(path.join(__dirname, 'project/deck.json'), 'utf8'));
const css = fs.readFileSync(path.join(__dirname, 'project/deck.css'), 'utf8');
const slides = d.order.map((id, i) => `<div class="lbl">${i + 1} · ${id}</div>` + fs.readFileSync(path.join(__dirname, 'project/slides', id + '.html'), 'utf8')
  .replace(/<aside>[\s\S]*?<\/aside>/, '')
  .replace('<section ', '<section style="position:relative;width:1920px;height:1080px;box-sizing:border-box;overflow:hidden;outline:2px solid #999" '));
fs.writeFileSync(path.join(__dirname, 'preview.html'), `<!doctype html><html><head><meta charset="utf-8"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet"><style>*{margin:0;padding:0;box-sizing:border-box} ${css} .vo{background:#333} body{background:#fff} .lbl{font:24px monospace;padding:8px} .in{animation:none}</style></head><body>${slides.join('\n')}</body></html>`);
