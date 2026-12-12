// Renders the Mandelbrot set (escape time) as a PNG for the "iterate" slide. View: re [-2.2, 0.8], im [-1.125, 1.125].
const fs = require('fs'), zlib = require('zlib');
const W = 1200, H = 900, x0 = -2.2, x1 = 0.8, y0 = -1.125, y1 = 1.125, N = 300;
const raw = Buffer.alloc((W * 3 + 1) * H);
const bg = [251, 250, 247], ink = [27, 28, 32], lo = [227, 238, 248], hi = [47, 120, 181];
for (let j = 0; j < H; j++) { raw[j * (W * 3 + 1)] = 0;
  for (let i = 0; i < W; i++) { let sr = 0, si = 0, cr = 0, ci = 0, k = 0, inside = 0;
    for (let a = 0; a < 3; a++) for (let b = 0; b < 3; b++) {
      cr = x0 + (i + (a + .5) / 3) / W * (x1 - x0); ci = y1 - (j + (b + .5) / 3) / H * (y1 - y0);
      let zr = 0, zi = 0, n = 0; for (; n < N && zr * zr + zi * zi < 16; n++) { const t = zr * zr - zi * zi + cr; zi = 2 * zr * zi + ci; zr = t; }
      if (n === N) inside++; else { sr += Math.min(1, Math.sqrt(n / 60)); }
    }
    const fin = inside / 9, e = sr / 9 / Math.max(1e-9, 1 - fin);
    const o = j * (W * 3 + 1) + 1 + i * 3;
    for (let c = 0; c < 3; c++) { const out = bg[c] + (lo[c] - bg[c]) * Math.min(1, e * 1.2) + (hi[c] - lo[c]) * Math.max(0, e - 0.6) / 0.4 * 0.5;
      raw[o + c] = Math.round(out * (1 - fin) + ink[c] * fin); } } }
const crc = (b) => { let c, t = []; for (let n = 0; n < 256; n++) { c = n; for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1; t[n] = c >>> 0; }
  let x = 0xffffffff; for (const v of b) x = t[(x ^ v) & 255] ^ (x >>> 8); return (x ^ 0xffffffff) >>> 0; };
const chunk = (ty, d) => { const l = Buffer.alloc(4); l.writeUInt32BE(d.length); const td = Buffer.concat([Buffer.from(ty), d]); const c = Buffer.alloc(4); c.writeUInt32BE(crc(td)); return Buffer.concat([l, td, c]); };
const ihdr = Buffer.alloc(13); ihdr.writeUInt32BE(W, 0); ihdr.writeUInt32BE(H, 4); ihdr[8] = 8; ihdr[9] = 2;
fs.writeFileSync(process.argv[2] || 'mandel.png', Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ihdr), chunk('IDAT', zlib.deflateSync(raw, { level: 9 })), chunk('IEND', Buffer.alloc(0))]));
