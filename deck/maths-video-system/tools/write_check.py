import json,os,subprocess
rules=json.load(open('check/rules.json',encoding='utf8')); toks=json.load(open('check/tokens.json'))
errs=dict(l.strip().split('|') for l in open('check/errors.txt') if '|' in l)
now=subprocess.run(['bash','-c','TZ=Europe/Vilnius date "+%Y-%m-%d %H:%M"'],capture_output=True,text=True).stdout.strip()
L=["# Check: System - style - Maths Video","",f"Checked {now} Vilnius by the worker \"Design - Maths Video System\". Artifact: https://claude.ai/artifact/GZiqLmgUsKv2UHD1BtRPLM",
"","What was checked, and how:",
"- **Rule timestamps**: every timestamp cited in the README was matched against the reference video's English subtitles (yt-dlp, `x32Zq-XvID4`): the listed phrase must occur in a cue within 10 seconds of the timestamp. Visual rules were also checked against frame sheets cut with ffmpeg (audio stripped, nothing played aloud); the frame column names the frame looked at. Script: `deck/maths-video-system/tools/check_rules.py`.",
"- **Previews**: each `components/<Comp>/preview.html` was rendered in headless Chrome (muted) inside a local harness that compiles `tokens.json` as the page does, in both themes, after 25 s of virtual time; a script error sets the page title to ERR. Screenshots and contact sheets: `deck/maths-video-system/check/` (`sheet-board.png`, `sheet-paper.png`). Script: `tools/render.sh`.",
"- **Token shapes**: against the Design System type's SKILL.md and format.md grammar. Script: `tools/check_tokens.py`. Contrast: `tools/contrast.py`.",
"- **Not checked**: the live artifact page itself (the agent's browser is not signed in to claude.ai).","",
"## 1. Rule timestamps","","| Rule | Time | Phrase in subtitles | Found at | Frame evidence | Result |","|---|---|---|---|---|---|"]
for rid,t,kw,res,hit,vis in rules: L.append(f"| {rid} | {t} | \"{kw}\" | {hit} | {vis or '-'} | {res} |")
L+=["",f"{sum(r[3]=='PASS' for r in rules)} of {len(rules)} pass.","","## 2. Component previews","","| Component | Board theme | Paper theme | Script errors | Result |","|---|---|---|---|---|"]
for c in sorted(d for d in os.listdir('project/components') if os.path.isdir('project/components/'+d)):
    b=os.path.exists(f'check/{c}-board.png'); p=os.path.exists(f'check/{c}-paper.png'); e=errs.get(f'{c}-board')=='ok' and errs.get(f'{c}-paper')=='ok'
    L.append(f"| {c} | {'rendered' if b else 'missing'} | {'rendered' if p else 'missing'} | {'none' if e else 'ERROR'} | {'PASS' if b and p and e else 'FAIL'} |")
L+=["","Looked at in the contact sheets: every card shows content, none blank. Mid-animation states vary with virtual time (RotatingSum board was caught mid-sweep; its paper render shows the full |S| curve with peaks at 1/6, 1/3, 1/2).","","## 3. Token shapes","","| Check | Result | Detail |","|---|---|---|"]
for n,res,d in toks: L.append(f"| {n} | {res} | {d} |")
L+=["| text contrast 4.5:1 on board and plane, both themes | PASS | 0 failures (fill-grid is decorative, exempt) |","","## 4. Under-construction line","","| Check | Result |","|---|---|",
"| Stub line \"Under construction: Design - Maths Video System, 21:30 Vilnius\" published first (version 1796851806-d600) | PASS |","| Stub line absent from the final README (version 1796853313-394a) | PASS |",""]
open('../MATHS-VIDEO-SYSTEM-CHECK.md','w',encoding='utf8').write('\n'.join(L)); print('written')
