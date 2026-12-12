import os, sys
from PIL import Image, ImageDraw
d = sys.argv[1]; fs = sorted(os.listdir(d)); w, h = 360, 450; per = 10
for p in range(0, len(fs), per):
    sub = fs[p:p + per]; S = Image.new('RGB', (5 * w, 2 * h), 'black')
    for i, f in enumerate(sub):
        im = Image.open(os.path.join(d, f)).convert('RGB').resize((w, h)); ImageDraw.Draw(im).text((6, 6), f, fill='yellow'); S.paste(im, ((i % 5) * w, (i // 5) * h))
    S.save(os.path.join(os.path.dirname(d.rstrip('/')), 'sheet%d.png' % (p // per)))
