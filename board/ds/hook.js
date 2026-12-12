// Required at the top of every board-frame generator: any *.dc.html it writes gets the
// LiMA look + Marks & Channels logic pass (board/ds/lima-pass.js, map in board/DESIGN-SYSTEM-MAP.md).
'use strict';
const fs = require('fs');
if (!fs.__limaHook) {
  const { apply } = require('./lima-pass');
  const orig = fs.writeFileSync;
  fs.writeFileSync = function (file, data, ...rest) {
    if (typeof file === 'string' && /\.dc\.html$/.test(file) && (typeof data === 'string' || Buffer.isBuffer(data))) {
      data = apply(String(data), file);
    }
    return orig.call(fs, file, data, ...rest);
  };
  // generators that print the whole frame to stdout (board/page2, board/gen3-plan)
  const ow = process.stdout.write.bind(process.stdout);
  process.stdout.write = function (chunk, ...rest) {
    if (typeof chunk === 'string' && chunk.includes('<x-dc>') && chunk.includes('</x-dc>')) chunk = apply(chunk, 'stdout');
    return ow(chunk, ...rest);
  };
  fs.__limaHook = true;
}
