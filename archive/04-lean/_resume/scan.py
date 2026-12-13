import json,os,sys,re
root=sys.argv[1]
out=[]
kw=re.compile(r'BoydTeam|BoydAssembly|BoydClean|lean-team|LEAN-ASSEMBLY|\bT10b\b|ARCHITECT|R5d|GRADES|BEAUTY|TEAM-BRIEF')
for dp,dn,fn in os.walk(root):
  for f in fn:
    if not f.endswith('.jsonl'): continue
    p=os.path.join(dp,f)
    first=last=None; fu=None; hits=0; n=0
    with open(p,encoding='utf-8',errors='replace') as fh:
      for line in fh:
        n+=1
        try: o=json.loads(line)
        except: continue
        t=o.get('timestamp')
        if t:
          first=first or t; last=t
        if fu is None and o.get('type')=='user':
          m=o.get('message',{}).get('content')
          if isinstance(m,list):
            m=' '.join(x.get('text','') for x in m if isinstance(x,dict) and x.get('type')=='text')
          if isinstance(m,str) and m.strip(): fu=m[:300].replace('\n',' ')
        if kw.search(line): hits+=1
    out.append((first or '',last or '',os.path.getsize(p),hits,os.path.relpath(p,root),fu))
out.sort()
open("scan.tsv","w",encoding="utf-8").write("\n".join("\t".join(str(x) for x in r) for r in out))
