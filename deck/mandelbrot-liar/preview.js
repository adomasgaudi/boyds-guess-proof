// Builds preview.html: every slide at 1920x1080 with deck.css, for a local layout check (not the real Slides viewer).
const fs = require('fs'), path = require('path');
const d = JSON.parse(fs.readFileSync('project/deck.json', 'utf8'));
const css = fs.readFileSync('project/deck.css', 'utf8');
const slides = d.order.map(id => fs.readFileSync(path.join('project/slides', id + '.html'), 'utf8')
  .replace(/<aside>[\s\S]*?<\/aside>/, '').replace(/src="\/_blob\/([0-9a-f]+)"/g, (m, h) => `src="blob/${h}.png"`)
  .replace('<section ', '<section style="position:relative;width:1920px;height:1080px;overflow:hidden;margin:0 0 40px 0;outline:2px solid #999" '));
fs.writeFileSync('preview.html', `<!doctype html><html><head><meta charset="utf-8"><link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;500&display=swap" rel="stylesheet"><style>*{margin:0;padding:0} html{zoom:0.4} ${css} .vo{background:#333}</style></head><body>${slides.join('\n')}</body></html>`);
