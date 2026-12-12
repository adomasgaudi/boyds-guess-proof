// Brown-paper marker engine. Deterministic: seek(t) draws the frame at time t (seconds).
// build(DATA) with DATA = {timeline, facts}; then window.seek(t) returns true if the frame changed.
"use strict";
const NS = "http://www.w3.org/2000/svg";
const INK = "#1d1812", RED = "#b02a1e", BLUE = "#1b4f99", GREEN = "#2c6a2e", GREY = "#5a4a38", PURPLE = "#5b2a86";
const FONT = "'Ink Free', 'Segoe Print', 'Comic Sans MS', cursive";
const W = 1920, H = 1080, SLIDE = 0.7;

let seed = 1234567;
const rnd = () => ((seed = (seed * 16807) % 2147483647) / 2147483647);
const jit = (a) => (rnd() - 0.5) * 2 * a;
const clamp = (x, a = 0, b = 1) => Math.max(a, Math.min(b, x));
const ease = (p) => p * p * (3 - 2 * p);

function el(tag, attrs = {}, parent) {
  const e = document.createElementNS(NS, tag);
  for (const [k, v] of Object.entries(attrs)) e.setAttribute(k, v);
  if (parent) parent.appendChild(e);
  return e;
}

let TL, SVG, SHEETS = [], ITEMS = [], PEN, lineIdx = {}, lastKey = "", lastAnim = true;

// ---------- paper texture (canvas, generated once) ----------
function paperTexture() {
  const c = document.createElement("canvas"); c.width = W; c.height = H;
  const g = c.getContext("2d");
  g.fillStyle = "#c79e6c"; g.fillRect(0, 0, W, H);
  // large soft blotches
  for (let i = 0; i < 70; i++) {
    const x = rnd() * W, y = rnd() * H, r = 120 + rnd() * 380;
    const gr = g.createRadialGradient(x, y, 0, x, y, r);
    const dark = rnd() < 0.5;
    gr.addColorStop(0, dark ? "rgba(120,80,40,0.10)" : "rgba(235,200,150,0.10)");
    gr.addColorStop(1, "rgba(0,0,0,0)");
    g.fillStyle = gr; g.fillRect(x - r, y - r, 2 * r, 2 * r);
  }
  // fibres
  for (let i = 0; i < 2600; i++) {
    const x = rnd() * W, y = rnd() * H, l = 6 + rnd() * 26, a = rnd() * Math.PI;
    g.strokeStyle = rnd() < 0.5 ? "rgba(90,55,25,0.16)" : "rgba(245,215,170,0.18)";
    g.lineWidth = 0.6 + rnd() * 1.2;
    g.beginPath(); g.moveTo(x, y); g.lineTo(x + l * Math.cos(a), y + l * Math.sin(a)); g.stroke();
  }
  // grain
  const im = g.getImageData(0, 0, W, H), d = im.data;
  for (let i = 0; i < d.length; i += 4) { const n = (rnd() - 0.5) * 18; d[i] += n; d[i + 1] += n; d[i + 2] += n * 0.8; }
  g.putImageData(im, 0, 0);
  return c.toDataURL("image/jpeg", 0.92);
}

// ---------- timing ----------
function lineTime(scene, li, f = 0) {
  const L = lineIdx[scene][li];
  if (!L) throw new Error(`no line ${scene}.${li}`);
  return L.start + f * (L.end - L.start);
}
function sceneStart(scene) { return TL.scenes.find((s) => s.id === scene).start; }

// ---------- rough geometry ----------
function roughLine(x1, y1, x2, y2, bow = 1) {
  const dx = x2 - x1, dy = y2 - y1, len = Math.hypot(dx, dy) || 1;
  const nx = -dy / len, ny = dx / len, off = jit(Math.min(6, len * 0.012)) * bow;
  const mx = (x1 + x2) / 2 + nx * off, my = (y1 + y2) / 2 + ny * off;
  return `M${(x1 + jit(1.5)).toFixed(1)},${(y1 + jit(1.5)).toFixed(1)} Q${mx.toFixed(1)},${my.toFixed(1)} ${(x2 + jit(1.5)).toFixed(1)},${(y2 + jit(1.5)).toFixed(1)}`;
}
function roughEllipse(cx, cy, rx, ry, over = 0.12) {
  const n = 48, a0 = rnd() * 6.283, pts = [];
  const span = 6.283 * (1 + over);
  for (let i = 0; i <= n; i++) {
    const a = a0 + (span * i) / n, w = 1 + 0.01 * Math.sin(3 * a + a0) + jit(0.003);
    pts.push([cx + rx * w * Math.cos(a), cy + ry * w * Math.sin(a)]);
  }
  return "M" + pts.map((p) => p[0].toFixed(1) + "," + p[1].toFixed(1)).join(" L");
}
function roughPoly(pts, closed = false) {
  const P = closed ? [...pts, pts[0]] : pts;
  let d = "M" + (P[0][0] + jit(1.5)).toFixed(1) + "," + (P[0][1] + jit(1.5)).toFixed(1);
  for (let i = 0; i + 1 < P.length; i++) {
    const [x1, y1] = P[i], [x2, y2] = P[i + 1], len = Math.hypot(x2 - x1, y2 - y1) || 1;
    const off = jit(Math.min(5, len * 0.012)), mx = (x1 + x2) / 2 - (y2 - y1) / len * off, my = (y1 + y2) / 2 + (x2 - x1) / len * off;
    d += ` Q${mx.toFixed(1)},${my.toFixed(1)} ${(x2 + jit(1.5)).toFixed(1)},${(y2 + jit(1.5)).toFixed(1)}`;
  }
  return d;
}

// ---------- items ----------
function addItem(it) { ITEMS.push(it); return it; }

function makeSheet(t0, opts = {}) {
  const g = el("g", {}, SVG);
  const rot = opts.rot ?? jit(0.5);
  const inner = el("g", { transform: `rotate(${rot.toFixed(2)} ${W / 2} ${H / 2})` }, g);
  el("rect", { x: -30, y: -30, width: W + 60, height: H + 60, fill: "#000", opacity: 0.35, filter: "url(#shadow)" }, inner);
  el("image", { href: TEX, x: -30, y: -30, width: W + 60, height: H + 60, preserveAspectRatio: "none" }, inner);
  const content = el("g", {}, inner);
  const sh = { g, inner, content, t0, rot };
  SHEETS.push(sh);
  return sh;
}

// Text with ^{sup} and _{sub} markup. Revealed left to right like handwriting.
function addText(sh, x, y, str, o = {}) {
  const size = o.size ?? 64, color = o.color ?? INK, anchor = o.anchor ?? "start";
  const t = el("text", { x, y, "font-family": FONT, "font-size": size, fill: color, "font-weight": o.bold ? 700 : 400 }, sh.content);
  if (o.rotate) t.setAttribute("transform", `rotate(${o.rotate} ${x} ${y})`);
  const re = /(\^|_)\{([^}]*)\}/g; let last = 0, m, shift = 0;
  const span = (txt, dy, fs) => { let first = true;
    for (const pt of txt.split(/(α)/)) { if (!pt) continue; const s = el("tspan", {}, t);
      if (first && dy) s.setAttribute("dy", dy); if (fs) s.setAttribute("font-size", fs);
      if (pt === "α") s.setAttribute("font-family", "'Segoe Print'"); s.textContent = pt; first = false; } };
  while ((m = re.exec(str))) {
    if (m.index > last) { span(str.slice(last, m.index), shift ? -shift : 0); shift = 0; }
    const d = m[1] === "^" ? -0.42 * size : 0.22 * size;
    span(m[2], d - shift, 0.62 * size); shift = d;
    last = m.index + m[0].length;
  }
  if (last < str.length) span(str.slice(last), shift ? -shift : 0);
  else if (shift) span("​", -shift);
  const bb = t.getBBox();
  let bx = bb.x;
  if (anchor !== "start") { const dx = anchor === "middle" ? -bb.width / 2 : -bb.width; t.setAttribute("x", x + dx); bx += dx; }
  const id = "c" + ITEMS.length + "_" + Math.floor(rnd() * 1e6);
  const cp = el("clipPath", { id }, sh.content);
  const r = el("rect", { x: bx - 8, y: bb.y - 20, width: 0, height: bb.height + 40 }, cp);
  t.setAttribute("clip-path", `url(#${id})`);
  const dur = o.dur ?? clamp(str.replace(/[\^_{}]/g, "").length * 0.055, 0.35, 2.6);
  const t0 = o.t;
  return addItem({ sh, t0, t1: t0 + dur, w: bb.width + 16, node: t,
    update(p) { r.setAttribute("width", (p * (bb.width + 16)).toFixed(1)); },
    pen(p) { return [bx + p * bb.width, bb.y + bb.height * 0.72]; }, bbox: { x: bx, y: bb.y, w: bb.width, h: bb.height } });
}

function addPath(sh, d, o = {}) {
  const p = el("path", { d, fill: "none", stroke: o.color ?? INK, "stroke-width": o.w ?? 7, "stroke-linecap": "round", "stroke-linejoin": "round", opacity: o.opacity ?? 0.95 }, sh.content);
  if (o.fill) { p.setAttribute("fill", o.fill); }
  const L = p.getTotalLength();
  const dur = o.dur ?? clamp(L / 900, 0.25, 2.2);
  function dashPartial(q) { // dashed path revealed up to fraction q
    const [a, b] = o.dash.split(" ").map(Number), seg = a + b, target = q * L, arr = [];
    let s = 0; while (s + seg <= target) { arr.push(a, b); s += seg; }
    arr.push(Math.max(0.01, Math.min(a, target - s)), L + 10); return arr.join(" ");
  }
  return addItem({ sh, t0: o.t, t1: o.t + dur, node: p,
    update(q) {
      p.style.visibility = q > 0 ? "visible" : "hidden";
      if (o.fill) p.style.fillOpacity = q >= 1 ? 1 : 0;
      if (o.dash) p.setAttribute("stroke-dasharray", q >= 1 ? o.dash : dashPartial(q));
      else { p.setAttribute("stroke-dasharray", `${L + 1} ${L + 1}`); p.setAttribute("stroke-dashoffset", ((1 - q) * (L + 1)).toFixed(1)); }
    },
    pen(q) { const pt = p.getPointAtLength(q * L); return [pt.x, pt.y]; } });
}

function addDot(sh, x, y, o = {}) {
  const c = el("circle", { cx: x, cy: y, r: 0, fill: o.color ?? INK }, sh.content);
  const r = o.r ?? 13;
  return addItem({ sh, t0: o.t, t1: o.t + (o.dur ?? 0.3), node: c,
    update(p) { const s = p <= 0 ? 0 : 1 + 0.35 * Math.sin(Math.PI * p) ; c.setAttribute("r", (r * Math.min(1, p * 1.6) * s).toFixed(2)); } });
}

function addCustom(sh, t0, dur, update, pen) { return addItem({ sh, t0, t1: t0 + dur, update, pen }); }

// ---------- context for scene builders ----------
function ctx(sceneId, sh) {
  const at = (a, def) => {
    if (a == null) return def;
    if (typeof a === "number") return a;
    if (a[0] === "abs") return a[1];
    return lineTime(sceneId, a[0], a[1] ?? 0) + (a[2] ?? 0);
  };
  const c = {
    sh, at,
    text: (x, y, s, o = {}) => addText(sh, x, y, s, { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    line: (x1, y1, x2, y2, o = {}) => addPath(sh, roughLine(x1, y1, x2, y2), { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    path: (d, o = {}) => addPath(sh, d, { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    poly: (pts, o = {}) => addPath(sh, roughPoly(pts, o.closed), { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    circle: (cx, cy, r, o = {}) => addPath(sh, roughEllipse(cx, cy, r, o.ry ?? r, o.over ?? 0.1), { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    ellipse: (cx, cy, rx, ry, o = {}) => addPath(sh, roughEllipse(cx, cy, rx, ry, o.over ?? 0.1), { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    dot: (x, y, o = {}) => addDot(sh, x, y, { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    arrow: (x1, y1, x2, y2, o = {}) => {
      const t = at(o.at, sh.t0 + SLIDE), a = Math.atan2(y2 - y1, x2 - x1), h = o.head ?? 26;
      const i1 = addPath(sh, roughLine(x1, y1, x2, y2), { ...o, t });
      const d = roughLine(x2 + h * Math.cos(a + 2.6), y2 + h * Math.sin(a + 2.6), x2, y2, 0.3) + " " + roughLine(x2, y2, x2 + h * Math.cos(a - 2.6), y2 + h * Math.sin(a - 2.6), 0.3).replace("M", "L");
      addPath(sh, d, { ...o, t: i1.t1, dur: 0.25 });
      return i1;
    },
    box: (x, y, w, h, o = {}) => addPath(sh, roughPoly([[x, y], [x + w, y], [x + w, y + h], [x, y + h]], true), { ...o, t: at(o.at, sh.t0 + SLIDE) }),
    // label tag: rough box with small caps text (honesty labels)
    tag: (x, y, s, o = {}) => {
      const size = o.size ?? 40, color = o.color ?? INK, t = at(o.at, sh.t0 + SLIDE);
      const tx = addText(sh, x + 18, y + size * 0.98, s, { size, color, t: t + 0.35, dur: o.dur ?? 0.8, bold: true });
      const bb = tx.bbox;
      addPath(sh, roughPoly([[x, y], [x + bb.w + 36, y], [x + bb.w + 36, y + size * 1.35], [x, y + size * 1.35]], true), { color, w: 4.5, t, dur: 0.35 });
      return tx;
    },
    custom: (t0, dur, update, pen) => addCustom(sh, at(t0), dur, update, pen),
    el: (tag, attrs) => el(tag, attrs, sh.content),
  };
  return c;
}

function sheet(sceneId, atSpec, builder, opts = {}) {
  let t0;
  if (atSpec === "scene") t0 = sceneStart(sceneId) - 0.25;
  else if (atSpec[0] === "abs") t0 = atSpec[1];
  else t0 = lineTime(sceneId, atSpec[0], atSpec[1] ?? 0) - SLIDE - 0.05 + (atSpec[2] ?? 0);
  const sh = makeSheet(t0, opts);
  builder(ctx(sceneId, sh));
  return sh;
}

// ---------- marker pen ----------
function makePen() {
  const g = el("g", { id: "pen" });
  const b = el("g", { transform: "rotate(-38)" }, g);
  el("path", { d: "M0,0 L10,-8 L18,-8 L18,8 L10,8 Z", fill: "#222" }, b);               // tip
  el("rect", { x: 18, y: -16, width: 60, height: 32, rx: 4, fill: "#3b3b3b" }, b);     // collar
  el("rect", { x: 78, y: -22, width: 330, height: 44, rx: 10, fill: "#f2f0ea", stroke: "#888", "stroke-width": 2 }, b); // barrel
  el("rect", { x: 150, y: -22, width: 120, height: 44, fill: "#d9d4c8" }, b);
  el("text", { x: 182, y: 9, "font-family": "Arial", "font-size": 22, "font-weight": 700, fill: "#333" }, b).textContent = "MARKER";
  el("rect", { x: 408, y: -18, width: 30, height: 36, rx: 6, fill: "#2a2a2a" }, b);
  g.style.display = "none";
  return g;
}

// ---------- public ----------
let TEX;
window.build = function (DATA) {
  TL = DATA.timeline; window.FACTS = DATA.facts;
  for (const L of TL.lines) (lineIdx[L.scene] ??= []).push(L);
  SVG = document.getElementById("stage");
  TEX = paperTexture();
  const defs = el("defs", {}, SVG);
  const f = el("filter", { id: "shadow", x: "-10%", y: "-10%", width: "120%", height: "120%" }, defs);
  el("feGaussianBlur", { stdDeviation: 14 }, f);
  el("rect", { x: 0, y: 0, width: W, height: H, fill: "#2e2219" }, SVG);
  window.SCENES(sheet);            // defined in scenes.js
  PEN = makePen();
  for (const s of SHEETS) s.g.style.display = "none";
  ITEMS.sort((a, b) => a.t0 - b.t0);
  window.TOTAL = TL.total;
  // items that would still be drawing (or not yet drawn) when the next sheet has covered theirs
  const late = [];
  SHEETS.forEach((sh, i) => { const cover = i + 1 < SHEETS.length ? SHEETS[i + 1].t0 + SLIDE : 1e9;
    for (const it of ITEMS) if (it.sh === sh && it.t1 > cover - 0.4) late.push({ sheet: i, t1: +it.t1.toFixed(2), cover: +cover.toFixed(2), what: (it.node && (it.node.textContent || it.node.tagName)) || "custom" }); });
  return { sheets: SHEETS.length, items: ITEMS.length, total: TL.total, late };
};

window.seek = function (t) {
  // sheets
  let top = -1;
  SHEETS.forEach((s, i) => { if (t >= s.t0 + SLIDE) top = i; });
  const key = [];
  SHEETS.forEach((s, i) => {
    const vis = t >= s.t0 && i >= top;
    s.g.style.display = vis ? "" : "none";
    if (vis) {
      const p = ease(clamp((t - s.t0) / SLIDE));
      const dx = (1 - p) * (W + 120), dy = (1 - p) * 40;
      s.g.setAttribute("transform", `translate(${dx.toFixed(1)} ${dy.toFixed(1)})`);
      if (p < 1) key.push("s" + i + ":" + dx.toFixed(1));
    }
  });
  // items
  let penItem = null;
  for (const it of ITEMS) {
    const p = clamp((t - it.t0) / (it.t1 - it.t0));
    if (it._p !== p) { it.update(p); it._p = p; }
    if (p > 0 && p < 1) { key.push(it.t0.toFixed(2) + ":" + p.toFixed(3)); if (it.pen) penItem = it; }
  }
  // pen: follows the item being drawn; lingers briefly after
  if (penItem) {
    const p = clamp((t - penItem.t0) / (penItem.t1 - penItem.t0));
    const [x, y] = penItem.pen(p);
    penItem.sh.content.appendChild(PEN);
    PEN.setAttribute("transform", `translate(${x.toFixed(1)} ${y.toFixed(1)})`);
    PEN.style.display = "";
  } else PEN.style.display = "none";
  let fin = 0; for (const it of ITEMS) if (it._p >= 1) fin++;
  const sig = top + "/" + fin, anim = key.length > 0;
  const changed = anim || sig !== lastKey || lastAnim;
  lastKey = sig; lastAnim = anim;
  return changed;
};
