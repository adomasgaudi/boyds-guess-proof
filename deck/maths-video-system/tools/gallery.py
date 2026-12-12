import os,sys,html
d=sys.argv[1]; theme=sys.argv[2]
fs=sorted(f for f in os.listdir(d) if f.endswith(f'-{theme}.html'))
cells=''.join(f'<div><iframe src="{f}" width="960" height="540" style="border:0;transform:scale(.5);transform-origin:0 0"></iframe><p>{html.escape(f)}</p></div>' for f in fs)
open(os.path.join(d,f'gallery-{theme}.html'),'w',encoding='utf8').write(f'<!DOCTYPE html><html><body style="margin:0;background:#555;font:14px monospace;color:#fff"><div style="display:grid;grid-template-columns:repeat(4,480px);grid-auto-rows:300px;gap:0">{cells}</div></body></html>')
print(len(fs))
