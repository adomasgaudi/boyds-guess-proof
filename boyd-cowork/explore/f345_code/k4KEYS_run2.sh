python - <<'P'
import json
A=json.load(open('k4KEYS_enum_d41_s-1d.json'));B=json.load(open('k4KEYS_enum_d36_s-1a.json'));C=json.load(open('k4KEYS_enum_d32_s-1a.json'))
keys=[list(k) for k in {tuple(k) for k in A['keys']+B['keys']+C['keys']}]
json.dump(dict(d=0,sig=-1,keys=keys),open('k4KEYS_pool.json','w')); print('pool',len(keys))
P
for d in 36 32; do
 timeout 400 python -u k4KEYS_enum.py $d -1 6 1001 15 k4KEYS_pool.json 1.0 w 2>&1 | tail -3
 timeout 200 python -u k4KEYS_check.py k4KEYS_enum_d${d}_s-1w.json 3001 100000 10 keys 1.0 | tail -1
done
timeout 200 python -u k4KEYS_conf.py k4KEYS_enum_d41_s-1d.json 0.023 0.166 1.0
