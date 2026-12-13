python -u pipe.py verify certs/k4OPUC_d42_std.json 1 100000
python -u pipe.py verify certs/k4OPUC_d43_std.json 1 100000
python -u k4OPUC_reg.py verify 42 -1 1
python -u k4OPUC_reg.py verify 42 1 1
echo VERA DONE
