try { require(require('path').join(__dirname, '../../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Labels for every request in req2.json: the hand-written labels of board/REQUEST-LABELS.json (matched by minute),
// plus hand-written labels for requests that file does not have (split differently, or after 19:12). Writes labels2.json.
const R = require("./req2.json").requests, OLD = require("../../REQUEST-LABELS.json").requests;
const NEW = { "15:57": "Lean - Continue the build", "16:21": "Progress - Any wins?", "16:27": "Research - Alpoge and tools",
  "16:32": "Stance - Goals keep moving", "17:53": "Board - Update all frames", "18:46": "Handoff - New orchestrator",
  "19:47": "Findings - Top discoveries", "19:51": "Findings - Mark novel ones", "19:52": "Deck - Theorem J",
  "19:57": "Voice - Math-capable speech", "20:00": "Setup - Remove all hooks", "20:02": "Deck - Any presentations?",
  "20:04": "Board - Agent timeline two", "20:08": "App - Timeline in app", "20:09": "Board - Archive legacy frames", "20:11": "Sessions - Walk me through" };
// requests after 20:13 (added by "Board - Update All" junior, 23:4x), keyed by request index (two can share a minute)
const NEWI = { 78: "Setup - Install everything", 79: "Rule - Replies under 30w", 80: "Chat - Empty message", 81: "Findings - Any novelty?",
  82: "Board - Tutorial and transitions", 83: "Board - Sticky controls, LiMA", 84: "Board - Apply design systems", 85: "Deck - How it fits",
  86: "Proof - Fable on Dubinin", 87: "Post - Video with voiceover", 88: "Video - Hedgehog explainer", 89: "Post - Just the math",
  90: "Rule - Three layers", 91: "Rule - Messages via sub-orchs", 92: "Board - Why not fixed?", 93: "Board - Update all boards",
  94: "Board - Less text, widgets", 95: "Progress - Research situation", 96: "Board - Still not fixed", 97: "Math - Non-binary truth",
  98: "Rule - Only delegate", 99: "Handoff - New rules", 100: "Board - App design mockups", 101: "Post - Workflow video",
  102: "Board - Hierarchy planner mockup", 103: "Board - Line race again", 104: "Board - Detail mockup", 105: "Board - Goal-oriented tool",
  106: "Board - Hyperbolic PCA", 107: "Video - YouTube pop-science clips" };
const hm = (m) => String(Math.floor(m / 60)).padStart(2, "0") + ":" + String(Math.floor(m % 60)).padStart(2, "0");
const out = R.map((r) => { const o = OLD.find((l) => l.askMin === Math.floor(r.ask)); const label = o ? o.label : NEW[hm(r.ask)] || NEWI[r.i]; if (!label) throw new Error("no label for " + hm(r.ask) + " " + r.text.slice(0, 80)); const m = label.match(/^(\S+) - (.+)$/); if (!m || m[2].split(/\s+/).length > 3) throw new Error("bad label " + label); return { i: r.i, ask: r.ask, time: hm(r.ask), label }; });
require("fs").writeFileSync(__dirname + "/labels2.json", JSON.stringify(out, null, 1)); console.log(out.length, "labels");
