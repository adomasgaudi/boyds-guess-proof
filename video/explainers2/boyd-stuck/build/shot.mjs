import { createRequire } from "node:module"; import { join } from "node:path"; import { pathToFileURL } from "node:url";
const req = createRequire(join(process.env.PUPPETEER_DIR, "package.json")); const p = req("puppeteer-core");
const b = await p.launch({ executablePath: "C:/Program Files/Google/Chrome/Application/chrome.exe", defaultViewport: { width: 1920, height: 1080 } });
const pg = await b.newPage(); const [deck, ...ns] = process.argv.slice(2);
for (const n of ns) { await pg.goto(pathToFileURL(deck).href + "?still=" + n); await pg.waitForFunction("window.READY===true"); await pg.screenshot({ path: `build/shot-${n}.png` }); }
await b.close();
