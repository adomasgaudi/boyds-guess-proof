# after verA: designs for d = 40, 39 (std + coupled), 1 core
while ! grep -q "VERA DONE" k4OPUC_verA.log; do sleep 20; done
for d in 40 39; do
python -u pipe.py design 4 $d $d
python -c "
import json
c=json.load(open('certs/k4_d${d}_${d}.json')); s=[x for x in c if x['n']<=3]
for x in s: x.pop('proved',None)
json.dump(s,open('certs/k4OPUC_d${d}_std.json','w')); print('std', $d, len(s))"
for s in -1 1; do python -u k4OPUC_reg.py design $d $s k4KEYS_pool.json k4KEYS_enum_d41_s-1d.json; done
done
echo CHAINC DONE
