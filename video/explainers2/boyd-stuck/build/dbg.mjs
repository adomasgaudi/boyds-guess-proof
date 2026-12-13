import { createRequire } from "node:module"; import { join } from "node:path"; import { pathToFileURL } from "node:url";
const req = createRequire(join(process.env.PUPPETEER_DIR, "package.json")); const p = req("puppeteer-core");
const b = await p.launch({ executablePath: "C:/Program Files/Google/Chrome/Application/chrome.exe", defaultViewport: { width: 1920, height: 1080 } });
const pg = await b.newPage(); pg.on("console", m => console.log("CONSOLE", m.text())); pg.on("pageerror", e => console.log("ERR", e.message));
await pg.goto(pathToFileURL(process.argv[2]).href + "?still=2"); await new Promise(r=>setTimeout(r,500));
console.log(await pg.evaluate(() => JSON.stringify([...document.querySelectorAll('.slide')].map(s => [s.className, getComputedStyle(s).display, s.parentElement.id, s.parentElement.tagName]))));
await b.close();
