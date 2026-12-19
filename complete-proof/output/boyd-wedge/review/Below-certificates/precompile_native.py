"""Build the pure Lean evaluator as a Windows DLL with the pinned Lean compiler."""

import argparse
import json
import os
from pathlib import Path
import subprocess
import sys

from emit_native_runtime import main as emit_runtime
from native_provenance import file_ref, library_manifest, matches, write_json
from stage import HERE, LEAN, NATIVE_CODE


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--reuse-c",action="store_true",help="reuse the current guarded compiler C output")
    parser.add_argument("--optimized",action="store_true",help="use the proved exact integer scaling shortcut")
    parser.add_argument("--taylor-throughput",action="store_true",help="build the core-only native Taylor evaluator")
    args = parser.parse_args()
    if args.optimized and args.taylor_throughput:
        parser.error("select one evaluator")
    module = ("BelowCertTaylorThroughputLinked" if args.taylor_throughput else
              "BelowCertNativeRuntimeOptimized" if args.optimized else "BelowCertNativeRuntime")
    modules = [module]
    if args.taylor_throughput:
        modules = ["BelowCertTaylorCompute", "BelowCertTaylorFastCompute", "BelowCertTaylorDataCompute",
                   "BelowCertTaylorThroughputCompute", module]
    if not args.reuse_c:
        if not args.taylor_throughput:
            emit_runtime(args.optimized)
        subprocess.run([sys.executable,"-B",str(HERE/"stage.py"),"--kernel-dep","--emit-c","--retry",*modules],
                       cwd=HERE,check=True)
    shim = Path.home()/".elan"/"bin"/"lean.exe"
    toolchain = Path(subprocess.check_output([str(shim),"--print-prefix"],cwd=LEAN,encoding="utf-8").strip())
    tools = toolchain/"bin"
    env = dict(os.environ)
    env["PATH"] = str(tools)+os.pathsep+env["PATH"]
    library = NATIVE_CODE/f"{module}.dll"
    pending = NATIVE_CODE/f"{module}.{os.getpid()}.pending.dll"
    sources = []
    for name in modules:
        record_path = NATIVE_CODE/f"{name}.c.build.json"
        try:
            record = json.loads(record_path.read_text(encoding="utf-8"))
            if record["generated"] != file_ref(NATIVE_CODE/f"{name}.c") or not matches(record["source"]):
                parser.error(f"{name}.c does not match its stored source hashes. Regenerate without --reuse-c.")
        except (OSError, KeyError) as error:
            parser.error(f"Missing guarded C-generation evidence for {name}: {error}")
        sources.extend((record["source"], record["generated"]))
    sources.extend(file_ref(path) for path in (tools/"lean.exe", tools/"leanc.exe", LEAN/"lean-toolchain"))
    try:
        subprocess.run([str(tools/"leanc.exe"),"-O3","-DNDEBUG","-shared",*(str(NATIVE_CODE/f"{m}.c") for m in modules),
                        "-L",str(toolchain/"lib"/"lean"),"-lleanshared","-lInit_shared","-o",str(pending)],
                       cwd=NATIVE_CODE,env=env,check=True)
        if not all(matches(ref) for ref in sources):
            raise RuntimeError("The DLL build inputs changed while linking.")
        pending.replace(library)
        write_json(library_manifest(library), {"library":file_ref(library), "sources":sources})
    finally:
        pending.unlink(missing_ok=True)
    print(library,flush=True)


if __name__ == "__main__":
    main()
