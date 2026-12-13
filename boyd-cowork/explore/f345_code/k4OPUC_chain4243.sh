# k4OPUC: preparation chain for d = 42, 43 (1 core): std m<=3 cert files, coupled designs
while [ ! -f certs/k4_d43_43.json ]; do sleep 10; done
for d in 42 43; do
python -c "
import json
c=json.load(open('certs/k4_d${d}_${d}.json')); s=[x for x in c if x['n']<=3]
for x in s: x.pop('proved',None)
json.dump(s,open('certs/k4OPUC_d${d}_std.json','w')); print('std', $d, len(s))"
done
for d in 42 43; do for s in -1 1; do
python -u k4OPUC_reg.py design $d $s k4KEYS_pool.json k4KEYS_enum_d41_s-1d.json
done; done
echo CHAIN DONE
