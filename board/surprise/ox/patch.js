// Board - Grid Outside Examples (9 Dec 2026): post-build patch for project/Findings.dc.html.
// node patch.js <in Findings.dc.html> <out Findings.dc.html>
// No grid cell is styled "not ours" as a whole any more. The outside reference points (ANCH in grade.js)
// become their own small marks inside the cell (dashed orange ring + caption, description on hover),
// hidden by default; the "Outside examples" toggle next to the Show buttons shows them
// (they are also shown under the "Outside facts only" view). Our own marks are untouched.
// Idempotent: a file already patched is passed through unchanged.
const fs = require("fs");
const [, , IN, OUT] = process.argv;
let h = fs.readFileSync(IN, "utf8");
const done = h.includes("<!--outside-examples-patch-->");
function rep(from, to, label) {
  const n = h.split(from).length - 1;
  if (n !== 1) throw new Error("patch anchor '" + label + "' found " + n + " times");
  h = h.replace(from, () => to);
}
const RING = "display: inline-block; flex: 0 0 auto; width: 10px; height: 10px; box-sizing: border-box; border: 1.5px dashed #c2410c; background: #fff7ed; border-radius: 50%;";
if (!done) {
  // 1. legend: the "not ours" box becomes the outside-example mark
  rep('<span style="display: inline-flex; align-items: center; gap: 6px"><span style="display: inline-block; padding: 0 5px; border: 1.5px dashed #c2410c; background: #fff7ed; color: #9a3412; font-style: italic">not ours</span>outside news, for scale</span>',
    '<!--outside-examples-patch--><span style="display: inline-flex; align-items: center; gap: 6px"><span style="' + RING + '"></span><span><span style="color: #9a3412; font-style: italic">outside example, not ours</span> (for scale; hidden until you press “Outside examples”)</span></span>', "legend");
  // 2. toggle button after the Show buttons
  const s = h.indexOf('margin-right: 4px">Show:</span>');
  if (s < 0) throw new Error("no Show: bar");
  const e = h.indexOf("</sc-for>", s);
  h = h.slice(0, e + 9) + '\n<button type="button" onClick="{{toggleOut}}" style="{{outBtnStyle}}" aria-label="{{outBtnAria}}">{{outBtnLabel}}</button>' + h.slice(e + 9);
  // 3. cell markup: caption line becomes a list of outside marks
  rep('<span style="{{k.outStyle}}">{{k.outTxt}}</span>',
    '<span style="{{k.outStyle}}"><sc-for list="{{k.ox}}" as="o" hint-placeholder-count="1"><span style="{{o.style}}" title="{{o.tip}}"><span style="' + RING + '"></span><span>{{o.t}}</span></span></sc-for></span>', "cell markup");
  // 4. state
  rep("this.state = { y: null, x: null, view: 'res' };", "this.state = { y: null, x: null, view: 'res', ox: false };", "state");
  rep("const st = this.state;", "const st = this.state;\nconst showO = st.ox || st.view === 'out';", "showO");
  // 5. cell logic
  rep("const an = y > 0 ? AN.filter(a => a[1] === y && a[2] === x).map(a => a[0]) : [];",
    "const anA = showO && y > 0 ? AN.filter(a => a[1] === y && a[2] === x) : [];\n    const an = anA.map(a => a[0]);", "an");
  rep("(an.length ? '; not ours: ' + an.join(', ') : '')", "(an.length ? '; outside examples, not ours: ' + an.join(', ') : '')", "aria");
  rep(" border: ' + (an.length ? '2px dashed #c2410c' : '1px solid #e6e6e8') + '; background: ' + (an.length ? '#fff7ed' : '#ffffff') + ';' + (an.length ? '' : hatch) + ' border-radius: 0;'",
    " border: 1px solid #e6e6e8; background: #ffffff;' + hatch + ' border-radius: 0;'", "cell style");
  rep("outTxt: an.length ? 'not ours: ' + an.join(' · ') : '',",
    "ox: anA.map(a => ({ t: a[0], tip: 'Not ours, outside example for scale: ' + a[0] + ' · ' + a[3], style: 'display: inline-flex; align-items: center; gap: 4px; padding: 1px 5px 1px 3px; border: 1px dashed #c2410c; background: #fff7ed; border-radius: 2px; font-size: 10px; line-height: 13px; color: #9a3412; font-style: italic; text-align: left; max-width: 100%;' })),", "outTxt");
  rep("outStyle: an.length ? 'font-size: 11px; line-height: 13px; color: #9a3412; font-weight: 600; font-style: italic; text-align: center;' : 'display: none;'",
    "outStyle: an.length ? 'display: flex; flex-direction: column; align-items: center; gap: 2px; max-width: 100%;' : 'display: none;'", "outStyle");
  // 6. toggle values
  rep("return { views, ",
    "const nOut = AN.length;\nreturn { toggleOut: () => this.setState({ ox: !st.ox }), outBtnAria: showO ? 'Hide outside examples' : 'Show outside examples (not ours) in the grid',\n  outBtnLabel: st.view === 'out' ? '◉ Outside examples (' + nOut + ') shown in this view' : st.ox ? '◉ Outside examples (' + nOut + ') shown · hide' : '○ Outside examples (' + nOut + ')',\n  outBtnStyle: 'padding: 7px 12px; border-radius: 2px; font-size: 13px; line-height: 18px; margin-left: 8px; color: #9a3412; background: ' + (showO ? '#fff7ed' : '#ffffff') + '; border: 1.5px dashed #c2410c;' + (st.ox ? ' font-weight: 600; box-shadow: 0 0 0 2px #c2410c;' : ''),\n  views, ", "return");
}
// remove my construction mark
h = h.replace(/<!--construction-outside-->[\s\S]*?<!--\/construction-outside-->\n?/, "");
fs.writeFileSync(OUT, h);
console.log((done ? "already patched; " : "patched; ") + "wrote " + OUT + " " + h.length + " bytes");
