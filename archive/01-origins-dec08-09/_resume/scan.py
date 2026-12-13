import os,sys,json,glob
roots=[r"C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding-godel-monodromy", r"C:\Users\fresh prince\Desktop\coding\godel-monodromy\archive\transcript-raw"]
out=[]
for root in roots:
  for dp,dn,fn in os.walk(root):
    for f in fn:
      if not f.endswith('.jsonl'): continue
      p=os.path.join(dp,f)
      mn=mx=None; n=0; nin=0
      with open(p,encoding='utf-8',errors='replace') as fh:
        for line in fh:
          try: ts=json.loads(line).get('timestamp')
          except: continue
          if not ts: continue
          n+=1
          if mn is None or ts<mn: mn=ts
          if mx is None or ts>mx: mx=ts
          if ts<'2026-12-09T22:00': nin+=1
      if nin: out.append((mn,mx,nin,n,os.path.getsize(p),p))
out.sort()
for o in out: print(*o, sep='\t')
