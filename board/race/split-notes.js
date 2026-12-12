// Moves every explanation out of the built RecordRace frame into RecordRace-notes.dc.html, word for word
// (user, 19:07 Vilnius: "still clearly overcrowded with explanations").
// Usage: node board/race/split-notes.js <RecordRace.dc.html> <RecordRace-notes.dc.html> <HH:MM>
const fs = require("fs");
const [IN, NOTES, NOW] = process.argv.slice(2);
let h = fs.readFileSync(IN, "utf8");
// cut the element that starts at `start` (a unique opening tag prefix), matching nested tags of the same name
function cut(start) {
  const i = h.indexOf(start); if (i < 0 || h.indexOf(start, i + 1) >= 0) throw new Error("not unique: " + start.slice(0, 80));
  const tag = start.match(/^<(\w+)/)[1]; let depth = 0, j = i; const re = new RegExp("<(/?)" + tag + "\\b", "g"); re.lastIndex = i;
  for (let m; (m = re.exec(h)); ) { depth += m[1] ? -1 : 1; if (depth === 0) { j = h.indexOf(">", m.index) + 1; break; } }
  const el = h.slice(i, j); h = h.slice(0, i) + h.slice(j); return el;
}
const text = (el) => el.replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").replace(/ ([,.;:)])/g, "$1").replace(/\( /g, "(").trim();
const stamp = text(cut(`<div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 6px">`));
const sub = text(cut(`<span style="font-size: 15px; line-height: 22px; color: #3a3c42">`));
const canvas = text(cut(`<div style="font-size: 12px; line-height: 16px; color: #575a63; margin-top: -8px">`));
const m1 = text(cut(`<div style="font-size: 12px; line-height: 17px; color: #575a63">Minutes each agent session`));
const m2 = text(cut(`<div style="font-size: 12px; line-height: 17px; color: #575a63">One row per message`));
const m3raw = cut(`<div style="font-size: 12px; line-height: 17px; color: #575a63">Cumulative findings`);
const lineNotes = [...h.matchAll(/lineNote: this\.state\.mode === 'topics' \? '([^']*)' : '([^']*)'/g)][0];
const m3 = text(m3raw).replace("{{lineNote}}", "By agent: " + lineNotes[2] + " By topic: " + lineNotes[1]);
const elseSec = cut(`<section style="display: flex; flex-direction: column; gap: 6px; border-top: 1px solid #d8d6cf; padding-top: 12px">`);
const elseItems = [...elseSec.matchAll(/<li>([\s\S]*?)<\/li>/g)].map((m) => text(m[1]));
// short stamp in place of the long one; Fable key into the bar legend (it was only in a moved sentence)
h = h.replace(`<div style="display: flex; align-items: baseline; gap: 16px; flex-wrap: wrap">\n<h1`, `<div style="font-size: 12px; line-height: 16px; color: #575a63">Updated ${NOW} Vilnius · mockup · notes in the frame beside</div>\n<div style="display: flex; align-items: baseline; gap: 16px; flex-wrap: wrap">\n<h1`);
const leg = `<div style="display: flex; gap: 6px 16px; flex-wrap: wrap; font-size: 12px; line-height: 18px"><sc-for list="{{legend}}"`;
if (h.split(leg).length !== 2) throw new Error("legend not found");
const li = h.indexOf(leg), le = h.indexOf("</sc-for>", li) + 9;
h = h.slice(0, le) + `<span style="display: inline-flex; align-items: center; gap: 5px"><span style="display: inline-block; width: 12px; height: 12px; box-sizing: border-box; border: 2px solid #e69f00"></span><span>Fable</span></span>` + h.slice(le);
fs.writeFileSync(IN, h);

const esc = (s) => s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
const P = (s) => `<p style="margin: 0">${esc(s)}</p>`;
const H = (s) => `<h2 style="margin: 8px 0 0; font-size: 16px; line-height: 22px; font-weight: 600">${esc(s)}</h2>`;
const notes = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Record race notes</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
<div style="width: 100%; min-height: 1190px; box-sizing: border-box; padding: 28px 32px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 10px; font-size: 14px; line-height: 21px">
<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">Notes on the race frame</h1>
${P(stamp)}
${P(sub)}
${H("How to make it play")}
${P(canvas)}
${H("1 · Bar race: time each agent spent working")}
${P(m1)}
${H("2 · Your requests: from asking to done")}
${P(m2)}
${H("3 · Line race: findings")}
${P(m3)}
${H("What else could be raced (from the same sources)")}
<ul style="margin: 0; padding-left: 20px">${elseItems.map((s) => `<li>${esc(s)}</li>`).join("")}</ul>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":640,"height":1190}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
fs.writeFileSync(NOTES, require('../declutter/notes-style')(notes)); // dark notes style, see declutter/notes-style.js
console.log("split: moved", 7 + elseItems.length, "blocks");
