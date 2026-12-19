"""Price integer auxiliary factors on the active radial witness support."""

import argparse
import json

from search import HERE, BASE, C, Q, read_pool
import numpy as np
from importlib.util import spec_from_file_location, module_from_spec


def nodes(row):
    u, size = Q(row["upper"]),row["grid_size"]
    indices, masses = map(np.array,zip(*row["support"]))
    depths = np.array([float(w) for w in row["grid_depths"]])
    depths[0] = -float(C)
    return u,np.pi*(indices%size)/(size-1),np.exp(-float(u)*depths[indices//size]),masses


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("rows")
    parser.add_argument("--u",type=Q,default=Q(1,4))
    parser.add_argument("--add",action="append",default=[])
    parser.add_argument("--save",default="priced.json")
    args = parser.parse_args()
    spec = spec_from_file_location("price_combined",BASE/"price.py")
    pricing = module_from_spec(spec)
    spec.loader.exec_module(pricing)
    pricing.priced_nodes = nodes
    existing = set(read_pool("all"))
    for path in BASE.glob("extra*.json"):
        existing.update(map(tuple,json.loads(path.read_text(encoding="utf-8"))))
    for path in args.add:
        existing.update(map(tuple,json.loads((HERE/path).read_text(encoding="utf-8"))))
    row = next(r for r in json.loads((HERE/args.rows).read_text(encoding="utf-8")) if Q(r["upper"])==args.u)
    pairs = pricing.pair_price(row,existing)
    print(f"{len(pairs)} new factors from integer combinations",flush=True)
    new = pricing.price(row,existing|pairs)
    print(f"{len(new)} new factors from lattice reduction",flush=True)
    (HERE/args.save).write_text(json.dumps(sorted(pairs|new),separators=(",",":"))+"\n",encoding="utf-8")
