const fs = require("fs");
const { SHIM, ICONS } = JSON.parse(fs.readFileSync("shim.json", "utf8"));
const DATA = fs.readFileSync("data.json", "utf8");
const CCSS = fs.readFileSync("src/common.css", "utf8"), CJS = fs.readFileSync("src/common.js", "utf8");
const F = JSON.parse(fs.readFileSync("frames.json", "utf8"));
const BS = String.fromCharCode(92); const js = (x) => JSON.stringify(x).split("</").join("<" + BS + "/").split("<!--").join("<" + BS + "!--");
fs.mkdirSync("root/project", { recursive: true }); fs.mkdirSync("test", { recursive: true });
for (const f of F) {
  const cur = f.id === "Current";
  const WIDGET = fs.readFileSync("src/" + f.id + ".html", "utf8");
  const BASE = cur ? ":host{all:initial;display:block}.wroot{background:#fff}" : SHIM + ICONS + CCSS;
  const PRE = cur ? "" : CJS + "\n";
  const mount = `
const BASE = ${js(BASE)};
const PRE = ${js(PRE)};
const WIDGET = ${js(WIDGET)};
const DATA_JSON = ${js(DATA)};
function mountWidget(host) {
  if (!host || host.shadowRoot) return !!host;
  const root = host.attachShadow({ mode: "open" });
  root.innerHTML = "<style>" + BASE + "</style><div class=\\"wroot\\">" + WIDGET + "</div>";
  root.querySelectorAll("script").forEach((s) => { try { new Function("root", "DATA", PRE + s.textContent)(root, JSON.parse(DATA_JSON)); } catch (e) { console.error("widget ${f.id}", e); } });
  return true;
}`;
  const head = `<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;family=Geist:wght@400;600;700&amp;family=Geist+Mono:wght@400;600&amp;display=swap">`;
  const frame = (inner) => `<div style="width: ${f.w}px; height: ${f.h}px; box-sizing: border-box; padding: 20px 24px; background: #ffffff; border: ${cur ? "2px solid #1f1e1d" : "1px solid #d9d9dc"}; font-family: Inter, system-ui, sans-serif; color: #1f1e1d; display: flex; flex-direction: column; gap: 10px">
<h1 style="margin: 0; font-size: 56px; line-height: 60px; font-weight: 700">${f.letter}</h1>
${inner}
</div>`;
  const hostDiv = `<div data-widget-host="${f.id}" style="flex: 1; min-height: 0; overflow: auto; position: relative"></div>`;
  const dc = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Live status ${f.letter}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
${head}
<style>
body{margin:0}
@font-face{font-family:"tabler-icons";font-style:normal;font-weight:400;src:url("/_blob/79cd5c2853baeb8afb8f8b89f8547aa1") format("woff2")}
</style>
</helmet>
${frame(hostDiv)}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${f.w},"height":${f.h}}}'>
class Component extends DCLogic {
componentDidMount() { this._mount(0); }
componentDidUpdate() { this._mount(0); }
_mount(n) { if (!mountWidget(document.querySelector('[data-widget-host="${f.id}"]')) && n < 100) setTimeout(() => this._mount(n + 1), 50); }
renderVals() { if (!this._k) { this._k = 1; setTimeout(() => this._mount(0), 0); } return {}; }
}
${mount}
</script>
</body>
</html>
`;
  fs.writeFileSync("root/project/" + f.file, dc);
  fs.writeFileSync("test/" + f.id + ".html", `<!doctype html><html><head><meta charset="utf-8">${head}<style>body{margin:0;background:#eee}</style></head><body>${frame(hostDiv)}<script>${mount}\nmountWidget(document.querySelector('[data-widget-host="${f.id}"]'));</script></body></html>`);
  console.log(f.file, (dc.length / 1024).toFixed(0) + " KB");
}
