try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// One style for every *-notes.dc.html frame on the board (user, 2026-12-08 19:20 Vilnius:
// "style all notes more differently from main boards").
// Notes frames use the Marks & Channels DARK theme (tokens.json, theme "dark"), main frames the light one,
// plus a hatched top strip (Bertin's texture channel) and monospace uppercase labels.
// Zoomed out: main frame = light page, notes frame = dark panel. Only colours and type change; no word is added or removed.
// Usage as a module: const style = require('./notes-style'); html = style(html)
// Usage from the shell: node board/declutter/notes-style.js <file.dc.html> ...   (restyles in place; safe to rerun)
const fs = require('fs');

const MARK = 'data-notes-style="dark-1"';
// light token -> dark token (Marks & Channels tokens.json)
const MAP = {
  '#f2f0ea': '#141519', // old notes background -> surface (dark)
  '#fbfaf7': '#141519', // surface light -> surface dark
  '#1b1c20': '#ecebe6', // ink
  '#575a63': '#a2a4ac', // ink-muted
  '#8a8c93': '#a2a4ac', // label grey -> ink-muted
  '#d8d6cf': '#34363d', // rule
  '#c4c2bb': '#4a4c54', // context
  '#0b4a86': '#8acdf2', // links: seq-5 light -> cat-5 dark (sky)
  '#0072b2': '#4aa8e0', // cat-1
  '#8a4b00': '#f0b23a', // dark orange "not ours" -> cat-2 dark (orange stays the outside-anchor hue)
  '#e69f00': '#f0b23a', // cat-2
  '#b3261e': '#f07a2a', // red/vermillion -> cat-4 dark
  '#d55e00': '#f07a2a', // cat-4
};
const HATCH = 'background-image: repeating-linear-gradient(135deg, #4a4c54 0 2px, transparent 2px 9px); background-size: 100% 16px; background-repeat: no-repeat; padding-top: 40px';
const CSS = `
/* notes style dark-1 */
.nx, .nx *{scrollbar-color:#4a4c54 #141519}
.nx a{color:#8acdf2}
.nx b, .nx strong{color:#ecebe6}
.nx code, .nx .mono{color:#ecebe6}
`;

function style(html) {
  if (html.includes(MARK)) return html;
  // 1. colours, everywhere in the file (inline styles and helmet CSS)
  html = html.replace(/#[0-9a-fA-F]{6}\b/g, m => MAP[m.toLowerCase()] || m);
  // 2. root: the first div inside <x-dc> after </helmet>
  const i = html.indexOf('</helmet>');
  const j = html.indexOf('<div style="', i);
  if (i < 0 || j < 0) throw new Error('notes-style: root div not found');
  const k = html.indexOf('"', j + 12);
  let rs = html.slice(j + 12, k);
  rs = rs.replace(/;?\s*border-left:\s*4px solid #[0-9a-f]{6}/i, '');
  rs = rs.replace(/padding:\s*(\d+)px (\d+)px/, 'padding: $1px $2px');
  rs += '; ' + HATCH + '; box-shadow: inset 0 0 0 1px #34363d';
  html = html.slice(0, j) + `<div ${MARK} class="nx" style="` + rs + html.slice(k);
  // 3. labels: section headings and the "◀ Notes for the frame on the left" line in monospace
  html = html.replace(/letter-spacing: 0\.06em; text-transform: uppercase;/g,
    "letter-spacing: 0.08em; text-transform: uppercase; font-family: 'IBM Plex Mono', monospace;");
  html = html.replace(/<div style="font-size: 12px; line-height: 16px; color: #a2a4ac">◀ Notes for the frame on the left<\/div>/,
    `<div style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; line-height: 16px; font-weight: 500; letter-spacing: 0.08em; text-transform: uppercase; color: #a2a4ac">◀ Notes for the frame on the left</div>`);
  // RecordRace-notes and TimelineMock-notes headings (h2) get the same monospace label treatment
  html = html.replace(/<h2 style="margin: (\d+)px 0 0; font-size: \d+px; line-height: \d+px; font-weight: 600">/g,
    `<h2 style="margin: $1px 0 0; font-family: 'IBM Plex Mono', monospace; font-size: 12px; line-height: 16px; font-weight: 500; letter-spacing: 0.08em; text-transform: uppercase; color: #a2a4ac">`);
  // 4. fonts + CSS
  if (!/IBM\+Plex\+Mono/.test(html)) html = html.replace('family=Inter:wght@400;500;600&amp;', 'family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;');
  html = html.replace('</style>\n</helmet>', CSS + '</style>\n</helmet>');
  if (!html.includes('notes style dark-1')) throw new Error('notes-style: helmet style not found');
  return html;
}
module.exports = style;
module.exports.MARK = MARK;

if (require.main === module) {
  for (const f of process.argv.slice(2)) {
    fs.writeFileSync(f, style(fs.readFileSync(f, 'utf8')));
    console.log('styled', f);
  }
}
