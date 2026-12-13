# usage: python -I extract.py <in.jsonl> <out.md>   (stream-reads; one process)
import json,sys
inp,outp=sys.argv[1],sys.argv[2]
out=open(outp,'w',encoding='utf-8')
for line in open(inp,encoding='utf-8',errors='replace'):
  try:o=json.loads(line)
  except:continue
  t=o.get('timestamp','')[:19]; ty=o.get('type')
  m=o.get('message') or {}
  c=m.get('content')
  if ty=='assistant' and isinstance(c,list):
    for x in c:
      if not isinstance(x,dict):continue
      if x.get('type')=='text' and x.get('text','').strip():
        out.write(f'\n[{t}Z] TEXT: {x["text"]}\n')
      elif x.get('type')=='thinking' and x.get('thinking','').strip():
        out.write(f'\n[{t}Z] THINK: {x["thinking"][:4000]}\n')
      elif x.get('type')=='tool_use':
        i=x.get('input',{})
        s=i.get('description') or i.get('file_path') or i.get('command') or i.get('pattern') or i.get('prompt') or json.dumps(i)[:200]
        out.write(f'[{t}Z] TOOL {x.get("name")}: {str(s)[:300]}\n')
  elif ty=='user':
    if isinstance(c,str):
      out.write(f'\n[{t}Z] USER: {c[:2500]}\n')
    elif isinstance(c,list):
      for x in c:
        if isinstance(x,dict) and x.get('type')=='text':
          out.write(f'\n[{t}Z] USER: {x.get("text","")[:2500]}\n')
        elif isinstance(x,dict) and x.get('type')=='tool_result':
          r=x.get('content'); 
          if isinstance(r,list): r=' '.join(y.get('text','') for y in r if isinstance(y,dict))
          r=str(r)
          if x.get('is_error'): out.write(f'[{t}Z] RESULT(ERR): {r[:600]}\n')
          else: out.write(f'[{t}Z] RESULT: {r[:250]}\n')
