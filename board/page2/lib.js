// Shared helpers for the page-2 frames ("Research: AI and math today").
// Every frame is static markup (renderVals returns {}), so it can be measured locally.
const C = {
  ink: '#1b1c20', mute: '#575a63', rule: '#ebe9e3', grey: '#c4c2bb', paper: '#fbfaf7',
  blue: '#0072b2', blueDk: '#0b4a86', verm: '#d55e00', vermDk: '#c45a0c', orange: '#e69f00',
};
const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
// Inline mini-markup: [text](url) → link, `x` → mono. Everything else escaped.
function md(s) {
  let out = '';
  const re = /\[([^\]]+)\]\(([^)]+)\)|`([^`]+)`/g;
  let i = 0, m;
  while ((m = re.exec(s))) {
    out += esc(s.slice(i, m.index));
    if (m[1]) out += `<a href="${esc(m[2])}" target="_blank" rel="noopener" style="color: ${C.blueDk}; text-decoration: underline; text-underline-offset: 2px">${esc(m[1])}</a>`;
    else out += `<span style="font-family: 'IBM Plex Mono', monospace; font-size: 0.9em">${esc(m[3])}</span>`;
    i = re.lastIndex;
  }
  return out + esc(s.slice(i));
}
const kicker = (t, color = C.mute) => `<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${color}">${md(t)}</span>`;
const section = (title, body, gap = 12) => `<div style="display: flex; flex-direction: column; gap: ${gap}px">${kicker(title)}${body}</div>`;
const stamp = (time, from) => `<!--stamp--><div style="font-size: 12px; line-height: 17px; color: ${C.mute}; border-bottom: 1px solid ${C.rule}; padding-bottom: 8px">Updated ${time} Vilnius time, 8 Dec 2026 · from ${md(from)}</div><!--/stamp-->`;
const head = (kick, h1, lede) => `<div style="display: flex; flex-direction: column; gap: 6px">${kicker(kick)}<h1 style="margin: 0; font-size: 28px; line-height: 34px; font-weight: 600">${md(h1)}</h1>${lede ? `<p style="margin: 0; font-size: 15px; line-height: 22px; color: ${C.mute}">${md(lede)}</p>` : ''}</div>`;
const swatch = (style) => `<span style="display: inline-block; flex: none; ${style}"></span>`;
const legend = (items) => `<div style="display: flex; flex-wrap: wrap; gap: 8px 18px; font-size: 13px; line-height: 18px; color: ${C.mute}">${items.map(([sw, t]) => `<span style="display: flex; align-items: center; gap: 6px">${swatch(sw)}${md(t)}</span>`).join('')}</div>`;
const box = (borderColor, kick, big, small, kickColor) => `<div style="padding: 18px 22px; border: 2px solid ${borderColor}; border-radius: 6px; display: flex; flex-direction: column; gap: 6px">${kicker(kick, kickColor || borderColor)}${big ? `<span style="font-size: 18px; line-height: 26px; font-weight: 600">${md(big)}</span>` : ''}${small ? `<span style="font-size: 14px; line-height: 21px; color: ${C.mute}">${md(small)}</span>` : ''}</div>`;
const decks = (title, items) => `<div style="padding: 14px 18px; border: 2px solid ${C.blue}; border-radius: 6px; display: flex; flex-direction: column; gap: 6px">${kicker(title, C.blueDk)}${items.map(([t, u, n]) => `<div style="display: flex; flex-wrap: wrap; gap: 4px 10px; align-items: baseline"><span style="font-size: 16px; line-height: 22px">▶ <a href="${u}" target="_blank" rel="noopener" style="color: ${C.blueDk}; font-weight: 600">${esc(t)}</a></span><span style="font-size: 13px; line-height: 18px; color: ${C.mute}">${md(n)}</span></div>`).join('')}</div>`;
// status pill
const PILL = {
  done: `background: ${C.ink}; color: #fff;`,
  partly: `background: ${C.grey}; color: ${C.ink};`,
  open: `background: ${C.paper}; color: ${C.blueDk}; border: 1px solid ${C.blue};`,
  'needs you': `background: ${C.paper}; color: ${C.vermDk}; border: 1px solid ${C.vermDk};`,
  dead: `background: ${C.paper}; color: ${C.mute}; border: 1px dashed ${C.grey}; text-decoration: line-through;`,
  no: `background: ${C.paper}; color: ${C.mute}; border: 1px dashed ${C.grey};`,
};
const pill = (t, kind) => `<span style="justify-self: start; align-self: center; white-space: nowrap; font-size: 11px; line-height: 15px; padding: 1px 7px; border-radius: 2px; ${PILL[kind || t] || PILL.no}">${esc(t)}</span>`;

function frame({ title, w = 1200, h, body, gap = 32 }) {
  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${esc(title)}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
<div data-root style="width: 100%; min-height: ${h}px; box-sizing: border-box; padding: 40px 48px; background: ${C.paper}; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: ${C.ink}; display: flex; flex-direction: column; gap: ${gap}px">
${body}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${w},"height":${h}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
}
module.exports = { C, esc, md, kicker, section, stamp, head, swatch, legend, box, decks, pill, frame };
