"""Stream-read a Claude Code JSONL transcript and print a compact readable log.
usage: python dump.py FILE [--from ISO] [--to ISO] [--grep REGEX] [--max N] [--tools]
Each entry: L<line> <UTC ts> <role>: text. Assistant visible text and user text in full up to --max chars;
tool calls summarised (name + first 300 chars of input) only with --tools; tool results first 400 chars only with --tools."""
import json,sys,re,argparse
ap=argparse.ArgumentParser(); ap.add_argument('f'); ap.add_argument('--from',dest='a',default='');ap.add_argument('--to',dest='b',default='9')
ap.add_argument('--grep',default=None); ap.add_argument('--max',type=int,default=3000); ap.add_argument('--tools',action='store_true')
o=ap.parse_args(); g=re.compile(o.grep,re.I) if o.grep else None
sys.stdout.reconfigure(encoding='utf-8')
with open(o.f,encoding='utf-8',errors='replace') as fh:
  for i,line in enumerate(fh,1):
    try: d=json.loads(line)
    except: continue
    ts=d.get('timestamp','')
    if not ts or ts<o.a or ts>o.b: continue
    t=d.get('type'); m=d.get('message') or {}; c=m.get('content')
    parts=[]
    if isinstance(c,str): parts.append(('text',c))
    elif isinstance(c,list):
      for x in c:
        if not isinstance(x,dict): continue
        k=x.get('type')
        if k=='text': parts.append(('text',x.get('text','')))
        elif k=='tool_use' and o.tools: parts.append(('tool',x.get('name','')+' '+json.dumps(x.get('input',{}),ensure_ascii=False)[:300]))
        elif k=='tool_result' and o.tools:
          r=x.get('content'); r=r if isinstance(r,str) else ' '.join(y.get('text','') for y in (r or []) if isinstance(y,dict))
          parts.append(('result',r[:400]))
    for k,s in parts:
      s=re.sub(r'<system-reminder>.*?</system-reminder>','',s,flags=re.S).strip()
      if not s: continue
      if g and not g.search(s): continue
      print(f"L{i} {ts[:19]}Z {t}/{k}: {s[:o.max]}\n")
