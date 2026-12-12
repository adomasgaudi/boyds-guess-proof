try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// node splice.js <live Record.dc.html> <block.html> <out file>
// Replaces the Live status block (between <!--live--> markers, or the old hand-typed block on first run).
const fs = require("fs");
const [src, blk, out] = process.argv.slice(2);
let s = fs.readFileSync(src, "utf8"); const b = fs.readFileSync(blk, "utf8");
let a = s.indexOf("<!--live-->"), e = s.indexOf("<!--/live-->");
if (a >= 0 && e > a) s = s.slice(0, a) + b + s.slice(e + "<!--/live-->".length);
else {
  a = s.indexOf('<div style="display: flex; flex-direction: column; gap: 10px; border: 3px solid #0072b2');
  e = s.indexOf('<div style="display: flex; flex-direction: column; gap: 4px"><span style="font-size: 12px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">RECORD');
  if (a < 0 || e < a) { console.error("block not found"); process.exit(1); }
  s = s.slice(0, a) + b + "\n" + s.slice(e);
}
fs.writeFileSync(out, s); console.log("ok", s.length);
