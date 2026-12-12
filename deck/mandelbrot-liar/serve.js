// Static server for the local layout preview: node deck/mandelbrot-liar/serve.js 8797 → http://localhost:8797/preview.html
const http = require('http'), fs = require('fs'), path = require('path');
const root = __dirname, port = Number(process.argv[2] || 8797);
const types = { '.html': 'text/html; charset=utf-8', '.png': 'image/png', '.css': 'text/css' };
http.createServer((q, r) => {
  const p = path.join(root, decodeURIComponent(q.url.split('?')[0]).replace(/^\/+/, '') || 'preview.html');
  if (!p.startsWith(root) || !fs.existsSync(p) || fs.statSync(p).isDirectory()) { r.writeHead(404); return r.end('not found'); }
  r.writeHead(200, { 'content-type': types[path.extname(p)] || 'application/octet-stream' }); fs.createReadStream(p).pipe(r);
}).listen(port, () => console.log('ready http://localhost:' + port));
