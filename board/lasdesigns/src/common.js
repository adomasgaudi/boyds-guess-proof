const SH = Date.now() - DATA.at, sh = (t) => (t == null ? t : t + SH);
for (const s of DATA.sessions) { s.first = sh(s.first); s.last = sh(s.last); s.since = sh(s.since); s.hist = s.hist.map((h) => [sh(h[0]), h[1]]); s.gaps = s.gaps.map((g) => [sh(g[0]), sh(g[1])]); s.reqs = s.reqs.map(sh); }
DATA.prompts.forEach((p) => (p.t = sh(p.t))); DATA.events.forEach((e) => (e.t = sh(e.t))); DATA.at = Date.now();
const $ = (id) => root.getElementById(id);
const esc = (s) => String(s == null ? "" : s).replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
const hm = (t) => new Date(t).toLocaleTimeString("en-GB", { hour12: false, hour: "2-digit", minute: "2-digit" });
const hms = (t) => new Date(t).toLocaleTimeString("en-GB", { hour12: false });
const dur = (ms) => { const m = Math.max(0, Math.round(ms / 60000)); return m < 60 ? m + " min" : Math.floor(m / 60) + " h " + String(m % 60).padStart(2, "0"); };
const TOP = DATA.topics, tc = (k) => (TOP[k] || ["", "#888780"])[1];
const SES = DATA.sessions, BY = {}; SES.forEach((s) => (BY[s.code] = s));
const AR = {}; DATA.artifacts.forEach((a) => (AR[a.id] = a));
const SS = { created: ["ti-circle-plus", "#3b6d11", "created"], changed: ["ti-pencil", "#245fb0", "changed"], inprogress: ["ti-refresh", "#975a16", "in progress"], blocked: ["ti-ban", "#b53333", "blocked"], stopped: ["ti-player-stop", "#5e5d59", "stopped"] };
const KK = { board: ["ti-layout-board", "design board"], artifact: ["ti-world", "artifact"], local: ["ti-device-desktop", "local file"], doc: ["ti-file", "doc"], chat: ["ti-message", "in chat"] };
const STN = { working: "working", needs: "needs you", quiet: "quiet 10+ min", waiting: "waiting for an agent", idle: "idle", failed: "failed / stopped" };
function rawAt(s, u) { let v = null; for (const h of s.hist) { if (h[0] > u) break; v = h[1]; } return v; }
function stateAt(s, u) {
  const v = rawAt(s, u); if (!v) return null;
  if (v === "asking") return "needs";
  if (v === "working") { if (s.gaps.some((g) => g[0] <= u && u < g[1]) || (u - s.last > 10 * 60e3 && s.last <= u)) return "quiet"; return "working"; }
  const ev = DATA.events.filter((e) => e.agent === s.code && e.t <= u).pop();
  if (ev && (ev.status === "blocked" || ev.status === "stopped")) return "failed";
  return "idle";
}
const needOf = (s) => DATA.artifacts.filter((a) => a.need && DATA.events.some((e) => e.artifact === a.id && e.agent === s.code));
const promptsOf = (s, u) => DATA.prompts.filter((p) => p.agent === s.code && p.t <= u);
const eventsOf = (s, u) => DATA.events.filter((e) => e.agent === s.code && e.t <= u);
const doingOf = (s, u) => { const k = stateAt(s, u); if (k === "idle" || k === "failed") { const e = eventsOf(s, u).pop(); return e ? "last: " + e.note : (s.recap || "turn ended"); } return s.doing ? (s.step ? "step " + s.step + ": " : "") + s.doing : "working"; };
const rob = (s, z) => `<span class="av" style="background:${tc(s.topic)}22;color:${tc(s.topic)}${z ? ";width:" + z + "px;height:" + z + "px;font-size:" + Math.round(z * 0.6) + "px" : ""}"><i class="ti ${s.orch ? "ti-sitemap" : "ti-robot"}"></i></span>`;
const agName = (s) => `<span class="ag" title="${esc(s.title)}">${rob(s)}<b style="color:${tc(s.topic)}">${esc(s.word)}</b><span class="mono code">${s.code}</span></span>`;
const pill = (k) => `<span class="pill p-${k}">${STN[k]}</span>`;
// clock: live, or replaying
const CLK = { T: null, playing: false, speed: 60, W: 240 };
const U = () => (CLK.T == null ? Date.now() : CLK.T);
const dayStart = () => Math.min(...SES.filter((s) => s.first > Date.now() - 10 * 3600e3).map((s) => s.first));
function win(u) { const W = CLK.W ? CLK.W * 60e3 : u - dayStart() + 10 * 60e3; const a = u - W * 0.95; return [a, a + W]; }
const X = (t, a, b) => ((Math.min(Math.max(t, a), b) - a) / (b - a)) * 100;
function axis(a, b) { const m = (b - a) / 60e3, st = [10, 15, 30, 60, 120].find((x) => m / x <= 9) || 180; let h = ""; for (let t = Math.ceil(a / (st * 60e3)) * st * 60e3; t <= b; t += st * 60e3) h += `<span style="left:${X(t, a, b)}%">${hm(t)}</span>`; return h; }
function ticks(a, b) { const m = (b - a) / 60e3, st = [10, 15, 30, 60, 120].find((x) => m / x <= 9) || 180; let h = ""; for (let t = Math.ceil(a / (st * 60e3)) * st * 60e3; t <= b; t += st * 60e3) h += `<span class="b-tk" style="left:${X(t, a, b)}%"></span>`; return h; }
function bars(s, a, b, u, opt = {}) {
  let h = ticks(a, b); const seg = (c, p, q, t) => { if (q <= a || p >= b || q <= p) return; h += `<span class="${c}" style="left:${X(p, a, b)}%;width:${X(q, a, b) - X(p, a, b)}%"${t ? ' title="' + esc(t) + '"' : ""}></span>`; };
  seg("b-base", s.first, Math.min(u, Math.max(s.last, s.first + 60e3)));
  const H = s.hist.filter((x) => x[0] <= u);
  H.forEach((x, i) => { const q = i + 1 < H.length ? H[i + 1][0] : u; if (x[1] === "working") seg("b-w", x[0], q); if (x[1] === "asking") seg("b-a", x[0], q, "asked you"); });
  s.gaps.forEach((g) => g[0] < u && seg("b-q", g[0], Math.min(g[1], u), "log quiet"));
  const L = H[H.length - 1]; if (L && L[1] === "working" && u - s.last > 10 * 60e3 && s.last < u) seg("b-q", s.last + 10 * 60e3, u, "log quiet");
  if (opt.prompts !== false) for (const p of promptsOf(s, u)) if (p.t >= a) { h += `<span class="b-pr" style="left:${X(p.t, a, b)}%" title="${hm(p.t)} · ${esc(p.text)}"></span>`; if (p.t < s.first) seg("b-wait", p.t, s.first, "waited for the agent to start"); }
  if (opt.events) for (const e of eventsOf(s, u)) if (e.t >= a) { const A = AR[e.artifact]; h += `<span class="b-ev" style="left:${X(e.t, a, b)}%;color:${SS[e.status][1]};border:1px solid ${SS[e.status][1]}55" title="${hm(e.t)} · ${esc(A.name)}: ${esc(e.note)} (${SS[e.status][2]})"><i class="ti ${KK[A.kind][0]}"></i></span>`; }
  if (stateAt(s, u) === "failed") h += `<span class="b-x" style="left:${X(Math.min(u, s.last), a, b)}%"><i class="ti ti-ban"></i></span>`;
  if (u <= b) h += `<span class="b-now" style="left:${X(u, a, b)}%"></span>`;
  return h;
}
const LEG_STATE = [`<span><i class="sw" style="background:#2563eb"></i>working</span>`, `<span><i class="sw" style="background:#b91c1c"></i>needs you</span>`, `<span><i class="sw" style="background:repeating-linear-gradient(45deg,#2563eb 0 3px,transparent 3px 7px)"></i>turn open, log quiet 10+ min</span>`, `<span><i class="sw" style="height:2px;background:#d9d9dc"></i>idle</span>`, `<span><i class="sw" style="height:0;border-top:2px dotted #5e5d59"></i>waiting for the agent to start</span>`, `<span><i class="ti ti-ban" style="color:#3f3f46"></i> failed / stopped</span>`];
const LEG_PROMPT = `<span><i class="sw" style="width:0;height:0;border:5px solid transparent;border-top:8px solid #1f1e1d;border-bottom:0"></i>your prompt (hover: your words)</span>`;
const LEG_TOPIC = () => Object.values(TOP).map((t) => `<span><i class="ti ti-robot" style="color:${t[1]}"></i> ${t[0]}</span>`);
const LEG_KIND = () => Object.values(KK).map((k) => `<span><i class="ti ${k[0]}"></i> ${k[1]}</span>`);
const LEG_EV = () => Object.values(SS).map((s) => `<span><i class="ti ${s[0]}" style="color:${s[1]}"></i> ${s[2]}</span>`);
function legend(btnId, boxId, items, after) { $(btnId).onclick = () => { const b = $(boxId); b.innerHTML = b.innerHTML ? "" : items().join(""); $(btnId).classList.toggle("on", !!b.innerHTML); after && after(); }; }
function needStrip(u) {
  const needs = DATA.artifacts.filter((a) => a.need), asking = SES.filter((s) => stateAt(s, u) === "needs"), unseen = DATA.artifacts.filter((a) => a.unseen).length;
  if (!needs.length && !asking.length && !unseen) return "";
  return `<div class="ns"><i class="ti ti-hand-stop"></i>${asking.map((s) => `<span class="c">${esc(s.word)} <span class="mono">${s.code}</span>: asks you a question</span>`).join("")}${needs.map((a) => { const e = DATA.events.find((x) => x.artifact === a.id); return `<span class="c" title="${esc(a.name)}: ${esc(a.need)}"><i class="ti ${KK[a.kind][0]}"></i> ${esc(a.name)} · <span class="mono">${e ? e.agent : ""}</span>: ${esc(a.need)}</span>`; }).join("")}${unseen ? `<span style="margin-left:auto;color:var(--text-accent)"><span class="ud"></span> ${unseen} not seen</span>` : ""}</div>`;
}
function ctl(id, redraw, zooms = [["1 h", 60], ["4 h", 240], ["Day", 0]]) {
  const c = $(id);
  c.innerHTML = `<span class="clk mono" data-c></span><button data-a="play"><i class="ti ti-player-play"></i> Replay</button><button data-a="live">Live</button><span style="flex:1"></span>` + (zooms.length ? `<span style="color:var(--text-muted)">window</span>` + zooms.map(([l, v]) => `<button data-z="${v}">${l}</button>`).join("") : "") + `<span style="color:var(--text-muted);margin-left:8px">speed</span>` + [10, 60, 300].map((v) => `<button data-s="${v}">${v}×</button>`).join("");
  const paint = () => { c.querySelector("[data-c]").textContent = hms(U()) + (CLK.T == null ? " live" : " replay"); c.querySelector('[data-a="live"]').classList.toggle("on", CLK.T == null); c.querySelector('[data-a="play"]').innerHTML = CLK.playing ? '<i class="ti ti-player-stop"></i> Pause' : '<i class="ti ti-player-play"></i> Replay'; c.querySelectorAll("[data-z]").forEach((b) => b.classList.toggle("on", +b.dataset.z === CLK.W)); c.querySelectorAll("[data-s]").forEach((b) => b.classList.toggle("on", +b.dataset.s === CLK.speed)); };
  c.onclick = (e) => { const b = e.target.closest("button"); if (!b) return; if (b.dataset.a === "live") { CLK.T = null; CLK.playing = false; } else if (b.dataset.a === "play") { if (CLK.playing) CLK.playing = false; else { if (CLK.T == null) CLK.T = Date.now() - (CLK.W || 240) * 60e3; CLK.playing = true; } } else if (b.dataset.z != null) CLK.W = +b.dataset.z; else if (b.dataset.s) CLK.speed = +b.dataset.s; paint(); redraw(); };
  let last = performance.now();
  setInterval(() => { const n = performance.now(), dt = n - last; last = n; if (CLK.playing) { CLK.T += dt * CLK.speed; if (CLK.T >= Date.now()) { CLK.T = null; CLK.playing = false; } paint(); redraw(); } }, 200);
  setInterval(() => { if (!CLK.playing) { paint(); redraw(); } }, 1000);
  paint();
}
