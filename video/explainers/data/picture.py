# Per-step picture change for every scored video, same rule as deck/video-quality (16x9 grey, mean abs diff > 8 of 255).
# YouTube: storyboard sheets (thumbnails only, never shown in the video); ours: frames every 10 s from the mp4.
# Output data/picture.json: {id: {step_s, diffs:[...]}}. Usage: python data/picture.py <sbDir> <infoDir>
import json, os, sys, subprocess
from PIL import Image
sb, info = sys.argv[1], sys.argv[2]
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.abspath(os.path.join(here, '..', '..', '..'))
out = {}
def grey16(im): return list(im.convert('L').resize((16, 9), Image.BICUBIC).getdata())
def diffs(frames): return [round(sum(abs(a - b) for a, b in zip(frames[k], frames[k - 1])) / 144, 1) for k in range(1, len(frames))]
ids = sorted({f.rsplit('_', 1)[0] for f in os.listdir(sb)})
for i in ids:
    p = os.path.join(info, i + '.info.json')
    if not os.path.exists(p): continue
    j = json.load(open(p, encoding='utf8')); fmts = [x for x in j['formats'] if x['format_id'].startswith('sb')]
    sheets = sorted([f for f in os.listdir(sb) if f.rsplit('_', 1)[0] == i], key=lambda f: int(f.rsplit('_', 1)[1].split('.')[0]))
    W, H = Image.open(os.path.join(sb, sheets[0])).size
    fm = next((x for x in fmts if abs(x['width'] * x['columns'] - W) <= x['columns'] and x['rows'] * x['height'] == H), None)
    if not fm: print('no fmt', i, W, H); continue
    step = 1 / fm['fps']; n = int(j['duration'] / step) + 1; frames = []
    for f in sheets:
        im = Image.open(os.path.join(sb, f)).convert('RGB'); c, r = fm['columns'], fm['rows']; tw, th = im.size[0] // c, im.size[1] // r
        for k in range(c * r):
            if len(frames) >= n: break
            t = im.crop(((k % c) * tw, (k // c) * th, (k % c + 1) * tw, (k // c + 1) * th))
            if t.getbbox() is None: continue
            frames.append(grey16(t))
    out[i] = {'step_s': round(step, 2), 'diffs': diffs(frames)}
for i, mp4 in [('lehmer', 'video/lehmer/lehmer.mp4'), ('lehmer1', 'video/lehmer/lehmer-v1.mp4'), ('chalk', 'video/chalk/chalk-dimitrov.mp4'), ('spacetime', 'video/spacetime/spacetime-hedgehog.mp4'), ('lehmer3', 'video/lehmer3/lehmer-v3.mp4')]:
    f = os.path.join(root, mp4)
    if not os.path.exists(f): print('missing', f); continue
    raw = subprocess.run(['ffmpeg', '-loglevel', 'error', '-i', f, '-vf', 'fps=1/10,scale=16:9:flags=bicubic,format=gray', '-f', 'rawvideo', '-'], capture_output=True).stdout
    fr = [list(raw[k * 144:(k + 1) * 144]) for k in range(len(raw) // 144)]
    out[i] = {'step_s': 10, 'diffs': diffs(fr)}
json.dump(out, open(os.path.join(here, 'picture.json'), 'w'))
for k, v in out.items(): d = v['diffs']; print(k, v['step_s'], len(d), round(100 * sum(x > 8 for x in d) / max(1, len(d)), 1))
