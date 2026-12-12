// Builds the small preview images for INDEX.html and puts them on each row.
// Run: node godel-monodromy/index-thumbs.js   (needs ffmpeg, Chrome, and the index server on :8796)
// Real sources only:
//   videos        -> a still frame at 20% of the run time (ffmpeg)
//   local pages   -> a headless-Chrome capture of the page, muted
//   two decks     -> their own local build (cover clip / preview capture)
//   text, Lean, TeX, folders -> the real first lines / first file names, drawn as text
//   other artifacts -> none (they need the user's sign-in); the row says so
// Idempotent: old previews are removed before new ones go in.
const fs = require("fs"), path = require("path"), { execFileSync } = require("child_process");
const dir = __dirname, out = path.join(dir, "index-thumbs"), idx = path.join(dir, "INDEX.html");
fs.mkdirSync(out, { recursive: true });
const CHROME = "C:/Program Files/Google/Chrome/Application/chrome.exe";
const SRV = "http://localhost:8796/godel-monodromy/";
const W = 320; // stored width; shown at 96 px wide (sharp on high-DPI screens)

const esc = s => String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
const slug = h => h.replace(/[^A-Za-z0-9]+/g, "-").replace(/^-|-$/g, "").toLowerCase();

function videoStill(h) {
  const src = path.join(dir, h), dst = path.join(out, slug(h) + ".jpg");
  const dur = +execFileSync("ffprobe", ["-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", src]).toString().trim();
  execFileSync("ffmpeg", ["-y", "-v", "error", "-ss", (dur * 0.2).toFixed(2), "-i", src, "-frames:v", "1", "-vf", `scale=${W}:-2`, "-q:v", "4", dst]);
  return "index-thumbs/" + path.basename(dst);
}
function pageShot(h) {
  const big = path.join(out, slug(h) + "-full.png"), dst = path.join(out, slug(h) + ".jpg");
  execFileSync(CHROME, ["--headless=new", "--mute-audio", "--hide-scrollbars", "--disable-gpu", "--autoplay-policy=user-gesture-required",
    "--virtual-time-budget=4000", "--window-size=1280,800", `--screenshot=${big}`, SRV + h], { stdio: "ignore", timeout: 60000 });
  execFileSync("ffmpeg", ["-y", "-v", "error", "-i", big, "-vf", `scale=${W}:-2`, "-q:v", "4", dst]);
  fs.unlinkSync(big);
  return "index-thumbs/" + path.basename(dst);
}
function imgCopy(h) {
  const dst = path.join(out, slug(h) + ".jpg");
  execFileSync("ffmpeg", ["-y", "-v", "error", "-i", path.join(dir, h), "-vf", `scale=${W}:-2`, "-q:v", "4", dst]);
  return "index-thumbs/" + path.basename(dst);
}
function textLines(h) {
  const src = fs.readFileSync(path.join(dir, h), "utf8").replace(/\r/g, "");
  let L = src.split("\n");
  if (L[0] === "---") { const j = L.indexOf("---", 1); if (j > 0) L = L.slice(j + 1); }
  return L.map(l => l.replace(/^#+\s*/, "").replace(/^\s*[-*+]\s+/, "· ").replace(/[*_`|>]/g, "").trim())
    .filter(l => l && !/^-{3,}$/.test(l) && !/^:?-+:?(\s+:?-+:?)*$/.test(l)).slice(0, 6);
}
function folderLines(h) {
  return fs.readdirSync(path.join(dir, h), { withFileTypes: true }).filter(d => !d.name.startsWith("."))
    .sort((a, b) => (b.isDirectory() - a.isDirectory()) || a.name.localeCompare(b.name)).slice(0, 6)
    .map(d => d.name + (d.isDirectory() ? "/" : ""));
}

// Rows whose image comes from somewhere other than their own link.
const ALIAS = {
  "https://claude.ai/artifact/KU3usBXSjNapeAcQc1BbRr": { page: "deck/many-valued/preview.html", note: "local build of this deck" },
  "https://claude.ai/artifact/W3xF4fvE4hH6kqBHd8H7To": { page: "deck/godel-boundary/preview.html", note: "local build of this deck" },
};

let html = fs.readFileSync(idx, "utf8");
html = html.replace(/<span class="th[^"]*"[^>]*>[\s\S]*?<\/span><!--\/th-->/g, ""); // drop old previews
const report = [];
const cache = {};
html = html.replace(/(<li data-kind="([a-z]+)"[^>]*>)(<svg[\s\S]*?<\/svg>)(<a href="([^"]+)")/g, (m, li, kind, svg, a, h) => {
  let th = "", how = "";
  try {
    const al = ALIAS[h];
    if (al && al.img) { th = img(cache[al.img] ||= imgCopy(al.img)); how = "cover image, " + al.note; }
    else if (al && al.page) { th = img(cache[al.page] ||= pageShot(al.page)); how = "capture, " + al.note; }
    else if (kind === "video") { th = img(cache[h] ||= videoStill(h)); how = "still frame at 20%"; }
    else if (kind === "page") { th = img(cache[h] ||= pageShot(h)); how = "page capture"; }
    else if (kind === "folder") { th = txt(folderLines(h), "dir"); how = "first file names"; }
    else if (["doc", "lean", "tex"].includes(kind)) { th = txt(textLines(h), kind); how = "first lines of the file"; }
    else { th = `<span class="th none" title="Needs your claude.ai sign-in; no local copy to preview">signed-in<br>artifact</span><!--/th-->`; how = "none: artifact needs sign-in, no local copy"; }
  } catch (e) { th = `<span class="th none">no preview</span><!--/th-->`; how = "FAILED: " + e.message.split("\n")[0]; }
  report.push({ h, kind, how });
  return li + svg + th + a;
});
function img(src) { return `<span class="th"><img src="${src}" alt="" loading="lazy" width="96" height="60"></span><!--/th-->`; }
function txt(lines, cls) { return `<span class="th t ${cls}" aria-hidden="true">${lines.map(esc).join("<br>")}</span><!--/th-->`; }

const CSS = `.th{flex:0 0 96px;width:96px;height:60px;border:1px solid var(--line);overflow:hidden;background:#fff;display:block;align-self:center}
.th img{width:96px;height:60px;object-fit:cover;object-position:top;display:block}
.th.t{font:6.5px/1.35 "Geist Mono",monospace;color:var(--fg2);padding:4px 5px;box-sizing:border-box;white-space:nowrap;text-overflow:ellipsis}
.th.none{font:10px/1.3 "Geist Mono",monospace;color:var(--fg3);border-style:dashed;display:flex;align-items:center;justify-content:center;text-align:center}
li{align-items:center}
@media (max-width:640px){.th{display:none}}`;
html = html.replace(/\/\*th\*\/[\s\S]*?\/\*\/th\*\/\n?/, "").replace("</style>", `/*th*/${CSS}/*/th*/\n</style>`);
fs.writeFileSync(idx, html);
fs.writeFileSync(path.join(out, "report.json"), JSON.stringify(report, null, 1));
console.log(report.length + " rows; " + report.filter(r => /FAILED/.test(r.how)).length + " failed");
