// Measure frame content height in headless Chrome with the real web fonts.
// node measure.js <width> <file.dc.html> ...   → prints "file  h=NNNN"
'use strict';
const fs = require('fs'), path = require('path'), os = require('os'), { execFileSync } = require('child_process');
const CHROME = 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const render = fs.readFileSync(path.join(__dirname, '..', 'ds', 'render.js'), 'utf8');
const W = +process.argv[2];
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'ua-measure-'));
for (const f of process.argv.slice(3)) {
  let h = fs.readFileSync(f, 'utf8');
  const inj = `<script>${render}</script><script>window.addEventListener('load',async()=>{try{window.__render();await document.fonts.ready;document.body.style.width="${W}px";document.body.style.margin="0";const R=document.querySelector("[data-root]")||document.querySelector("x-dc > div");R.style.minHeight="0";R.style.height="auto";R.style.overflow="visible";const r="h="+Math.ceil(R.getBoundingClientRect().height)+" sw="+R.scrollWidth;document.body.setAttribute('data-measured',r);}catch(e){document.body.setAttribute('data-measured','ERR '+e.message);}});</script>`;
  h = h.replace('</body>', inj + '</body>');
  if (!h.includes('data-measured')) h += inj;
  const p = path.join(tmp, path.basename(f));
  fs.writeFileSync(p, h);
  let out = '';
  try {
    out = execFileSync(CHROME, ['--headless=new', '--disable-gpu', '--allow-file-access-from-files', `--window-size=${W},1000`, '--virtual-time-budget=10000', '--dump-dom', 'file:///' + p.replace(/\\/g, '/')], { encoding: 'utf8', timeout: 60000, stdio: ['ignore', 'pipe', 'ignore'] });
  } catch (e) { out = e.stdout || ''; }
  const m = out.match(/data-measured="([^"]*)"/);
  console.log(path.basename(f).padEnd(36), m ? m[1] : 'NO RESULT');
}
