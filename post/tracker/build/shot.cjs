const puppeteer=require(process.env.PP+"/node_modules/puppeteer-core");
(async()=>{const b=await puppeteer.launch({executablePath:"C:/Program Files/Google/Chrome/Application/chrome.exe",headless:true,args:["--mute-audio"]});
const p=await b.newPage();await p.setViewport({width:+process.argv[4]||1200,height:+process.argv[5]||1500});
p.on("pageerror",e=>console.log("ERR",String(e).slice(0,200)));
await p.goto(process.argv[2],{waitUntil:"networkidle0"});await new Promise(r=>setTimeout(r,2500));
await p.screenshot({path:process.argv[3],fullPage:true});await b.close();})();
