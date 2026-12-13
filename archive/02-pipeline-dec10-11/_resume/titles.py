import json,glob,os,re
out=[]
for r in [r"C:/Users/fresh prince/.claude/projects/C--",r"C:/Users/fresh prince/.claude/projects/C--Users-fresh-prince-Desktop-coding-godel-monodromy"]:
  for f in glob.glob(r+"/*.jsonl"):
    sid=os.path.basename(f)[:-6]; t=''
    ct=os.path.join(r,sid,'custom-title.json')
    if os.path.exists(ct):
      try: t=json.load(open(ct,encoding='utf-8')).get('customTitle','')
      except: pass
    first=last=None; n=0; hit=0
    with open(f,encoding='utf-8',errors='replace') as fh:
      for line in fh:
        m=re.search(r'"timestamp":"([^"]+)"',line)
        if not m: continue
        ts=m.group(1); first=first or ts; last=ts
        if ts>='2026-12-10' and ts<'2026-12-13T00' : n+=1
        if re.search(r'Boyd|boyd|BOYD',line): hit+=1
    if n and hit: 
      sub=len(glob.glob(os.path.join(r,sid,'subagents','*.jsonl')))
      out.append((first[5:16],last[5:16],os.path.basename(r)[:6],sid[:8],os.path.getsize(f)//1000,sub,hit,t))
for o in sorted(out): print(*o)
