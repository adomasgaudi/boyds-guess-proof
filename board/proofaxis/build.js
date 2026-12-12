// Findings grid with proof level as the only X axis (Board - Grid Proof Axis, 9 Dec 2026).
// node build.js <live Findings.dc.html> <out file>
// Keeps the live frame's top (stamp + RESULTS table) up to <!--/results-->, replaces the grid explorer and its script.
// Keeps any other worker's <!--construction-...--> block found in the replaced part. Removes only its own mark.
// Channels: up = surprise, across = proof level (machine checking), fill value = closeness of known work,
// black ring = new discovery, green outer ring = expert review (none yet), orange dashed circle = outside example (hidden by default).
const fs = require("fs");
const { out, YL, XL, PL, ANCHP } = require("./grade.js");
const [, , IN, OUT] = process.argv;
const live = fs.readFileSync(IN, "utf8");
const cut = live.indexOf("<!--/results-->");
if (cut < 0) throw new Error("no <!--/results--> marker in " + IN);
const head = live.slice(0, cut + "<!--/results-->".length);
const xdc = live.indexOf("</x-dc>");
const mid = live.slice(cut, xdc);
const keepMarks = (mid.match(/<!--construction-(?!proofaxis|griddoubled)([a-z]+)-->[\s\S]*?<!--\/construction-\1-->/g) || []).join("\n");
const tail = live.slice(xdc);
const scriptStart = tail.indexOf("<script type=\"text/x-dc\"");
const after = tail.slice(tail.indexOf("</script>", scriptStart) + "</script>".length);
const nowAt = new Date(Date.now() + 2 * 3600e3).toISOString().slice(11, 16);

const ours = out.filter(o => o.L <= 4 && o.y > 0);
const nAt = y => ours.filter(o => o.y === y).length;
const MONO = "font-family: 'Geist Mono', monospace;";
const xk = x => x === "ns" ? 5 : x; // closeness code: 0..3, 5 = not searched
// Closeness of known work as fill value (darker = further from known work); not searched = texture (no data).
const NF = {
  0: "background: #ffffff; border: 1.5px solid #2563eb;",
  1: "background: #bfdbfe; border: 1px solid #2563eb;",
  2: "background: #60a5fa; border: 1px solid #2563eb;",
  3: "background: #1e3a8a; border: 1px solid #1e3a8a;",
  5: "background: repeating-linear-gradient(135deg, #2563eb 0 1.5px, #ffffff 1.5px 4px); border: 1px solid #2563eb;",
};
const RING = " outline: 2px solid #0b0b0c; outline-offset: 0;";
const EXPERT = " box-shadow: 0 0 0 2px #ffffff, 0 0 0 4px #15803d;";
const LIPS = " outline: 1.5px dashed #0b0b0c; outline-offset: 1.5px;"; // Lean in progress (statement only)
const OUTSIDE = "display: block; width: 10px; height: 10px; box-sizing: border-box; border: 1.5px dashed #c2410c; background: #fff7ed; border-radius: 50%;";
const sw = st => `<span style="display: inline-block; width: 11px; height: 11px; box-sizing: border-box; flex: none; ${st}"></span>`;
const XN = [[0, "Same theorem known"], [1, "Close prior work"], [2, "Related work"], [3, "Nothing found"], [5, "Not searched"]];
const nCount = x => ours.filter(o => xk(o.x) === x).length;

const markup = `
${keepMarks}
<!--proof-axis-grid: board/proofaxis/build.js-->
<div style="display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #4b4b4f">SURPRISE × PROOF LEVEL · EVERY FINDING (${out.length} ROWS, FINDINGS.md) · PLACED ${nowAt} VILNIUS, 9 DEC</span>
<h2 style="margin: 0; font-size: 18px; line-height: 24px; font-weight: 600">Our best results would surprise a PhD specialist, and the best-checked are Lean on one kernel <span style="font-size: 14px; font-weight: 400; color: #4b4b4f">· ${nAt(4)} at PhD level (Theorem J, its Lean check, the doubled Dimitrov constant) · ${nAt(3)} graduate · ${nAt(2)} undergraduate · ${ours.filter(o => o.p === 5).length} Lean, single kernel · none multi-kernel · <b style="color: #991b1b">no expert has reviewed any of this</b></span></h2>
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 6px 16px; font-size: 12px; line-height: 16px">
<span style="font-weight: 600">Across: proof level</span><span style="color: #4b4b4f">Idea → Conjecture → Numerical evidence → Proved on paper (AI-refereed) → Lean, single kernel → Lean, multi-kernel</span>
</div>
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 6px 16px; font-size: 12px; line-height: 16px">
<span style="font-weight: 600">Fill: closeness of known work</span>
${XN.map(([x, t]) => `<span style="display: inline-flex; align-items: center; gap: 6px">${sw(NF[x])}${t} (${nCount(x)})</span>`).join("\n")}
</div>
<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 6px 16px; font-size: 12px; line-height: 16px">
<span style="display: inline-flex; align-items: center; gap: 6px">${sw(NF[3] + RING)}black ring = new discovery of ours</span>
<span style="display: inline-flex; align-items: center; gap: 8px">${sw(NF[2] + EXPERT)}green outer ring = expert review (a specialist checked the maths and the Lean statement): <b>none yet, 0 of ${ours.length}</b></span>
<span style="display: inline-flex; align-items: center; gap: 8px">${sw(NF[0] + LIPS)}dashed outline = Lean in progress: statement frozen, proof not finished (${ours.filter(o => o.lip).length}: the doubled Dimitrov constant); stays in its paper column</span>
<!--outside-examples-patch--><span style="display: inline-flex; align-items: center; gap: 6px">${sw(OUTSIDE)}<span><span style="color: #9a3412; font-style: italic">outside example, not ours</span> (for scale; hidden until you press “Outside examples”)</span></span>
</div>
<div style="display: flex; flex-wrap: wrap; align-items: baseline; gap: 4px 14px; font-size: 12px; line-height: 17px; border-top: 1px solid #e6e6e8; padding-top: 6px">
<span style="font-weight: 600">Drift (real moves recorded in FINDINGS.md):</span>
<span><b>Theorem J</b> paper (F269) → Lean, single kernel (F342)</span>
<span><b>He's theorem</b> preprint → our Lean check (F337, F338)</span>
<span><b>Ruzsa corollary</b> paper (F334) → AI-refereed (F341)</span>
<span><b>Two-length bound</b> numerical (F245) → weaker form proved (F270)</span>
<span><b>Conjecture A</b> stated (F245) → survives numerical search, n ≤ 4 (F333)</span>
<span style="color: #4b4b4f"><b>4 constants</b> nothing found → close prior work (F271, F273, F285, F286)</span>
</div>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 8px; align-items: center">
<span style="font-size: 13px; line-height: 18px; font-weight: 600; margin-right: 4px">Show:</span>
<sc-for list="{{views}}" as="v" hint-placeholder-count="4">
<button type="button" onClick="{{v.pick}}" style="{{v.style}}">{{v.label}}</button>
</sc-for>
<button type="button" onClick="{{toggleOut}}" style="{{outBtnStyle}}" aria-label="{{outBtnAria}}">{{outBtnLabel}}</button>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 6px; align-items: center">
<span style="font-size: 13px; line-height: 18px; font-weight: 600; margin-right: 4px">Closeness:</span>
<sc-for list="{{novs}}" as="n" hint-placeholder-count="6">
<button type="button" onClick="{{n.pick}}" style="{{n.style}}"><span style="{{n.sw}}"></span>{{n.label}}</button>
</sc-for>
</div>
<div style="display: flex; flex-direction: column; gap: 3px">
<div style="display: grid; grid-template-columns: 168px repeat(6, minmax(0, 1fr)); gap: 3px; align-items: stretch">
<button type="button" onClick="{{clearCell}}" style="{{allStyle}}" aria-label="Show all cells">All cells<br><span style="font-size: 11px; color: #4b4b4f">surprise ↑ · proof level →</span></button>
<sc-for list="{{cols}}" as="c" hint-placeholder-count="6">
<button type="button" onClick="{{c.pick}}" style="{{c.style}}" aria-label="{{c.aria}}"><span style="font-size: 13px; font-weight: 600">{{c.label}}</span><span style="font-size: 11px; line-height: 14px; color: #4b4b4f">{{c.sub}}</span></button>
</sc-for>
</div>
<sc-for list="{{mrows}}" as="r" hint-placeholder-count="8">
<div style="display: grid; grid-template-columns: 168px repeat(6, minmax(0, 1fr)); gap: 3px; align-items: stretch">
<button type="button" onClick="{{r.pick}}" style="{{r.style}}" aria-label="{{r.aria}}"><span style="font-size: 13px; font-weight: 600">{{r.label}}</span><span style="font-size: 11px; line-height: 14px; color: #4b4b4f">{{r.sub}}</span></button>
<sc-for list="{{r.cells}}" as="k" hint-placeholder-count="6">
<button type="button" onClick="{{k.pick}}" style="{{k.style}}" aria-label="{{k.aria}}">
<span style="display: flex; flex-wrap: wrap; gap: 3px; justify-content: center; max-width: 100%"><sc-for list="{{k.sq}}" as="q" hint-placeholder-count="3"><span style="{{q}}"></span></sc-for></span>
<span style="{{k.nStyle}}">{{k.nTxt}}</span>
<span style="{{k.outStyle}}"><sc-for list="{{k.ox}}" as="o" hint-placeholder-count="1"><span style="{{o.style}}" title="{{o.tip}}"><span style="${OUTSIDE.replace("display: block;", "display: inline-block; flex: 0 0 auto;")}"></span><span>{{o.t}}</span></span></sc-for></span>
</button>
</sc-for>
</div>
</sc-for>
</div>
<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #cfcfd3; padding-bottom: 6px">
<span style="font-size: 15px; line-height: 20px; font-weight: 600">{{filterLabel}}</span>
<span style="font-size: 12px; line-height: 16px; color: #4b4b4f">closeness · why · source</span>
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

// D row: [id, text, src, surprise, proof level, closeness (−1 = not ours, 5 = not searched), L, ywhy, xwhy, pwhy, hand, expert, Lean in progress]
const D = out.map(o => [o.id, o.text, o.src, o.y, o.p, o.x === null ? -1 : xk(o.x), o.L, o.ywhy, o.xwhy, o.pwhy, o.hand ? 1 : 0, 0, o.lip ? 1 : 0]);
const AN = ANCHP.map(a => [a[0], a[1], a[2], xk(a[3]), a[4]]);
const YS = YL.slice().reverse();
const PS = [
  [1, "Idea", "a guess, plan or opinion"],
  [2, "Conjecture", "stated, not proved"],
  [3, "Numerical evidence", "computed or observed"],
  [4, "Proved on paper", "AI-refereed or not: each row says"],
  [5, "Lean, single kernel", "no sorry, standard axioms"],
  [6, "Lean, multi-kernel", "lake check --paranoid: none run"],
];
const j = v => JSON.stringify(v).replace(/'/g, "\\u0027").replace(/<\//g, "<\\/");
const XNAME = { 0: "Same theorem known", 1: "Close prior work", 2: "Related work", 3: "Nothing found", 5: "Not searched" };

const script = `<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":2400}}'>
class Component extends DCLogic {
constructor(props) { super(props); this.state = { y: null, x: null, view: 'res', nv: null, ox: false }; }
renderVals() {
const D = ${j(D)};
const AN = ${j(AN)};
const YS = ${j(YS)};
const PS = ${j(PS)};
const NF = ${j(NF)};
const XNAME = ${j(XNAME)};
const RING = ${j(RING)};
const EXPERT = ${j(EXPERT)};
const LIPS = ${j(LIPS)};
const OUTSIDE = ${j(OUTSIDE)};
const st = this.state;
const showO = st.ox || st.view === 'out';
const pick = (y, x) => () => this.setState({ y, x });
const on = (y, x) => (st.y === y && st.x === x);
const VIEW = {
  res: r => r[6] <= 4 && r[3] > 0,
  nw: r => r[6] === 0,
  all: r => true,
  out: r => r[6] === 5 };
const inView = r => VIEW[st.view](r) && (st.nv === null || r[5] === st.nv);
const grid = r => r[6] <= 4 && inView(r);
const mark = r => 'display: block; width: 10px; height: 10px; box-sizing: border-box; ' + NF[r[5]] + (r[6] === 0 ? RING : '') + (r[11] ? EXPERT : '') + (r[12] ? LIPS : '');
const sel = ' box-shadow: 0 0 0 3px #0b0b0c; position: relative; z-index: 1;';
const lab = 'min-height: 44px; padding: 5px 8px; display: flex; flex-direction: column; align-items: flex-start; justify-content: center; gap: 1px; text-align: left; border: 1px solid #cfcfd3; background: #fafafa; border-radius: 2px; color: #0b0b0c;';
const showY = YS.filter(([y]) => y > 0 || st.view === 'all');
const cols = PS.map(([x, t, sub]) => ({ label: t, sub, aria: 'Show proof level: ' + t, pick: pick(null, x), style: lab + (on(null, x) ? sel : '') }));
const CAP = 40;
const mrows = showY.map(([y, t, sub]) => ({ label: t, sub, aria: 'Show surprise level ' + t, pick: pick(y, null), style: lab + (on(y, null) ? sel : ''),
  cells: PS.map(([x]) => {
    const rs = D.filter(r => grid(r) && r[3] === y && r[4] === x).sort((a, b) => b[5] - a[5] || a[6] - b[6]);
    const an = showO && y > 0 ? AN.filter(a => a[1] === y && a[2] === x) : [];
    const nNew = rs.filter(r => r[6] === 0).length;
    const sq = rs.slice(0, CAP).map(mark);
    return { pick: pick(y, x), sq,
      aria: rs.length + ' findings of ours' + (nNew ? ', ' + nNew + ' new' : '') + (an.length ? '; outside examples: ' + an.map(a => a[0]).join(', ') : ''),
      style: 'min-height: 56px; padding: 5px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 3px; border: 1px solid #e6e6e8; background: #ffffff; border-radius: 0;' + (on(y, x) ? sel : ''),
      nTxt: rs.length ? (rs.length > CAP ? rs.length + ' (first ' + CAP + ' shown)' : String(rs.length)) + (nNew ? ' · ' + nNew + ' new' : '') : '',
      nStyle: rs.length ? "font-family: 'Geist Mono', monospace; font-size: 11px; line-height: 13px; font-weight: 600; color: " + (nNew ? '#1e3a8a' : '#4b4b4f') + ';' : 'display: none;',
      ox: an.map(a => ({ t: a[0], tip: 'Not ours, outside example for scale: ' + a[0] + ' · ' + a[4], style: 'display: inline-flex; align-items: center; gap: 4px; padding: 1px 5px 1px 3px; border: 1px dashed #c2410c; background: #fff7ed; border-radius: 2px; font-size: 10px; line-height: 13px; color: #9a3412; font-style: italic; text-align: left; max-width: 100%;' })),
      outStyle: an.length ? 'display: flex; flex-direction: column; align-items: center; gap: 2px; max-width: 100%;' : 'display: none;' }; }) }));
const filtering = st.y !== null || st.x !== null;
const flt = D.filter(r => inView(r) && (st.y === null || r[3] === st.y) && (st.x === null || r[4] === st.x))
  .sort((a, b) => b[3] - a[3] || b[4] - a[4] || b[5] - a[5] || a[6] - b[6] || (a[0] < b[0] ? -1 : 1));
const yName = Object.fromEntries(YS.map(v => [v[0], v[1]]));
const pName = Object.fromEntries(PS.map(v => [v[0], v[1]]));
let last = null;
const list = flt.map(r => { const k = r[3] + '/' + r[4]; const head = k !== last; last = k;
  const n = flt.filter(q => q[3] === r[3] && q[4] === r[4]).length;
  const outside = r[6] === 5;
  const pill = outside ? 'background: #fff7ed; color: #9a3412; border: 1.5px dashed #c2410c;' : r[6] === 0 ? 'background: #1e3a8a; color: #ffffff; border: 1.5px solid #1e3a8a;' : 'background: #ffffff; color: #1e3a8a; border: 1.5px solid #93c5fd;';
  return { head, hStyle: head ? 'display: flex; align-items: baseline; gap: 12px; padding: 14px 0 6px; border-bottom: 2px solid #0b0b0c' : 'display: none;', hLabel: yName[r[3]] + ' · ' + pName[r[4]], hSub: n + ' row' + (n === 1 ? '' : 's'),
    id: r[0], text: r[1], src: r[2],
    why: (r[3] > 0 ? yName[r[3]] + ': ' : '') + r[7] + ' · proof: ' + r[9] + (r[8] ? ' · closeness: ' + r[8] : '') + (r[10] ? ' · graded by hand' : '') + (outside ? '' : ' · expert review: none'),
    pill: 'display: inline-block; justify-self: start; padding: 1px 6px; font-size: 10px; line-height: 14px; font-weight: 600; letter-spacing: 0.03em; border-radius: 2px; margin-top: 2px; ' + pill,
    pillTxt: outside ? 'NOT OURS · OUTSIDE FACT' : (r[6] === 0 ? 'NEW · ' : '') + String(XNAME[r[5]]).toUpperCase(),
    sq: outside ? OUTSIDE : mark(r),
    rowStyle: 'display: grid; grid-template-columns: 44px 18px 150px minmax(0, 1fr) 170px; column-gap: 10px; align-items: start; padding: 7px 8px; border-bottom: 1px solid #e6e6e8; ' + (outside ? 'background: #fff7ed;' : r[6] === 0 ? 'background: #eff6ff; box-shadow: inset 5px 0 0 #1e3a8a;' : 'background: #ffffff;'),
    tStyle: 'font-size: 14px; line-height: 20px; ' + (outside ? 'font-style: italic; color: #7c2d12;' : r[6] === 0 ? 'font-weight: 600; color: #172554;' : 'color: #0b0b0c;') }; });
const btn = 'padding: 7px 12px; border-radius: 2px; font-size: 13px; line-height: 18px;';
const cnt = v => D.filter(VIEW[v]).length;
const VIEWS = [['res', 'Results of ours (' + cnt('res') + ')', 'border: 2px solid #1e3a8a; background: #1e3a8a; color: #ffffff;'], ['nw', 'New discoveries only (' + cnt('nw') + ')', 'border: 1.5px solid #1e3a8a; background: #ffffff; color: #1e3a8a;'], ['all', 'Everything, with records and outside facts (' + D.length + ')', 'border: 1.5px solid #4b4b4f; background: #ffffff; color: #0b0b0c;'], ['out', 'Outside facts only, not ours (' + cnt('out') + ')', 'border: 1.5px dashed #c2410c; background: #fff7ed; color: #9a3412;']];
const views = VIEWS.map(([v, label, look]) => ({ label: (st.view === v ? '● ' : '') + label, pick: () => this.setState({ view: v, y: null, x: null }), style: btn + look + (st.view === v ? ' font-weight: 600; box-shadow: 0 0 0 2px #0b0b0c;' : '') }));
const ncnt = x => D.filter(r => VIEW[st.view](r) && r[5] === x).length;
const chip = 'display: inline-flex; align-items: center; gap: 6px; padding: 5px 10px; border-radius: 2px; font-size: 12px; line-height: 16px; border: 1px solid #cfcfd3; background: #ffffff; color: #0b0b0c;';
const novs = [[null, 'All (' + D.filter(VIEW[st.view]).length + ')']].concat([0, 1, 2, 3, 5].map(x => [x, XNAME[x] + ' (' + ncnt(x) + ')'])).map(([x, label]) => ({ label,
  sw: x === null ? 'display: none;' : 'display: inline-block; width: 11px; height: 11px; box-sizing: border-box; ' + NF[x],
  pick: () => this.setState({ nv: x }), style: chip + (st.nv === x ? ' font-weight: 600; box-shadow: 0 0 0 2px #0b0b0c;' : '') }));
const vname = { res: 'results of ours', nw: 'new discoveries of ours', all: 'every row', out: 'outside facts (not ours)' }[st.view];
return { views, novs, cols, mrows, list, clearCell: () => this.setState({ y: null, x: null }),
  toggleOut: () => this.setState({ ox: !st.ox }),
  outBtnAria: showO ? 'Hide outside examples' : 'Show outside examples (not ours) in the grid',
  outBtnLabel: st.view === 'out' ? '◉ Outside examples (' + AN.length + ') shown in this view' : st.ox ? '◉ Outside examples (' + AN.length + ') shown · hide' : '○ Outside examples (' + AN.length + ')',
  outBtnStyle: 'padding: 7px 12px; border-radius: 2px; font-size: 13px; line-height: 18px; margin-left: 8px; color: #9a3412; background: ' + (showO ? '#fff7ed' : '#ffffff') + '; border: 1.5px dashed #c2410c;' + (st.ox ? ' font-weight: 600; box-shadow: 0 0 0 2px #c2410c;' : ''),
  allStyle: lab + (!filtering ? sel : ''),
  filterLabel: 'Showing ' + vname + (st.nv !== null ? ' · ' + XNAME[st.nv] : '') + (filtering ? ' · ' + (st.y !== null ? yName[st.y] : 'any level') + ' · ' + (st.x !== null ? pName[st.x] : 'any proof level') : ', all cells') + ' · ' + flt.length + ' rows' };
}
}
</script>`;

let html = head + markup + tail.slice(0, scriptStart) + script + after;
html = html.replace(/surprise grid regraded \d\d:\d\d Vilnius, 9 Dec/, "grid X axis = proof level, placed " + nowAt + " Vilnius, 9 Dec");
fs.writeFileSync(OUT, html);
console.log("wrote", OUT, html.length, "bytes;", ours.length, "results of ours;", out.length, "rows; kept marks:", (keepMarks.match(/construction-[a-z]+-->/g) || []).length / 2);
