// Remade surprise grid for project/Findings.dc.html (Board - Remake Surprise Grid, 9 Dec 2026).
// node build.js <live Findings.dc.html> <out file>
// Keeps the live frame's top (stamp + RESULTS table) up to <!--/results-->, replaces the findings explorer and its script.
const fs = require("fs");
const { out, YL, XL, PL, ANCH } = require("./grade.js");
const [, , IN, OUT] = process.argv;
const live = fs.readFileSync(IN, "utf8");
const cut = live.indexOf("<!--/results-->");
if (cut < 0) throw new Error("no <!--/results--> marker in " + IN);
const head = live.slice(0, cut + "<!--/results-->".length);
const tail = live.slice(live.indexOf("</x-dc>"));
const scriptStart = tail.indexOf("<script type=\"text/x-dc\"");
const after = tail.slice(tail.indexOf("</script>", scriptStart) + "</script>".length);
const nowAt = new Date(Date.now() + 2 * 3600e3).toISOString().slice(11, 16);

const ours = out.filter(o => o.L <= 4 && o.y > 0);
const nAt = y => ours.filter(o => o.y === y).length;
const top = Math.max(...ours.map(o => o.y));
const MONO = "font-family: 'Geist Mono', monospace;";

const markup = `
<!--surprise-grid: board/surprise/build.js-->
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">SURPRISE × CLOSENESS OF KNOWN WORK · EVERY FINDING (${out.length} ROWS, FINDINGS.md) · GRADED ${nowAt} VILNIUS, 9 DEC</span>
<h2 style="margin: 0; font-size: 18px; line-height: 24px; font-weight: 600">Our best results would surprise a PhD specialist, not the profession <span style="font-size: 14px; font-weight: 400; color: #4b4b4f">· ${nAt(4)} at PhD level (Theorem J and its Lean check) · ${nAt(3)} at graduate level · ${nAt(2)} at undergraduate level · none of ours above PhD · <b style="color: #991b1b">no human has checked any of this</b></span></h2>
<div style="font-size: 13px; line-height: 19px; color: #0b0b0c; background: #fafafa; border: 1px solid #e6e6e8; padding: 8px 12px">The old grid's bottom row read <i>expected, textbook, restatement</i>, so our new but unsurprising results looked like restatements. They are not: how close known work is now runs <b>across</b>, and the <b>up</b> axis is only how advanced a reader it would surprise.</div>
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 6px 16px; font-size: 12px; line-height: 16px">
<span style="font-weight: 600">Machine checking (fill):</span>
${PL.map(([p, t]) => `<span style="display: inline-flex; align-items: center; gap: 6px"><span style="display: inline-block; width: 11px; height: 11px; box-sizing: border-box; ${pFill(p, false)}"></span>${t}</span>`).join("\n")}
<span style="display: inline-flex; align-items: center; gap: 6px"><span style="display: inline-block; width: 11px; height: 11px; box-sizing: border-box; ${pFill(5, true)}"></span>black ring = new discovery of ours</span>
<span style="display: inline-flex; align-items: center; gap: 6px"><span style="display: inline-block; padding: 0 5px; border: 1.5px dashed #c2410c; background: #fff7ed; color: #9a3412; font-style: italic">not ours</span>outside news, for scale</span>
<span style="color: #4b4b4f"><b>Expert review</b> (separate: a specialist checks the maths and that the Lean statement says what we claim): none yet</span>
</div>
<div style="display: flex; flex-wrap: wrap; align-items: baseline; gap: 4px 14px; font-size: 12px; line-height: 17px; border-top: 1px solid #e6e6e8; padding-top: 6px">
<span style="font-weight: 600">Drift (real changes recorded in FINDINGS.md):</span>
<span><b>Theorem J</b> paper (F269) → Lean, single kernel (F342)</span>
<span><b>He's theorem</b> preprint → our Lean check (F337, F338)</span>
<span><b>Ruzsa corollary</b> paper (F334) → AI-refereed (F341)</span>
<span><b>Two-length bound</b> numerical (F245) → weaker form proved (F270)</span>
<span><b>Conjecture A</b> stated (F245) → survives numerical search, n ≤ 4 (F333)</span>
<span style="color: #4b4b4f"><b>4 constants</b> nothing found → close prior work, beaten by Nov 2026 preprints (F271, F273, F285, F286)</span>
<span style="color: #4b4b4f"><b>3 results</b> → same theorem known (audit: F092, F173, F184)</span>
<span style="color: #4b4b4f"><b>F159, F160</b> not searched → related work (F363)</span>
</div>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 8px; align-items: center">
<span style="font-size: 13px; line-height: 18px; font-weight: 600; margin-right: 4px">Show:</span>
<sc-for list="{{views}}" as="v" hint-placeholder-count="4">
<button type="button" onClick="{{v.pick}}" style="{{v.style}}">{{v.label}}</button>
</sc-for>
</div>
<div style="display: flex; flex-direction: column; gap: 3px">
<div style="display: grid; grid-template-columns: 168px repeat(5, minmax(0, 1fr)); gap: 3px; align-items: stretch">
<button type="button" onClick="{{clearCell}}" style="{{allStyle}}" aria-label="Show all cells">All cells<br><span style="font-size: 11px; color: #4b4b4f">surprise ↑ · known work further away →</span></button>
<sc-for list="{{cols}}" as="c" hint-placeholder-count="6">
<button type="button" onClick="{{c.pick}}" style="{{c.style}}" aria-label="{{c.aria}}"><span style="font-size: 13px; font-weight: 600">{{c.label}}</span><span style="font-size: 11px; line-height: 14px; color: #4b4b4f">{{c.sub}}</span></button>
</sc-for>
</div>
<sc-for list="{{mrows}}" as="r" hint-placeholder-count="8">
<div style="display: grid; grid-template-columns: 168px repeat(5, minmax(0, 1fr)); gap: 3px; align-items: stretch">
<button type="button" onClick="{{r.pick}}" style="{{r.style}}" aria-label="{{r.aria}}"><span style="font-size: 13px; font-weight: 600">{{r.label}}</span><span style="font-size: 11px; line-height: 14px; color: #4b4b4f">{{r.sub}}</span></button>
<sc-for list="{{r.cells}}" as="k" hint-placeholder-count="6">
<button type="button" onClick="{{k.pick}}" style="{{k.style}}" aria-label="{{k.aria}}">
<span style="display: flex; flex-wrap: wrap; gap: 2px; justify-content: center; max-width: 100%"><sc-for list="{{k.sq}}" as="q" hint-placeholder-count="3"><span style="{{q}}"></span></sc-for></span>
<span style="{{k.nStyle}}">{{k.nTxt}}</span>
<span style="{{k.outStyle}}">{{k.outTxt}}</span>
</button>
</sc-for>
</div>
</sc-for>
</div>
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #cfcfd3; padding-bottom: 6px">
<span style="font-size: 15px; line-height: 20px; font-weight: 600">{{filterLabel}}</span>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">grade · why · source</span>
</div>
<div style="flex: 1 1 0; min-height: 260px; overflow-y: auto; overflow-x: hidden; display: flex; flex-direction: column; padding-right: 10px; border-bottom: 1px solid #cfcfd3">
<sc-for list="{{list}}" as="f" hint-placeholder-count="12">
<div style="{{f.hStyle}}">
<span style="font-size: 15px; line-height: 20px; font-weight: 600">{{f.hLabel}}</span>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">{{f.hSub}}</span>
</div>
<div style="{{f.rowStyle}}">
<span style="${MONO} font-size: 12px; line-height: 20px; color: #4b4b4f">{{f.id}}</span>
<div style="display: flex; justify-content: center; padding-top: 4px"><span style="{{f.sq}}"></span></div>
<span style="{{f.pill}}"><br></span><!-- pill text removed by a hand edit on the live board (version 1796838679-993f); kept -->
<div style="display: flex; flex-direction: column; gap: 3px; min-width: 0">
<span style="{{f.tStyle}}">{{f.text}}</span>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">{{f.why}}</span>
</div>
<span style="${MONO} font-size: 11px; line-height: 15px; color: #4b4b4f; overflow-wrap: anywhere">{{f.src}}</span>
</div>
</sc-for>
</div>
</div>
`;
function pFill(p, ring) {
  const r = ring ? " outline: 2px solid #0b0b0c; outline-offset: 0;" : "";
  return ({ 1: "background: #ffffff; border: 1.5px dotted #2563eb;", 2: "background: #ffffff; border: 1.5px dashed #2563eb;", 3: "background: #ffffff; border: 1.5px solid #2563eb;", 4: "background: #bfdbfe; border: 1px solid #93c5fd;", 5: "background: #2563eb; border: 1px solid #2563eb;", 6: "background: #172554; border: 1px solid #172554;" })[p] + r;
}

const D = out.map(o => [o.id, o.text, o.src, o.y, o.x === null ? -1 : o.x === "ns" ? 5 : o.x, o.p, o.L, o.ywhy, o.xwhy, o.pwhy, o.hand ? 1 : 0]);
const AN = ANCH.map(a => [a[0], a[1], a[2] === "ns" ? 5 : a[2], a[3]]);
const YS = YL.slice().reverse();
const XS = XL.map(x => [x[0] === "ns" ? 5 : x[0], x[1], x[2]]);
const PF = Object.fromEntries(PL.map(([p]) => [p, pFill(p, false)]));
const PR = Object.fromEntries(PL.map(([p]) => [p, pFill(p, true)]));
const j = v => JSON.stringify(v).replace(/'/g, "\\u0027").replace(/<\//g, "<\\/");

const script = `<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":2400}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { y: null, x: null, view: 'res' }; }
renderVals() {
const D = ${j(D)};
const AN = ${j(AN)};
const YS = ${j(YS)};
const XS = ${j(XS)};
const PF = ${j(PF)};
const PR = ${j(PR)};
const PN = ${j(Object.fromEntries(PL))};
const NOV = ['SAME THEOREM KNOWN', 'CLOSE PRIOR WORK', 'RELATED WORK', 'NOTHING FOUND', '', 'NOT SEARCHED YET'];
const st = this.state;
const pick = (y, x) => () => this.setState({ y, x });
const on = (y, x) => (st.y === y && st.x === x);
const VIEW = {
  res: r => r[6] <= 4 && r[3] > 0,
  nw: r => r[6] === 0,
  all: r => true,
  out: r => r[6] === 5 };
const inView = VIEW[st.view];
const grid = r => r[6] <= 4 && inView(r);
const sel = ' box-shadow: 0 0 0 3px #0b0b0c; position: relative; z-index: 1;';
const lab = 'min-height: 44px; padding: 5px 8px; display: flex; flex-direction: column; align-items: flex-start; justify-content: center; gap: 1px; text-align: left; border: 1px solid #cfcfd3; background: #fafafa; border-radius: 2px; color: #0b0b0c;';
const showY = YS.filter(([y]) => y > 0 || st.view === 'all');
const cols = XS.map(([x, t, sub]) => ({ gap: x === 5, label: t, sub, aria: 'Show closeness of known work: ' + t, pick: pick(null, x), style: lab + (x === 5 ? ' margin-left: 10px; background: repeating-linear-gradient(135deg, #fafafa 0 6px, #eeeeef 6px 8px);' : '') + (on(null, x) ? sel : '') }));
const CAP = 40;
const mrows = showY.map(([y, t, sub]) => ({ label: t, sub, aria: 'Show surprise level ' + t, pick: pick(y, null), style: lab + (on(y, null) ? sel : ''),
  cells: XS.map(([x]) => {
    const rs = D.filter(r => grid(r) && r[3] === y && r[4] === x).sort((a, b) => b[5] - a[5] || a[6] - b[6]);
    const an = y > 0 ? AN.filter(a => a[1] === y && a[2] === x).map(a => a[0]) : [];
    const nNew = rs.filter(r => r[6] === 0).length;
    const sq = rs.slice(0, CAP).map(r => 'display: block; width: 10px; height: 10px; box-sizing: border-box; ' + (r[6] === 0 ? PR[r[5]] : PF[r[5]]));
    const hatch = x === 5 ? ' background: repeating-linear-gradient(135deg, #ffffff 0 6px, #f4f4f5 6px 8px);' : '';
    return { gap: x === 5, pick: pick(y, x), sq,
      aria: rs.length + ' findings of ours' + (nNew ? ', ' + nNew + ' new' : '') + (an.length ? '; not ours: ' + an.join(', ') : ''),
      style: (x === 5 ? 'margin-left: 10px; ' : '') + 'min-height: 56px; padding: 5px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 3px; border: ' + (an.length ? '2px dashed #c2410c' : '1px solid #e6e6e8') + '; background: ' + (an.length ? '#fff7ed' : '#ffffff') + ';' + (an.length ? '' : hatch) + ' border-radius: 0;' + (on(y, x) ? sel : ''),
      nTxt: rs.length ? (rs.length > CAP ? rs.length + ' (first ' + CAP + ' shown)' : String(rs.length)) + (nNew ? ' · ' + nNew + ' new' : '') : '',
      nStyle: rs.length ? "font-family: 'Geist Mono', monospace; font-size: 11px; line-height: 13px; font-weight: 600; color: " + (nNew ? '#1e3a8a' : '#4b4b4f') + ';' : 'display: none;',
      outTxt: an.length ? 'not ours: ' + an.join(' · ') : '',
      outStyle: an.length ? 'font-size: 11px; line-height: 13px; color: #9a3412; font-weight: 600; font-style: italic; text-align: center;' : 'display: none;' }; }) }));
const rk = x => x === 5 ? -0.5 : x;
const filtering = st.y !== null || st.x !== null;
const flt = D.filter(r => inView(r) && (st.y === null || r[3] === st.y) && (st.x === null || r[4] === st.x))
  .sort((a, b) => b[3] - a[3] || rk(b[4]) - rk(a[4]) || b[5] - a[5] || a[6] - b[6] || (a[0] < b[0] ? -1 : 1));
const yName = Object.fromEntries(YS.map(v => [v[0], v[1]]));
const xName = Object.fromEntries(XS.map(v => [v[0], v[1]]));
xName[-1] = 'Not ours';
let last = null;
const list = flt.map(r => { const k = r[3] + '/' + r[4]; const head = k !== last; last = k;
  const n = flt.filter(q => q[3] === r[3] && q[4] === r[4]).length;
  const outside = r[6] === 5;
  const pill = outside ? 'background: #fff7ed; color: #9a3412; border: 1.5px dashed #c2410c;' : r[6] === 0 ? 'background: #1e3a8a; color: #ffffff; border: 1.5px solid #1e3a8a;' : r[4] === 5 ? 'background: #ffffff; color: #1e3a8a; border: 1.5px solid #1e3a8a;' : r[4] <= 1 ? 'background: #ffffff; color: #4b4b4f; border: 1.5px dotted #8a8a90;' : 'background: #eeeeef; color: #4b4b4f; border: 1.5px solid #eeeeef;';
  return { head, hStyle: head ? 'display: flex; align-items: baseline; gap: 12px; padding: 14px 0 6px; border-bottom: 2px solid #0b0b0c' : 'display: none;', hLabel: yName[r[3]] + ' · ' + xName[r[4]], hSub: n + ' row' + (n === 1 ? '' : 's'),
    id: r[0], text: r[1], src: r[2],
    why: (r[3] > 0 ? yName[r[3]] + ': ' : '') + r[7] + (r[8] ? ' · ' + r[8] : '') + (outside ? '' : ' · proof: ' + r[9]) + (r[10] ? ' · graded by hand' : ''),
    pill: 'display: inline-block; justify-self: start; padding: 1px 6px; font-size: 10px; line-height: 14px; font-weight: 600; letter-spacing: 0.03em; border-radius: 2px; margin-top: 2px; ' + pill,
    pillTxt: outside ? 'NOT OURS · OUTSIDE FACT' : (r[6] === 0 ? 'NEW · ' : '') + NOV[r[4]],
    sq: outside ? 'display: block; width: 10px; height: 10px; border: 1.5px dashed #c2410c; background: #fff7ed; border-radius: 50%;' : 'display: block; width: 10px; height: 10px; box-sizing: border-box; ' + (r[6] === 0 ? PR[r[5]] : PF[r[5]]),
    rowStyle: 'display: grid; grid-template-columns: 44px 18px 150px minmax(0, 1fr) 170px; column-gap: 10px; align-items: start; padding: 7px 8px; border-bottom: 1px solid #e6e6e8; ' + (outside ? 'background: #fff7ed;' : r[6] === 0 ? 'background: #eff6ff; box-shadow: inset 5px 0 0 #1e3a8a;' : 'background: #ffffff;'),
    tStyle: 'font-size: 14px; line-height: 20px; ' + (outside ? 'font-style: italic; color: #7c2d12;' : r[6] === 0 ? 'font-weight: 600; color: #172554;' : 'color: #0b0b0c;') }; });
const btn = 'padding: 7px 12px; border-radius: 2px; font-size: 13px; line-height: 18px;';
const cnt = v => D.filter(VIEW[v]).length;
const VIEWS = [['res', 'Results of ours (' + cnt('res') + ')', 'border: 2px solid #1e3a8a; background: #1e3a8a; color: #ffffff;'], ['nw', 'New discoveries only (' + cnt('nw') + ')', 'border: 1.5px solid #1e3a8a; background: #ffffff; color: #1e3a8a;'], ['all', 'Everything, with records and outside facts (' + D.length + ')', 'border: 1.5px solid #4b4b4f; background: #ffffff; color: #0b0b0c;'], ['out', 'Outside facts only, not ours (' + cnt('out') + ')', 'border: 1.5px dashed #c2410c; background: #fff7ed; color: #9a3412;']];
const views = VIEWS.map(([v, label, look]) => ({ label: (st.view === v ? '● ' : '') + label, pick: () => this.setState({ view: v, y: null, x: null }), style: btn + look + (st.view === v ? ' font-weight: 600; box-shadow: 0 0 0 2px #0b0b0c;' : '') }));
const vname = { res: 'results of ours', nw: 'new discoveries of ours', all: 'every row', out: 'outside facts (not ours)' }[st.view];
return { views, cols, mrows, list, clearCell: () => this.setState({ y: null, x: null }),
  allStyle: lab + (!filtering ? sel : ''),
  filterLabel: 'Showing ' + vname + (filtering ? ' · ' + (st.y !== null ? yName[st.y] : 'any level') + ' · ' + (st.x !== null ? xName[st.x] : 'any closeness') : ', all cells') + ' · ' + flt.length + ' rows' };
}
}
</script>`;

let html = head + markup + tail.slice(0, scriptStart) + script + after;
html = html.replace(/<!--construction-->[\s\S]*?<!--\/construction-->/, "");
html = html.replace(/(findings list below from <span[^>]*>FINDINGS\.md<\/span>), 8 Dec 20:02 build/, "$1 (" + out.length + " rows), surprise grid regraded " + nowAt + " Vilnius, 9 Dec");
fs.writeFileSync(OUT, html);
console.log("wrote", OUT, html.length, "bytes;", ours.length, "results of ours;", out.length, "rows");
